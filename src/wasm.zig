const std = @import("std");
const GameBoy = @import("gameboy.zig").GameBoy;
const Debugger = @import("debugger.zig").Debugger;

const allocator = std.heap.wasm_allocator;

var gb = GameBoy.init();
var debugger = Debugger.init(&gb);

pub export fn get_registers_ptr() usize {
    return @intFromPtr(&debugger.gameboy.cpu.regs);
}
