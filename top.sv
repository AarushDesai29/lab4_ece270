`default_nettype none
// Empty top module

module top (
  // I/O ports
  input  logic hz100, reset,
  input  logic [20:0] pb,
  output logic [7:0] left, right,
         ss7, ss6, ss5, ss4, ss3, ss2, ss1, ss0,
  output logic red, green, blue,

  // UART ports
  output logic [7:0] txdata,
  input  logic [7:0] rxdata,
  output logic txclk, rxclk,
  input  logic txready, rxready
);
  assign ss0[6:0] = pb[6:0];
  bargraph bar1 (.out({left[7:0], right[7:0]}), .in(pb[15:0]));
  decode3to8 dec1 (.out_8({ss7[7], ss6[7], ss5[7], ss4[7], ss3[7], ss2[7], ss1[7], ss0[7]}),
  .in_3(pb[2:0]));
  // Your code goes here...

endmodule

// Add more modules down here...
module bargraph (
  input logic [15:0] in, 
  output logic [15:0] out
);
  assign out[0] = |in[15:0];
  assign out[1] = |in[15:1];
  assign out[2] = |in[15:2];
  assign out[3] = |in[15:3];
  assign out[4] = |in[15:4];
  assign out[5] = |in[15:5];
  assign out[6] = |in[15:6];
  assign out[7] = |in[15:7];
  assign out[8] = |in[15:8];
  assign out[9] = |in[15:9];
  assign out[10] = |in[15:10];
  assign out[11] = |in[15:11];
  assign out[12] = |in[15:12];
  assign out[13] = |in[15:13];
  assign out[14] = |in[15:14];
  assign out[15] = |in[15];

endmodule

module decode3to8 (
  input logic [2:0] in_3,
  output logic [7:0] out_8
);
  assign out_8[0] = ~(in_3[2] | in_3[1] | in_3[0]);
  assign out_8[1] = ~(in_3[2] | in_3[1] | ~in_3[0]);
  assign out_8[2] = ~(in_3[2] | ~in_3[1] | in_3[0]);
  assign out_8[3] = ~(in_3[2] | ~in_3[1] | ~in_3[0]);
  assign out_8[4] = ~(~in_3[2] | in_3[1] | in_3[0]);
  assign out_8[5] = ~(~in_3[2] | in_3[1] | ~in_3[0]);
  assign out_8[6] = ~(~in_3[2] | ~in_3[1] | in_3[0]);
  assign out_8[7] = ~(~in_3[2] | ~in_3[1] | ~in_3[0]);

endmodule 
  