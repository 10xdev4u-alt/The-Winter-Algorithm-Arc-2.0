# Day 11 — Valid Palindrome

## Problem

A password is valid if it reads the same forwards and backwards after two normalizations: convert uppercase letters to lowercase, and remove everything that is not a letter or a digit. Print `true` or `false`.

## Input

A single line containing the password. The line may contain spaces and special characters.

## Output

`true` or `false`, lowercase.

## Samples

Input:
```
Madam
```
Output:
```
true
```

Input:
```
Hello World
```
Output:
```
false
```

`Madam` becomes `madam`, which is a palindrome. `Hello World` becomes `helloworld`, which is not.

## Constraints

- `1 <= password.length <= 200000`
- printable ASCII characters
- comparison is case-insensitive
- only letters and digits participate

## Approach

I read the whole first line as the password — using whitespace tokenization here would break `Hello World` into two words.

Then I use two pointers. The left pointer walks forward, the right pointer walks backward (as an exclusive index, so the character is at `right - 1`). Each skips characters that are neither letters nor digits. When both point at valid characters, I compare their lowercase forms. A mismatch means `false`; if the pointers meet with no mismatch, the answer is `true`.

Because each character is visited at most once from either side, no cleaned copy of the string is needed. A string containing no letters or digits cleans to the empty string, which is a palindrome.

## Complexity

Time: `O(n)` — one pass from each end.

Space: `O(1)` auxiliary — only the two indices.

## Reference

- [LeetCode — Valid Palindrome](https://leetcode.com/problems/valid-palindrome/)
