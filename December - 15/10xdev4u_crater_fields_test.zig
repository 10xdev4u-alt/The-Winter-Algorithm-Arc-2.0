const std = @import("std");
const solution = @import("10xdev4u_crater_fields.zig");

test "day 15 sample 1" {
    const got = try solution.solve(std.testing.allocator, "4 5\n1 1 0 0 0\n1 1 0 0 0\n0 0 1 0 0\n0 0 0 1 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 4\n", got);
}

test "day 15 sample 2" {
    const got = try solution.solve(std.testing.allocator, "2 2\n1 0\n0 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 1\n", got);
}

test "day 15 sample 3" {
    const got = try solution.solve(std.testing.allocator, "1 3\n0 0 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0 0\n", got);
}
