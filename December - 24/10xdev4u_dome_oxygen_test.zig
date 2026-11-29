const std = @import("std");
const solution = @import("10xdev4u_dome_oxygen.zig");

test "day 24 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 6\n1 4 3 1 3 2\n3 2 1 3 2 4\n2 3 3 2 3 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("4\n", got);
}

test "day 24 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5 5\n3 3 3 3 3\n3 2 2 2 3\n3 2 1 2 3\n3 2 2 2 3\n3 3 3 3 3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("10\n", got);
}
