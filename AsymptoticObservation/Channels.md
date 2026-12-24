# A fixed rational channel with a noncomputable zero-error rate

## A transfer from column constraints

A finite-state channel assigns to each current state and input letter a probability distribution on the output letter and next state. We use a prescribed initial state, block codes without feedback, and no observation of the final state. Two input words are confusable if their sets of possible output words intersect. Write $`M_n`$ for the largest number of pairwise nonconfusable inputs of length $`n`$. The zero-error rate below is the limit of $`n^{-1}\log_2 M_n`$. Its existence is part of the result.

Let $`A`$ be a finite nonempty alphabet and let $`(P_i,Q_i)`$ be a finite nonempty list of pairs of maps on $`A`$ with finite ranges. They act on words coordinatewise. Call a set of words admissible if for all its members $`x,y`$ and every $`i`$,
```math
 P_i(x)=P_i(y)\quad\Longrightarrow\quad Q_i(x)=Q_i(y).
```
Write $`W_n`$ for the maximum size of such a set in $`A^n`$. Write $`D_n`$ for the maximum size of a set on which every $`P_i`$ separately is injective. Both size sequences start at one and $`D_n\le W_n`$. Concatenation gives $`W_{j+k}\ge W_jW_k`$, so
```math
 R=\lim_{n\to\infty}\frac{\log_2 W_n}{n}
 =\sup_{n\ge1}\frac{\log_2 W_n}{n}.
```

**Theorem 1.** There is a rational finite-state channel on input alphabet $`A\cup\{*\}`$ for which
```math
 M_n=D_n+\sum_{j=0}^{n-1}W_j,\qquad
 \lim_{n\to\infty}\frac{\log_2 M_n}{n}=R.
```
For every current state and every input, the marginal law of the next state is the same uniform distribution on all states. For deterministic input words, the successive states after initialization are therefore independent and uniform. The outputs depend on the transitions. The channel has memory.

### The ordinary moves

Use a start state $`S`$, active states $`(i,b,d)`$ with $`b,d\in\{0,1\}`$, and two states $`L_0,L_1`$. The bit $`b`$ is an index into an ordered pair. The bit $`d`$ records whether a disagreement has already occurred. Keep output types disjoint.

* On a data letter $`a\in A`$ in state $`S`$, choose $`i,b`$ and an ordered pair $`(a_0,a_1)`$ in $`A^2`$ with $`a_b=a`$ and $`P_i(a_0)=P_i(a_1)`$. Output the data tag $`(i,a_0,a_1)`$ and enter $`(i,b,[Q_i(a_0)\ne Q_i(a_1)])`$.
* In an active state on data, use the same rule keeping $`i,b`$ fixed, and replace $`d`$ by its logical disjunction with the new disagreement bit.
* On $`*`$ from an active state output a terminal tag. If $`d=1`$ use a common tag, and otherwise use a distinct tag displaying $`b`$. From $`S`$ on $`*`$ use its own terminal tag. In all cases either $`L_0`$ or $`L_1`$ may be chosen as the next state independently of the tag.
* In $`L_b`$, output a tail tag consisting of an arbitrary ordered pair of input symbols with the actual input in position $`b`$, staying in $`L_b`$. Here $`*`$ is allowed in either position.

For the moment allow just these moves. For each input word, distinguish the position of its first $`*`$ or its absence. Different such classes cannot be confusable. At the first position of disagreement about termination one output must be a data tag and the other a terminal tag.

In a class with $`j`$ data letters before the first $`*`$, two words with identical data prefixes are confusable. Use identical choices until the terminal tag, choose opposite tail states and pair the two suffixes letter by letter. For distinct data prefixes with common output, the data tags force a common index $`i`$ and opposite roles $`b`$ throughout, since a fixed common role would reproduce the same letters. Thus the entire $`P_i`$ columns agree. The terminal tags can agree exactly when the $`Q_i`$ columns differ somewhere. Conversely any such conflict supplies the common ordered pairs throughout the prefix, a common terminal tag and arbitrary paired tails. This class has code size exactly $`W_j`$, by taking one representative per chosen prefix.

In the class without $`*`$ there is no check of $`d`$. Two distinct words are confusable exactly when some $`P_i`$ columns agree, giving the term $`D_n`$.

### Making every state transition positive

Let the total number of states be $`s`$. At each state and input distribute probability $`1/(2s)`$ in total uniformly among the allowed ordinary moves. For every possible next state $`t`$, supply a new output tag recording the old state, the input and $`t`$. Give this move probability $`1/s`$ minus the mass of ordinary moves to $`t`$. These positive rational probabilities make the next state uniform. Every ordinary path remains possible.

The additional tags create no new confusable pairs. Consider two paths with a common output. Until the first common terminal or the first new tag they follow ordinary data moves. If a new tag occurs first, the old states at that tag agree. During the preceding stretch a common index and role therefore force identical data, and the new tag itself forces equal inputs and equal next states. More generally, from a common active or tail state the ordinary output determines each input until a terminal or the next new tag. From a common start state the only way to obtain different data before either event is to use opposite roles, which then preclude a common new tag before termination.

In particular, through each new tag preceding the first occurrence of $`*`$ in either word the entire prefixes agree. If the tag itself reads $`*`$, the first terminal positions and preceding data coincide. If after the last such tag the states are a common tail state, the inputs must remain equal through the first $`*`$ or the end, since the role is shared. In a common active state the same conclusion holds up to the first terminal. In a common start state, the remaining ordinary data stretch gives exactly the previous column test. Its result is unchanged by the identical earlier prefix. In all cases the original moves already allowed the collision, regardless of any suffix after the first common $`*`$. This proves the exact formula. Finally
```math
 W_{n-1}\le M_n\le(n+1)2^{nR}
```
gives the limit.

The initialization matters. For example, allowing arbitrary unknown initial tail states would let opposite tail roles confuse every pair of words.

## Arbitrarily long invisible windows

**Theorem 2.** Fix any $`k\ge1`$. There is another channel with the same rate, rational transitions and independent uniform states after initialization, with the following properties for every deterministic input word.

* Its outputs are one-dependent. Two sets of output positions at mutual distance at least two carry independent random vectors.
* For any fixed set of positions containing no full run of $`k+1`$ consecutive positions, the joint law of the observed outputs is independent of the entire input word.
* Its largest zero-error code at length $`n`$ has size $`M_{\max(0,n-k)}`$.

To see one-dependence in general under the uniform transition condition, first sample the successive states independently and uniformly. At each step sample the output conditional on the adjacent states and the fixed input, with independent randomness at different steps. Sets of positions separated by at least two depend on disjoint random variables.

Embed the output alphabet of Theorem 1 in a finite cyclic group $`H`$, and denote the source output at time $`t`$ by $`T_t`$. At every step adjoin $`k`$ fresh independent uniform elements $`u_{t,0},\ldots,u_{t,k-1}`$ of $`H`$ to the new state, independently of the full source process. The initial elements $`u_{0,j}`$ are zero. At time $`t`$ emit the vector with $`k+1`$ components
```math
 T_t+u_{t,0},\qquad
 (u_{t,j}-u_{t-1,j-1})_{1\le j<k},\qquad
 -u_{t-1,k-1}.
```
The old state and its pads suffice. The new state law is uniform on the product.

For each $`t\ge1`$ read component $`j`$ at time $`t+j`$ for $`0\le j\le k`$, numbering from zero. The sum is $`T_t`$. Conditionally on the source process this diagonal is uniform on all tuples with that sum. The first $`k`$ entries determine the $`k`$ pads bijectively. Every proper subset of its coordinates is therefore uniform with law independent of $`T_t`$. Different diagonals use disjoint pads. The partial diagonals at the left boundary use only pads and the fixed initial zeros, independently of the source and the other diagonals. A diagonal cut off at the right can be treated as a proper projection of the full diagonal by extending the input arbitrarily. This proves invisibility for the stated observation sets.

At length $`n`$ the complete diagonals decode exactly the first $`\max(0,n-k)`$ source outputs. Conditional on those outputs the joint law of the observed vectors is determined by them alone, by the diagonal description. Hence two inputs are confusable exactly when their source prefixes of this length are confusable. This proves the code-size identity and the equality of rates.

## Two variations

**Unifilar channels.** There is also a version with the same exact $`M_n`$ in which the next state is a function of the current state, input and output, and every step resets to the start with probability at least $`1/2`$. This variant need not have uniform next states.

Use just the ordinary moves and keep the nonempty set of possible old states given the past input and output, initially $`\{S\}`$. For a given input allow every possible output and pass to the set of all successors compatible with it. Give these outputs equal probabilities totaling $`1/2`$. With probability $`1/2`$ emit a separate tag containing the current set and input and reset to $`\{S\}`$. Without reset tags the possible output words are unchanged, by induction on prefixes. Before the first $`*`$, two differing data strings with identical ordinary outputs since the last reset have disjoint state sets. Indeed, at a differing letter the common ordered pair forces opposite roles, and these roles persist. Thus equal reset tags before or at the first $`*`$ require identical input prefixes. The same argument with the final stretch as in Theorem 1 proves the formula. Restricting to reachable sets gives a strongly connected state graph with a loop at the start.

**Binary input and output.** For some positive integer $`h`$ there is a rational channel with binary input, binary output and zero-error rate $`R/h`$. The initial state is again prescribed. This version has no required mixing property.

Choose $`h`$ large enough for a surjection of binary $`h`$-blocks onto the input alphabet of Theorem 1 and an injection of its output alphabet into binary $`h`$-blocks. Process consecutive blocks, transmitting a fixed string in the first block and thereafter the encoded output of the preceding block while collecting the current input. At the end of each block the channel samples one transition on the decoded input. All required buffers are finite. At length $`(n+1)h`$ the possible outputs record precisely the first $`n`$ source outputs, so the optimum equals $`M_n`$. The lower bound chooses a representative for each of the $`n`$ input symbols and appends a fixed block. For the upper bound, a common possible output on the first $`n`$ decoded symbols gives a common binary output regardless of the last block. Monotonicity of code size in block length proves the limit between block boundaries. The set-of-states construction without reset tags also makes this binary channel unifilar if desired.

## Application to repeated games

Consider a finite classical multiplayer game with independent uniform questions, $`B`$ joint question tuples and a nonempty set $`A`$ of accepting question-answer tuples. Use $`P_i`$ for player $`i`$'s question and $`Q_i`$ for that player's answer. If $`v_n`$ denotes the optimal probability of winning all $`n`$ rounds in parallel, then
```math
 W_n=B^n v_n.
```
Indeed deterministic strategies suffice by fixing random coins. Each winning tuple of question strings gives one accepting word, and the player's answer depends only on that player's question string. Conversely the column constraints define a partial strategy for each player which extends arbitrarily on unused strings. Two members with the same joint questions would have identical answers, so each member contributes a different win.

Consequently, if the parallel repetition exponent is $`E=\lim_n -n^{-1}\log_2 v_n`$, the channel rate in Theorem 1 is exactly
```math
 R=\log_2 B-E.
```

**Corollary 3, using a preprint theorem.** [Goel, Theorem 1.1](https://hexagonmath.org/pdf/2612.03670v1#page=2) asserts existence of a fixed game with independent binary questions and answers and exponent of Turing degree $`\mathbf 0'`$. Applying that theorem, each of the channel classes above contains a single fixed rational example whose zero-error rate has the Turing degree of the halting problem. Indeed $`\log_2 B`$ is an integer and the binary conversion divides by a known positive integer. The game result is an external input to this conclusion. The transfer itself does not require it.

The unrestricted strategies in [Goel, Theorem 1.2 and Corollary 1.4](https://hexagonmath.org/pdf/2612.03670v1#page=2) also give uniform consequences for the uniform-state and the resetting unifilar versions. Approximating the rate to any fixed positive rational additive error on all such instances computes the halting problem, by subtracting the answer from the known integer $`\log_2 B`$. Conversely a halting oracle computes the rate on these instances from their finite column descriptions, since $`R`$ is a bounded supremum of uniformly approximable numbers. Even given just the channel and the promise of the exact size formula of Theorem 1, one can use
```math
 R=\sup_{n\ge1}\frac{\log_2 M_n-\log_2(n+1)}{n}.
```
The upper estimate on $`M_n`$ and convergence prove this equality, and rational transitions make every finite confusability relation decidable. No fixed-error claim is made after the variable binary block scaling.

For comparison, [Boche, Schaefer and Poor](https://arxiv.org/abs/2008.13270) study computability of the usual finite-state channel capacity as a function of channel data. Here the criterion is zero error and the fixed example uses only rational transitions.

The power operation matters. The active role remembers one common column through the data, and the disagreement bit accumulates a condition over the whole block. An ordinary strong power of a finite confusability graph tests pairs separately at each position. Uniform next-state marginals do not remove the dependence of the outputs on the transitions. This proof gives no ordinary finite graph of noncomputable Shannon capacity.
