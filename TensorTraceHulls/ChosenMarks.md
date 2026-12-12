# Exact square-root listing for a choice among many marked subspaces

**Research draft.** Let $k=\mathbb F_q$ be fixed. In the label space of an ordinary $n$-square pencil fix **before** the tensor is drawn a family $\mathcal F_n$ of at most $q^{B n\log^2(n+1)}$ subspaces, each of dimension $\lfloor n/2\rfloor$, where $B$ is a constant. The family need not be enumerated by the algorithm.

Draw a uniform source $T$. One may now select any $D\in\mathcal F_n$ after inspecting $T$. Supply the pair $(T,D)$ in any bases, changing $D$ along with the label coordinates, and any target $(B',D')$. List exactly the invertible triples with
$$
                 P T(x) Q^{-1}=B'(fx),\qquad f(D)=D'.
$$

**Theorem.** There is a uniform deterministic polynomial-workspace algorithm with mean time
$$
                    q^{n/2}\operatorname{poly}_{q,B}(n),
$$
including the maximum over these choices of mark, presentation and target inside the expectation. Output is streamed without repetitions. The algorithm does not need access to the original coordinates defining the family. The fixed constant in its cutoff can depend on an upper bound for $B$.

The mark supplies a restriction on the image of a point. The result permits far more choices than a polynomial list of possible marks. It does not cover the full Grassmannian, whose size is $q^{n^2/4+O(1)}$, or find a mark on an unmarked input.

## 1. Finding an invertible slice with a small trace radical

We show that except with probability at most $q^{-3n}$ every $D$ in the family contains an invertible point with trace nullity at most $C\log(n+1)$ in the full normalized pencil. Here $C$ depends on $q,B$.

First all the $D$ have an invertible fraction at least $\gamma/16$, where $\gamma=\prod_{i\ge1}(1-q^{-i})$. To see this use the random-basis proof of [joint trace tails, §4](JointHulls.md) with the following parameters. Set
$$
 b=\lceil10\log_q(n+1)\rceil,\quad
 l=2\lceil A\log^2(n+1)\rceil,\quad m=bl,\quad
 J=\lfloor\lfloor n/2\rfloor/b\rfloor.
$$
Here $A$ is a sufficiently large fixed constant. We have $lm=o(n)$ and the same single-block argument gives failure probability at most $q^{-bl/5}$. The argument needs only independent draws on the basis of $D$ and full square slices of side $n$. Thus the low-density probability for each $D$ is at most $(4/3)2^Jq^{-blJ/10}$. Increasing $A$ pays for the entire family with failure below $q^{-5n}$.

For each fixed $D$, sample $r=\lfloor\delta n\rfloor$ linearly independent labels as in [§5 of that proof](JointHulls.md), decreasing $\delta$ below $1/4$ if needed. At the indicated density their chance all to be invertible is at least $(\gamma/32)^r$ given the tensor. Off the common exceptional event of probability $q^{-\Omega(n^2)}$, the joint tail estimate bounds the probability of this density and no invertible point of nullity below $t$ by
$$
                 (32/\gamma)^r q^{-\eta r t^2}.
$$
Take $t=\lceil C\log(n+1)\rceil$ and increase $C$ to pay for the family again with margin at least $5n$. These events concern the original marks and hence persist in all new coordinates. This proves the claimed estimate for sufficiently large $n$.

## 2. Only the source needs a long local search

Take the first acceptable projective label $x$ of $D$ by elimination at each point. On failure use the completion below. At this one label construct one complete source record by [invertible pointed recovery, §2](../TensorAllPoints/Operators.md) and [the scalar radical section](../TensorAllPoints/ScalarHull.md). Use their original $q^{O_q(\sqrt n)}$ time cutoff on this single call. If no such record exists invoke completion. By their simultaneous theorem this happens, when a qualifying point exists, only within an event of probability $q^{-n+O_q(\sqrt n)}$. The use of the original cutoff matters because the list of possible polynomials in the starting matrix can be long.

Store the choices making the source record, including the coefficients of its three polynomials, the selected pair of projections and the generating words. For each projective label $y$ of $D'$ test that the slice is invertible and has the **same** trace nullity $h$. Normalize at $y$. Only try the branch and polynomial coefficients used by the source. The inverse-Gram starting matrix, including the scalar radical convention, is carried to its counterpart by every pointed equivalence. In the other branch try every starting matrix in the target radical independent of the identity. There are at most $q^h$. For each of the three specified polynomials, solve the projection equations and try all elements of their solution spaces, each of size at most $q^h$ when nonempty. Thus at most $q^{4h}$ sets of choices are needed at a target label. This is polynomial even for a target chosen adversarially.

An actual transporter sending $[x]$ to $[y]$ conjugates the normalized pencils, carrying each source choice to one of these target choices. For each try, solve for the simultaneous conjugating map on the ordered matrix generators. The source generators span the full algebra under multiplication, so if an invertible solution exists the intertwining space is a line. Check its nonzero multiples. For clarity, if $fx=\alpha y$, then $PT(x)=\alpha B'(y)Q$ recovers $Q$ from $P$ and $\alpha\in k^\times$. For injective target pencils the full map $f$ is then determined by linear equations. Verify all identities and the mark constraint. A noninjective source goes to completion, and an injective source cannot match a noninjective target. Distinct target points give disjoint answers. Remove local duplicates by keeping the polynomial-size list for the current point only.

## 3. Time and space

The two point scans have length at most $q^{\lfloor n/2\rfloor}$. All their costs are polynomial per point except for the single source call, whose $q^{O_q(\sqrt n)}$ cost fits the bound. Use [deterministic completion, §4](../TensorSpaceAndWidth/LowSpaceSearch.md) with output filtered by the mark condition. Noninjectivity costs at most $q^{n-n^2}$ in probability. Thus even if any admissible choice triggers completion, the $q^{n+o(n)}$ scan there has unconditional mean charge at most $q^{o(n)}$. The subsequent endomorphism enumeration has negligible unconditional mean by the same reference. The procedure uses polynomial working space throughout. Bounded small dimensions are handled by exhaustive search. $\square$
