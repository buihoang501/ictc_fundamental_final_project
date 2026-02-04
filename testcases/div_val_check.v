task run_test;
    reg [31:0] tb_rdata;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check div_val  <<<<<<<<");
    $display("==============================/////\\\===========");
    


    $display("Write 0 to div_val"); 
    $display("Initial register value");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'h2);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("Write 4 to div_val"); 
    test_bench.apb_write(ADDR_TCR, 32'h0000_0400, 4'h2);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0400, tb_rdata, 32'hffff_ffff); 

    $display("Write 8 to div_val"); 
    test_bench.apb_write(ADDR_TCR, 32'h0000_0800, 4'h2);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0800, tb_rdata, 32'hffff_ffff); 

    $display("Write 10 to div_val"); 
    test_bench.apb_write(ADDR_TCR, 32'h0000_0a00, 4'h2);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0800, tb_rdata, 32'hffff_ffff); 
   
    $display("Write 2 to div_val"); 
    test_bench.apb_write(ADDR_TCR, 32'h0000_0200, 4'h2);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0200, tb_rdata, 32'hffff_ffff); 
    //When errs occur 
    if(test_bench.err_num == 0)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask

