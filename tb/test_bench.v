
`timescale 1ns/1ns

module test_bench;
    //Addr Parameter
    parameter ADDR_TCR = 12'h0; 
    parameter ADDR_TDR0 = 12'h4;
    parameter ADDR_TDR1 = 12'h8;
    parameter ADDR_TCMP0 = 12'h0C; 
    parameter ADDR_TCMP1 = 12'h10;
    parameter ADDR_TIER = 12'h14;
    parameter ADDR_TISR = 12'h18;
    parameter ADDR_THCSR = 12'h1C; 

    //Port Declaration
  	reg clk,  rst_n;
    reg psel, pwrite, penable;
    reg [3:0] pstrb; 
    reg [11:0] paddr; 
    reg [31:0] pwdata;
    reg dbg_mode; 
    wire pready;
    wire pslverr;
    wire tim_int;
    wire [31:0] prdata;
    integer  err_num;
    //DUT testbench instance
    timer_top timer_top_dut
    (
       .sys_clk(clk),
       .sys_rst_n(rst_n),
       .tim_psel(psel),
       .tim_pwrite(pwrite), 
       .tim_penable(penable),
       .tim_pstrb(pstrb), 
       .tim_paddr(paddr), 
       .tim_pwdata(pwdata), 
       .dbg_mode(dbg_mode),
       .tim_pready(pready),
       .tim_pslverr(pslverr),
       .tim_int(tim_int), 
       .tim_prdata(prdata)
    );

    `include "run_test.v"
			
  	initial begin 
  	  clk = 0;
  	  forever #10 clk = ~clk;
  	end

  	initial begin
  	  rst_n = 1'b0;
  	  #10 rst_n = 1'b1;
  	end
    initial begin
    //Init value
    psel = 1'b0;
    pwrite = 1'b0;
    penable = 1'b0;
    pstrb = 4'h0;
    dbg_mode = 1'b0;
    paddr = 12'h0;
    pwdata = 32'h0;
    err_num = 0;
    
    #100 
    run_test();
    #100
    $finish;
    end

    //APB Write Data
    task apb_write(
                    input [11:0] in_addr, 
                    input [31:0] in_data, 
                    input [3:0] strb
                );
        begin
        $display("%10t [TB_WRITE] addr=12'h%h data=32'h%h", $time, in_addr, in_data);
        //Set Up Phrase 
        @(posedge clk);
        #1 
        psel = 1'b1;
        pwrite = 1'b1;
        penable = 1'b0;
        paddr = in_addr; 
        pwdata = in_data;
        pstrb = strb;
       
        //Access Phrase
        @(posedge clk);
        #1
        penable = 1'b1;
        wait(pready == 1);
        if(pslverr && (paddr == 12'h0)) 
            $display("===== PSLVERR ON =====");  
        else if(!pslverr &&(paddr == 12'h0)) 
            $display("===== PSLVERR OFF =====");  
            
        //IDEL STATE
        @(posedge clk); 
        #1 
        psel = 1'b0;
        pwrite = 1'b0;
        penable = 1'b0;
        paddr = 12'h0;
        pwdata = 32'h0; 
        pstrb = 4'h0;
        end
    endtask

    //APB Multiple Acess Write 
    task apb_mul_access(
                    input wr, 
                    input [11:0] in_addr, 
                    input [31:0] in_data,
                    output [31:0] out_data,
                    input [3:0] strb
                );
        begin
        if(wr)    
            $display("%10t [TB_WRITE] addr=12'h%h data=32'h%h", $time, in_addr, in_data);
        //Set Up Phrase 
        @(posedge clk);
        #1 
        psel = 1'b1;
        pwrite = wr;
        penable = 1'b0;
        paddr = in_addr; 
        pwdata = in_data;
        pstrb = strb;
       
        //Access Phrase
        @(posedge clk);
        #1
        penable = 1'b1;
        wait(pready == 1);
        #1
        if(wr) begin
            if(pslverr && (paddr == 12'h0)) 
                $display("===== PSLVERR ON =====");  
            else if(!pslverr &&(paddr == 12'h0)) 
                $display("===== PSLVERR OFF =====");  
        end else  
            out_data = prdata;    
        //IDEL STATE
        @(posedge clk); 
        #1 
        penable = 1'b0;
        if(!wr)
            $display("%10t [TB_READ] addr=12'h%h rdata=32'h%h", $time, in_addr, out_data);
        end
    endtask
    //APB Read Data
    task apb_read(input [11:0] in_addr, output [31:0] out_data);
        begin
        //Set Up Phrase 
        @(posedge clk);
        #1 
        psel = 1'b1;
        pwrite = 1'b0;
        penable = 1'b0;
        paddr = in_addr; 
       
        //Access Phrase
        @(posedge clk);
        #1
        penable = 1'b1;
       
        wait(pready == 1);
        //Get Read Data
        #1 
        out_data = prdata;    

        //IDEL STATE
        @(posedge clk); 
        #1 
        psel = 1'b0;
        pwrite = 1'b0;
        penable = 1'b0;
        paddr = 12'h0;
        $display("%10t [TB_READ] addr=12'h%h rdata=32'h%h", $time, in_addr, out_data);
        end
    endtask

    //Compare Read Data 
    task compare_data
        (
            input [11:0] in_addr, 
            input [31:0] exp_data, actual, mask
        ); 
        begin
            if( (exp_data & mask) == (actual & mask) ) begin
                $display("-----------------------------------------------------------");
                $display("%10t [PASS] rdata=32'h%h at addr=12'h%h is correct",$time, actual, in_addr); 
                $display("-----------------------------------------------------------");
            end 
            else begin
                $display("-----------------------------------------------------------");
                $display("%10t [FAIL] rdata at addr=12'h%h is incorrect\n%10s Exp: 32'h%h Actual: 32'h%h",$time, in_addr," ", exp_data, actual ); 
                $display("-----------------------------------------------------------");
                //Adding err number
                err_num = err_num + 1;
            end

        end
    endtask
   
    task reg_reset_value(input [31:0] tb_rdata);
        begin
            $display("--._._._. TCR Register ._._._.--"); 
            test_bench.apb_read(ADDR_TCR, tb_rdata);
            test_bench.compare_data(ADDR_TCR, 32'h0000_0100, tb_rdata, 32'hffff_ffff); 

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
  
            $display("--._._._. TIER Register ._._._.--"); 
            test_bench.apb_read(ADDR_TIER, tb_rdata);
            test_bench.compare_data(ADDR_TIER, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
   
            $display("--._._._. TISR Register ._._._.--"); 
            test_bench.apb_read(ADDR_TISR, tb_rdata);
            test_bench.compare_data(ADDR_TISR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
    
            $display("--._._._. THCSR Register ._._._.--"); 
            test_bench.apb_read(ADDR_THCSR, tb_rdata);
            test_bench.compare_data(ADDR_THCSR, 32'h0000_0000, tb_rdata, 32'hffff_ffff); 
        end

    endtask

    //Check Generate cnt_en
    task check_cnt_en(input exp_cnt_en, actual_cnt_en); 
            
            if( exp_cnt_en == actual_cnt_en) begin
                $display("-----------------------------------------------------------");
                $display("%10t [PASS] Counter enable value is asserted: 1'b%b",$time, actual_cnt_en); 
                $display("-----------------------------------------------------------");
            end 
            else begin
                $display("-----------------------------------------------------------");
                $display("%10t [FAIL] Counter enable value is wrong, Expect: 1'b%b - Actual: 1'b%b",$time, exp_cnt_en, actual_cnt_en); 
                $display("-----------------------------------------------------------");
                //Adding err number
                err_num = err_num + 1;
            end
    endtask
    
    //Check APB protocol 
    task apb_wr_check
        (
        input in_psel, 
        input in_penable,
        input [11:0] in_addr, 
        input [31:0] in_data,
        output [31:0] out_data
        );
        begin
        $display("====== [Setup Phrase] psel=1'b%b [Access Phrase] penable = 1'b%b  ========",in_psel,in_penable); 
        $display("%10t [TB_WRITE] addr=12'h%h data=32'h%h", $time, in_addr, in_data);
        //Write Set Up Phrase 
        @(posedge clk);
        #1 
        psel = psel;
        pwrite = 1'b1;
        penable = 1'b0;
        paddr = in_addr; 
        pwdata = in_data;
        pstrb = 4'hf;
       
        //Write Access Phrase
        @(posedge clk);
        #1
        penable = in_penable;
        @(posedge clk); 
        #1 
        $display("===== [Write Access] Check Pready Response ====="); 
        if(pready == 0) begin
            $display("-----------------------------------------------------------");
            $display("%10t [PASS] Pready is not asserted: 1'b%b",$time, pready); 
            $display("-----------------------------------------------------------");
        end else begin
            err_num =err_num +1;
            $display("-----------------------------------------------------------");
            $display("%10t [FAIL] Pready is asserted: 1'b%b",$time, pready); 
            $display("-----------------------------------------------------------");
        end


        //Write IDEL STATE
        @(posedge clk); 
        #1 
        psel = 1'b0;
        pwrite = 1'b0;
        penable = 1'b0;
        paddr = 12'h0;
        pwdata = 32'h0; 
        pstrb = 4'h0;
        //Read Set Up Phrase 
        @(posedge clk);
        #1 
        psel = in_psel;
        pwrite = 1'b0;
        penable = 1'b0;
        paddr = in_addr; 
       
        //Read Access Phrase
        @(posedge clk);
        #1
        penable = in_penable;
       
        @(posedge clk);
        #1
        $display("===== [Read Access] Check Pready Response ====="); 
        if(pready == 0) begin
            $display("-----------------------------------------------------------");
            $display("%10t [PASS] Pready is not asserted: 1'b%b",$time, pready); 
            $display("-----------------------------------------------------------");
        end else begin
            err_num = err_num +1;
            $display("-----------------------------------------------------------");
            $display("%10t [FAIL] Pready is asserted: 1'b%b",$time, pready); 
            $display("-----------------------------------------------------------");
        end
        //Get Read Data
        out_data = prdata;    

        //IDEL STATE
        @(posedge clk); 
        #1 
        psel = 1'b0;
        pwrite = 1'b0;
        penable = 1'b0;
        paddr = 12'h0;
        pstrb = 0;
        $display("%10t [TB_READ] addr=12'h%h rdata=32'h%h", $time, in_addr, out_data);
        end
    endtask
   
    task apb_protocol
        (
           input psel, 
           input penable,
           input [11:0] in_addr, 
           input [31:0] in_data,
           output [31:0] out_data
        );
        begin
            apb_wr_check(psel, penable, in_addr, in_data, out_data); 
        end                    
    endtask

endmodule
