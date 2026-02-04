task run_test;
    reg [31:0] tb_rdata;
    reg [63:0] keep_value;
    reg [3:0] div_val;
    reg div_en;
    integer i;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check Counter With Halt Request  <<<<<<<<");
    $display("==============================/////\\\===========");

    div_en = 0;
    div_val = 0;
    keep_value = 0;
    i = 0;
    tb_rdata = 0;
    test_bench.dbg_mode = 0;
    $display("===== Non Debug MOde  =====");
    test_bench.apb_write(ADDR_THCSR, 32'h0000_0001, 4'h1);
    #1    
    if(test_bench.timer_top_dut.register_inst.halt_req) 
        $display("%10t [PASS] Halt req is asserted: 1'b%b", $time, test_bench.timer_top_dut.register_inst.halt_req);
    else begin 
        $display("%10t [FAIL] Halt req is not asserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b1, test_bench.timer_top_dut.register_inst.halt_req);
        test_bench.err_num = test_bench.err_num + 1;
    end

    $display("--._._._. Test Counter While Timer Enable And Div Mode  ._._._.--");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0001, 4'h1);
    repeat(15) @(posedge test_bench.clk);
    #1
    if(test_bench.timer_top_dut.register_inst.cnt !=0 ) 
        $display("%10t [PASS] Counter count value: %0d ", $time, test_bench.timer_top_dut.register_inst.cnt);
    else begin 
        $display("%10t [FAIL] Counter count value: %0d, EXP: %0d", $time,  test_bench.timer_top_dut.register_inst.cnt, 1'b0);
        test_bench.err_num = test_bench.err_num + 1;
    end

    $display("====== Reset Counter Value And Deassert Timer_En =====");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'h1);
    @(posedge test_bench.clk); 

    for(i=0; i<9;i = i +1) begin
        div_val = i;
        div_en = 1'b1; 
        test_bench.apb_write(ADDR_TCR, {20'h0, div_val, 6'h0, div_en, 1'b1}, 4'h3);
        repeat((1<<div_val)*15 - 1) @(posedge test_bench.clk);
        #1
        $display("%10t cnt value: %0d",$time, test_bench.timer_top_dut.register_inst.cnt);
        if(test_bench.timer_top_dut.register_inst.cnt !=0 ) 
            $display("%10t [PASS] Counter count value: %0d ", $time, test_bench.timer_top_dut.register_inst.cnt);
        else begin 
            $display("%10t [FAIL] Counter count value: %0d, EXP: %0d", $time,  test_bench.timer_top_dut.register_inst.cnt, 1'b0);
            test_bench.err_num = test_bench.err_num + 1;
        end
        #1
        $display("===== CLear all to 0 =====");
        test_bench.apb_write(ADDR_TCR, {20'h0, div_val, 6'h0,  div_en, 1'b0 }, 4'h1);
        test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'hf);
    end 
    
    test_bench.apb_write(ADDR_TCR, 32'h0000_0003, 4'h1);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
   
    if(!tb_rdata[1])  
        $display("%10t [PASS] Halt ack is not asserted: 1'b%b", $time, tb_rdata[1]);
    else begin 
        $display("%10t [FAIL] Halt ack is asserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b0, tb_rdata[1]);
        test_bench.err_num = test_bench.err_num + 1;
    end
    $display("===== Deassert Halt req  =====");
    test_bench.apb_write(ADDR_THCSR, 32'h0000_0000, 4'h1);   
    #1    
    if(!test_bench.timer_top_dut.register_inst.halt_req) 
        $display("%10t [PASS] Halt req is deasserted: 1'b%b", $time, test_bench.timer_top_dut.register_inst.halt_req);
    else begin
        $display("%10t [FAIL] Halt req is not deasserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b0, test_bench.timer_top_dut.register_inst.halt_req);
        test_bench.err_num = test_bench.err_num + 1;
    end
        

    $display("===== Enable Debug Mode  =====");
    @(posedge test_bench.clk); 
    #1 
    test_bench.dbg_mode = 1'b1;
    $display("===== Check Halt Request And Halt Ack  =====");
    
    $display("===== Assert Halt Req  =====");
    test_bench.apb_write(ADDR_THCSR, 32'h0000_0001, 4'h1);
    #1    
    if(test_bench.timer_top_dut.register_inst.halt_req) 
        $display("%10t [PASS] Halt req is asserted: 1'b%b", $time, test_bench.timer_top_dut.register_inst.halt_req);
    else begin 
        $display("%10t [FAIL] Halt req is not asserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b1, test_bench.timer_top_dut.register_inst.halt_req);
        test_bench.err_num = test_bench.err_num + 1;
    end

    test_bench.apb_read(ADDR_THCSR, tb_rdata);
   
    $display("===== Assert Halt Ack  =====");
    if(tb_rdata[1])  
        $display("%10t [PASS] Halt ack is asserted: 1'b%b", $time, tb_rdata[1]);
    else begin 
        $display("%10t [FAIL] Halt ack is not asserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b1, tb_rdata[1]);
        test_bench.err_num = test_bench.err_num + 1;
    end

   
    $display("===== Deassert Halt req  =====");
    test_bench.apb_write(ADDR_THCSR, 32'h0000_0000, 4'h1);   
    #1    
    if(!test_bench.timer_top_dut.register_inst.halt_req) 
        $display("%10t [PASS] Halt req is deasserted: 1'b%b", $time, test_bench.timer_top_dut.register_inst.halt_req);
    else begin
        $display("%10t [FAIL] Halt req is not deasserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b0, test_bench.timer_top_dut.register_inst.halt_req);
        test_bench.err_num = test_bench.err_num + 1;
    end
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    $display("===== Deassert Halt ack  =====");
    if(!tb_rdata[1])  
        $display("%10t [PASS] Halt ack is deasserted: 1'b%b", $time, tb_rdata[1]);
    else begin 
        $display("%10t [FAIL] Halt ack is not deasserted Exp: 1'b%b Actual: 1'b%b ", $time, 1'b0, tb_rdata[1]);
        test_bench.err_num = test_bench.err_num + 1;
    end
    
     
    div_en = 1'b0;
    div_val= 4'h0;
    halt_check(1'b1, div_en, div_val, keep_value, tb_rdata);
    
    
    div_en = 1'b1;
    div_val = 4'h0;
    halt_check(1'b0, div_en, div_val, keep_value, tb_rdata);
    
    for(i=1; i<3;i = i +1) begin
        div_val = i;
        halt_check(1'b0, div_en, div_val, keep_value, tb_rdata);
    end 
    
    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask

task halt_check
    (
        input normal, 
        input en, 
        input [3:0] val,
        input [63:0] keep_value,
        input[31:0] tb_rdata 
    ); 
    begin
    if(normal && !en) begin
        $display("--._._._. Set Up Counter Default Mode Timer_En= 1 Div_En=0  ._._._.--");
        test_bench.apb_write(ADDR_TCR, { 20'h0, val,6'h0,en,1'b1}, 4'h3);
        repeat(4) @(posedge test_bench.clk);  
    end
    else if(!normal && en && (val==0)) begin
        $display("--._._._. Set Up Counter Base Mode Timer_En= 1 Div_En=1 div_val =0   ._._._.--");
        test_bench.apb_write(ADDR_TCR, {20'h0, val, 6'h0, en, 1'b1}, 4'h3);
        repeat(4) @(posedge test_bench.clk);  
    end
    else if(!normal && en && (val >=1)) begin
        $display("--._._._. Set Up Counter div_val=%0d Timer_En= 1 Div_En=1    ._._._.--", val);
        test_bench.apb_write(ADDR_TCR, {20'h0, val, 6'h0, en, 1'b1}, 4'h3);
        repeat(((1<<val)*4)-1)@(posedge test_bench.clk);
    end
    #1
    $display("%10t cnt value: %0d",$time, test_bench.timer_top_dut.register_inst.cnt);
    $display("===== Assert Halt Req  =====");
    test_bench.apb_write(ADDR_THCSR, 32'h0000_0001, 4'h1);
    $display("%10t cnt keep value: %0d",$time, test_bench.timer_top_dut.register_inst.cnt);
    #1
    keep_value = test_bench.timer_top_dut.register_inst.cnt;
    $display("===== Wait for more cycles =====");
    if( normal || (!normal && en && val ==0)) begin
        repeat(20)@(posedge test_bench.clk);
    end
    else if(!normal && en && (val >=1)) begin
        repeat((1<<val)*20-1)@(posedge test_bench.clk);
    end

    #1
    if( keep_value == test_bench.timer_top_dut.register_inst.cnt) begin
        $display("%10t [PASS] Counter keeps value %0d", $time, test_bench.timer_top_dut.register_inst.cnt);
    end 
    else begin
        $display("%10t [FAIL] Counter does not keep value Exp:%0d Actual:%0d", $time, keep_value  ,test_bench.timer_top_dut.register_inst.cnt);
        test_bench.err_num = test_bench.err_num + 1;
    end
    $display("===== Deassert Halt req  =====");
    test_bench.apb_write(ADDR_THCSR, 32'h0000_0000, 4'h1);   
    
    if(!normal && en && (val >=1)) begin
        repeat((1<<val)-4)@(posedge test_bench.clk);
    end 
    #1    
    if( (keep_value+1) == test_bench.timer_top_dut.register_inst.cnt) begin
        $display("%10t [PASS] Counter continue counting value %0d", $time, test_bench.timer_top_dut.register_inst.cnt);
    end 
    else begin
        $display("%10t [FAIL] Counter counting wrong value Exp:%0d Actual:%0d", $time, keep_value+1  ,test_bench.timer_top_dut.register_inst.cnt);
        test_bench.err_num = test_bench.err_num + 1;
    end
        
        $display("===== CLear all to 0 =====");
        test_bench.apb_write(ADDR_TCR, {20'h0, val, 6'h0, en, 1'b0 }, 4'h1);
        test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'hf);
    end
endtask



