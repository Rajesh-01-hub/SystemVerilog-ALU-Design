module alu_4 (
    input  logic [3:0] a, b,
    input  logic [2:0] sel,
    output logic [3:0] y,
    output logic zero,
    output logic overflow
);

logic [4:0] y_0;

always_comb begin

    y_0 = 5'd0;
    overflow = 1'b0;

    case (sel)

        3'd0: begin
            y_0 = a + b;
            overflow = y_0[4];
        end

        3'd1: begin
            y_0 = a - b;
            overflow = y_0[4];
        end

        3'd2:
            y_0 = a & b;

        3'd3:
            y_0 = a | b;

        3'd4:
            y_0 = a ^ b;

        3'd5:
            y_0 = ~(a ^ b);

        3'd6:
            y_0 = (b != 0) ? a / b : 5'd0;

        3'd7:
            y_0 = ((^a) == (^b)) ? 5'd1 : 5'd0;

        default:
            y_0 = 5'd0;

    endcase
end

assign y = y_0[3:0];

assign zero = (y == 4'b0000);

endmodule
