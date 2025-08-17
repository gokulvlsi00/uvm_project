class multiplier_driver extends uvm_driver #(multiplier_seq_item);
  `uvm_component_utils(multiplier_driver)
  
  virtual axi_stream_if vif;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual axi_stream_if)::get(this, "", "axis_operands_vif", vif))
      `uvm_fatal("NOVIF", "Failed to get virtual interface")
  endfunction
  
  task run_phase(uvm_phase phase);
    reset();
    forever begin
      multiplier_seq_item item;
      seq_item_port.get_next_item(item);
      drive_item(item);
      seq_item_port.item_done();
    end
  endtask
  
  task reset();
    vif.tvalid = 0;
    vif.tdata = 0;
    wait(vif.aresetn == 0);
    wait(vif.aresetn == 1);
  endtask
  
  task drive_item(multiplier_seq_item item);
          `uvm_info("DRIVER", $sformatf("Driving item: multiplicand=%0h, multiplier=%0h", 
               item.multiplicand, item.multiplier), UVM_MEDIUM)

    @(posedge vif.aclk iff vif.tready);
    vif.tvalid <= 1;
    vif.tdata <= {item.multiplicand, item.multiplier};
    @(posedge vif.aclk);
    vif.tvalid <= 0;
  endtask
  
endclass
