class multiplier_monitor extends uvm_monitor;
  `uvm_component_utils(multiplier_monitor)
  
  uvm_analysis_port #(multiplier_seq_item) ap;
  virtual axi_stream_if operands_vif;
  virtual axi_stream_if result_vif;
  
  // Add properties for protocol checking
  bit operands_tvalid_asserted = 0;
  bit result_tvalid_asserted = 0;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual axi_stream_if)::get(this, "", "axis_operands_vif", operands_vif))
      `uvm_fatal("NOVIF", "Failed to get operands virtual interface")
    if(!uvm_config_db#(virtual axi_stream_if)::get(this, "", "axis_result_vif", result_vif))
      `uvm_fatal("NOVIF", "Failed to get result virtual interface")
  endfunction
  
  task run_phase(uvm_phase phase);
    forever begin
      monitor_transaction();
    end
  endtask
  
  task monitor_transaction();
    multiplier_seq_item item = multiplier_seq_item::type_id::create("item");
    
    // Capture input operands
    @(posedge operands_vif.aclk iff (operands_vif.tvalid && operands_vif.tready));
    item.multiplicand = operands_vif.tdata[15:8];
    item.multiplier = operands_vif.tdata[7:0];
    operands_tvalid_asserted = 1;
    
    // Protocol checking - moved from assertions to procedural checks
    if (operands_vif.tvalid && !operands_vif.tready) begin
      @(posedge operands_vif.aclk);
      if (!operands_vif.tvalid) begin
        `uvm_error("PROTOCOL", "tvalid deasserted without tready")
      end
    end
    
    // Wait for result
    @(posedge result_vif.aclk iff (result_vif.tvalid && result_vif.tready));
    item.result = result_vif.tdata;
    result_tvalid_asserted = 1;
    
    // Protocol checking for result interface
    if (result_vif.tvalid && !result_vif.tready) begin
      `uvm_error("PROTOCOL", "tvalid asserted without tready on result interface")
    end
    
    ap.write(item);
  endtask
  
  // Add final protocol checks in report phase
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    if (!operands_tvalid_asserted) begin
      `uvm_warning("PROTOCOL", "No operands transaction observed")
    end
    if (!result_tvalid_asserted) begin
      `uvm_warning("PROTOCOL", "No result transaction observed")
    end
  endfunction
  
endclass