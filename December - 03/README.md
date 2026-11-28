# Day 03 — Roman Numeral Converter with Digit Sum

## Problem

Given a valid Roman numeral string, convert it to an integer, then add up the digits of that integer. Print both numbers separated by a space.

## Input

A single string made of the symbols `I`, `V`, `X`, `L`, `C`, `D`, and `M`.

## Output

`<integer> <sum-of-its-digits>`

## Samples

Input:
```
III
```
Output:
```
3 3
```

Input:
```
LVIII
```
Output:
```
58 13
```

Input:
```
MCMXCIV
```
Output:
```
1994 23
```

`III` is 3, and its digit sum is 3. `LVIII` is 50 + 5 + 1 + 1 + 1 = 58, and 5 + 8 = 13. `MCMXCIV` uses three subtractive pairs: `CM` is 900, `XC` is 90, and `IV` is 4, giving 1994; its digits sum to 23.

## Symbol values

```
I = 1    V = 5    X = 10    L = 50    C = 100    D = 500    M = 1000
```

## Constraints

- `1 <= length of s <= 15`
- only valid Roman symbols appear
- the resulting integer is between 1 and 3999

## Approach

The rule is simple: a symbol smaller than one immediately to its right is subtracted; otherwise it is added. The six subtractive pairs are `IV`, `IX`, `XL`, `XC`, `CD`, and `CM`.

I scan the string from right to left while tracking the largest value seen so far. If the current symbol is smaller than that maximum, it must sit to the left of something bigger, so I subtract it. Otherwise I add it and update the maximum. This handles all six subtractive pairs without listing them.

Walking `MCMXCIV` backwards gives: `V` add 5, `I` subtract 1, `C` add 100, `X` subtract 10, `M` add 1000, `C` subtract 100, `M` add 1000 — total 1994.

For the digit sum I ignore the Roman string completely and repeatedly take `value mod 10`, then divide by 10, until the integer reaches zero.

## Complexity

Time: `O(n)` for the string, plus `O(log V)` for the digit sum. With `n <= 15` and `V <= 3999`, that is at most a handful of operations.

Space: `O(1)` — only a few integer counters.

## Reference

- [LeetCode — Roman to Integer](https://leetcode.com/problems/roman-to-integer/)
