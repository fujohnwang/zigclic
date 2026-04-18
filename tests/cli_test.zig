const std = @import("std");
const testing = std.testing;

test "color codes are valid ANSI sequences" {
    const io_util = @import("../src/io.zig");
    const red = io_util.Color.red.code();
    try testing.expect(red.len > 0);
    try testing.expectEqualStrings("\x1b[31m", red);

    const reset = io_util.Color.reset.code();
    try testing.expectEqualStrings("\x1b[0m", reset);
}

test "config defaults are sane" {
    const config = @import("../src/config.zig");
    const cfg = config.Config{};
    try testing.expectEqualStrings("zigcli", cfg.app_name);
    try testing.expect(!cfg.verbose);
}
