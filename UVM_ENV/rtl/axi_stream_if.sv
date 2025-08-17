interface axi_stream_if(input logic aclk, input logic aresetn);
    // Master driven signals
    var logic tvalid;  // Changed to var logic
    var logic [15:0] tdata;
    
    // Slave driven signals
    var logic tready;
    
    // Clocking blocks for TB use
    clocking driver_cb @(posedge aclk);
        default input #1step output #0;
        input tready;
        output tvalid, tdata;
    endclocking
    
    clocking monitor_cb @(posedge aclk);
        default input #1step output #0;
        input tvalid, tready, tdata;
    endclocking
    
    // Modports for different roles
    modport Master (
        input  aclk,
        input  aresetn,
        output tvalid,
        output tdata,
        input  tready,
        clocking driver_cb
    );
    
    modport Slave (
        input  aclk,
        input  aresetn,
        input  tvalid,
        input  tdata,
        output tready,
        clocking monitor_cb
    );
    
    // Reset all signals
    task automatic reset();
        tvalid <= 0;
        tdata <= 0;
        tready <= 0;
        wait(aresetn == 0);
        wait(aresetn == 1);
    endtask
endinterface