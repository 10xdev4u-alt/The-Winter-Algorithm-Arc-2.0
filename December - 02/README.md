# Day 02 — K-th Element of Two Sorted Arrays

## Problem

You get two arrays that are already sorted, `a` and `b`, plus a number `k`. If the two arrays were merged into one sorted array, what value sits at position `k`?

Positions are 1-based: `k = 1` is the first element.

## Input

```
n m k
a[0] a[1] ... a[n-1]
b[0] b[1] ... b[m-1]
```

## Output

A single integer: the k-th element of the merged array.

## Samples

Input:
```
5 4 5
2 3 6 7 9
1 4 8 10
```
Output:
```
6
```

Input:
```
5 5 6
1 4 8 10 12
5 7 11 15 17
```
Output:
```
10
```

For the first sample the merged array is `[1, 2, 3, 4, 6, 7, 8, 9, 10]`, so the 5th element is `6`. The second merges to `[1, 4, 5, 7, 8, 10, 11, 12, 15, 17]`, so the 6th is `10`.

## Constraints

- `1 <= n, m <= 100000`
- `1 <= k <= n + m`
- `0 <= a[i], b[i] <= 10^9`
- both arrays are sorted in non-decreasing order

## Approach

I binary search a split point instead of merging the arrays. If I take `i` elements from `a` and `j = k - i` elements from `b`, the left side holds exactly the first `k` elements, and the answer is the largest value on that left side.

A split is valid when every left element is no bigger than every right element. Because both arrays are sorted, only the cross boundaries need checking:

```
a[i-1] <= b[j]   and   b[j-1] <= a[i]
```

When both hold, the answer is `max(a[i-1], b[j-1])`. Otherwise the search moves left or right. I search over the shorter array so the range stays small, and use `-infinity` / `+infinity` when a boundary index falls outside an array.

Each step halves the search range, so this is much faster than merging when `n` and `m` are large.

## Complexity

Time: `O(log min(n, m))` — about 17 steps for 100,000 elements.

Space: `O(1)` beyond the input arrays.

## Reference

- [GeeksforGeeks — K-th Element of Merged Two Sorted Arrays](https://www.geeksforgeeks.org/dsa/k-th-element-two-sorted-arrays/)
