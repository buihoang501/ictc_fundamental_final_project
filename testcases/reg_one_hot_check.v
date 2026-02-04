task run_test;
    reg [31:0] tb_rdata;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check One-Hot Register <<<<<<<<");
    $display("==============================/////\\\===========");
    
    $display("--._._._. Write Data To Register ._._._.--");
    test_bench.apb_write(ADDR_TCR, 32'h1111_0600, 4'hf);
    test_bench.apb_write(ADDR_TDR0, 32'h2222_2222, 4'hf);
    test_bench.apb_write(ADDR_TDR1, 32'h3333_3333, 4'hf);
    test_bench.apb_write(ADDR_TCMP0, 32'h4444_4444, 4'hf);
    test_bench.apb_write(ADDR_TCMP1, 32'h5555_5555, 4'hf);
    test_bench.apb_write(ADDR_TIER, 32'h8888_8888, 4'hf);
    test_bench.apb_write(ADDR_TISR, 32'ha5a5_a5a5, 4'hf);
    test_bench.apb_write(ADDR_THCSR, 32'hffff_ffff, 4'hf);
    
    $display("--._._._. Read And Check Value After Write ._._._.--");
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0600, tb_rdata, 32'hffff_ffff); 

    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h2222_2222, tb_rdata, 32'hffff_ffff); 
   
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h3333_3333, tb_rdata, 32'hffff_ffff); 
   
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h4444_4444, tb_rdata, 32'hffff_ffff); 
    
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
   
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    //Reset value check
    $display("--._._._. Reset Value Check._._._.--");
    @(posedge test_bench.clk); 
    rst_n = 0;
    @(posedge test_bench.clk);
    rst_n = 1;
    test_bench.reg_reset_value(tb_rdata); 
    //When errs occur 
    if(test_bench.err_num == 0 )
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
