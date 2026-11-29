const std = @import("std");
const solution = @import("10xdev4u_cipher_crate_sorting.zig");

test "day 14 sample 1" {
    const got = try solution.solve(std.testing.allocator, "6\neat tea tan ate nat bat\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 3\n", got);
}

test "day 14 sample 2" {
    const got = try solution.solve(std.testing.allocator, "1\na\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1 1\n", got);
}

test "day 14 sample 3" {
    const got = try solution.solve(std.testing.allocator, "5\nab ba abc cab bca\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 3\n", got);
}
