const std = @import("std");
const solution = @import("10xdev4u_valid_palindrome.zig");

test "day 11 sample 1" {
    const got = try solution.solve(std.testing.allocator, "Madam\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("true\n", got);
}

test "day 11 sample 2" {
    const got = try solution.solve(std.testing.allocator, "Hello World\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("false\n", got);
}
