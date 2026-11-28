# Day 12 — Add Digits

## Problem

Given a non-negative integer, repeatedly add its digits until only one digit remains. Print that final digit.

## Input

A single integer `num`.

## Output

One integer: the final single digit.

## Samples

Input:
```
38
```
Output:
```
2
```

Input:
```
999
```
Output:
```
9
```

`3 + 8 = 11`, then `1 + 1 = 2`. For `999`: `9+9+9 = 27`, then `2+7 = 9`.

## Constraints

- `0 <= num <= 2^31 - 1`

## Approach

The direct approach loops: sum the digits, replace the number with that sum, and repeat while it has more than one digit. It is already effectively constant time here because a 10-digit number collapses in a few rounds.

The formula is cleaner. Since `10 ≡ 1 (mod 9)`, a number and the sum of its digits have the same remainder modulo 9 — and summing digits never changes that remainder. When the process ends at a single digit, that digit must be the unique single-digit value with the original remainder:

- remainder `1..8` → that digit
- remainder `0` → `9` for any positive input
- input `0` → `0`

One modulo and two branches replace the whole loop.

## Complexity

Time: `O(1)` — one modulo.

Space: `O(1)`.

## Reference

- [LeetCode — Add Digits](https://leetcode.com/problems/add-digits/)
