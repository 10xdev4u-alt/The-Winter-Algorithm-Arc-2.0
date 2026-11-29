# Day 31 — Count All Possible Routes

## Problem

Cities sit at distinct positions on a line. From a city I can travel to any other city at a fuel cost equal to the absolute position difference. Starting at `start` with a given amount of fuel, I count routes that finish at `finish`, where a route may revisit any city, including the destination. The count is modulo `1,000,000,007`.

## Input

```
n
location[0] ... location[n-1]
start finish fuel
```

## Output

The number of valid routes modulo `1e9+7`.

## Samples

Input:
```
5
2 3 6 8 4
1 3 5
```
Output:
```
4
```

Input:
```
3
4 3 1
1 0 6
```
Output:
```
5
```

Input:
```
3
5 2 1
0 2 3
```
Output:
```
0
```

## Constraints

- `2 <= n <= 100`, positions up to `10^9`
- `1 <= fuel <= 200`

## Approach

I used memoized recursion over the state `(city, remaining fuel)`, with at most `100 × 201` states.

From a state, the route can stop right here if the city is the destination — that contributes one route. Then I try every other city whose travel cost fits in the remaining fuel and recurse with the reduced fuel. I sum all those counts and store the result in the memo table.

Because reaching the destination does not end the recursion, routes that pass through `finish` and leave again are still counted, which is what the problem allows. Memoization is essential: the same city can be reached many times with the same remaining fuel through different earlier paths.

I take the modulo on each addition and keep positions and fuel arithmetic in 64-bit integers.

## Complexity

Time: `O(n² · fuel)` — one transition per city pair per fuel amount, each computed once.

Space: `O(n · fuel)` for the memo table.

## Reference

- [LeetCode — Count All Possible Routes](https://leetcode.com/problems/count-all-possible-routes/)
