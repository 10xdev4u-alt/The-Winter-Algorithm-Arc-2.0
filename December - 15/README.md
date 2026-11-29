# Day 15 — Crater Fields

## Problem

A drone maps a region as an `m × n` grid where `1` marks a crater and `0` marks flat ground. Craters connected up, down, left, or right belong to the same field; diagonal contact does not connect them. I need the number of fields and the area of the largest one, or `0 0` when there are no craters.

## Input

```
m n
(row 0: n values)
...
(row m-1: n values)
```

## Output

`<number of fields> <largest area>`

## Samples

Input:
```
4 5
1 1 0 0 0
1 1 0 0 0
0 0 1 0 0
0 0 0 1 1
```
Output:
```
3 4
```

Input:
```
2 2
1 0
0 1
```
Output:
```
2 1
```

Input:
```
1 3
0 0 0
```
Output:
```
0 0
```

The first sample has fields of area 4, 1, and 2. The second sample's two craters only touch diagonally.

## Constraints

- `1 <= m, n <= 300`

## Approach

I flatten the grid into one array and use an explicit stack for flood fill. I chose an iterative stack over recursion because a 300×300 grid of all craters would make the recursion depth reach 90,000 — a real stack-overflow risk.

I scan the grid from left to right. When I find an unvisited `1`, I start a new field, push that index, and drain the stack. For each popped cell I check four neighbours with row/column guards so an index never wraps across a row boundary. I mark a cell as visited when I push it, not when I pop it — otherwise the same cell gets queued repeatedly from different neighbours.

Each field's area is counted while draining, and I track the largest. At the end I print the field count and that maximum.

## Complexity

Time: `O(mn)` — each cell is pushed and popped at most once.

Space: `O(mn)` for the explicit stack in the worst case.

## Reference

- [LeetCode — Number of Islands](https://leetcode.com/problems/number-of-islands/)
