const std = @import("std");
const nfd = @import("nfd");


pub fn main() !void {
    if (nfd.openFileDialog(null, null)) |path_opt|
    {
        if (path_opt) |path|
        {
            std.debug.print("Selected file path: {s}\n", .{path});
        }
        else
        {
            std.debug.print("No file selected\n", .{});
        }
    } else |_| {std.debug.print("Error when selecting file\n", .{});}

}
