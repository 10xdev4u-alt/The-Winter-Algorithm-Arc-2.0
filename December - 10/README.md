# Day 10 — Restore Friends' Finishing Order

## Problem

A race has participants with unique IDs `1..n`. The array `order` gives their actual finishing order. The array `friends` lists your friends' IDs in increasing order.

Print your friends' IDs in the order they finished — **not** in the order they appear in `friends`.

## Input

```
n m
order[0] order[1] ... order[n-1]
friends[0] friends[1] ... friends[m-1]
```

## Output

The friends' IDs in finishing order, separated by spaces.

## Samples

Input:
```
5 3
3 1 2 5 4
1 3 4
```
Output:
```
3 1 4
```

Input:
```
5 2
1 4 5 3 2
2 5
```
Output:
```
5 2
```

In the first sample, walking `order` and keeping only friend IDs gives `3, 1, 4`. The sorted `friends` list `[1,3,4]` is only a membership list.

## Constraints

- `1 <= n <= 100`
- `1 <= m <= min(8, n)`
- `order` contains every integer `1..n` exactly once
- `friends` is sorted and all its IDs exist in `order`
- target auxiliary space: `O(m)`

## Approach

I build a hash set from the friends for membership queries, then walk `order` once and append each value that is in the set. The set costs `O(m)` space; the scan costs `O(n)` time.

The crucial point is that `friends` is never used for ordering — only for lookups. The output follows `order` from first element to last, which is why sample 2 prints `5 2` and not `2 5`.

A linear scan of `friends` would also work at these constraints (`m <= 8`), and a boolean array of size `n+1` would be fast too but would use `O(n)` space. The hash set is the version that meets the stated space target.

## Complexity

Time: `O(n + m)` — build the set, then scan the finishing order.

Space: `O(m)` auxiliary — the set, plus the output values.

## Reference

- [LeetCode — Restore Finishing Order](https://leetcode.com/problems/restore-finishing-order/description/)
