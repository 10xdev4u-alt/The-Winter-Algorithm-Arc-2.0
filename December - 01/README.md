# Day 01 — Snack Pair Counter

## Problem

Given a list of snack point values and a target sum, count how many pairs of packs add up to the target. The two packs in a pair must not be next to each other in the list.

In index terms, count every `(i, j)` where `i < j`, `j - i > 1`, and `points[i] + points[j] == target`.

## Input

```
n
points[0] points[1] ... points[n-1]
target
```

## Output

A single integer: the number of valid pairs.

## Samples

Input:
```
5
1 2 4 5 3
6
```
Output:
```
1
```

Input:
```
5
3 1 2 4 2
5
```
Output:
```
3
```

Input:
```
4
1 2 3 4
10
```
Output:
```
0
```

The easy mistake is sample 1: `2 + 4 = 6`, but those values sit at indices 1 and 2, so the pair is illegal. The only valid pair is `1 + 5` at indices 0 and 3.

## Constraints

- `2 <= n <= 1000`
- `-1000 <= points[i] <= 1000`
- `-2000 <= target <= 2000`

## Approach

I keep a frequency map of the values that are at least two positions behind the current pack. At index `j`, I first add `points[j - 2]` to the map, then look up `target - points[j]`. The value found there is exactly the number of valid partners for `j`, because the immediate neighbour `j - 1` is never inserted.

Each pair is counted once, at the moment its right-hand index is reached. There is no second pass to remove neighbour pairs.

## Complexity

Time: `O(n)` — one insert and one lookup per position.

Space: `O(n)` — the map holds at most `n` distinct values.

## Reference

- [Codeforces 1538C — Number of Pairs](https://codeforces.com/problemset/problem/1538/C)
- [Codeforces 2051D — Counting Pairs](https://codeforces.com/problemset/problem/2051/D)
