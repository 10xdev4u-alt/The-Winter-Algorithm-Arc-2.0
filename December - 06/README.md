# Day 06 — Merge Two Sorted Lists (Excluding Negative Nodes)

## Problem

Two sorted lists are given. Merge them into one sorted list, leaving out every negative value. Print the remaining values separated by spaces, or `[]` if none are left.

The problem describes linked-list nodes, but the input and output are values, so merging sorted arrays produces the same result.

## Input

```
n m
a[0] ... a[n-1]     (line omitted when n = 0)
b[0] ... b[m-1]     (line omitted when m = 0)
```

## Output

Space-separated values, or `[]` for an empty result.

## Samples

Input:
```
3 3
-3 1 4
0 2 5
```
Output:
```
0 1 2 4 5
```

Input:
```
2 1
-2 -1
-5
```
Output:
```
[]
```

Input:
```
0 1
0
```
Output:
```
0
```

`-3` is dropped in the first sample, and `0` is kept in the third because zero is not negative.

## Constraints

- `0 <= n, m <= 200`
- `-1000 <= value <= 1000`
- both lists are sorted in non-decreasing order

## Approach

Because each list is sorted, all negative values form a prefix. I advance one pointer past that prefix in each list, then merge the two remaining sorted tails with two pointers, taking the smaller head each time.

When one tail is exhausted, the rest of the other tail is already sorted and non-negative, so I append it directly. Using `<=` keeps equal values in stable order.

The whole operation is one pass over both lists. No sort is needed and no extra structure beyond the output buffer.

## Complexity

Time: `O(n + m)` — each value is visited once.

Space: `O(n + m)` for the output values, `O(1)` auxiliary.

## Reference

- [LeetCode — Merge Two Sorted Lists](https://leetcode.com/problems/merge-two-sorted-lists/)
