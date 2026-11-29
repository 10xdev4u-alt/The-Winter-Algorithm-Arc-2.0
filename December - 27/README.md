# Day 27 — Checkpoint-Safe Storage Rectangle

## Problem

A warehouse skyline has `N` bars, each with height `h[i]` and width `w[i]`. I pick a nonempty consecutive range of whole bars containing checkpoint `P`. The rectangle has width equal to the summed bar widths and height at most the smallest bar height in the range. I need the largest possible area.

## Input

```
N P
h[0] ... h[N-1]
w[0] ... w[N-1]
```

## Output

The maximum area.

## Samples

Input:
```
3 1
2 1 4
2 1 2
```
Output:
```
5
```

Input:
```
3 2
2 1 4
2 1 2
```
Output:
```
8
```

Input:
```
2 0
3 3
2 1
```
Output:
```
9
```

## Constraints

- `1 <= N <= 200000`, `0 <= P < N`
- heights up to `10^9`, widths up to `10^4`
- the answer fits in a signed 64-bit integer

## Approach

I treated each bar as the minimum-height bar of a candidate rectangle. For bar `j` I find the widest contiguous range around it in which every bar is at least `h[j]`. If that range contains the checkpoint, the candidate area is `h[j]` times the summed widths of the range.

The boundaries come from two monotonic-stack passes. The left pass finds the nearest strictly smaller bar to the left; the right pass finds the nearest strictly smaller bar to the right. Using strict comparison on both sides lets equal-height bars share the same span without losing the maximum.

I precompute prefix sums of widths so a range's width is one subtraction. A 64-bit accumulator handles heights up to `10^9` and widths up to `2×10^9`. A bar of height zero yields area zero, which is allowed.

## Complexity

Time: `O(N)` — two stack passes and one scan over bars.

Space: `O(N)` for boundaries and prefix sums.

## Reference

- [LeetCode — Largest Rectangle in Histogram](https://leetcode.com/problems/largest-rectangle-in-histogram/)
