const std = @import("std");
const solution = @import("10xdev4u_maintenance_windows.zig");

test "day 20 sample 1" {
    const got = try solution.solve(std.testing.allocator, "4\n1 3\n2 6\n8 10\n15 18\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 13\n", got);
}

test "day 20 sample 2" {
    const got = try solution.solve(std.testing.allocator, "2\n1 4\n4 5\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1 5\n", got);
}

test "day 20 sample 3" {
    const got = try solution.solve(std.testing.allocator, "2\n1 2\n3 4\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 4\n", got);
}
