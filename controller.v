// The state register drives the lamp pins directly.
// lamps[5:3] = left bank, lamps[2:0] = right bank.
module controller(input wire clk, reset_n, left, right, output reg [5:0] lamps);
  localparam IDLE=6'b000000, L1=6'b100000, L2=6'b110000, L3=6'b111000,
             R1=6'b000100, R2=6'b000110, R3=6'b000111;
  always @(posedge clk or negedge reset_n) begin
    if (!reset_n) lamps <= IDLE;
    else case (lamps)
      IDLE: lamps <= left ? L1 : (right ? R1 : IDLE);
      L1: lamps <= L2;
      L2: lamps <= L3;
      R1: lamps <= R2;
      R2: lamps <= R3;
      L3, R3: lamps <= IDLE;
      default: lamps <= IDLE;
    endcase
  end
endmodule
