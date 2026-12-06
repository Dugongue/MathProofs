# The complete cycle spectrum of the four-sided pancake graphs

For every $n\ge3$, the undirected four-sided pancake graph $P_4(n)$ contains a simple cycle of each even length from $4$ through $4^n n!$, and of each odd length from $9$ through $4^n n!-1$. These are all its cycle lengths. A positive length $j$ in a flip word denotes reversing the first $j$ pancakes and incrementing their colors modulo $4$. A negative length reverses them and decrements their colors.

## Two pancakes

On two pancakes there is a cycle of each even length from $4$ through $32$ containing a length-one edge, and a cycle of each of those lengths containing a length-two edge. The length-four cycles come from repeating the corresponding single move four times. For the next five lengths the following words each contain both edge types. They are read from $(1^0,2^0)$ and are checked by applying the stated flip rule.

| Length | Word |
| ---: | --- |
| 6 | $(1,1,2,1,1,2)$ |
| 8 | $(1,1,1,2,2,1,2,2)$ |
| 10 | $(1,1,1,2,1,1,-2,-1,2,2)$ |
| 12 | $(1,1,1,2,1,1,1,2,1,2,1,2)$ |
| 14 | $(1,1,1,2,1,1,1,2,1,1,1,2,-1,-2)$ |

For the remaining lengths, start with the Hamilton cycle $(r_1^3r_2)^8$. Each of its eight blocks visits one fixed-bottom layer by making three length-one moves before exiting via $r_2$. Inside any chosen block one can replace the three length-one moves by a single decrementing length-one move with the same endpoints. Shortening an arbitrary number of blocks gives every even length from $16$ through $32$, with both edge types.

## Odd lengths on three pancakes

The nine-cycle
$$
W=(1,2,1,-3,1,2,-3,2,-3)
$$
starting at $(1^0,2^0,3^0)$ visits the layer with bottom $1^1$ just in two consecutive vertices $(2^0,3^0,1^1)$ and $(3^1,2^1,1^1)$ joined by a length-two move. Replace their edge by the complementary path of any aligned two-pancake cycle of length $4,6,\ldots,32$. This is simple since the rest of $W$ stays outside that layer. Together with $W$, the lengths are all odds from $9$ through $39$.

For larger lengths, use the spanning layer traversal and its two modifications from the construction of a cycle missing one vertex. Explicitly, start at $(3^0,1^1,2^1)$ with the word $(2,-3)^{12}$, replace its first four moves by $(-1,3,-1,-2,-1)$, and replace its following move $2$ by $(3,-1,-1,3,-2)$. This is a simple cycle of length $29$. Ten ordinary layers each contain a single internal edge in this cycle. The layer with bottom $3^0$ contains six vertices split between two path portions. The layer with bottom $1^1$ contains a three-vertex path of two decrementing length-one moves.

Each ordinary layer can retain its edge or expand it by a complementary path around a two-pancake cycle containing an edge of the same length. An edge of either chosen direction can be aligned by relabeling, shifting colors separately for each label, and reversing the cycle if necessary. The allowed increase in a single layer is any even number from $0$ through $30$. The ten independent changes give every even increase from $0$ through $300$. Thus the constructed lengths run through every odd integer from $29$ through $329$.

We can also fill the two exceptional layers using the path constructions for the cycle missing one vertex. In the bottom-$3^0$ layer, the two disjoint paths cover all $32$ vertices while maintaining the same two endpoint pairs. In the bottom-$1^1$ layer, the complementary Hamilton path covers $31$ vertices while keeping the original endpoints. This increases the length by $(32-6)+(31-3)=54$. Including the ordinary-layer choices gives every odd length from $83$ through $383$. The three intervals overlap and cover every odd from $9$ through $383$.

## The layer induction

Let $n\ge3$, $B=4n$, $S=4^{n-1}(n-1)!$, and $T=4^{n-2}(n-2)!$. The simple cycle $(r_{n-1}r_n^{-1})^B$ visits all $B$ layers, using two vertices in each joined by a length-$(n-1)$ edge. Each pair of moves rotates the bottom pancake to the top with its color decremented and leaves the other colors fixed. This cycles through all possible colored bottom pancakes. Any cycle in a layer of length greater than $T$ uses a length-$(n-1)$ edge, since without such a move it stays in a fixed-bottom sublayer of size $T$. We may align that edge to the internal edge of the layer cycle. Replacing the internal edge by the complementary path of a cycle of length $s$ adds $s-2$ to the length.

First induct on $n$ for the even lengths, using the two-pancake base. Lengths up to $S$ occur inside a single layer. The induction hypothesis supplies every even cycle length in $[T+2,S]$ in each layer. Choosing exactly $q$ layers to expand, for $1\le q\le B$, yields every even length in
$$
[\,2B+qT,\ 2B+q(S-2)\,].
$$
The intervals for successive $q$ overlap on the even lattice or are adjacent on it, because $(q+1)T\le q(S-2)+2$ and $S\ge2T$. The first starts at $2B+T\le S+2$ and the last ends at $BS$. This proves the even part for all $n\ge3$.

For odd lengths, take the three-pancake base and induct for $n\ge4$. Lengths up to $S-1$ occur inside a layer. In one layer choose an odd cycle of any length in $[T+1,S-1]$, and in exactly $q$ other layers choose even cycles in $[T+2,S]$, where $0\le q\le B-1$. This yields every odd length in
$$
[\,2B+(q+1)T-1,\ 2B+S-3+q(S-2)\,].
$$
The adjacent intervals meet or have consecutive endpoints on the odd lattice, because $2T\le S+q(S-2-T)$. The first begins at $2B+T-1\le S+1$ and the last ends at $BS-1$. These inequalities follow from $S=4(n-1)T$ and $T\ge4$. This proves the odd part.

There are no triangles or odd cycles of length $5$ or $7$. Reducing the colors modulo $2$ takes all edges to burnt pancake edges, so any such cycle would give an odd closed walk of the same length in a graph of girth $8$. Splitting an odd closed walk at repeated vertices produces an odd simple cycle of no greater length. [Compeau, Theorem 10](https://doi.org/10.1016/j.dam.2011.06.013)

Blanco and Buehrle proved even pancyclicity for the four-sided graphs and reported finding no odd cycles for their even-color cases. The four-sided odd spectrum is the additional conclusion here. [Blanco and Buehrle, §1.1 and Theorem 6.5](https://arxiv.org/abs/2204.10494v3)
