task run_test;
    reg [31:0] tb_rdata;
    reg [11:0] addr; 
    integer i;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: APB Unaligned <<<<<<<<");
    $display("==============================/////\\\===========");

    tb_rdata = 32'h0;
    addr = 12'h0;

    for(i=0; i<=28; i = i+1) begin
        if( i % 4 != 0) begin
            addr = i;
            test_bench.apb_write(addr, 32'h5a5a_5a5a, 4'hf);
            test_bench.apb_read(addr, tb_rdata);
            test_bench.compare_data(addr, 32'h0000_0000, tb_rdata, 32'hffff_ffff);
        end
    end
    //When errs occur 
    if(test_bench.err_num == 0 )
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
