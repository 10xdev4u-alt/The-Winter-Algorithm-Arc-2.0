# Day 20 — Maintenance Windows

## Problem

A depot has `N` maintenance windows, each a closed interval `[l, r]` of hours. Two windows merge when they share at least one hour. I need the number of windows after merging and the total number of distinct hours covered. Adjacent windows that do not share an hour, such as `[1,2]` and `[3,4]`, stay separate.

## Input

```
N
l r       (N lines)
```

## Output

`<number of merged windows> <total distinct hours covered>`

## Samples

Input:
```
4
1 3
2 6
8 10
15 18
```
Output:
```
3 13
```

Input:
```
2
1 4
4 5
```
Output:
```
1 5
```

Input:
```
2
1 2
3 4
```
Output:
```
2 4
```

## Constraints

- `1 <= N <= 100000`
- `0 <= l <= r <= 10^9`
- input intervals are unsorted

## Approach

I sorted the intervals by start hour, then walked them in order and merged into a running list. An interval joins the last merged window when its start is less than or equal to that window's end — that equality is the shared-hour case, so `[1,4]` and `[4,5]` become `[1,5]`. A start greater than the end means there is no shared hour and a new window begins.

I named the interval struct at file scope because Zig treats anonymous struct types as distinct, the same lesson from Day 18.

For the hour total I use `r - l + 1` on each merged window, since both endpoints are inclusive. I accumulate into a 64-bit integer because the total can reach `10^14`.

## Complexity

Time: `O(N log N)` — the sort dominates the single merge pass.

Space: `O(N)` for the merged windows.

## Reference

- [LeetCode — Merge Intervals](https://leetcode.com/problems/merge-intervals/)
