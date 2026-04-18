const std = @import("std");
const io_util = @import("../io.zig");
const cli = @import("../cli.zig");

pub fn run(init: std.process.Init, opts: cli.GreetOptions) !void {
    var stdout = io_util.StdOut.init(init.io);

    if (opts.loud) {
        try stdout.colored(.green, "HELLO, ", .{});
        for (opts.name) |c| {
            const upper: u8 = if (c >= 'a' and c <= 'z') c - 32 else c;
            try stdout.print("{c}", .{upper});
        }
        try stdout.print("!\n", .{});
    } else {
        try stdout.colored(.green, "Hello, {s}!\n", .{opts.name});
    }

    try stdout.flush();
}
