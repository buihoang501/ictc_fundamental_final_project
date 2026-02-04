task run_test;
    reg [31:0] tb_rdata;
    reg [3:0] div_val;
    integer i;
    begin
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check APB  SLAVE ERR <<<<<<<<");
    $display("==============================/////\\\===========");
    i = 0;
    $display("===== Clear all to 0 =====");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'hf);
    
    $display("--._._._. When Write div_val Value >8  ._._._.--"); 
    
    for(i = 9;  i <16; i = i +1) begin
        div_val = i;
        $display("===== div_val = %0d", div_val); 
        test_bench.apb_write(ADDR_TCR, {20'h0,div_val,8'h0} , 4'h2);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    end

    $display("--._._._. When Timer Enable - Change div-val  ._._._.--"); 

    for(i = 0;  i <9; i = i +1) begin
        div_val = i;
        $display("===== Set Timer Enable =====");
        test_bench.apb_write(ADDR_TCR, 32'h1 , 4'h1);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
       
        $display("===== div_val = %0d", div_val); 
        test_bench.apb_write(ADDR_TCR, {20'h0,div_val,8'h0} , 4'h2);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    end
    
    $display("===== Clear all to 0 =====");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'hf);
    
    $display("--._._._. When Timer Enable - Change div-en ._._._.--"); 

        $display("===== Set Timer Enable And div_en, div_val =====");
        test_bench.apb_write(ADDR_TCR, {30'h0, 2'h3}  , 4'h1);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_0003 , tb_rdata, 32'hffff_ffff); 
        
        $display("===== Deassert Div_En =====");
        test_bench.apb_write(ADDR_TCR, {30'h0, 2'h1}  , 4'h1);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_0003 , tb_rdata, 32'hffff_ffff); 
        $display("===== Deassert Timer_En =====");
        test_bench.apb_write(ADDR_TCR, 32'h0000_0002 , 4'h1);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_0002 , tb_rdata, 32'hffff_ffff); 
        
        $display("===== Deassert Div_En =====");
        test_bench.apb_write(ADDR_TCR, 32'h0, 4'h1);
        test_bench.apb_read(ADDR_TCR, tb_rdata);
        test_bench.compare_data(ADDR_TCR, 32'h0000_000 , tb_rdata, 32'hffff_ffff); 

    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
