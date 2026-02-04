task run_test;
    reg [31:0] tb_rdata;
    reg [63:0] keep_value;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Interrupt Check <<<<<<<<");
    $display("==============================/////\\\===========");
    

    $display("--._._._. TDR0 Register ._._._.--"); 
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. TDR1 Register ._._._.--"); 
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h0000_0000, tb_rdata, 32'hffff_ffff);
   
    $display("--._._._. TCMP0 Register ._._._.--"); 
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'hffff_ffff, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. TCMP1 Register ._._._.--"); 
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'hffff_ffff, tb_rdata, 32'hffff_ffff);
   
    $display("===== Set Value To TDR0, TDR1 ====="); 
    test_bench.apb_write(ADDR_TDR0, 32'hffff_ffff,4'hf);
    test_bench.apb_write(ADDR_TDR1, 32'hffff_ffff,4'hf);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);

    
    $display("===== Enable Timer -> Counter Counting In Default Mode =====");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0001,4'h1);
    $display("===== Check Interrupt Status =====");
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0001, tb_rdata, 32'hffff_ffff);

    repeat(20) @(test_bench.clk);

    $display("===== Enable Interrupt =====");
    test_bench.apb_write(ADDR_TIER, 32'h0000_0001,4'h1);
    $display("===== Wait one cycle Timer Interrupt Is Asserted ====="); 
    @(posedge test_bench.clk); 
    #1
    if(test_bench.tim_int == 1) 
        $display("%10t ==== [Pass] Interrupt is asserted 1'b%b =====",$time,test_bench.tim_int);
    else begin
        $display("%10t ==== [FAIL] Interrupt is not asserted Exp: 1'b%b Actual: 1'b%b =====",$time, 1'b1, test_bench.tim_int);
        test_bench.err_num = test_bench.err_num + 1;
    end
    $display("===== Wait for more cycles =====");
    repeat(10) @(test_bench.clk);
     
    if(test_bench.tim_int == 1) 
        $display("%10t ==== [PASS] Interrupt is asserted 1'b%b =====",$time,test_bench.tim_int);
    else begin 
        $display("%10t ==== [FAIL] Interrupt is not asserted Exp: 1'b%b Actual: 1'b%b =====",$time, 1'b1, test_bench.tim_int);
        test_bench.err_num = test_bench.err_num + 1;
    end
   
    
    $display("===== Clear Interrupt Enable =====");
    test_bench.apb_write(ADDR_TIER, 32'h0000_0000,4'h1);
    $display("===== Wait one cycle Timer Interrupt Is Desserted ====="); 
    @(posedge test_bench.clk); 
    #1
    if(test_bench.tim_int == 0) 
        $display("%10t ==== [PASS] Interrupt is deasserted 1'b%b =====",$time,test_bench.tim_int);
    else begin
        $display("%10t ==== [FAIL] Interrupt is not deasserted  Exp: 1'b%b Acutal: 1'b%b =====",$time, 1'b0, test_bench.tim_int);
        test_bench.err_num = test_bench.err_num + 1;
    end

    $display("===== Enable Interrupt =====");
    test_bench.apb_write(ADDR_TIER, 32'h0000_0001,4'h1);
    if(test_bench.tim_int == 1) 
        $display("%10t ==== [PASS] Interrupt is asserted 1'b%b =====",$time,test_bench.tim_int);
    else begin
        $display("%10t ==== [FAIL] Interrupt is not asserted Exp: 1'b%b Actual: 1'b%b =====",$time, 1'b1,test_bench.tim_int);
        test_bench.err_num = test_bench.err_num + 1;
    end
          
    $display("%10t ==== Current Counter Value: %0d =====",$time,test_bench.timer_top_dut.register_inst.cnt);
    keep_value = test_bench.timer_top_dut.register_inst.cnt; 


    $display("===== Wait more cycles =====");
    repeat(50) @(posedge test_bench.clk); 
    if(test_bench.timer_top_dut.register_inst.cnt != keep_value) 
        $display("%10t ==== [PASS] Counter Continued When Interrupt Happened, Counter value: %0d =====",$time,test_bench.timer_top_dut.register_inst.cnt);
    else begin
        $display("%10t ==== [FAIL] Counter Is Stopped - Counter Value: %0d =====",$time,test_bench.timer_top_dut.register_inst.cnt);
        test_bench.err_num = test_bench.err_num + 1;
    end


    $display("===== Clear Interrupt Status =====");
    test_bench.apb_write(ADDR_TISR, 32'h0000_0001,4'h1);
                                                               
    $display("===== Wait one cycle Timer Interrupt Is Desserted ====="); 
    @(posedge test_bench.clk); 
    #1
    if(test_bench.tim_int == 0) 
        $display("%10t ==== [PASS] Interrupt is deasserted 1'b%b =====",$time,test_bench.tim_int);
    else begin
        $display("%10t ==== [FAIL] Interrupt is not deasserted Exp: 1'b%b Actual: 1'b%b =====", $time, 1'b0, test_bench.tim_int);
        test_bench.err_num = test_bench.err_num + 1;
    end
    
    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
