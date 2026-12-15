import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


@cocotb.test()
async def test_week1_counter(dut):
    dut._log.info("Start Week 1 Counter Sanity Test")

    clock = Clock(dut.clk, 20, units="ns")  # 50 MHz
    cocotb.start_soon(clock.start())

    # Reset
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1

    # Verify counting
    await ClockCycles(dut.clk, 10)
    assert int(dut.uo_out.value) == 10, f"Expected 10, got {int(dut.uo_out.value)}"

    # Verify hold when ui_in[0] == 1
    dut.ui_in.value = 1
    await ClockCycles(dut.clk, 5)
    assert int(dut.uo_out.value) == 10, f"Expected hold at 10, got {int(dut.uo_out.value)}"

    dut._log.info("Week 1 Counter Sanity Test PASSED")
