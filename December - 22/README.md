# Day 22 — Median of Two Sorted Arrays

## Problem

Two arrays are sorted in non-decreasing order. I need the median of their combined elements, printed to exactly five decimal places. For an even total length the median is the average of the two middle values.

## Input

```
m n
nums1       (m integers, line omitted when m is zero)
nums2       (n integers, line omitted when n is zero)
```

## Output

The median with five digits after the decimal point.

## Samples

Input:
```
2 1
1 3
2
```
Output:
```
2.00000
```

Input:
```
2 2
1 2
3 4
```
Output:
```
2.50000
```

## Constraints

- `0 <= m, n <= 1000`, at least one element total
- values from `-10^6` to `10^6`
- required `O(log(m+n))` time and `O(1)` auxiliary space

## Approach

I used the partition binary search rather than merging the arrays. I swap the arrays so the shorter one is searched. The partition sizes must add up to `(total + 1) / 2`, which keeps the left half at least as large as the right half.

For a candidate cut `i` in the short array and `j = half - i` in the long array, I compare the four boundary values around the cut. The cut is correct when `a_left <= b_right` and `b_left <= a_right`. If `a_left` is too large I move the cut left; otherwise I move it right. When the cut is valid, an odd total gives `max(a_left, b_left)` and an even total averages the largest left value with the smallest right value.

I use extreme `i64` sentinels for a boundary that falls outside an array. Values are converted to `f64` only for the final average and formatting, so no integer division truncates the `.5`.

The parser just reads tokens in order, which naturally handles the omitted line when one array is empty.

## Complexity

Time: `O(log(min(m, n)))` — binary search over the shorter array.

Space: `O(1)` auxiliary beyond the parsed input.

## Reference

- [LeetCode — Median of Two Sorted Arrays](https://leetcode.com/problems/median-of-two-sorted-arrays/description/)
