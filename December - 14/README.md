# Day 14 — Cipher Crate Sorting

## Problem

Each crate has a lowercase word. Crates are in the same group when their labels are anagrams of each other. I need to report two numbers: how many groups exist, and the size of the largest group. I do not print the groups themselves.

Duplicate words count as separate crates, so two identical labels both increase their group's size.

## Input

```
N
word[0] word[1] ... word[N-1]
```

## Output

`<number of groups> <size of largest group>`

## Samples

Input:
```
6
eat tea tan ate nat bat
```
Output:
```
3 3
```

Input:
```
1
a
```
Output:
```
1 1
```

Input:
```
5
ab ba abc cab bca
```
Output:
```
2 3
```

`{eat, tea, ate}`, `{tan, nat}`, and `{bat}` are the three groups in the first sample.

## Constraints

- `1 <= N <= 10000`
- `1 <= word length <= 100`
- lowercase letters only

## Approach

I did not sort the words. A group is fully determined by how many of each letter a word contains, so I built a 26-byte signature for every word: `signature[c - 'a']` counts each letter.

I use a hash map from that signature to the number of crates with it. Each word is one pass over its bytes, and I update the largest group size whenever a count grows. The answer is the number of map entries and that largest count.

Because the input is lowercase, `c - 'a'` always indexes 0 through 25. A count fits in a byte since a word is at most 100 characters long.

I initialised the signature explicitly instead of using Zig's repetition syntax, which caused trouble earlier in this project.

## Complexity

Time: `O(N * L)` — one pass over each word.

Space: `O(N)` — one 26-byte key per distinct group.

## Reference

- [LeetCode — Group Anagrams](https://leetcode.com/problems/group-anagrams/)
