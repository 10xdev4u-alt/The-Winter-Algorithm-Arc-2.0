# Day 25 — Reactor Rod — Squared Cutting Cost

## Problem

A rod runs from coordinate `0` to `L`. I may cut it at `m` specified positions in any order. Cutting a segment of length `d` costs `d²`, and the cut splits that segment in two. I need the minimum total energy.

## Input

```
L m
cut[0] cut[1] ... cut[m-1]   (line omitted when m is zero)
```

## Output

The minimum total energy as an integer.

## Samples

Input:
```
7 2
2 4
```
Output:
```
65
```

Input:
```
5 1
1
```
Output:
```
25
```

Input:
```
10 0
```
Output:
```
0
```

## Constraints

- `2 <= L <= 10^6`
- `0 <= m <= min(100, L-1)`
- cut positions are distinct and strictly between the endpoints
- totals are 64-bit

## Approach

I added both rod ends to the cut list and sorted it, giving `m+2` boundary points. Then I used interval dynamic programming: `dp[i][j]` is the least cost to perform all cuts strictly between points `i` and `j`.

For a segment spanning `points[j] - points[i]`, I try every possible first cut `k` inside it. That first cut costs the square of the whole span, and the two resulting sides cost `dp[i][k]` and `dp[k][j]`. I take the minimum over all `k`.

I compute states by increasing span length so both sub-intervals are already solved when needed. Adjacent boundary points have no cut between them and stay at zero. With at most 100 cuts the cubic loop is fine.

I store the DP table flat in one array and use 64-bit integers throughout, since a squared span alone can be `10^12`.

## Complexity

Time: `O(m³)` — about a million iterations for `m = 100`.

Space: `O(m²)` for the DP table.

## Reference

- [LeetCode — Minimum Cost to Cut a Stick](https://leetcode.com/problems/minimum-cost-to-cut-a-stick/)
