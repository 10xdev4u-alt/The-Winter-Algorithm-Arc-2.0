const std = @import("std");
const solution = @import("10xdev4u_kth_element_of_2_srtd_arr.zig");

test "day 02 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5 4 5\n2 3 6 7 9\n1 4 8 10\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("6\n", got);
}

test "day 02 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5 5 6\n1 4 8 10 12\n5 7 11 15 17\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("10\n", got);
}
