# Day 16 — Fuel Cell Combinations

## Problem

A rover has `N` distinct fuel-cell capacities with unlimited supply of each. For a target charge `T`, I need the fewest cells that reach exactly `T`, and the number of distinct unordered combinations that reach `T`, modulo `1,000,000,007`. An unordered combination means `1 + 2` and `2 + 1` count once. If `T` cannot be reached, I print `-1 0`.

## Input

```
N T
capacity[0] capacity[1] ... capacity[N-1]
```

## Output

`<minimum number of cells> <number of combinations modulo 1e9+7>`

## Samples

Input:
```
3 11
1 2 5
```
Output:
```
3 11
```

Input:
```
1 3
2
```
Output:
```
-1 0
```

Input:
```
3 10
1 5 10
```
Output:
```
1 4
```

For the first sample the minimum is `5 + 5 + 1` (three cells), and there are eleven unordered ways in total.

## Constraints

- `1 <= N <= 12`
- `0 <= T <= 10000`
- `1 <= capacity <= 10000`

## Approach

I use two dynamic-programming arrays over sums `0..T`. `min_cells[s]` holds the fewest cells to reach `s`; `ways[s]` holds the number of unordered combinations reaching `s`. I start with `min_cells[0] = 0` and `ways[0] = 1`, because zero charge is reached by using no cells, and that empty combination is the seed for all counting.

The loop order is the important part. I put capacities on the outside and walk sums upward on the inside. Processing one capacity at a time fixes an order on the capacities, so each combination is generated once and `1 + 2` is never counted again as `2 + 1`. Ascending sums make the supply unlimited, because `s - cap` has already been updated with the current capacity in the same pass.

Both arrays update from the same previous value: the minimum takes `min_cells[s-cap] + 1`, and the count adds `ways[s-cap]`. I take the count modulo `1e9+7` on every addition with `@mod`, which Zig needs for signed integers. If the target stays at the infinity sentinel, I print `-1 0`.

## Complexity

Time: `O(N * T)` — one inner step per capacity per sum.

Space: `O(T)` — the two arrays.

## Reference

- [LeetCode — Coin Change](https://leetcode.com/problems/coin-change/)
