task run_test;
    reg [31:0] tb_rdata;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check reset value <<<<<<<<");
    $display("==============================/////\\\===========");
    
    test_bench.reg_reset_value(tb_rdata);
    //When errs occur 
    if(!test_bench.err_num)
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
