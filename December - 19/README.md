# Day 19 — Telemetry Climb

## Problem

A climb is a subsequence of readings, in their original order, that is strictly increasing. I need the length of the longest climb and the number of distinct longest climbs, modulo `1,000,000,007`. Two climbs are different when they use different indices, so equal values at different positions count separately.

## Input

```
N
reading[0] reading[1] ... reading[N-1]
```

## Output

`<longest length> <number of longest climbs modulo 1e9+7>`

## Samples

Input:
```
5
1 3 5 4 7
```
Output:
```
4 2
```

Input:
```
5
2 2 2 2 2
```
Output:
```
1 5
```

Input:
```
3
5 4 3
```
Output:
```
1 3
```

The first sample's two climbs are `1 3 5 7` and `1 3 4 7`. With no increasing pair, every single reading is a climb of length one.

## Constraints

- `1 <= N <= 2000`
- readings may be negative and up to `10^9` in magnitude

## Approach

I used dynamic programming over positions. `lengths[i]` is the longest climb ending at reading `i`, and `counts[i]` is how many such climbs exist. Every reading starts as a climb of length one with count one.

For each `i` I look at all earlier `j`. When `reading[j] < reading[i]`, a climb ending at `j` can be extended. If that gives a longer length I replace both fields; if it matches the best length so far for `i` I add the earlier count instead. This "replace or add" pair is what makes the counting correct — equal values at different indices naturally produce separate counts.

While processing each position I track the global best length and sum the counts of every ending position that reaches it. I apply the modulo on every addition with `@mod`, which Zig needs for signed integers.

N is at most 2000, so the quadratic pair loop is fine.

## Complexity

Time: `O(N^2)` — one comparison for each earlier position.

Space: `O(N)` — the two DP arrays.

## Reference

- [LeetCode — Number of Longest Increasing Subsequence](https://leetcode.com/problems/number-of-longest-increasing-subsequence/)
