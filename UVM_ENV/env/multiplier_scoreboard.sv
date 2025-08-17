class multiplier_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(multiplier_scoreboard)
  
  uvm_analysis_imp #(multiplier_seq_item, multiplier_scoreboard) item_export;
  int error_count = 0;
  int total_count = 0;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
    item_export = new("item_export", this);
  endfunction
  
  function void write(multiplier_seq_item item);
    bit [15:0] expected;
    total_count++;
    
    expected = item.multiplicand * item.multiplier;
    
    if(item.result !== expected) begin
      `uvm_error("SCOREBOARD", $sformatf("Mismatch! %0d * %0d = %0d (Expected %0d)", 
                item.multiplicand, item.multiplier, item.result, expected))
      error_count++;
    end
    else begin
      `uvm_info("SCOREBOARD", $sformatf("Match! %0d * %0d = %0d", 
                item.multiplicand, item.multiplier, item.result), UVM_HIGH)
    end
  endfunction
  
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCOREBOARD", $sformatf("Test Complete. Errors: %0d/%0d", error_count, total_count), UVM_LOW)
  endfunction
  
endclass