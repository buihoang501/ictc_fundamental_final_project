task run_test;
    reg [3:0] val;

    begin 
    val = 0;
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check Counter Control <<<<<<<<");
    $display("==============================/////\\\===========");
    


    

    //  test_bench.apb_write(ADDR_TCR, 32'h0000_0003, 4'h1);
    // test_bench.apb_write(ADDR_TCR, 32'h0000_0001, 4'h1);
    $display("--._._._. Default Mode ._._._.--"); 
    //div_en = 0, timer_en = 1, div_val = 1
    test_bench.apb_write(ADDR_TCR, 32'h0000_0001, 4'h1);
    test_bench.check_cnt_en(1'b1,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 
    
    //Wait for more cycle 
    repeat(20)@(posedge test_bench.clk); 
    test_bench.check_cnt_en(1'b1,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 

    //Deassert counter enable 
    $display("===== Clear all to 0 =====");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'hf);
    $display("=====Deassert Counter Enable In Default Mode=====");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'h1);
    test_bench.check_cnt_en(1'b0,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 

    
    $display("--._._._. Base div_val Mode ._._._.--"); 
    //div_en = 1, timer_en = 1. div_val = 0
    
    test_bench.apb_write(ADDR_TCR, 32'h0000_0003, 4'h3);
    test_bench.check_cnt_en(1'b1,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 
    
    //Wait for more cycle 
    repeat(10)@(posedge test_bench.clk); 
    test_bench.check_cnt_en(1'b1,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 

    //Deassert counter enable 
    $display("=====Deassert Counter Enable In Base Mode=====");
    test_bench.apb_write(ADDR_TCR, 32'h2, 4'h1);
    test_bench.apb_write(ADDR_TCR, 32'h0, 4'h3);
    test_bench.check_cnt_en(1'b0,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 

    $display("--._._._. Other Valid div_val ._._._.--"); 
    //div_en = 1, timer_en = 1. div_val = 1-> 8 
    val = 4'h1;
    repeat(8) begin 
        test_bench.apb_write(ADDR_TCR, {20'h0, val,8'h3}, 4'h3);
        repeat((1<<val)-1)@(posedge test_bench.clk);   
        #1
        test_bench.check_cnt_en(1'b1,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en); 
    
        @(posedge test_bench.clk);
        #1
        //Deassert counter enable 
        $display("=====Deassert Counter Enable In div_val Mode=====");
        test_bench.apb_write(ADDR_TCR, 32'h2, 4'h1);
        test_bench.apb_write(ADDR_TCR, 32'h0, 4'h3);
        test_bench.check_cnt_en(1'b0,test_bench.timer_top_dut.counter_ctrl_inst.cnt_en);
      val = val + 1;
    end

    //When errs occur 
    if(test_bench.err_num == 0 )
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
