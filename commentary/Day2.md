# Day 2
Fun one, part 2 was fairly complex, but more an exercise in ensuring test cases really cover all of the potential outcomes. There was a greedy formula that works on a lot of them, but breaks when an input has no `O` in it

## Complexity

Part 1 I got to O(n) time and O(1) memory. The `.lazy` is great for that as it doesn't actually generate a temporary array, instead building the index as needed. 

Part 2 as written we are at O(n) and O(n). With the below it could go to O(1) / O(1) but would require assumptions about the input. 

For part 2 as mentioned before, if your input contains every letter you can just do this greedy order from below:

Greedy order: use up red, then step backwards round the cycle (v, b, g, y, o). Every step costs 6 except the jump into each new colour, which loses one per position skipped. Total loss = how far back the last colour is, so any input containing 'o' gives 6n - 5. Two of the examples have no 'o', so this builds the greedy order and measures it instead.