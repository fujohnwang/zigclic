const std = @import("std");
const cli = @import("cli.zig");
const io_util = @import("io.zig");

pub fn main(init: std.process.Init) !void {
    const result = cli.parse(init) catch |err| {
        var stderr = io_util.StdErr.init(init.io);
        stderr.printErr("Error parsing arguments: {}\n", .{err}) catch {};
        stderr.flush() catch {};
        return err;
    };

    switch (result) {
        .greet => |opts| {
            const commands = @import("commands/root.zig");
            try commands.greet.run(init, opts);
        },
        .version => {
            const commands = @import("commands/root.zig");
            try commands.version.run(init);
        },
        .help => {
            cli.printHelp(init);
        },
    }
}
