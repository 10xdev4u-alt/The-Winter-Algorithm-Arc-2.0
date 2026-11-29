# Day 26 — Alternating-Sensor Transformations

## Problem

A sensor code is a lowercase word of length `L`. I transform `start` into `target` by changing one character at a time, with every intermediate word in the dictionary and the changed position different from the previous move's position. I need the minimum number of moves and the number of shortest valid sequences.

## Input

```
start target
N
code[0]
...
code[N-1]
```

## Output

`<minimum moves> <number of shortest sequences modulo 1e9+7>`, or `-1 0`.

## Samples

Input:
```
hit cog
6
hot
dot
dog
lot
log
cog
```
Output:
```
4 2
```

Input:
```
aaa bba
2
baa
bba
```
Output:
```
2 1
```

Input:
```
aa cc
2
ba
cc
```
Output:
```
-1 0
```

## Constraints

- `1 <= L <= 10`, `1 <= N <= 5000`
- codes are distinct lowercase words of the same length

## Approach

I used BFS over states of `(word, position changed in the previous move)`. Plain BFS over words is not enough because whether a move is legal depends on the last changed position.

I index dictionary words in a string hash map and add `start` if it is absent. The target must be in the dictionary. A state packs the word index and `last + 1` into one integer, where `last = -1` means no previous move.

From each state I generate neighbours by trying all 25 alternative letters at each position other than the forbidden one, looking each candidate up in the map. When a neighbour is first seen I set its distance and copy the current path count; when it is reached again at the same distance I add the count. That gives the number of distinct shortest sequences.

At the end I take the smallest distance among all target states and sum their counts. I keep counts modulo `1e9+7` and generate candidates in a small stack buffer, so no intermediate strings are allocated.

## Complexity

Time: `O(25 * L * V)` where `V` is the number of word states — about 550k lookups at the limits.

Space: `O(V)` for distances, counts, and the queue.

## Reference

- [LeetCode — Word Ladder II](https://leetcode.com/problems/word-ladder-ii/)
