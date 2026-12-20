# A clause-by-clause proof of a constant border-rank gap

## Statement and comparison

We give a short route from a bounded-occurrence satisfiability gap to an **exact affirmative tensor rank**. The additive rank defect is exactly the minimum number of unsatisfied clauses. It also survives a distributed linear erasure problem with a known rescaling.

The tensor construction and its common-subspace argument are due to [D. Ganz, *Constant-factor hardness of complex tensor border rank*, Theorems 2.3 and 3.1](https://hexagonmath.org/pdf/2612.02657v1#page=10). The alternative here concerns the gap transfer. Instead of the matching source of [Theorem 10.4](https://hexagonmath.org/pdf/2612.02657v1#page=41), use the graph of literal occurrences directly. This proves the qualitative exact-positive constant gap with maximum graph degree six instead of twelve. It does **not** recover the explicit factor approaching $250/249$ or the relative Frobenius ball in Theorem 1.1. The erasure result below concerns low-dimensional label errors.

Let $\eta>0$ be a constant from [Feige, Proposition 2, MAX 3SAT-5](https://thibaut.horel.org/submodularity/papers/feige1998.pdf#page=7). It is NP-hard to distinguish satisfiability from at least $\eta m$ unavoidable failures among $m$ clauses with three distinct variables per clause and five occurrences per variable. Reducing $\eta$ if necessary, take it rational.

**Theorem.** It is NP-hard on fully specified binary three-tensors to distinguish rank exactly $r$ from border cactus rank at least $(1+5\eta/43)r$ over $\mathbb C$. Every third-mode slice has three ones. Ordinary rank, cactus rank, border rank and border cactus rank coincide on both sides. The threshold can be read from the dimensions.

## Proof

Make a triangle of three private vertices for each clause, one for each literal occurrence. Connect occurrences of opposite literals of the same variable. An independent set chooses at most one occurrence per clause and extends to an assignment making all chosen literals true. Conversely an assignment permits the choice of one true literal per satisfied clause. Thus for $u$ the minimum number of failures, the independence number is $m-u$. Every degree is at most $2+4=6$. With $p$ positive occurrences a variable contributes $p(5-p)\le6$ edges. Consequently the edge count $h$ satisfies
$$
 h\le 3m+6(3m/5)=33m/5 .
$$

Use one first-mode basis vector $e_v$ per occurrence, one second-mode vector $f_i$ per edge and an extra $z$, and one third-mode vector $c_i$ per edge. For arbitrarily ordered endpoints $a_i,b_i$ put
$$
 T=\sum_i\big((e_{a_i}+e_{b_i})\otimes f_i+
                      e_{b_i}\otimes z\big)\otimes c_i .
$$
All four ranks equal
$$
 h+2m+u. \tag{1}
$$
Indeed the complement of a maximum independent set is a cover of size $2m+u$. Give each edge a covering endpoint. If it is $b_i$, retain the displayed simple first term and the correction $e_{b_i}\otimes z$. If it is $a_i$, use right factor $f_i+z$ instead and correction $-e_{a_i}\otimes z$. Collect corrections by vertex to get the ordinary upper bound.

Here is the full limiting argument for the reverse inequality. A tensor in the span of a finite subscheme of length $q$ of the Segre variety has a representation
$$
 (x,y,t)\longmapsto \lambda(A(x)B(y)C(t))
$$
in a commutative algebra of dimension $q$. Choose in each factor a linear form nonzero on the finite support. Trivializing by these forms identifies the restrictions with elements of the coordinate algebra of the scheme. Membership in the span means vanishing on the kernel of restriction of trilinear forms. Extend the resulting functional on the image to the algebra. Border cactus rank permits limits of such representations. Over $\mathbb C$ one can use Euclidean limits since the representations are parametrized by the polynomial conditions of commutative unital algebra structures and arbitrary linear maps, with constructible image. Conversely such a representation gives a limit of spans of schemes of length at most $q$ when necessary for this closure assertion. Indeed perturb each slot map so that some evaluation is a unit in the algebra. The three maps then define a morphism from its spectrum into the product of projective spaces. Its scheme-theoretic image has length at most $q$, and any trilinear form vanishing on that image evaluates to zero under the functional.

Suppose the budget is $h+k$ with $k<3m$, necessarily $k\ge0$ by contraction at $\mathbf1$ and matrix rank closedness. In each approximant the matrix pencil from contracting $x$ in the first slot factors as
$$
 \binom{P}{p}D(x)C_0
$$
where $P$ has $h$ rows, $p$ is one row, and $D(x)$ is multiplication by $A(x)$. Perturb by a small scalar linear form times the unit to make $D(\mathbf1)$ invertible, keeping the tensor approximation arbitrarily close. Absorb this reference value into $C_0$, leaving commuting $D(x)$ with $D(\mathbf1)=I$. Normalize the top block at $\mathbf1$ to identity and clear the bottom there by row operations. These operations converge since the target top block there is $2I$. Then $PC_0=I$ and $pC_0=0$.

Write $M(x),w(x)$ for the normalized top and bottom. Since $I-C_0P$ has rank at most $k$, the kernel of $x\mapsto pD(x)(I-C_0P)$ contains a $(3m-k)$-plane. There $pD(x)=w(x)P$, so commutativity implies $w(x)M(y)=w(y)M(x)$ on pairs from this plane. Take a Grassmannian limit of the planes. In the target the entries of the diagonal top and bottom row are respectively $(x_{a_i}+x_{b_i})/2$ and $(x_{b_i}-x_{a_i})/2$. Hence on the limiting plane
$$
 x_{a_i}y_{b_i}=x_{b_i}y_{a_i}
$$
for every edge. Choose a basis for the dual plane from the restricted coordinate forms. The corresponding $3m-k$ vertices are independent, giving $3m-k\le m-u$. This proves (1). Larger $k$ are automatic.

Now take $r=h+2m\le43m/5$. Equation (1) gives the asserted gap. The formula uses just the two input dimensions $3m$ and $h$. $\square$

## Exact loss under distributed erasures

Give each of the three spaces an extra label factor $K^D$ over $K=\mathbb C$. For $D$ formulas of the above type, possibly different, write
$$
 Y=\sum_{i=1}^D e_i\otimes e_i\otimes e_i\otimes T_i ,
$$
grouping each label with its payload. Pad payloads by zeros to common dimensions if necessary. Let $r_i=h_i+2m_i$ and $u_i$ be the respective minimum failure counts. Allow arbitrary linear quotients of the three label spaces with total kernel dimension at most $t<D$. For **any** of the four ranks, the smallest achievable cost is exactly
$$
 \text{the sum of the }D-t\text{ smallest values of }r_i+u_i .
$$

First, ranks add on this particular direct sum. The upper bound is immediate from the ordinary decompositions. For the lower bound retain the distinct vertex, edge and private row coordinates of all blocks, but identify their extra $z$ vectors by one linear map. This gives the graph tensor of the disjoint union, for which the independent set calculation and (1) add. Linear maps cannot increase border cactus rank by the algebra representation and perturbation argument above. This reasoning needs no general direct-sum conjecture.

For arbitrary simultaneous quotients, selecting a common independent subset of coordinate images alone would not justify dropping the other coordinates. Coordinate projections need not descend to the quotients. Instead choose linear sections of the quotients and let $P_i$ be the resulting idempotents acting on their respective label slots. The cost of the quotient equals the cost of $P_1P_2P_3Y$ by linear maps in both directions. The difference from $Y$ is the sum
$$
 (I-P_1)Y+P_1(I-P_2)Y+P_1P_2(I-P_3)Y .
$$
Each term lies in a subspace of its indicated label of dimension at most the corresponding kernel dimension. Eliminate these errors one at a time in the representation as $Y$ minus three errors. Quotient the designated label by the current error support, then select independent surviving coordinate images and project the other two labels onto the matching coordinates. This time all operations are on the current ambient spaces, where the desired summand before each step is diagonal and the remaining errors are explicit. Remaining support dimensions cannot increase under label maps. At least $D-t$ intact blocks are thus extracted. Their additive lower bound proves the claim. Killing the $t$ most costly coordinates on a single label attains it.

For identical formulas the residual cost is $(D-t)(r+u)$. Thus the same promise ratio persists for every fixed $D$ and $t<D$, and for polynomially sized batches even with $t=D-1$. In the unequal case the formula gives the entire erasure curve, including all breakpoints, for a family where each unperturbed slice is extremely sparse.
