module decoder8_en (
    input  [7:0] A,
    input        EN,
    output [255:0] Y
);

assign Y = (EN == 1'b0) ? (256'b1 << A) : 256'bz;

endmodule
