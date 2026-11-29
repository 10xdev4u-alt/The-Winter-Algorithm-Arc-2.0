# Day 29 — Bounded Palindrome Archive

## Problem

I split a lowercase string `S` into nonempty contiguous palindromic segments, each at most `L` characters long. I need the minimum number of segments and the number of partitions that achieve that minimum, modulo `1,000,000,007`.

## Input

```
S
L
```

## Output

`<minimum segments> <number of optimal partitions modulo 1e9+7>`

## Samples

Input:
```
aab
2
```
Output:
```
2 1
```

Input:
```
abab
3
```
Output:
```
2 2
```

Input:
```
aba
2
```
Output:
```
3 1
```

`aab` splits as `aa | b`. `abab` has `a | bab` and `aba | b`. `aba` cannot use the whole word because `L` is 2.

## Constraints

- `1 <= |S| <= 2000`, `1 <= L <= |S|`

## Approach

I built a palindrome table bottom-up: `pal[i][j]` is true when the ends match and the inside is a palindrome or empty. Building by increasing length means the inner entry is already known.

Then I process positions from the end of the string backwards. `dp[i]` is the fewest segments for the suffix starting at `i`, and `ways[i]` counts those optimal partitions. I try every endpoint `j` within the length limit; if `S[i..j)` is a palindrome I consider `1 + dp[j]`. A smaller candidate replaces both fields, and an equal candidate adds `ways[j]` modulo `1e9+7`. The suffix past the end is the base case with zero segments and one way.

The length bound is enforced simply by never scanning past `i + L`. The answer is `dp[0]` and `ways[0]`.

## Complexity

Time: `O(|S|²)` for the palindrome table, then `O(|S|·L)` for the DP.

Space: `O(|S|²)` for the palindrome table.

## Reference

- [LeetCode — Palindrome Partitioning II](https://leetcode.com/problems/palindrome-partitioning-ii/)
