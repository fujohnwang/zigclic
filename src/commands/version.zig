const std = @import("std");
const io_util = @import("../io.zig");

const version = "0.1.0";
const build_info = "zig 0.16.0";

pub fn run(init: std.process.Init) !void {
    var stdout = io_util.StdOut.init(init.io);
    try stdout.colored(.bold, "zigcli", .{});
    try stdout.print(" v{s} ({s})\n", .{ version, build_info });
    try stdout.flush();
}
