# Day 24 — Lunar Mining Colony: Dome Oxygen Containment

## Problem

A colony is an `m × n` grid of shielding heights. Gas escapes through any boundary cell and settles in enclosed low areas. I need the total volume the grid can retain.

## Input

```
m n
(row 0: n heights)
...
(row m-1: n heights)
```

## Output

The total trapped volume.

## Samples

Input:
```
3 6
1 4 3 1 3 2
3 2 1 3 2 4
2 3 3 2 3 1
```
Output:
```
4
```

Input:
```
5 5
3 3 3 3 3
3 2 2 2 3
3 2 1 2 3
3 3 3 3 3
```
Output:
```
10
```

## Constraints

- `1 <= m, n <= 200`
- heights from `0` to `20000`

## Approach

I used a min-heap flood fill starting from the boundary. Every boundary cell is leaked, so I pushed all of them into the heap at their own height and marked them visited.

Then I repeatedly pop the lowest effective boundary height. For each unvisited neighbour, if its height is lower than that level it can hold the difference, so I add `level - height` to the total and push it back with the higher level. Otherwise it becomes a new boundary at its own height. The pop order guarantees that by the time a cell is processed, the lowest possible escape level around it is known.

I flattened the grid into one array and built the four neighbour indices conditionally. Zig evaluates every element of an array literal eagerly, so an unguarded `idx - n` would underflow — the same trap I hit on Day 23.

The total can reach hundreds of millions, so I accumulate in a 64-bit integer.

## Complexity

Time: `O(mn log(mn))` — each cell is pushed and popped once, with heap operations.

Space: `O(mn)` for the heap and visited markers.

## Reference

- [LeetCode — Trapping Rain Water II](https://leetcode.com/problems/trapping-rain-water-ii/description/)
