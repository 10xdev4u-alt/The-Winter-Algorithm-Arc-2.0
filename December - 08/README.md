# Day 08 — The Smart Campus Resource Tracker

## Problem

Given the number of registrations during each hour, print the cumulative total after each hour. The output has one number per input position: at position `i`, the sum of all values from index 0 through `i`.

## Input

```
n
registrations[0] registrations[1] ... registrations[n-1]
```

## Output

`n` space-separated running sums.

## Samples

Input:
```
5
10 20 15 25 30
```
Output:
```
10 30 45 70 100
```

Input:
```
4
5 8 12 10
```
Output:
```
5 13 25 35
```

## Constraints

- `1 <= n <= 100000`
- `0 <= registrations[i] <= 1000000`

The largest possible total is `10^5 * 10^6 = 10^11`, which does not fit in a 32-bit integer. Both the parsed values and the accumulator must be 64-bit.

## Approach

I keep a single running total and add each value to it. After each addition, the total is the answer for that hour, so I format it immediately and move on. There is no inner loop and no second array of prefix sums.

Since every input value must be read at least once, linear time is optimal.

## Complexity

Time: `O(n)` — one addition and one formatted number per hour.

Space: `O(1)` auxiliary — one accumulator, plus the output string itself.

## Reference

- [LeetCode — Running Sum of 1D Array](https://leetcode.com/problems/running-sum-of-1d-array/)
