const std = @import("std");
const solution = @import("10xdev4u_running_sum.zig");

test "day 08 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5\n10 20 15 25 30\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("10 30 45 70 100\n", got);
}

test "day 08 sample 2" {
    const got = try solution.solve(std.testing.allocator, "4\n5 8 12 10\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("5 13 25 35\n", got);
}
