const std = @import("std");
const clap = @import("clap");
const io_util = @import("io.zig");

pub const GreetOptions = struct {
    name: []const u8,
    loud: bool,
};

pub const Command = union(enum) {
    greet: GreetOptions,
    version: void,
    help: void,
};

const app_name = "zigcli";
const app_version = "0.1.0";
const app_description = "A Zig CLI application template";

pub fn parse(init: std.process.Init) !Command {
    const params = comptime clap.parseParamsComptime(
        \\-h, --help             Display this help and exit.
        \\-V, --version          Print version and exit.
        \\-n, --name <str>       Name to greet.
        \\-l, --loud             Use loud greeting (uppercase).
        \\<str>...
        \\
    );

    var diag = clap.Diagnostic{};
    var res = clap.parse(clap.Help, &params, clap.parsers.default, init.minimal.args, .{
        .diagnostic = &diag,
        .allocator = init.gpa,
    }) catch |err| {
        diag.reportToFile(init.io, .stderr(), err) catch {};
        return err;
    };
    defer res.deinit();

    if (res.args.help != 0) return .help;
    if (res.args.version != 0) return .version;

    const name = res.args.name orelse "World";
    return .{ .greet = .{
        .name = name,
        .loud = res.args.loud != 0,
    } };
}

pub fn printHelp(init: std.process.Init) void {
    var stdout = io_util.StdOut.init(init.io);
    stdout.colored(.bold, "{s}", .{app_name}) catch {};
    stdout.print(" v{s}\n", .{app_version}) catch {};
    stdout.print("{s}\n\n", .{app_description}) catch {};
    stdout.colored(.cyan, "USAGE:\n", .{}) catch {};
    stdout.print("    {s} [OPTIONS]\n\n", .{app_name}) catch {};
    stdout.colored(.cyan, "OPTIONS:\n", .{}) catch {};
    stdout.print("    -n, --name <str>   Name to greet (default: World)\n", .{}) catch {};
    stdout.print("    -l, --loud         Use loud greeting (uppercase)\n", .{}) catch {};
    stdout.print("    -V, --version      Print version and exit\n", .{}) catch {};
    stdout.print("    -h, --help         Display this help and exit\n", .{}) catch {};
    stdout.flush() catch {};
}
