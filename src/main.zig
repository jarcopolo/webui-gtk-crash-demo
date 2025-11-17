const std = @import("std");
const osdialog = @import("osdialog");


pub fn main() !void {
    var gpa_instance = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa_instance.allocator();
    defer if (gpa_instance.deinit() != .ok) @panic("Memory leak on exit!");

    if (osdialog.path(allocator, .open, .{})) |path|
    {
        std.debug.print("Selected file path: {s}\n", .{path});
        allocator.free(path);
    }
    else
    {
        std.debug.print("No file selected\n", .{});
    }

}
