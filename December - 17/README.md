# Day 17 — Spore Spread

## Problem

A greenhouse grid has empty cells (`0`), healthy plants (`1`), and infected plants (`2`). Every minute, each healthy plant adjacent up, down, left, or right to an infected plant becomes infected. I need the number of minutes until no healthy plant remains, or `-1` if some plant can never be reached.

## Input

```
m n
(row 0: n values from {0, 1, 2})
...
(row m-1: n values)
```

## Output

The number of minutes, or `-1`.

## Samples

Input:
```
3 3
2 1 1
1 1 0
0 1 1
```
Output:
```
4
```

Input:
```
3 3
2 1 1
0 1 1
1 0 1
```
Output:
```
-1
```

Input:
```
1 1
0
```
Output:
```
0
```

The second sample's bottom-left plant is cut off by empty cells. The third has no healthy plants at all.

## Constraints

- `1 <= m, n <= 300`

## Approach

I used a multi-source BFS. I pushed every initially infected cell into a queue at time zero, then processed the queue with a head index. For each cell I checked its four neighbours with row and column guards, and when a neighbour was healthy I marked it infected immediately and pushed it with `time + 1`.

Marking on enqueue matters: without it the same plant could be discovered from several infected neighbours and pushed repeatedly. I also learned to record the minute only when a cell was actually infected — updating it unconditionally reported `1` for a grid with a single infected cell and no healthy neighbours.

After the BFS, any cell still marked `1` is unreachable, so I return `-1`. Otherwise the last infection time is the answer, which is `0` when there were no healthy plants to begin with.

## Complexity

Time: `O(mn)` — each cell enters the queue at most once.

Space: `O(mn)` for the queue, plus the flattened grid.

## Reference

- [LeetCode — Rotting Oranges](https://leetcode.com/problems/rotting-oranges/)
