const std = @import("std");

/// Application configuration loaded from a ZON config file.
pub const Config = struct {
    app_name: []const u8 = "zigcli",
    verbose: bool = false,
    log_level: LogLevel = .info,

    pub const LogLevel = enum {
        debug,
        info,
        warn,
        err,
    };
};

/// Load config from a ZON file in the user's config directory.
/// Falls back to defaults if file doesn't exist.
pub fn load(allocator: std.mem.Allocator) Config {
    _ = allocator;
    // TODO: implement ZON config file parsing from ~/.config/zigcli/config.zon
    return .{};
}
