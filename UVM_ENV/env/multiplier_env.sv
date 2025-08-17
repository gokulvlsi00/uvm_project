class multiplier_env extends uvm_env;
  `uvm_component_utils(multiplier_env)
  
  multiplier_agent agent;
  multiplier_scoreboard scoreboard;
  multiplier_coverage coverage;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = multiplier_agent::type_id::create("agent", this);
    scoreboard = multiplier_scoreboard::type_id::create("scoreboard", this);
    coverage = multiplier_coverage::type_id::create("coverage", this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agent.monitor.ap.connect(scoreboard.item_export);
    agent.monitor.ap.connect(coverage.analysis_export);
  endfunction
  
endclass