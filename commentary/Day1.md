# Day 1 2026
Not a lot to talk about today. Fantastic to be back into it. Most of the difficulty came from shaking off the rust of doing array manipulation in Swift. 
one potential downside about this implementation, as iteration through a dictionary is random there's a chance that tied values would come out in swapped orders. This was not a factor in this input, but would be a simple `$0.value != $1.value ? $0.value > $1.value : $0.key < $1.key`. This would mean that it would fall back on the key rather than the value if they are tied, maintaining a stable sorted order. 


## Optimization
n=input lines
k=distinct values

Current solution is `O(n + k log k)`
We could further optimize that down to `O(n+k)` by iterating over the array of frequencies and storing the top or bottom 3, but K in this problem set is so incredibly small the gains from this optimization do not warrant the reduction in code legibility. 
