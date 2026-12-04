# Day 3
The pen and paper came out today!

The whole idea for both parts is you can find every square by its top left corner. This fact allowed us to not have to keep track of the squares we had already visited. I was worried that part 2 would swap to a shape that would not allow us to take advantage of this fact. That did not turn out to be the case luckily. 

The original solve of this used a set of all of the positions. For part one I'd search each point with each one after it for every point in the row. These gave me distances, and it was trivial to find the other 2 corners, as they'd be at the same point straight down at the distance between the 2 found corners. 

## Optimization
The O(n) of this was a mess, I could not figure it out by hand:
Notation: N is the number of trees, W×H is the grid size, and kᵣ is the number of trees in row r.
|                 |	Time                     | Space |
| --------------- | ------------------------ | ----- |
| parseTreesToSet |	O(W·H)                   | O(N)  |
| part1 	        | O(Σ kᵣ²), at most O(N·W) | O(N)  |
| part2	          | O(N²)	                   | O(N)  |

The optimization that actually was most interesting this week was looking at the retrieval method of determining whether the space was tree or ground. Originally, it was using the same Set, but that would have to hash the position each lookup which turned out to be quite slow. Instead, I stored an array with a bool of whether a tree was in a certain spot (indexed by y*width+x). This made the lookup incredibly quick, and was a 10x improvement over the more expensive hash. It means that I am storing some extra data, but given its a boolean array, it's not actually that much extra storage to gain that incredible amount of performance. 
