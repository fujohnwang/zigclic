const std = @import("std");

/// ANSI color codes for terminal output
pub const Color = enum {
    reset,
    red,
    green,
    yellow,
    blue,
    magenta,
    cyan,
    bold,

    pub fn code(self: Color) []const u8 {
        return switch (self) {
            .reset => "\x1b[0m",
            .red => "\x1b[31m",
            .green => "\x1b[32m",
            .yellow => "\x1b[33m",
            .blue => "\x1b[34m",
            .magenta => "\x1b[35m",
            .cyan => "\x1b[36m",
            .bold => "\x1b[1m",
        };
    }
};

/// Buffered stdout writer wrapper
pub const StdOut = struct {
    buffer: [4096]u8 = undefined,
    writer: std.Io.File.Writer = undefined,

    pub fn init(io: std.Io) StdOut {
        var self = StdOut{};
        self.writer = .init(.stdout(), io, &self.buffer);
        return self;
    }

    pub fn print(self: *StdOut, comptime fmt: []const u8, args: anytype) !void {
        try self.writer.interface.print(fmt, args);
    }

    pub fn colored(self: *StdOut, color: Color, comptime fmt: []const u8, args: anytype) !void {
        try self.print("{s}", .{color.code()});
        try self.print(fmt, args);
        try self.print("{s}", .{Color.reset.code()});
    }

    pub fn flush(self: *StdOut) !void {
        try self.writer.interface.flush();
    }
};

/// Buffered stderr writer wrapper
pub const StdErr = struct {
    buffer: [4096]u8 = undefined,
    writer: std.Io.File.Writer = undefined,

    pub fn init(io: std.Io) StdErr {
        var self = StdErr{};
        self.writer = .init(.stderr(), io, &self.buffer);
        return self;
    }

    pub fn printErr(self: *StdErr, comptime fmt: []const u8, args: anytype) !void {
        try self.writer.interface.print(fmt, args);
    }

    pub fn flush(self: *StdErr) !void {
        try self.writer.interface.flush();
    }
};
