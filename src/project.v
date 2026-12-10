`default_nettype none

module tt_um_example (
    input  wire [7:0] ui_in,    // ui_in[3:0]=D3..D0, ui_in[5:4]=sel_in, ui_in[7:6]=sel_out
    output wire [7:0] uo_out,   // uo_out[3:0]=LED3..LED0, uo_out[4]=LED4
    input  wire [7:0] uio_in,   // uio_in[0]=BTN0
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    wire [3:0] d_in    = ui_in[3:0];
    wire [1:0] sel_in  = ui_in[5:4];
    wire [1:0] sel_out = ui_in[7:6];
    wire       btn0    = uio_in[0];

    reg dato_seleccionado;
    reg [3:0] salidas_demux;

    always @(*) begin
        case (sel_in)
            2'd0:    dato_seleccionado = d_in[0];
            2'd1:    dato_seleccionado = d_in[1];
            2'd2:    dato_seleccionado = d_in[2];
            2'd3:    dato_seleccionado = d_in[3];
            default: dato_seleccionado = 1'b0;
        endcase
    end

    always @(*) begin
        salidas_demux = 4'b0000;
        if (btn0) begin
            case (sel_out)
                2'd0:    salidas_demux[0] = dato_seleccionado;
                2'd1:    salidas_demux[1] = dato_seleccionado;
                2'd2:    salidas_demux[2] = dato_seleccionado;
                2'd3:    salidas_demux[3] = dato_seleccionado;
                default: salidas_demux      = 4'b0000;
            endcase
        end
    end

    assign uo_out[3:0] = salidas_demux;
    assign uo_out[4]   = dato_seleccionado;
    assign uo_out[7:5] = 3'b000;

    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

    wire _unused = &{ena, clk, rst_n, uio_in[7:1], 1'b0};

endmodule
