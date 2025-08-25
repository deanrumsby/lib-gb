const Bus = @import("bus.zig").Bus;
const SM83 = @import("cpu.zig").SM83;

pub const GameBoy = struct {
    bus: Bus,
    cpu: SM83,

    pub fn init() GameBoy {
        const bus = Bus.init();
        return .{
            .bus = bus,
            .cpu = SM83.init(&bus),
        };
    }

    pub fn load(self: *GameBoy, rom: []u8) void {
        self.bus.set_rom(rom);
    }

    pub fn step(self: *GameBoy) void {
        self.cpu.step();
    }
};
