task run_test;
    reg [31:0] tb_rdata;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check Timer_En High To Low <<<<<<<<");
    $display("==============================/////\\\===========");
    
    $display("--._._._. Check TDR0, TDR1 Timer_En High -> Low._._._.--");
    test_bench.apb_write(ADDR_TDR0, 32'hffff_ffff, 4'hf);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'hffff_ffff, tb_rdata, 32'hffff_ffff); 
  
    test_bench.apb_write(ADDR_TDR1, 32'h5555_5555, 4'hf);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
    
    test_bench.apb_write(ADDR_TCR, 32'h0000_000f, 4'hf);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0003, tb_rdata, 32'hffff_ffff); 
   
    test_bench.apb_write(ADDR_TCR, 32'h0000_0002, 4'hf);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0002, tb_rdata, 32'hffff_ffff); 
    
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
