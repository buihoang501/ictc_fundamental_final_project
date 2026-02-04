task run_test;
    reg [31:0] tb_rdata;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check Reserved Register <<<<<<<<");
    $display("==============================/////\\\===========");
    


    $display("--._._._.  ADDR 12'h20 Register ._._._.--");
    test_bench.apb_write(12'h20, 32'h3333_3333, 4'hf);
    test_bench.apb_read(12'h20, tb_rdata);
    test_bench.compare_data(12'h20, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    test_bench.apb_write(12'h20, 32'hffff_ffff, 4'hf);
    test_bench.apb_read(12'h20, tb_rdata);
    test_bench.compare_data(12'h20, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. ADDR 12'h800 Register ._._._.--");
    test_bench.apb_write(12'h800, 32'h3333_3333, 4'hf);
    test_bench.apb_read(12'h800, tb_rdata);
    test_bench.compare_data(12'h800, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    test_bench.apb_write(12'h800, 32'hffff_ffff, 4'hf);
    test_bench.apb_read(12'h800, tb_rdata);
    test_bench.compare_data(12'h800, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. ADDR 12'h804 Register ._._._.--");
    test_bench.apb_write(12'h804, 32'h3333_3333, 4'hf);
    test_bench.apb_read(12'h804, tb_rdata);
    test_bench.compare_data(12'h804, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    test_bench.apb_write(12'h804, 32'hffff_ffff, 4'hf);
    test_bench.apb_read(12'h804, tb_rdata);
    test_bench.compare_data(12'h804, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
  
    $display("--._._._. ADDR 12'hfff Register ._._._.--");
    test_bench.apb_write(12'hfff, 32'h3333_3333, 4'hf);
    test_bench.apb_read(12'hfff, tb_rdata);
    test_bench.compare_data(12'hfff, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    test_bench.apb_write(12'hfff, 32'hffff_ffff, 4'hf);
    test_bench.apb_read(12'hfff, tb_rdata);
    test_bench.compare_data(12'hfff, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    //When errs occur 
    if(test_bench.err_num == 0 )
        $display("Test_result PASSED");
    else 
        $display("Test_result FAILED");
    end
endtask
