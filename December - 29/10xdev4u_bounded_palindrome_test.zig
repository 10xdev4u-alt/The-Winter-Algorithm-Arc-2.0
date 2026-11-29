const std = @import("std");
const solution = @import("10xdev4u_bounded_palindrome.zig");

test "day 29 sample 1" {
    const got = try solution.solve(std.testing.allocator, "aab\n2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 1\n", got);
}

test "day 29 sample 2" {
    const got = try solution.solve(std.testing.allocator, "abab\n3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 2\n", got);
}

test "day 29 sample 3" {
    const got = try solution.solve(std.testing.allocator, "aba\n2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 1\n", got);
}
