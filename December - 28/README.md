# Day 28 — Peak Window Baseline

## Problem

A sensor records `N` integers. For every window of exactly `K` consecutive readings, I take the lower median — the element at zero-based position `floor((K-1)/2)` after sorting — and report the largest such median together with the earliest window start that achieves it.

## Input

```
N K
reading[0] reading[1] ... reading[N-1]
```

## Output

`<maximum lower median> <earliest starting index>`

## Samples

Input:
```
8 3
1 3 -1 -3 5 3 6 7
```
Output:
```
6 5
```

Input:
```
3 2
2 2 2
```
Output:
```
2 0
```

Input:
```
4 2
5 1 4 2
```
Output:
```
2 2
```

## Constraints

- `1 <= K <= N <= 200000`
- readings can be negative and up to `10^9` in magnitude

## Approach

I used a Fenwick tree over compressed reading values. After sorting the distinct readings, each value maps to a rank, and the tree tracks how many elements of the current window fall at each rank.

The lower median is the `(K+1)/2`-th smallest element, counting from one, so a binary-lifting query on the tree returns its rank directly in logarithmic time. Sliding the window is two point updates: add the incoming reading, and once the window is full remove the reading that fell out.

I scan windows from left to right and update the best median only on a strictly larger value. That automatically keeps the earliest index on ties, which is what the problem asks for.

I chose the Fenwick tree over two heaps because Zig's priority queue cannot efficiently remove an arbitrary element, and the sliding window needs exactly that.

## Complexity

Time: `O(N log N)` — compression, then two tree updates and one rank query per reading.

Space: `O(N)` for the tree and compressed values.

## Reference

- [LeetCode — Sliding Window Median](https://leetcode.com/problems/sliding-window-median/)
