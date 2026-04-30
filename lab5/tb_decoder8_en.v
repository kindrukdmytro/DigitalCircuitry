`timescale 1ns/1ps

module tb_decoder8_en;

reg  [7:0] A;
reg        EN;
wire [255:0] Y;

decoder8_en uut (
    .A(A),
    .EN(EN),
    .Y(Y)
);

initial begin
    EN = 0;

    A = 8'd0;   #10;
    A = 8'd1;   #10;
    A = 8'd2;   #10;
    A = 8'd5;   #10;
    A = 8'd10;  #10;
    A = 8'd15;  #10;
    A = 8'd100; #10;
    A = 8'd255; #10;

    EN = 1;
    A = 8'd0;   #10;
    A = 8'd15;  #10;
    A = 8'd255; #10;

    EN = 0;
    A = 8'd3;   #10;

    $stop;
end

endmodule
