# Frequent image membership for compressed direct sums

Fix a finite field $k=\mathbb F_q$. Use the natural actions on $T\in U\otimes V\otimes W$ and write $N$ for the dense input length. Call a tensor concise if all three flattenings from the dual modes are injective.

**Cube theorem.** On every concise $n$-cube of tensor rank at most $n+r$ over $k$, there is a deterministic reduction using ordinary TI decisions over $k$ with total cost
$$
                         q^{O_q(r)}N^{O_q(1)} .
$$
It finds every attainable joint determinant triple, a comparison for each triple, and the exact number of comparisons giving it. The target is arbitrary. In particular this gives a polynomial-time reduction from special-linear TI for logarithmic excess over $n$. No decomposition, independence hypothesis on individual subsets of its columns, or uniqueness of the decomposition is required.

The argument will use the finite-point statistic
$$
        \lambda_T(u)=\Pr_{x\in W^*}[\,u\in\operatorname{im}M_T(x)\,],
        \qquad M_T(x):V^*\to U,\quad M_T(x)=T(-,-,x).
        \tag{1}
$$
The test changes with $u$. Its efficient approximation will follow from adaptive linear queries of small total depth in **hidden** coordinates. The algorithm never needs those coordinates. A separate enumeration step is essential since even having (1) at unit cost does not immediately identify vectors with large values.

This gives a positive case of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). It avoids evaluating a formal character polynomial such as the one in [FormalCost](FormalCost.md) where the lower bound uses [OpenAI, Theorem 1.1 on Hamiltonian cycle and permanent](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026). No circuit lower bound is used below. The distinction matters also for the finite-point question in [PointCost](PointCost.md). The result here is worst-case under its rank hypothesis. Compare [Loophole](Loophole.md) for random decompositions at substantially larger rank and [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344) for Koszul–Young methods. We give no claim about independent uniform cube entries.

## 1. A more general statement

We take positive dimensions, the concise zero tensor in zero dimensions being immediate. Fix a positive block bound $b$. Put $a=q^{-b}$,
$$
 h=r+\lceil\log_2(2N+2r+4)\rceil,\qquad
 L=\lceil512a^{-2}(1+\lceil\log_2 q\rceil)h\rceil .
$$
Suppose $T$ is concise and can be written as
$$
   T=(P\otimes Q\otimes R)\left(\bigoplus_{i=0}^m D_i\right),
   \qquad D_i\in U_i\otimes V_i\otimes W_i .
   \tag{2}
$$
The maps go from the direct sums to $U,V,W$ respectively. All ordinary blocks $i>0$ have positive mode dimensions at most $b$. The optional block 0 can be arbitrary with mode dimensions at most $r$. We assume
$$
 \dim\ker P,\dim\ker Q\le r,\qquad
 \dim\left(\ker R\cap\bigoplus_{i\in J}W_i\right)
          \le r+|J|/4
          \quad(J\subseteq[m],\ |J|\le L).
 \tag{3}
$$
There is no global kernel bound on $R$. In particular (3) holds with global kernel bound $r$ on all three maps. By concision all three maps are onto, and $m\le\dim U+r$.

**Theorem.** Under (2)–(3) the cube theorem's conclusion holds in time $q^{O_{q,b}(r)}N^{O_{q,b}(1)}$ with the same oracle. Only the source needs to satisfy the hypotheses. The theorem includes the cube statement by taking scalar blocks and using the three matrices of columns in any rank decomposition. In that application concision gives full row rank and hence the three kernel bounds. For rectangular formats one may also use many scalar blocks with labels in a short third mode, provided (3) holds locally.

For uniform $x\in W^*$ write $R^*x=(x_i)_i$ and $A_i=D_i(-,-,x_i)$. Set $A=\bigoplus A_i$, so that $M_T(x)=PAQ^*$. Call ordinary block $i$ inactive if $x_i=0$. After revealing $x_0$ and up to $L$ distinct ordinary blocks in any adaptive order, at most $2r+j/4$ of the first $j$ ordinary revelations on a path have less than full new rank. Indeed the sum of rank deficits equals the dimension loss in the whole revealed coordinate projection of $R^*$. Adding the special block to (3) costs at most $r$. At each full new rank step, conditional on the previous answers, the probability of inactivity is at least $a$. This remains true for adaptive choices since the preceding answers specify an affine space and the next coordinate is a linear map on it.

## 2. A short adaptive test

We first prove that (1) can be approximated *uniformly in $u$* within $a/16$. The following decision tree is used only in the proof. It can use the entire hidden presentation.

Let $C=\ker Q\le\bigoplus V_i$ and $K=C\cap\operatorname{im}A^*$, where the star denotes the dual map. Reveal $x_0$. Maintain the part of $C$ satisfying
$$
                    c_i\in\operatorname{im}A_i^*
$$
at all revealed indices. If one of these surviving vectors has a nonzero coordinate on an unrevealed block, reveal such a block. Each inactive answer reduces the surviving dimension by at least one. When no such index is left the surviving space is exactly $K$, supported on the revealed indices.

For each basis vector $c$ of $K$ choose $\ell_c$ on $\bigoplus U_i$ supported on the revealed indices with $A^*\ell_c=c$. Then
$$
 \operatorname{im}(AQ^*)=
 \{t\in\operatorname{im}A\mid \ell_c(t)=0\ \text{for these }c\}.
 \tag{4}
$$
Indeed $\operatorname{im}Q^*=C^\perp$, and the annihilator of $A(C^\perp)$ consists of $\ell$ with $A^*\ell\in C$. Such $\ell$ are spanned by the chosen lifts and $\ker A^*$.

Next maintain the affine system for $t$ given by $Pt=u$, all lift equations in (4), and $t_i\in\operatorname{im}A_i$ at every revealed block. It is empty or has dimension at most $r$. If empty, return no. Otherwise choose a solution. If it is supported on revealed blocks, return yes. If not, reveal an unrevealed block on which this solution is nonzero, add its image condition and repeat. Each inactive answer removes the chosen solution, thus decreases the affine dimension or empties the system. The lifts in (4) remain valid throughout. Fix all choices deterministically as functions of earlier answers.

Stop the tree as undecided if it would make more than $L$ ordinary revelations. There are at most $2r+1$ inactive answers in total. By conditional expectation the expected number of full new rank steps taken is at most $(2r+1)/a$. An undecided path has at least $3L/4-2r$ such steps. Consequently the probability of an undecided result is at most
$$
              \frac{2r+1}{a(3L/4-2r)}<a/32 .
$$

Each leaf is an affine subspace test, and there are at most $q^{r+bL}$ leaves. Use a multiset of points of $W^*$ approximating the uniform probability of **every affine subspace** within
$$
                      \eta=(a/64)q^{-r-bL}.
$$
For completeness, in coordinates of $W^*$ of length $d$, take an extension $E/k$ of smallest positive degree with $|E|\ge d/\eta$ and use
$$
       \left(\operatorname{Tr}_{E/k}(s t^j)\right)_{0\le j<d},
                         \qquad (s,t)\in E^2 .
$$
Every nontrivial additive character on the coordinate space averages to at most $\eta$ in absolute value, by averaging over $s$ and counting roots of the resulting nonzero polynomial in $t$. An affine space indicator is a character sum with absolute coefficients summing to one. This proves the required property, as in [Heavy](Heavy.md). Construction by exhaustive irreducible polynomial search costs polynomial time in $|E|$.

For any $u$, sandwich the true membership predicate between the trees returning no and yes respectively at undecided leaves. Either tree has its mean approximated within $a/64$, and their uniform means differ by less than $a/32$. Thus the empirical mean of the actual membership predicate is within $a/16$ of (1). The algorithm evaluates ordinary matrix image membership, with no use of the tree or the decomposition. The same multiset works for every $u$.

## 3. The frequent vectors span almost all of $U$

Write $B(x)$ for the set of ordinary indices at which some element of $K$ has nonzero coordinate. We claim
$$
                        \mathbb E|B(x)|\le 2L+1.
                        \tag{5}
$$
If $|B(x)|>2L$, averaging over $K$ gives a vector of ordinary support at least $L$ since a nonzero coordinate projection is nonzero with probability at least $1-1/q$. For any one $c\in C$ with that much support, choose $L$ supported indices. Being in $K$ requires activity on every one of them. At least $3L/4-r$ of their revelations have full new rank by (3), without exposing block 0. Hence the probability is at most $(1-a)^{3L/4-r}$. A union bound over $q^r$ vectors and the bound $m\le N+r$ prove (5), since $m q^r(1-a)^{3L/4-r}\le1$.

There are at most $2r$ ordinary blocks on which $R$ alone fails injectivity, by applying (3) to any $2r+1$ of them. Discard those and any index with $\Pr[i\in B(x)]>a/4$. By (5) this discards only $O_{q,b}(h)$ blocks.

For every remaining block $i$, take any $w\in W_i^*$ and $v\in V_i^*$. Place $D_i(-,v,w)$ in block $i$ with other coordinates zero and apply $P$, obtaining $u$. The event $x_i=w$ has probability at least $a$. Except when $i\in B(x)$ this vector is in $\operatorname{im}M_T(x)$, since each basis vector of $K$ vanishes in that coordinate and the lifts in (4) can be chosen to vanish there too. Thus $\lambda_T(u)\ge3a/4$. The span of all these vectors has codimension $O_{q,b}(h)$ by concision. Indeed the corresponding contributions of **all** blocks span $U$, and a discarded block loses at most $b$ dimensions, plus at most $r$ for block 0.

## 4. Enumerating frequent vectors without searching $U$

We give a deterministic list containing **every** vector whose empirical mean is at least $a/4$. The multiset from Section 2 is indexed by $E^2$. In this section probabilities refer to the uniform distribution on these indices.

First remove at most $4r$ ordinary indices so that all remaining coordinate projections of $R^*$ are individually onto and pairwise jointly onto. To see this, take a maximal disjoint family of bad singletons and pairs. Each contributes at least one dimension to the defect on their union. More than $2r$ members would contradict (3) on the union of $2r+1$ of them. This argument is for the analysis only.

Fix a vector to be listed and let $F$ be its membership event on the multiset. For all but $O_{q,b}(1)$ of the remaining indices $i$,
$$
                \Pr[F\ \text{and}\ x_i=0]\ge\gamma,\qquad
                         \gamma=a^2/8.
                \tag{6}
$$
Indeed if $j$ indices fail (6), let $Z$ count the inactive indices among those $j$. Under truly uniform labels these indicators are pairwise independent, each with mean at least $a$. Under the multiset we have
$$
           \mathbb E Z\ge j(a-\eta),\qquad
           \operatorname{Var} Z\le j+3\eta j^2\le4j ,
$$
from the single and pair affine tests, using $\eta m\le1$. But $\mathbb E 1_F Z<j\gamma$ for $j>0$, whereas $\Pr[F]\mathbb E Z\ge(a/4)j(a-\eta)$. Cauchy–Schwarz bounds their difference by $2\sqrt j$, proving the assertion. For example $j\le1024a^{-4}$ suffices.

Use a constant-degree expander on the $|E|^2$ indices with symmetric stochastic walk matrix whose norm off the constants is at most $\gamma/4$. This is obtained with a fixed power of the lazy walk on the [Margulis–Gabber–Galil graph, Hoory, Linial and Wigderson, Theorem 8.2](https://www.ias.edu/sites/default/files/math/csdm/05-06/shoory_expander_graphs_and_their_applications.pdf#page=69). The vertices can be numbered by $(\mathbb Z/|E|)^2$ and the eight steps are the maps $(i,j)\mapsto(i+2j+c,j)$ and $(i,j)\mapsto(i,j+2i+c)$ for $c=0,1$ and their inverses.

There is a walk of $t=O_{q,b}(\log(N+r+2))$ vertices visiting every set in (6) at least $\delta t$ times, for some positive constant $\delta$ depending only on $q,b$. Here the sets are those in (6) for the one fixed vector. To check existence start uniformly. For a set of measure at least $\gamma$, the probability of avoiding it on any $l\ge1$ specified positions is at most $(1-3\gamma/4)^{l-1}$. In fact a positive power of the walk matrix compressed to the complement has norm at most $1-\gamma+\gamma/4$ by separating off projection to the constants. Multiply these compressed operators across the gaps. The probability of fewer than $\delta t$ visits is therefore at most
$$
        \binom{t}{\lfloor\delta t\rfloor}
        (1-3\gamma/4)^{t-\lfloor\delta t\rfloor-1}.
$$
Choose $\delta>0$ sufficiently small that $(e/\delta)^\delta(1-3\gamma/4)^{1-\delta}<1$, then take $t$ large enough for a union bound over $m$ sets. All these walks can be enumerated in the stated time.

For each walk try every subset of its positions. Intersect the corresponding spaces $\operatorname{im}M_T(x)$, taking $U$ for the empty subset. If the intersection has dimension at most
$$
                   d_0=r+b(4r+\lceil1024a^{-4}\rceil)
                                         +\lceil r/\delta\rceil ,
                   \tag{7}
$$
list all its vectors. Remove repetitions.

To prove coverage, take the walk above and the subset of all its positions in $F$. The intersection $H$ contains the required vector. Lift $H$ linearly along $P$ to a space $\widetilde H$ of the same dimension in $\bigoplus U_i$. Choose $\dim H$ independent coordinate functionals on $\widetilde H$ from the block bases. At each selected position at most $r$ chosen coordinates belong to inactive blocks. Indeed every element of $H$ then has a preimage in $\operatorname{im} A$, zero on all those blocks. Hence the restriction of $\widetilde H$ to inactive blocks is contained in the projection of $\ker P$. Each chosen coordinate from a block satisfying (6) is counted at least $\delta t$ times in this way. Thus at most $r/\delta$ chosen coordinates come from such blocks. Allowing the exceptional coordinates gives (7).

The enumeration uses intersections of known spaces only. The vector being covered, the set $F$, and the hidden coordinates in the dimension proof are never needed in choosing the walks or subsets.

## 5. From two lists to joint determinants

On the source retain the listed vectors of empirical mean at least $a/2$. They span a subspace $S$ of codimension $O_{q,b}(h)$ by Sections 2 and 3. Every genuine comparison sends each retained vector into the full list of Section 4 on the target. Indeed its true mean transports exactly, and the two approximation errors together cost at most $a/8$. The same conclusion holds for source automorphisms with the full source list. This asymmetric use of the lists avoids having to resolve tiny gaps in the true means. In particular we never require the retained set or its span to be invariant. An arbitrary target is allowed since an isomorphic one inherits the presentation, and a positive answer will always require actual comparisons.

Here are the details for a basis completion and for counting. The ordinary TI queries can impose a list of vector images and the image of a vector modulo a subspace whose image has been fixed. For the latter use a quotient map to a new space and pin the vector's class there. Pin an ordered list by a map from an auxiliary space with its basis fixed, using a shift and the first basis vector. These are a bounded number of typed linear maps and tensor arrows, compiled to ordinary TI by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4), as in [Heavy](Heavy.md).

Start with a basis of $S$ from the retained list. Find its images in order by trying the full list on the other side and retaining a feasible choice at each step. Now take a vector outside the currently pinned span. First prescribe its image modulo that span's image, at cost $q^{O_{q,b}(h)}$ trials. Refine the prescription along a descending complete flag in the pinned span to zero, using $q$ trials at each step. Every subspace in the flag already has known image. Repeat until the full map on $U$ has been determined.

For source self comparisons use the same chain with previous marks fixed, counting feasible images of each next mark and completing each by greedy search. During a flag refinement the preceding stabilizer fixes the span in question pointwise, so it acts on that quotient and the previous class is determined by the refined mark. This is an ordinary stabilizer chain. The product of orbit sizes is the order of the image on $U$, and the completed representatives generate that image.

With a full map fixed on one mode we have the prescribed quotient problem on a vanishing triple, using zero as the kernel in that mode and full kernels in the other two. Apply [Constructive](Constructive.md) and [Even](Even.md) as in [TwoBases, Section 2](TwoBases.md) to lift each representative and one cross comparison when feasible, and to count and recover the determinant image in the identity fiber. This fixed-mode case can also be viewed as isomorphism of representations of a quiver with two vertices and parallel arrows. The lifts and the identity fiber suffice by projection. Multiply determinant triples and their witnesses in parallel, then translate by the cross comparison. The full automorphism order is the order of the image on $U$ times the identity fiber size. Each attained triple occurs equally often by the homomorphism property.

All list sizes, enumeration costs, oracle call counts and remaining calculations are bounded by $q^{O_{q,b}(h)}$, as required. This proves the theorem. The same procedure works when only the upper bound on $r$ is known, using that bound throughout.

The restriction on excess remains substantial. For example present an arbitrary concise $n$-cube by at most $n^2$ scalar summands. The theorem gives no polynomial guarantee at that excess. Its useful feature at logarithmic excess is that the hidden labels and all three projections can be unknown, even when there is no canonical choice of a decomposition.
