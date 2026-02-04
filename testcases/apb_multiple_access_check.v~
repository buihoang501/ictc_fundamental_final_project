task run_test;
    reg [31:0] tb_rdata;
    begin 
    tb_rdata = 32'h0;
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: APB Multiple Access <<<<<<<<");
    $display("==============================/////\\\===========");
   
    $display("--._._._. TCR ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TCR, 32'h3333_3333, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TCR, 32'h4444_4444, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TCR, 32'h5555_5555, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TCR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCR , 32'h0000_0303, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TCR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCR, 32'h0000_0303, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TCR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCR, 32'h0000_0303, tb_rdata, 32'hffff_ffff);
    $display("===== Disable TCR Timer_en =====");
    test_bench.apb_mul_access(1'b1, ADDR_TCR, 32'h0000_0302, tb_rdata, 4'hf);
    
    $display("--._._._. TDR0 ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TDR0, 32'h3333_3333, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TDR0, 32'h4444_4444, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TDR0, 32'h5555_5555, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TDR0, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TDR0 , 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TDR0, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TDR0, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TDR0, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TDR0, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. TDR1 ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TDR1, 32'h3333_3333, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TDR1, 32'h4444_4444, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TDR1, 32'h5555_5555, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TDR1, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TDR1, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TDR1, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TDR1, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TDR1, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TDR1, 32'h5555_5555, tb_rdata, 32'hffff_ffff); 

    $display("--._._._. TCMP0 ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TCMP0, 32'haaaa_aaaa, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TCMP0, 32'hbbbb_bbbb, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TCMP0, 32'hdddd_dddd, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TCMP0, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCMP0, 32'hdddd_dddd, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TCMP0, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCMP0, 32'hdddd_dddd, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TCMP0, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCMP0, 32'hdddd_dddd, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. TCMP1 ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TCMP1, 32'haaaa_aaaa, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TCMP1, 32'hbbbb_bbbb, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TCMP1, 32'hdddd_dddd, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TCMP1, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCMP1, 32'hdddd_dddd, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TCMP1, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCMP1, 32'hdddd_dddd, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TCMP1, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TCMP1, 32'hdddd_dddd, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. TIER ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TIER, 32'h3333_3333, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TIER, 32'h4444_4444, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TIER, 32'h5555_5555, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TIER, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TIER, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TIER, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. TISR ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_TISR, 32'h3333_3333, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TISR, 32'h4444_4444, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_TISR, 32'h5555_5555, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_TISR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TISR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_TISR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. THCSR ._._._.--");
    test_bench.apb_mul_access(1'b1, ADDR_THCSR, 32'h3333_3333, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_THCSR, 32'h4444_4444, tb_rdata, 4'hf); 
    test_bench.apb_mul_access(1'b1, ADDR_THCSR, 32'h5555_5555, tb_rdata, 4'hf); 

    test_bench.apb_mul_access(1'b0, ADDR_THCSR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_THCSR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    test_bench.apb_mul_access(1'b0, ADDR_THCSR, 32'h0 , tb_rdata, 4'h0); 
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
