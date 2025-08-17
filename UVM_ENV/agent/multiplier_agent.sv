class multiplier_agent extends uvm_agent;
  `uvm_component_utils(multiplier_agent)
  
  multiplier_driver driver;
  uvm_sequencer #(multiplier_seq_item) sequencer;
  multiplier_monitor monitor;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    monitor = multiplier_monitor::type_id::create("monitor", this);
    
    if(get_is_active() == UVM_ACTIVE) begin
      driver = multiplier_driver::type_id::create("driver", this);
      sequencer = uvm_sequencer#(multiplier_seq_item)::type_id::create("sequencer", this);
    end
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if(get_is_active() == UVM_ACTIVE) begin
      driver.seq_item_port.connect(sequencer.seq_item_export);
    end
  endfunction
  
endclass