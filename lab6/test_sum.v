
module test_sum;

    wire Ci, cm, cr;
    wire [5:0] Ain, Bin;
    wire [5:0] res_my, res_ref;

    reg [5:0] Ain_r, Bin_r;
    reg Ci_r;

    my_sum  my_block  (Ain, Bin, Ci, res_my, cm);
    ref_sum ref_block (Ain, Bin, Ci, res_ref, cr);

    initial
    begin
        $display("Time\tAin\tBin\tCi\tres_my\tcm\tres_ref\tcr");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b\t%b",
                 $time, Ain, Bin, Ci, res_my, cm, res_ref, cr);

        #500 $finish;
    end

    initial
    begin
        Ain_r = 6'd1;
        #50 Ain_r = 6'd15;
        #50 Ain_r = 6'd32;
        #50 Ain_r = 6'd63;
        #50 Ain_r = 6'd7;
        #50 Ain_r = 6'd21;
        #50 Ain_r = 6'd45;
        #50 Ain_r = 6'd10;
        #50 Ain_r = 6'd55;
        #50 Ain_r = 6'd0;
    end

    initial
    begin
        Bin_r = 6'd2;
        #100 Bin_r = 6'd10;
        #100 Bin_r = 6'd31;
        #100 Bin_r = 6'd63;
        #100 Bin_r = 6'd5;
    end

    initial
    begin
        Ci_r = 1'b0;
        #250 Ci_r = 1'b1;
    end

    assign Ain = Ain_r;
    assign Bin = Bin_r;
    assign Ci = Ci_r;

endmodule