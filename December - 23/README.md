# Day 23 — Unique Paths

## Problem

Given an `m × n` grid, I count four-directional paths from the start (`1`) to the end (`2`) that visit every empty square (`0`) exactly once. Obstacles are `-1`, and a square cannot be revisited.

## Input

```
m n
(row 0: n values)
...
(row m-1: n values)
```

## Output

The number of valid paths.

## Samples

Input:
```
3 4
1 0 0 0
0 0 0 0
0 0 2 -1
```
Output:
```
2
```

Input:
```
3 4
1 0 0 0
0 0 0 0
0 0 0 2
```
Output:
```
4
```

Input:
```
2 2
0 1
2 0
```
Output:
```
0
```

## Constraints

- `1 <= m, n <= 20` and `m * n <= 20`
- exactly one start and one end

## Approach

I used backtracking. I count the empty squares, add one for the end cell, and treat that as the number of cells still to enter. From the start I try each of the four neighbours, mark it visited, recurse with one fewer cell remaining, then restore it.

A path succeeds only when the end cell is entered with no cells left to visit. To keep the end identifiable I do not overwrite it with the visited marker — a mistake I caught when my first version hid the `2` and returned zero.

I also hit an integer-overflow panic: Zig evaluates every element of an array literal eagerly, so `idx - n` underflowed even for the "no upper neighbour" entry. Building the index conditionally inside each entry fixed it.

The grid is flattened into one array, with row and column guards around the `±n` and `±1` moves.

## Complexity

Time: `O(4^K)` in the worst case, where `K` is the number of open cells — the grid has at most 20 cells, so the search is small.

Space: `O(K)` recursion depth.

## Reference

- [LeetCode — Unique Paths III](https://leetcode.com/problems/unique-paths-iii/description/)
