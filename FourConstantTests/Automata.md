# How far a finite automaton must overshoot walk growth

Let $d\ge2$ and use the $2d$ signed unit vectors as letters. Write $\mu$ for the connective constant of $\mathbb Z^d$. For a language $L$ write $\lambda(L)=\limsup_n |L\cap\Sigma^n|^{1/n}$, counting distinct words regardless of the number of accepting paths.

A bridge starts at a strict minimum of the first coordinate and ends at a maximum. Put
$$
 g(D)=\frac1D\log\left(1+\frac{(2d)^{-D}}D\right).
$$

**Theorem 1.** Suppose a nondeterministic finite automaton with $s\ge1$ states accepts every bridge. Set
$$
 r=\lfloor\log_2 s\rfloor+1,\qquad D=2(s-1)+12r+6 .
$$
Then
$$
 \log\lambda(L)-\log\mu\ge g(D)>0 .
$$
The automaton may have arbitrary ambiguity. It need not accept all simple walks. In particular no fixed regular language containing the bridges gives the exact exponential rate.

Let $\lambda_R$ denote growth when returns at positive lags at most $R$ are forbidden, with $R\ge1$. Put $q=2\lfloor R/2\rfloor+2$ if $R\ge2$, and $q=4$ if $R=1$.

**Theorem 2.** For $R\ge2$,
$$
 \log\lambda_R-\log\lambda_q\ge g(2(R^2+R)+q+R).
$$
For every $R\ge1$,
$$
 \log\lambda_R-\log\mu\ge g(2(3^d(R+1)+R)+q+R).
$$
Thus for fixed dimension the latter gap has a lower bound exponential in the negative memory length, even though the natural automaton may have exponentially many states. Parity gives $\lambda_{2k}=\lambda_{2k+1}$ and the lag-two exclusion already removes immediate reversal.

This addresses the limitations of an upper bound method for the square and cubic lattices. See [finite automata for square walks](https://arxiv.org/abs/2211.16146), [the Hexagon upper bound](https://hexagonmath.org/2611.00474v1), [the language of self-avoiding walks](https://arxiv.org/abs/1903.02368), and [the symbolic dynamics of bi-infinite walks](https://arxiv.org/abs/2402.13944). The issue here is strict separation in growth even for a larger accepted language. The estimates are coarse. For a different regime see [spread-out walks in high dimensions](https://arxiv.org/abs/2306.13936).

## 1. An insertion bound for distinct words

Suppose a base family of words has upper exponential rate $\beta>1$. Each base word of length $n$ can be read along some path in a labeled graph. At the beginning of each consecutive full block of $D$ letters, suppose the current state admits a closed detour of length at most $D$ containing a forbidden factor. The base words contain no forbidden factor. Require the resulting words with arbitrary choices of these insertions to belong to $L$. It suffices if a fixed prefix and suffix depending only on the initial and final states must be attached to obtain acceptance, with finitely many possible pairs.

Then $\log\lambda(L)\ge\log\beta+g(D)$. To prove it, fix one reading and one detour per slot for each base word. Give an output before attaching its ends the weight $z^{\text{length}}$, with $0<z<1/\lambda(L)$. Include a factor $1/D$ for each inserted detour. The total contribution from each base word is at least
$$
 z^n (1+z^D/D)^{\lfloor n/D\rfloor}.
$$
For a given output and fixed $n$, inspect the next $D$ letters at each slot. They contain a forbidden factor precisely if a detour was inserted. If so, branch over at most $D$ possible lengths, skipping the proposed detour before reading the original block. Each branch costs $1/D$, so total branch weight never increases. After the full blocks read the known remainder. The recovered word and insertion slots determine the input. Thus the total contribution to this output is at most its weight. The argument uses no ability to reconstruct the automaton states.

The sum over possible outputs is finite by the growth assumption. Attaching one of finitely many pairs of ends changes this assertion by at most a finite factor, since each fixed attachment is injective. Taking $n$th roots along a subsequence realizing $\beta$, then $z\uparrow1/\lambda(L)$, proves the bound since $\beta\le\lambda(L)\le2d$.

## 2. A short collision in a single component

Eliminate silent transitions by taking their closures without adding states. Trim away states not lying on any accepting path. There is a strongly connected component in which every bridge occurs as a path label. Otherwise pick one missing bridge per component, concatenate them, and repeat this list $s$ times. The result is a bridge because bridges concatenate. In an accepting path at most $s-1$ edges move between components. At least one entire list is internal to a component, a contradiction.

Use two coordinate directions east and north and their opposites west and south. Starting with one east step, take $r$ blocks indexed by a binary string. For zero take four east steps, and for one take east, north, east, south, east, east. This traces a lower lane. In each block its two potential raised vertices have horizontal offsets one and two from the start of the block.

Go east twice, north twice and west twice. Return over the same blocks in reverse order along the upper lane of height two. For zero take west, west, south, west, north, west. For one take four west steps. Finish by going north twice and east $4r+4$ steps. These words are bridges. In each block exactly one lane visits the two intermediate sites at height one. Turns at the far right lie beyond the two lanes except at their endpoints. The final run is above both lanes.

Choose one reading in the component of each word. Since $2^r>s$, two readings agree in state immediately after the lower lane. There is an index at which one string has one and the other has zero. Follow the first lower lane and the second return. This repeats a site. From the start of the lower lane to the end of the return the resulting factor has length at most $12r+6$. It occurs inside the component, so from any state there we can visit its start, read it and return to that state in at most $D$ steps.

Apply Section 1 to bridges read inside this component with non-simple factors forbidden. Fixed access and exit paths are available by trimming. The bridge growth rate is $\mu$ by the Hammersley–Welsh unfolding argument recalled in [Section 5 of the counting paper](Separator.md). This proves Theorem 1.

## 3. Changing the memory length

Use the graph of simple $R$-step suffixes. A transition appends a letter and drops the oldest one, requiring the new suffix to be simple. Thus every factor of length at most $R$ is simple. Reversing a path and negating the letters reverses the underlying physical trajectory. In the suffix graph the reversed transitions append the reversed negations of the letters that dropped off.

At the state of $R$ consecutive east steps one can travel round a rectangle of sides $q/2-1,1$ in directions east, north, west, south, then take $R$ east steps. This returns to the straight state and contains a return of length $q$. Within the rectangle the only repeat up to closure is that return. The incoming straight part lies to its west and the outgoing one first retraces the bottom side after lag $q$. Thus no positive lag at most $R$ repeats a vertex.

Suppose a state lies on a bi-infinite path in the graph. It can reach the straight east state within $R^2+R$ steps for $R\ge2$. Follow the path forward until the current first coordinate is a maximum or minimum among the last $R$ vertices including the current one, ties allowed. At a maximum the next east step is legal since all older vertices are forgotten. Continue east for $R$ steps. At a minimum take $R$ steps each west, north and east in order. This is legal because each turn follows a full straight run.

For the time bound, if the initial position is not already extremal, the initial range is at most $R-1$. Until an extreme occurs each new coordinate is strictly between the current window bounds (or is an extreme in the new window). Thus after each $R$ steps without stopping the range drops by at least two. The stop occurs by $R\lceil(R-1)/2\rceil$. For $R\ge4$ this plus $3R$ is at most $R^2+R$. For $R=3$ the same inequality holds and for $R=2$ we stop immediately. By reversing and using the analogous westward target, the straight east state can also reach the given state in that bound.

Use as base words the labels in a strongly connected component of the $q$-suffix graph with growth $\lambda_q$. Such a component exists by the block triangular adjacency matrix and the spectral radius formula. Path counts and word counts differ by at most the number of states, since a starting state and the letters determine the path. Reading a length-$n$ walk from scratch loses only the first $q$ letters in this representation. Paths in the chosen component extend both ways. Project their suffixes to the $R$-graph, where we have just constructed detours with a forbidden return of length $q$. Section 1 proves the first inequality of Theorem 2.

## 4. A shorter escape for genuine walks

Let $A$ be a finite connected set of lattice points. If $y$ is an exterior neighbor in the infinite component of the complement, there is a nearest-neighbor path in the complement from $y$ to an east neighbor of an easternmost point of $A$, using at most $3^d|A|$ vertices. We include the geometric details since diagonal adjacency alone would not justify an escape by unit steps. For related boundary connectivity principles see [Timár](https://arxiv.org/abs/0711.1713).

Use the grid of mesh $1/4$. Thicken $A$ by all fine vertices at sup distance at most $3/4$, then fill the finite complementary components. This gives a finite connected set with connected exterior. A coarse lattice edge disjoint from $A$ with endpoints outside $A$ stays at sup distance at least one from $A$, since the points of $A$ are integral. Thus $y$ and the chosen eastern neighbor remain outside. Each is an exterior endpoint of a cut edge in the fine grid, by stepping a quarter unit toward the neighboring site of $A$.

All cut edges are connected by the relation of belonging to a common elementary square. Indeed each square has an even number of cut edges, all in one class if present. Thus a closed path meets each class evenly, since interchanging consecutive perpendicular steps sweeps a square and backtracks cancel. These moves reduce any closed grid word to the empty word. Any two cut edges can be joined into a closed walk using inside and outside paths, so they belong to the same class.

No fine square can have a checkerboard of inside and outside corners. At the ends of a cut edge the inside vertex belongs to the original thickening, since an added hole has no exterior neighbor. In a checkerboard, a thickening cube covering one inside corner must exclude both adjacent corners. Along either varying axis its face must therefore lie at that inside corner. The opposite inside corner requires the opposite face of another cube one fine step away. Their centers would differ by seven fine steps on that axis, impossible for coarse centers.

Consequently the exterior endpoints on each such square connect on the exterior through at most two edges of that square. All fine vertices used have distance at most $5/4$ from $A$. Round each coordinate to its nearest integer with a fixed tie rule. Consecutive points agree or become nearest neighbors. None rounds into $A$, and all rounded vertices are within sup distance one of $A$ by integrality. Erasing loops proves the claim.

Now use ordinary bridges as base words and extend them indefinitely at either end by straight steps. At a slot the last $R+1$ vertices form $A$. The first future vertex $y$ is in its infinite exterior, by simplicity of the extended path. Take the escape just proved, beginning with the step to $y$, then continue east for $R$ steps from the eastern neighbor. The resulting trajectory from the suffix is simple and costs at most $3^d(R+1)+R$ steps. Reversing the extended walk gives the return connector as before. Insert the rectangular detour between the connectors and apply Section 1. This proves the second inequality of Theorem 2.

The estimates obstruct exact recovery by the indicated languages. They do not exclude algebraic values for $\mu$ or apply to arbitrary weighted matrix identities.
