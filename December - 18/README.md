# Day 18 — Module Boot Order

## Problem

Modules are numbered `0..N-1`. Each dependency `a b` means module `a` must boot before module `b`. Among all valid boot orders I need the lexicographically smallest one. If the dependencies contain a cycle, no order exists and I print `-1`.

## Input

```
N M
a b       (M lines, one dependency per line)
```

## Output

The `N` module numbers in boot order, separated by spaces, or `-1`.

## Samples

Input:
```
4 4
1 0
2 0
3 1
3 2
```
Output:
```
3 1 2 0
```

Input:
```
2 2
0 1
1 0
```
Output:
```
-1
```

Input:
```
3 0
```
Output:
```
0 1 2
```

## Constraints

- `1 <= N <= 100000`
- `0 <= M <= 200000`
- duplicate dependencies may appear

## Approach

I used Kahn's algorithm with a min-heap instead of a plain queue. An ordinary topological sort can output any valid order; using `std.PriorityQueue` with a numeric comparator makes the smallest available module pop first, which yields the lexicographically smallest order.

I build an adjacency list and an in-degree count. Duplicate edges are kept in both structures, so each copy is decremented when its source is processed and the counts stay consistent.

I seed the heap with every module whose in-degree is zero. Popping a module appends it to the answer and reduces its neighbours' in-degrees; a neighbour enters the heap exactly when its count reaches zero. If I cannot emit all `N` modules, a cycle is blocking the rest and I return `-1`.

Zig treats anonymous struct types as distinct, so I declared the edge struct at file scope rather than inside the parser.

## Complexity

Time: `O((N + M) log N)` — every module is pushed and popped once, with heap operations on each edge.

Space: `O(N + M)` for the adjacency list, in-degrees, heap, and answer.

## Reference

- [LeetCode — Course Schedule II](https://leetcode.com/problems/course-schedule-ii/)
