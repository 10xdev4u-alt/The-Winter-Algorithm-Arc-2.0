# Day 05 — Two Sum with Minimum Index Distance

## Problem

Given an array of scores, a target `T`, and a minimum distance `D`, find two indices `i < j` such that `A[i] + A[j] == T` and `j - i >= D`.

If several pairs qualify, choose the one with the smallest `j`; if several share that `j`, choose the smallest `i`. If none qualify, print `-1 -1`.

## Input

```
N T D
A[0] A[1] ... A[N-1]
```

## Output

Two space-separated indices `i j`, or `-1 -1`.

## Samples

Input:
```
5 9 2
2 7 11 15 2
```
Output:
```
1 4
```

Input:
```
4 6 3
3 2 4 3
```
Output:
```
0 3
```

Input:
```
3 10 2
5 5 1
```
Output:
```
-1 -1
```

In the first sample, `(0, 1)` adds to 9 but is only distance 1 apart, so the valid pair `(1, 4)` at distance 3 is chosen. The second sample's `(1, 2)` is too close, leaving `(0, 3)`.

## Constraints

- `2 <= N <= 100000`
- `1 <= D < N`
- `-10^9 <= A[i], T <= 10^9`

## Approach

I scan `j` from left to right and keep a hash map from a score to the smallest index holding that score among positions far enough behind `j`.

At index `j`, I first insert `A[j - D]` into the map (when `j >= D`). That makes exactly the indices `i <= j - D` available. Then I look up `T - A[j]`. A hit gives the valid pair.

The tie-breaking follows from the scan order and the map's update rule:
- scanning `j` upward means the first hit has the smallest `j`;
- storing only the first index seen for each value means the smallest valid `i` for that `j`.

The pair `(i, j)` is found the moment `j` is reached, so there is no second pass.

## Complexity

Time: `O(N)` expected — one insert and one lookup per position.

Space: `O(N)` — at most `N` entries in the map.

## Reference

- [LeetCode — Two Sum](https://leetcode.com/problems/two-sum/)
