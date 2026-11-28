const std = @import("std");
const solution = @import("10xdev4u_snack_pair_counter.zig");

test "day 01 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5\n1 2 4 5 3\n6");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1\n", got);
}

test "day 01 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5\n3 1 2 4 2\n5");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3\n", got);
}

test "day 01 sample 3" {
    const got = try solution.solve(std.testing.allocator, "4\n1 2 3 4\n10");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
