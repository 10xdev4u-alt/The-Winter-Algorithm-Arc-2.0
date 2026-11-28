# Day 07 — Sort an Array of Strings According to String Lengths

## Problem

Sort a list of strings by length, shortest first. Strings of the same length must keep their original relative order — the sort must be stable. Print the sorted strings separated by spaces.

## Input

```
n
word[0] word[1] ... word[n-1]
```

## Output

The `n` words in ascending length order, separated by spaces.

## Samples

Input:
```
4
GeeksforGeeks I from am
```
Output:
```
I am from GeeksforGeeks
```

Input:
```
4
You are beautiful looking
```
Output:
```
You are looking beautiful
```

`You` and `are` both have three letters, so `You` stays ahead of `are`. That is the stability requirement.

## Constraints

- `1 <= n <= 100000`
- `1 <= length of each word <= 100`

## Approach

I use Zig's `std.mem.sort`, which is a stable block sort. The comparator returns `a.len < b.len` — strictly less-than. When two lengths are equal, the comparator returns false in both directions, so the sort leaves those two words in their original order.

Using `<=` instead would violate strict weak ordering and could trigger a debug assertion. Stability is a requirement here, so an unstable sorting routine is not an option.

The words themselves are slices into the stdin buffer. Only the slice of slice headers is allocated, and that is freed after sorting.

## Complexity

Time: `O(n log n)` — stable block sort.

Space: `O(1)` auxiliary — the sort works in place on the slice of words.

## Reference

- [GeeksforGeeks — Sort an Array of Strings According to String Lengths](https://www.geeksforgeeks.org/sort-array-strings-according-string-lengths/)
- [LeetCode — Rearrange Words in a Sentence](https://leetcode.com/problems/rearrange-words-in-a-sentence/)
