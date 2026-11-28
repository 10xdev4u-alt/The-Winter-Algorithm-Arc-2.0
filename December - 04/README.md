# Day 04 — Project TRI-FLOW: Detect the Three-Phase Traffic Pattern

## Problem

A city records vehicle speeds at consecutive checkpoints. Decide whether the speeds follow three phases in this exact order:

1. strictly increasing
2. strictly decreasing
3. strictly increasing again

Every phase must contain at least one step, and two neighbouring speeds may never be equal. Print `true` when the pattern holds, otherwise `false`.

## Input

```
n
speed[0] speed[1] ... speed[n-1]
```

## Output

A single lowercase word: `true` or `false`.

## Samples

Input:
```
7
1 3 5 4 2 6 8
```
Output:
```
true
```

Input:
```
6
1 2 3 4 5 6
```
Output:
```
false
```

Input:
```
6
1 4 3 2 5 4
```
Output:
```
false
```

The first sample has signs `++--++` — three clean phases. The second only rises, so it has no decreasing phase. The third has signs `+--+-`, which adds a fourth phase at the end.

## Constraints

- `4 <= n <= 100000`
- `0 <= speed[i] <= 10^9`
- equal adjacent speeds are invalid

## Approach

I walk the transitions and move through four states:

```
need_up  --> up-->   rising
rising   --> down--> falling
falling  --> up-->   done
```

Going up while in `need_up` starts the first phase. Going down while in `rising` starts the second. Going up while in `falling` starts the third, and any later up steps keep the state at `done`.

A down step in `need_up` means the array starts with the wrong phase. A down step in `done` would be a forbidden fourth phase. Equal neighbours are rejected immediately. At the end, the array is valid only if the state is `done`.

This checks all three rules in one pass, so no array of signs or split points is needed.

## Complexity

Time: `O(n)` — one comparison per neighbouring pair.

Space: `O(1)` — a single state value.

## Reference

- [LeetCode — Trionic Array I](https://leetcode.com/problems/trionic-array-i/)
