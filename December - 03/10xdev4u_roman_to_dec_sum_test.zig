const std = @import("std");
const solution = @import("10xdev4u_roman_to_dec_sum.zig");

test "day 03 sample 1" {
    const got = try solution.solve(std.testing.allocator, "III\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 3\n", got);
}

test "day 03 sample 2" {
    const got = try solution.solve(std.testing.allocator, "LVIII\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("58 13\n", got);
}

test "day 03 sample 3" {
    const got = try solution.solve(std.testing.allocator, "MCMXCIV\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1994 23\n", got);
}
