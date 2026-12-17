# Universal sections and a noncomputable mutual information maximum

Use the [balanced simulation](Transfer.md) on any of the closed cones of [Images](Images.md), with the same forms throughout. All entropy constraints in the facial description below are ordinary conditional mutual informations (CMIs) required to vanish. In a CMI each argument can denote a block of parties.

**Theorem.** For each dimension $d$ there are a fixed number $R$ of parties, a fixed finite list of CMIs, a fixed integer $C\ge2$ and fixed pairs of parties with mutual informations $Y_0,Y_1,\ldots,Y_{d+2}$ with the following property. On the face cut out by the vanishing CMIs normalize by $CY_0=1$. The fibers
$$
 CY_1=t,\quad CY_2=t^2
$$
project under $C(Y_3,\ldots,Y_{d+2})$ onto every closed convex subset of the unit cube as $t$ varies. For a set given by an enumeration of its open complement one can compute a rational $t$. The same results hold with the additional compactness bound $\sum_a h(a)\le R$.

### From prefix tests to a fixed compact relation

Use the direct construction of [Chen, *Universal linear images of entropy and rank cones*, Theorem 7 and Corollary 8](https://arxiv.org/pdf/2612.24922v1#page=18). We specify the parts needed for quantum inputs.

For any co-c.e. closed $P\subseteq[0,1]^p$, let a machine halt on word $w$ precisely if the corresponding closed dyadic cube misses $P$. Use simultaneous binary expansions, either choice allowed at a boundary. Search for finite covers by enumerated rational open boxes. Take one source and two identical targets at each execution step and a terminal zero test. Use the one-sided entry as mass $M_w$, plus coordinates $Z_w$ and nonnegative slacks. Impose by the stationary sums and reversible shifts in [Images](Images.md)
$$
 M_w=2\sum_b M_{wb},\quad Z_w=\sum_b(Z_{wb}+bM_{wb}),\quad
 0\le Z_w\le M_w\mathbf1 .
$$
At $\delta=0$ these equations are exact. On halting inputs, backward induction from the terminal test gives zero entry mass. For $M=M_\varnothing>0$ scale to $M=1$. At depth $n$ the weights $2^nM_w$ sum to one. The empty coordinates are the mean of the lower corners under these weights plus $\sum_{|w|=n}Z_w$, whose coordinates are at most $2^{-n}$. Every positively weighted cube meets $P$. Replacing each corner by such a point costs at most $2^{-n}$ more. Thus $Z_\varnothing\in\operatorname{conv}P$ by compactness. When $M=0$ all empty coordinates vanish.

### Reading the coordinates as mutual informations

Work on the logical labels using the tightened polymatroid $f$ in the simulation. Include $Z_0=M$ among the empty coordinates. At site zero let $B$ be the three frames and $E_j$ the corresponding three columns of empty evidence for coordinate $j$. With zero defect, frame independence and recovery of each column's evidence from its own frame give $Z_j=f(B\mid E_j)$. Indeed enlarging each frame by its own evidence preserves total correlation zero, and passing to evidence alone preserves it too.

Introduce labels $A_j$ satisfying
$$
 f(A_j\mid B)=0,\qquad I_f(A_j;E_j)=0,\qquad f(B\mid A_j E_j)=0.
$$
Then $f(A_j)=Z_j$. Introduce independent labels $W_1=A_0,W_2,\ldots,W_C$, meaning total correlation zero. For each $i>1$ adjoin $T_i$ so each pair among $W_1,W_i,T_i$ is independent and determines the third. The three pair entropies equal the joint one, giving equal singleton entropies. Require every old label to be determined by all $W_i$ together. Thus $f(\mathrm{all})=CM$.

For the reverse inclusion we use the **bounded lifts** of Chen's Theorem 7 and the padding construction in the proof of Corollary 8 as external results. Specifically each $x\in P$ has truncated linear models with defect divided by mass tending to zero, empty coordinates divided by mass tending to $x$, and total frame size bounded by an effective constant times mass. Empty evidence is coordinate projection, so the omitted frame coordinates serve as $A_j$. Choose $C$ strictly larger than the bound. Pad the frame coordinates to $C$ blocks of the size of $A_0$, keeping that block first. Use the remaining blocks for $W_i$ and their sums with the first for $T_i$. This works over each field and with fair bits. Only the individual point lifts are needed, so $P$ need not be convex.

Allocate at least two copies per label, including the auxiliary labels. Tighten using the **whole** physical register list and include all fibers in $e$. The path proof uses only the registers in its banks, and the centering works unchanged with the enlarged list. Every condition is a sum of CMIs equal to zero. Indeed a tightened conditional entropy on physical groups expands by the chain rule into terms
$$
 h(a\mid D)-h(a\mid N\setminus a)=I_h(a;N\setminus(D\cup\{a\})\mid D).
$$
Mutual informations of disjoint groups are unchanged by tightening. Total correlations split into mutual informations and each term of $e$ is a tightened conditional entropy. The sum of all the resulting CMIs exposes the required face. When $e=0$, any two distinct copies of $A_j$ have mutual information exactly $f(A_j)$ by the fiber bound. Use these pairs for $Y_j$.

Duplicating the linear witnesses makes $\mu=e=0$. Normalize by their total entropy or rank, so $CY_0=1$ and every singleton is at most one. Pass to a convergent subsequence using nonnegativity and subadditivity, which bound every coordinate by the sum of the singletons. The limit satisfies the exact conditions. Convex combinations give all of $\operatorname{conv}P$ in the output $C(Y_1,\ldots,Y_p)$. This proves the direct construction. The extra bound is useful for quantum inputs because local independent noise is invisible to balanced forms.

### Two marks for every closed set

Set $p=d+2$. Form one co-c.e. closed relation of points $(t,t^2,x)$ as follows.

* On a rescaled ternary Cantor set in $[2/3,1]$, use successive bits to select rational open boxes from a fixed list in the cube. Allow $x$ if it lies in none of the selected boxes.
* At $t_i=2^{-i-2}$ allow the complement of the open set listed by program $i$. At zero allow the whole cube.

The parameter set is effectively closed. Exclusion by a box is relatively open on a finite Cantor cylinder or an isolated tag, with rational separating intervals available effectively. Together with the open complement of the parabola graph these give a computable enumeration of the complement of the relation. Every closed set is obtained by some Cantor choice and every co-c.e. closed set has an effective tag. In a convex combination satisfying the prescribed two marks the variance in $t$ is zero. Hence the fiber gives exactly the convex hull at that parameter, including an empty fiber when appropriate. This proves the theorem.

### Penalties with no computable rate

Choose an undecidable computably enumerable set $A$ of positive integers and $\rho=1-\sum_{i\in A}4^{-i}$. It is right-c.e. and noncomputable. A sufficiently close approximation recovers successive digits since the tail after $i$ is at most $4^{-i}/3$. Apply the direct construction with $P=[0,\rho]$ and let $D$ be the sum of its ordinary CMI tests. Then the maximum of the single mutual information $Y_1$ on
$$
 D=0,\qquad CY_0=1
$$
is exactly $\rho/C$. This remains true with the compactness bound, or with $CY_0\le1$ in place of equality, by homogeneity and the zero-mass case. The value is on the closed cone. No attainment by one finite state is asserted.

On the compact domain $CY_0\le1,\ \sum_a h(a)\le R$ consider
$$
 p_n=\max_h (Y_1(h)-nD(h)).
$$
These values decrease to $\rho/C$ since maximizers have $D=O(1/n)$ and every limit point is feasible at zero defect. Each $p_n$ is uniformly left-c.e. using the dense sequences of [Images](Images.md) with both bounds strict. Scaling down before approximating shows density is retained. A computable modulus would therefore make $\rho/C$ left-c.e. as well, a contradiction. Even allowing arbitrary finite dimensions, no computable penalty schedule guarantees an error at most $2^{-k}$ for every requested $k$.

The noncomputable coordinate principle for classical entropy and ranks is due to [Chen, §6](https://arxiv.org/pdf/2612.24922v1#page=20). Here both the objective and the normalization are mutual informations, and the vanishing tests work on unrestricted quantum entropy vectors.
