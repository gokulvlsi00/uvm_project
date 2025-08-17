class multiplier_monitor extends uvm_monitor;
  `uvm_component_utils(multiplier_monitor)
  
  uvm_analysis_port #(multiplier_seq_item) ap;
  virtual axi_stream_if operands_vif;
  virtual axi_stream_if result_vif;
  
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
      multiplier_seq_item item = multiplier_seq_item::type_id::create("item");
      
      // Capture input operands
      @(posedge operands_vif.aclk iff (operands_vif.tvalid && operands_vif.tready));
      item.multiplicand = operands_vif.tdata[15:8];
      item.multiplier = operands_vif.tdata[7:0];
           
      // Wait for result
      @(posedge result_vif.aclk iff (result_vif.tvalid && result_vif.tready));
      item.result = result_vif.tdata;
           `uvm_info("MONITOR", $sformatf("Captured transaction: multiplicand=%0h, multiplier=%0h, result=%0h", 
                 item.multiplicand, item.multiplier, item.result), UVM_MEDIUM) 
      ap.write(item);
      `uvm_info("MONITOR", $sformatf("Observed transaction: multiplicand=%0h, multiplier=%0h, result=%0h",
                 item.multiplicand, item.multiplier, item.result), UVM_MEDIUM)
 
      // Protocol assertions
      assert property (@(posedge operands_vif.aclk) disable iff (!operands_vif.aresetn)
        (operands_vif.tvalid && !operands_vif.tready) |=> operands_vif.tvalid);
      
      assert property (@(posedge result_vif.aclk) disable iff (!result_vif.aresetn)
        result_vif.tvalid |-> result_vif.tready);
    end
  endtask
  
endclass
