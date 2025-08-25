const std = @import("std");

const GameBoy = @import("gameboy.zig").GameBoy;
const Registers = @import("cpu.zig").Registers;

pub const StatePtrs = extern struct {
    registers: *Registers,
};

pub const Debugger = struct {
    gameboy: *GameBoy,

    pub fn init(gameboy: *GameBoy) Debugger {
        return .{
            .gameboy = gameboy,
        };
    }

    pub fn get_state_ptrs(self: *Debugger) StatePtrs {
        return .{
            .registers = &self.gameboy.cpu.regs,
        };
    }
};
