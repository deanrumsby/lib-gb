const KiB: usize = 1024;

pub const Bus = struct {
    rom: [16 * KiB]u8,

    pub fn init() Bus {
        return .{
            .rom = [_]u8{0} ** (16 * KiB),
        };
    }

    pub fn get_rom(self: *Bus) []u8 {
        const length = self.rom.len;
        return self.rom[0..length];
    }

    pub fn set_rom(self: *Bus, rom: []u8) void {
        @memcpy(self.rom, rom);
    }

    pub fn read(self: *Bus, addr: u16) u8 {
        return switch (addr) {
            0x0000...0x3fff => self.rom[@intCast(addr)],
            else => 0x00,
        };
    }
};
