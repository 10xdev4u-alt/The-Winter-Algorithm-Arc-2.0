# Day 30 — Maximum Path Sum in a Binary Tree

## Problem

A binary tree is given in level-order with `-1` marking a missing child. I need the largest sum along any nonempty path that follows parent-child edges, never revisits a node, and may start and end anywhere.

## Input

```
N
token[0] token[1] ... token[N-1]
```

`-1` means missing and cannot be a node value. Starting at the root, each real node consumes up to two later tokens for its children; trailing missing children may be omitted.

## Output

The maximum path sum.

## Samples

Input:
```
7
-10 9 20 -1 -1 15 7
```
Output:
```
42
```

Input:
```
5
-5 -2 -8 -1 -3
```
Output:
```
-2
```

The first sample's best path is `15 → 20 → 7`.

## Constraints

- `1 <= N <= 100000`
- node values from `-10000` to `10000`, excluding `-1`
- the answer fits in a signed 32-bit integer

## Approach

I first rebuild the tree from the token stream with a queue: the root comes from the first token, then each dequeued real node consumes up to two tokens for its left and right children. Nodes live in arrays of values and child indices, so no pointer chasing is needed.

For the path sum I use an iterative traversal instead of recursion. A skewed tree could be 100000 nodes deep and overflow the call stack. I take the node order discovered by the build queue, walk it in reverse so children are processed before their parents, and store each node's best downward gain: its own value plus the larger non-negative child gain.

A path through a node uses both sides, so its candidate sum is the node value plus the non-negative gains of both children. I track the largest such candidate while filling the gains.

I caught a bug during this: computing that candidate before the gains were filled only saw zeros and returned the largest single node. Moving the calculation into the reverse pass fixed it.

## Complexity

Time: `O(N)` — one build pass and one reverse pass.

Space: `O(N)` for the node arrays and gain table.

## Reference

- [LeetCode — Binary Tree Maximum Path Sum](https://leetcode.com/problems/binary-tree-maximum-path-sum/)
