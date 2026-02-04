task run_test;
    reg [31:0] tb_rdata;
    reg [63:0] keep_value;
    reg [3:0] div_val;
    reg div_en;
    integer i;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Counter Counting  <<<<<<<<");
    $display("==============================/////\\\===========");

    div_en = 0;
    div_val = 0;
    keep_value = 0;
    i = 0;
    tb_rdata = 0;

     
    div_en = 1'b0;
    div_val= 4'h0;
    counting(1'b1, div_en, div_val, keep_value, tb_rdata);
    
    
    div_en = 1'b1;
    div_val = 4'h0;
    counting(1'b0, div_en, div_val, keep_value, tb_rdata);

    for(i=1; i<9;i = i +1) begin
        div_val = i;
    
        counting(1'b0, div_en, div_val, keep_value, tb_rdata);
   
    end 
   
    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask

task counting
    (
        input normal, 
        input en, 
        input [3:0] val,
        input [63:0] keep_value,
        input[31:0] tb_rdata
    ); 
    begin

    $display("===== Set Counter Value Via Setting TDR0, TDR1 =====");
     test_bench.apb_write(ADDR_TDR0, 32'hffff_fff0,4'hf);
     test_bench.apb_write(ADDR_TDR1, 32'hffff_ffff,4'hf);
    
     if(normal && !en) begin
        $display("--._._._. Set Up Counter Default Mode Timer_En= 1 Div_En=0  ._._._.--");
        test_bench.apb_write(ADDR_TCR, { 20'h0, val,6'h0,en,1'b1}, 4'h3);
    end
    else if(!normal && en && (val==0)) begin
        $display("--._._._. Set Up Counter Base Mode Timer_En= 1 Div_En=1 div_val =0   ._._._.--");
        test_bench.apb_write(ADDR_TCR, {20'h0, val, 6'h0, en, 1'b1}, 4'h3);
    end
    else if(!normal && en && (val >=1)) begin
        $display("--._._._. Set Up Counter div_val=%0d Timer_En= 1 Div_En=1    ._._._.--", val);
        test_bench.apb_write(ADDR_TCR, {20'h0, val, 6'h0, en, 1'b1}, 4'h3);
    end
    #1
    $display("%10t cnt value: 64'h%h",$time, test_bench.timer_top_dut.register_inst.cnt);
    $display("===== Wait CNT Reach Max cycles =====");
    if( normal || (!normal && en && (val ==0))) begin
        repeat(14)@(posedge test_bench.clk); 
  
    end
    else if(!normal && en && (val >=1)) begin
        repeat(((1<<val))*15-1)@(posedge test_bench.clk) begin 
    end
    end
    #1
    if(test_bench.timer_top_dut.register_inst.cnt == 64'hffff_ffff_ffff_ffff) begin 
        $display("%10t [PASS] Overflow is asserted", $time);
        keep_value = 64'hffff_ffff_ffff_ffff;
    end
    else begin
        $display("%10t [FAIL] Overflow is not asserted", $time);
        test_bench.err_num = test_bench.err_num + 1;
    end
    
        
    $display("===== Wait CNT -> 0  =====");
    if( normal || (!normal && en && (val ==0))) begin
        repeat(1)@(posedge test_bench.clk); 
  
    end
    else if(!normal && en && (val >=1)) begin
        repeat(((1<<val)))@(posedge test_bench.clk) begin 
    end
    end
    #1
    if( (keep_value+1) == test_bench.timer_top_dut.register_inst.cnt) begin
        $display("%10t [PASS] Counter continue counting value 64'h%h", $time, test_bench.timer_top_dut.register_inst.cnt);
    end 
    else begin
        $display("%10t [FAIL] Counter counting wrong value Exp:64'h%h Actual:64'h%h", $time, keep_value+1  ,test_bench.timer_top_dut.register_inst.cnt);
        test_bench.err_num = test_bench.err_num + 1;
    end
        
        $display("===== CLear all to 0 =====");
        test_bench.apb_write(ADDR_TCR, {20'h0, val, 6'h0, en, 1'b0 }, 4'h1);
        test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'hf);
    end
endtask



