import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_mux_demux(dut):
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 1
    await Timer(10, units="ns")

    for d in range(16):
        for sel_in in range(4):
            for sel_out in range(4):
                for btn0 in (0, 1):
                    ui_val = (sel_out << 6) | (sel_in << 4) | d
                    dut.ui_in.value = ui_val
                    dut.uio_in.value = btn0
                    await Timer(10, units="ns")

                    esperado_d = (d >> sel_in) & 0x01
                    esperado_leds = (esperado_d << sel_out) if btn0 == 1 else 0
                    esperado_uo = (esperado_d << 4) | esperado_leds

                    salida = int(dut.uo_out.value) & 0x1F
                    assert salida == esperado_uo, (
                        f"Fallo d={d:04b} sel_in={sel_in} sel_out={sel_out} btn0={btn0}: "
                        f"esperado {esperado_uo:05b}, obtenido {salida:05b}"
                    )
g
