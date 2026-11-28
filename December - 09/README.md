# Day 09 — Smallest Subarray with Sum Greater Than a Given Value

## Problem

Given a target `x` and an array, find the length of the shortest contiguous subarray whose sum is **strictly greater** than `x`. Print `0` when no such subarray exists.

## Input

```
n x
arr[0] arr[1] ... arr[n-1]
```

## Output

One integer: the minimum length, or `0`.

## Samples

Input:
```
6 51
1 4 45 6 0 19
```
Output:
```
3
```

Input:
```
5 100
1 10 5 2 7
```
Output:
```
0
```

In the first sample, `[4, 45, 6]` sums to 55 and has length 3. `[1, 4, 45]` sums to 50, and a sum of exactly 51 would not qualify either.

## Constraints

- `1 <= n <= 100000`
- `1 <= arr[i] <= 10000`
- `1 <= x <= 10^9`

The maximum total sum is `10^9`, so 64-bit integers are used throughout.

## Approach

I use a sliding window with two pointers. The right pointer grows the window one value at a time. Whenever the window sum exceeds `x`, I record its length and shrink from the left until the sum is no longer greater than `x`.

Because all values are non-negative, adding on the right never decreases the sum and removing on the left never increases it. That makes the shrink loop correct: it finds the smallest left that still gives a valid window ending at the current right. Each element enters once and leaves at most once, so the total work is linear.

If no window ever exceeds `x`, the sentinel length `n + 1` remains and the answer is `0`.

## Complexity

Time: `O(n)` — one entry and one exit per element.

Space: `O(1)` auxiliary.

## Reference

- [GeeksforGeeks — Smallest Subarray with Sum Greater than a Given Value](https://www.geeksforgeeks.org/minimum-length-subarray-sum-greater-given-value/)
- [LeetCode — Minimum Size Subarray Sum](https://leetcode.com/problems/minimum-size-subarray-sum/)
