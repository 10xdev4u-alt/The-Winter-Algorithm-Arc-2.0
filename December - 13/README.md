# Day 13 — Cargo Balance Triples

## Problem

Crates have signed weight offsets. A balanced triple is three crates whose offsets sum to zero. I need to count the distinct triples, where two triples are the same if they contain the same multiset of values — crates with equal offsets are interchangeable.

## Input

```
N
offset[0] offset[1] ... offset[N-1]
```

## Output

The number of distinct balanced triples.

## Samples

Input:
```
6
-1 0 1 2 -1 -4
```
Output:
```
2
```

Input:
```
3
0 1 1
```
Output:
```
0
```

Input:
```
4
0 0 0 0
```
Output:
```
1
```

The first sample has `(-1, -1, 2)` and `(-1, 0, 1)`. Four zero crates still produce one `(0, 0, 0)` triple.

## Constraints

- `3 <= N <= 3000`
- `-100000 <= offset <= 100000`

## Approach

I sorted the offsets first. For each position `i`, I treat `a[i]` as the first member of the triple and use two pointers on the tail: `l` starts just after `i`, `r` at the end. If the three values sum to zero I count the triple and move both pointers inward. If the sum is negative I move `l` up, and if it is positive I move `r` down. Since the array is sorted, those moves always push the sum in the right direction.

The deduplication is the part I had to be careful about. I skip an `i` whose value equals the previous one, because any triple starting with that value was already found. After a hit I also skip repeated values on both sides, since moving one more step would give the same multiset again. That is why `(0,0,0)` counts once even with four zeros.

I used 64-bit integers for the sum so a combination of three offsets can never overflow.

## Complexity

Time: `O(N^2)` — a linear two-pointer scan for each choice of `i`.

Space: `O(1)` auxiliary beyond the in-place sort.

## Reference

- [LeetCode — 3Sum](https://leetcode.com/problems/3sum/)
