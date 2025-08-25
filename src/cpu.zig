const Bus = @import("bus.zig").Bus;

pub const Registers = extern struct {
    pc: u16,
    sp: u16,
    a: u8,
    f: u8,
    b: u8,
    c: u8,
};

pub const SM83 = struct {
    bus: *const Bus,
    regs: Registers,

    pub fn init(bus: *const Bus) SM83 {
        return .{ .bus = bus, .regs = .{
            .pc = 0x0000,
            .sp = 0x0000,
            .a = 0x00,
            .f = 0x00,
            .b = 0x00,
            .c = 0x00,
        } };
    }

    pub fn step(self: *SM83) void {
        const opcode = self.fetch();
        self.execute(opcode);
    }

    fn fetch(self: *SM83) u8 {
        const opcode = self.bus.read(self.pc);
        self.regs.pc += 1;
        return opcode;
    }

    fn execute(self: *SM83, opcode: u8) void {
        switch (opcode) {
            // LD B, B
            0x40 => {
                self.regs.b = self.regs.b;
            },
            // LD B, C
            0x41 => {
                self.regs.b = self.regs.c;
            },
        }
    }
};
