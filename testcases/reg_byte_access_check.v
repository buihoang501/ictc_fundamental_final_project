task run_test;
    reg [31:0] tb_rdata;
    begin 
    $display("===========///\\\\\==============================");
    $display(">>>>>>>> Pat name: Check Register Byte Access <<<<<<<<");
    $display("==============================/////\\\===========");
    
    $display("--._._._. TCR Register ._._._.--");
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h5555_5555, 4'h1);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0101, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h5555_5555, 4'h2);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0101, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h5555_5555, 4'h4);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0101, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h5555_5555, 4'h8);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0101, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'h3);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0101, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'h5);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0100, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h0000_0000, 4'h9);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0100, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h2222_2222, 4'h6);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0200, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h2222_2222, 4'ha);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0200, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h2222_2222, 4'hc);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0200, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h2222_2222, 4'h7);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0202, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h2222_2222, 4'hb);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0202, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0202, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCR, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_TCR, tb_rdata);
    test_bench.compare_data(ADDR_TCR, 32'h0000_0602, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. TDR0 Register ._._._.--");
   
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'hffff_ffff, 4'h1);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h0000_00ff, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'hffff_ffff, 4'h2);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h0000_ffff, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'hffff_ffff, 4'h4);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h00ff_ffff, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'hffff_ffff, 4'h8);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'hffff_ffff, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h1111_1111, 4'h3);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'hffff_1111, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h1111_1111, 4'h5);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'hff11_1111, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h1111_1111, 4'h9);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h1111_1111, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h2222_2222, 4'h6);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h1122_2211, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h2222_2222, 4'ha);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h2222_2211, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h2222_2222, 4'hc);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h2222_2211, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h2222_2222, 4'h7);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h2222_2222, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h6622_6666, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR0, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_TDR0, tb_rdata);
    test_bench.compare_data(ADDR_TDR0, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. TDR1 Register ._._._.--");
   
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'hffff_ffff, 4'h1);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h0000_00ff, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'hffff_ffff, 4'h2);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h0000_ffff, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'hffff_ffff, 4'h4);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h00ff_ffff, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'hffff_ffff, 4'h8);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'hffff_ffff, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h1111_1111, 4'h3);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'hffff_1111, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h1111_1111, 4'h5);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'hff11_1111, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h1111_1111, 4'h9);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h1111_1111, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h2222_2222, 4'h6);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h1122_2211, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h2222_2222, 4'ha);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h2222_2211, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h2222_2222, 4'hc);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h2222_2211, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h2222_2222, 4'h7);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h2222_2222, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h6622_6666, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TDR1, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_TDR1, tb_rdata);
    test_bench.compare_data(ADDR_TDR1, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. TCMP0 Register ._._._.--");
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h1111_1111, 4'h1);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'hffff_ff11, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h1111_1111, 4'h2);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'hffff_1111, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h1111_1111, 4'h4);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'hff11_1111, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h1111_1111, 4'h8);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h1111_1111, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h2222_2222, 4'h3);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h1111_2222, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h2222_2222, 4'h5);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h1122_2222, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h2222_2222, 4'h9);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h2222_2222, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h7777_7777, 4'h6);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h2277_7722, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h7777_7777, 4'ha);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h7777_7722, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h7777_7777, 4'hc);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h7777_7722, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h7777_7777, 4'h7);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h7777_7777, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h6677_6666, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP0, 32'h9999_9999, 4'he);
    test_bench.apb_read(ADDR_TCMP0, tb_rdata);
    test_bench.compare_data(ADDR_TCMP0, 32'h9999_9966, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. TCMP1 Register ._._._.--");
   
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h1111_1111, 4'h1);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'hffff_ff11, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h1111_1111, 4'h2);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'hffff_1111, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h1111_1111, 4'h4);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'hff11_1111, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h1111_1111, 4'h8);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h1111_1111, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h2222_2222, 4'h3);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h1111_2222, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h2222_2222, 4'h5);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h1122_2222, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h2222_2222, 4'h9);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h2222_2222, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h7777_7777, 4'h6);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h2277_7722, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h7777_7777, 4'ha);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h7777_7722, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h7777_7777, 4'hc);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h7777_7722, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h7777_7777, 4'h7);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h7777_7777, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h6677_6666, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TCMP1, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_TCMP1, tb_rdata);
    test_bench.compare_data(ADDR_TCMP1, 32'h6666_6666, tb_rdata, 32'hffff_ffff); 
    
    $display("--._._._. TIER Register ._._._.--");
    
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TIER, 32'hffff_ffff, 4'h1);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TIER, 32'hffff_ffff, 4'h2);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TIER, 32'hffff_ffff, 4'h4);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'hffff_ffff, 4'h8);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h1111_1111, 4'h3);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h1111_1111, 4'h5);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h1111_1111, 4'h9);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h2222_2222, 4'h6);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h2222_2222, 4'ha);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h2222_2222, 4'hc);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h000_0001, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h2222_2222, 4'h7);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TIER, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_TIER, tb_rdata);
    test_bench.compare_data(ADDR_TIER, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("--._._._. TISR Register ._._._.--");
    
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_TISR, 32'hffff_ffff, 4'h1);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_TISR, 32'hffff_ffff, 4'h2);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_TISR, 32'hffff_ffff, 4'h4);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'hffff_ffff, 4'h8);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h1111_1111, 4'h3);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h1111_1111, 4'h5);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h1111_1111, 4'h9);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h2222_2222, 4'h6);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h2222_2222, 4'ha);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h2222_2222, 4'hc);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h2222_2222, 4'h7);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_TISR, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_TISR, tb_rdata);
    test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    $display("--._._._. THCSR Register ._._._.--");
   
    $display("========== 1.[pstrb=1] Access Byte 0 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'hffff_ffff, 4'h1);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 2.[pstrb=2] Access Byte 1 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'hffff_ffff, 4'h2);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 

    $display("========== 3.[pstrb=4] Access Byte 2 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'hffff_ffff, 4'h4);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 

    $display("========== 4.[pstrb=8] Access Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'hffff_ffff, 4'h8);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 5.[pstrb=3] Access Byte 0 & Byte 1 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h1111_1111, 4'h3);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 6.[pstrb=5] Access Byte 0 & Byte 2 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h1111_1111, 4'h5);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 7.[pstrb=9] Access Byte 0 & Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h1111_1111, 4'h9);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff);

    $display("========== 8.[pstrb=6] Access Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h2222_2222, 4'h6);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 9.[pstrb=10] Access Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h2222_2222, 4'ha);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0001, tb_rdata, 32'hffff_ffff); 
  
    $display("========== 10.[pstrb=12] Access Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h2222_2222, 4'hc);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h000_0001, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 11.[pstrb=7] Access Byte 0 & Byte 1 & Byte 2 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h2222_2222, 4'h7);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
    $display("========== 12.[pstrb=11] Access Byte 0 & Byte 1 & Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h6666_6666, 4'hb);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
    $display("========== 13.[pstrb=13] Access Byte 0 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h6666_6666, 4'hd);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 

    $display("========== 14.[pstrb=14] Access Byte 1 & Byte 2 & Byte 3 ==========");
    test_bench.apb_write(ADDR_THCSR, 32'h6666_6666, 4'he);
    test_bench.apb_read(ADDR_THCSR, tb_rdata);
    test_bench.compare_data(ADDR_THCSR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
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
