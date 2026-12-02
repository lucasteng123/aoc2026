# Day 2
Fun one, part 2 was fairly complex, but more an exercise in ensuring test cases really cover all of the potential outcomes. There was a greedy formula that works on a lot of them, but breaks when an input has no `O` in it

## Complexity

Part 1 I got to O(n) time and O(1) memory. The `.lazy` is great for that as it doesn't actually generate a temporary array, instead building the index as needed. 

Part 2 as written we are at O(n) and O(n). With the below it could go to O(1) / O(1) but would require assumptions about the input. 



Greedy order: 
> 6n-5

If the input containes an `O` you can get the correct answer with the above formula. The 6n (where n is the amount of characters in the input) counts the maximum you could get, then the -5 will account for the losses as you are stepping backwards through the order. The order will always be optimal at r, then the remaining colours in reverse order. each step to a new colour loses 1 from the first occurence of that letter. 
