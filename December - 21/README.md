# Day 21 — Fuel Flow Intervals

## Problem

A sensor logs the net fuel change for each of `N` minutes. I need the number of contiguous intervals whose total change is exactly `K`. Intervals are distinguished by their start and end positions, so equal-value intervals at different places count separately.

## Input

```
N K
x[0] x[1] ... x[N-1]
```

## Output

The number of intervals whose sum equals `K`.

## Samples

Input:
```
3 2
1 1 1
```
Output:
```
2
```

Input:
```
3 3
1 2 3
```
Output:
```
2
```

Input:
```
3 0
1 -1 0
```
Output:
```
3
```

## Constraints

- `1 <= N <= 200000`
- `-1000 <= x[i] <= 1000`, `-10^9 <= K <= 10^9`
- the answer fits in a signed 64-bit integer

## Approach

I used prefix sums with a frequency map. If the prefix sum up to position `i` is `S`, then an interval ending at `i` has sum `K` exactly when an earlier prefix equalled `S - K`. So before inserting the current prefix, I add how many times `S - K` has been seen; that is the number of valid intervals ending here.

I seed the map with prefix zero and count one, which accounts for intervals starting at index zero. Prefix sums and the answer are 64-bit because values can be negative and the count can be large.

This is a single pass with constant-time map operations, which matches the required linear time.

## Complexity

Time: `O(N)` expected — one map lookup and one insert per reading.

Space: `O(N)` for the distinct prefix sums.

## Reference

- [LeetCode — Subarray Sum Equals K](https://leetcode.com/problems/subarray-sum-equals-k/)
