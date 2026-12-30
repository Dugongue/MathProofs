# A cubic tensor of side n + 2 encoding a graph

Let $K$ be any field. Tensor modes are ordered. We use the covariant action, so the first two transformations send a slice $M$ to $AMB^t$ and the third takes linear combinations. Write $Z$ for the triples of scalars of product one.

**Theorem.** There is a deterministic polynomial-time construction from a loopless directed graph on $n\ge2$ vertices, even with arbitrary field weights on the ordered pairs, to a three-tensor $T$ of side $N=n+2$ with the following properties.

* Its full GL transporter to another output is precisely the product of $Z$ and the simultaneous graph isomorphisms extended by two fixed coordinates. This holds after every field extension.
* It is concise and indecomposable even over the algebraic closure. It has full slice rank $N$, subrank at least $N-2$ and degenerates to the unit tensor of side $N$ by a determinant-one one-parameter subgroup.
* For simple graphs over a finite field there is a second construction of side $2n+2$ whose graph lifts all have determinant one. With side $O(n+\log q)$ the entire SL transporter can be made **bijective** with the set of graph isomorphisms. The construction preserves composition.
* Equality of the cycle indices of two graph automorphism groups is equivalent to Gassmann equivalence of the corresponding GL stabilizers, and also of the SL stabilizers in the second construction.

## Two additional coordinates

Write $F$ for the input matrix with zero diagonal, $u$ for the sum of the old basis vectors, and $J_0$ for the old all-ones matrix minus the old identity. Add indices $s,t$. Pad old matrices by zeroes. The third-mode slices are

$$
M_i=E_{ii}\quad(1\le i\le n),\qquad
M_s=E_{ss}+e_tu^t+ue_t^t+J_0,\qquad
M_t=E_{tt}+e_su^t+F .
$$

In particular there is **no** $ue_s^t$ term in $M_t$. The diagonal reads off all slice coefficients. The old basis vectors occur as columns and rows, and the $s,s$ and $t,t$ positions give the remaining directions. Thus the tensor is concise.

Let $\widehat P_\sigma$ be the permutation matrix extending $\sigma$ by fixing $s,t$. For inputs $F,F'$ we claim

$$
\mathrm{Iso}_{\rm GL}(T(F),T(F'))=
\{(\alpha\widehat P_\sigma,\beta\widehat P_\sigma,(\alpha\beta)^{-1}\widehat P_\sigma):
  F'=P_\sigma F P_\sigma^t,\quad \alpha,\beta\in K^\times\}.
$$

Every displayed map works. For the converse a transporter identifies slice spaces by $M\mapsto AMB^t$. The only rank-one lines are the old $K E_{ii}$. In fact if the coefficients of $M_s,M_t$ are $x,y$, the new-by-new block is $\operatorname{diag}(x,y)$. If just $x$ is nonzero, the rows $s,t$ are independent by their entries in column $s$ and any old column. If just $y$ is nonzero use column $t$ and any old column. If both vanish only an old diagonal remains. This proves the assertion.

It follows that $A,B$ preserve the old space and act there by monomial maps with the same permutation $\sigma$. On the two-dimensional quotient they preserve the space of diagonal slices on the left and right, hence are also monomial with a common permutation $\tau$ by rank one. In fact there are no shears. For $j=s,t$, the image of $M_j$ has new diagonal supported just at $\tau(j)$. In that row and that column its cross blocks with the old space must vanish, by the target formulas. The source cross terms use only the *other* new index. Thus these two vanishings force the old components of $B e_j,A e_j$ respectively to vanish. The permutation $\tau$ cannot swap the new indices since $M_s$ has two nonzero cross blocks whereas $M_t$ has only one.

After accounting for $\sigma$, write the diagonal factors as $\alpha_i,\beta_i$ including the new positions. The two cross blocks of $M_s$ give

$$
\alpha_t\beta_i=\alpha_i\beta_t=\alpha_s\beta_s\qquad(i\text{ old}).
$$

The cross block of $M_t$ gives $\alpha_s\beta_i=\alpha_t\beta_t$. Comparison of the old off-diagonal entries of $M_s$ gives $\alpha_i\beta_j=\alpha_s\beta_s$ for distinct old $i,j$. Thus all old $\alpha_i$ equal $\alpha_t$, and all old $\beta_i$ equal $\beta_t$. The remaining equations force $\alpha_s=\alpha_t,\ \beta_s=\beta_t$. Now $M_t$ gives exactly the matrix condition on $F$, and independence fixes the last transformation.

## Indecomposability and slice rank

A nontrivial direct sum over an algebraic closure would admit independent scalings of one block in two modes by inverse factors, giving infinitely many stabilizers modulo $Z$. The formula above excludes this. Restriction to the old coordinates in all modes gives the unit tensor of side $n$, proving the subrank bound.

Assign weight one to old coordinates and zero to new coordinates, then multiply all weights by $N$ and subtract $n$ from each to obtain weights $w$ summing to zero. Apply diagonal powers of a parameter with exponents $w,w,-2w$ in the three modes. Every diagonal entry has total weight zero, while every other supported triple has positive weight since its third index is new and at least one of the first two is old. The specialization at zero is precisely the unit tensor. This is a formal degeneration, including over finite fields.

For completeness, slice rank is the minimum sum of codimensions of three subspaces of the dual spaces on whose product the trilinear evaluation vanishes. A slice decomposition gives such subspaces by annihilating its single factors. Conversely choose adapted bases and collect all entries involving at least one complementary direction. In a diagonal degeneration such a witnessing triple of subspaces specializes without any dimension loss. Transport the subspaces by reciprocal diagonal weights. For each transported basis matrix select a maximal minor of least valuation among the nonzero maximal minors, row reduce it to the identity and specialize. Every entry is regular at zero by the ratios of minors, and the identity minor remains. Vanishing persists by specialization.

For the unit tensor let the first two subspaces have dimensions $a,b$. Use reduced row echelon bases. At least $a+b-N$ coordinate positions are pivots in both. Coordinatewise products of the two basis vectors at each common pivot are independent by their values at the common pivots. The annihilating third subspace has dimension at most $2N-a-b$. This proves the lower bound $N$ and hence full slice rank before degeneration. The same argument gives full slice rank $N^k$ for every tensor power by taking powers of the degeneration.

## A parsimonious special-linear reduction

For the first construction the product of the three determinants is $\operatorname{sgn}(\sigma)$ in $K$, so in odd characteristic an odd lift cannot be repaired by $Z$. Instead represent each simple graph edge by both arcs on the old vertices and add one new private vertex $i'$ with the single arc $i\to i'$ for each $i$. The asymmetric arcs recover the two copies and their matching. All lifts permute two copies of the vertices identically and hence are even. Apply the construction to this directed graph. Equivalently, in all three modes the permutation is now $P_\sigma\oplus P_\sigma\oplus I_2$. For $N=2n+2$ the SL transporter is exactly the graph transporter times $\mu_N(K)^2$, where $\mu_N(K)=\{x\in K^\times:x^N=1\}$.

Over $\mathbb F_q$ choose a prime $N>2n+4$ not dividing $q-1$. Add a disjoint directed path on $N-2n-2\ge3$ vertices to the directed graph before applying the construction. In the asymmetric arcs this is the only component with more than two vertices and is pointwise fixed. All graph lifts are still even, and now $\mu_N(K)=1$. Such a prime exists with $N=O(n+\log q)$ by the linear upper and lower Chebyshev bounds on $\vartheta(x)=\sum_{p\le x}\ln p$. Indeed for a sufficiently large absolute $C$ the sum over primes between $2n+4$ and $C(n+\ln q)$ exceeds $\ln(q-1)$. Testing consecutive candidates by trial division and divisibility in $q-1$ therefore costs polynomial time in the input length.

All additional coordinates are independent of the graph at fixed $n,q$. The unique lift of each graph isomorphism commutes with composition and can be inverted just by restriction. In particular the exact SL stabilizer order equals $|\operatorname{Aut}(G)|$. In the GL construction the exact order equals $(q-1)^2|\operatorname{Aut}(G)|$, already at side $n+2$. When $q=2$ the two groups agree and no doubling or padding is necessary.

## Conjugacy and orbit characters

Suppose $\alpha P_\sigma$ and $\beta P_\tau$ are similar over the field. A permutation matrix has eigenspace dimension for eigenvalue $z\ne0$ equal to the number of cycles of length $l$ with $z^l=1$, by solving along each cycle. The maximum dimension is the number of cycles, attained at one, and if there is a fixed coordinate it is attained only at one. Thus for our lifts the scalar is recovered. More generally the ratio of the scalars must have order dividing every cycle length of either permutation, and scaling by such a ratio is removed by a diagonal change of basis around each cycle.

Similarity of the unscaled matrices recovers cycle types even in modular characteristic. For any positive integer $k$ the fixed-space dimension of the $k$th power is

$$
\sum_l c_l\gcd(k,l)=\sum_{d\mid k}\varphi(d)\sum_{d\mid l}c_l ,
$$

where $c_l$ counts cycles and $\varphi$ is Euler's function. These are integer dimensions. Invert first over divisors of $k$, then over multiples of $d$, to recover all $c_l$. Removing fixed padding and undoing the doubling where present recovers the original graph permutation type. Conversely equal cycle types and equal scalars suffice for conjugacy. The permutation conjugator can be adjusted to determinant one by scaling a fixed coordinate in the target centralizer.

For a finite subgroup $H\le S_n$, its normalized cycle index records the fractions in each permutation class and the identity coefficient gives $1/|H|$. Our formulas send each class with specified scalars into a distinct ambient class, with no splitting on these lifts. Consequently equality of graph cycle indices is equivalent to equality of all GL stabilizer class intersections, and likewise for SL in the doubled construction. This is equivalent to equality of the complex permutation characters on the orbits by the [induced character formula](../IsomorphismOrdersAndOrbitCharacters/Orbits.md). See also [Grochow and Urisman](https://arxiv.org/abs/2606.26244) for the graph criterion.

In particular one may start with the graphs with free vertex actions of $C_3^3$ and $\mathrm{UT}_3(\mathbb F_3)$ in the [graph construction](../IsomorphismOrdersAndOrbitCharacters/Orbits.md). Their vertex counts and cycle indices agree. The resulting cubic, absolutely indecomposable, full-slice-rank tensors over **every finite field** have those two nonisomorphic groups as their exact SL stabilizers with identical orbit characters. All hypotheses on concision and rank hold simultaneously.

## Recovering the graph after arbitrary changes of all three bases

The encoding also admits unambiguous recognition and decoding, even on inputs with no displayed frame. Over explicit finite fields this is a **total FUP** procedure returning a graph with a transporter from its encoding, or failure. Its deterministic cost is polynomial in the input length and the characteristic. The labeling returned may depend on the input bases. It is the isomorphism class that is intrinsic.

First reject a deficient third flattening. In the resulting slice space form the span $D$ of all two-by-two minor polynomials in the slice coefficients, as **formal quadratics**. This span is intrinsic under left and right equivalence by the minor expansion formula and invertibility. In the displayed coordinates denote the coefficients of old slices by $z_i$ and those of the new slices by $x,y$. Then $D$ is the span of all quadratic monomials except the $z_i^2$.

Indeed all minors vanish on each old coordinate line. Rows $s,t$ and column pairs $(s,i),(t,i),(s,t)$ give $x^2,-y^2,xy$. The principal minors on $s,i$ and $t,i$ give $xz_i$ and $yz_i-x^2$. The principal minor on $i,j$ gives $z_i z_j$ up to a combination of the already obtained quadratics. This works also in characteristic two. Hence the linear forms $l$ satisfying $l m\in D$ for **every** linear form $m$ are exactly the span of $x,y$, by testing $m=z_i$. Their common kernel is the old diagonal slice space $D_0$. Linear equations find it in arbitrary bases.

We explain the general operation of splitting a promised diagonal space of dimension $h$ with independent row and column directions. Restrict to the two supports and realize a basis as the slices of a tensor of format $(h,h,h)$. On the promise it is equivalent to the unit tensor, and its unique primitive direct summands give the $h$ rank-one matrices up to scaling. Use the [Frobenius fixed-subspace decomposition](../IsomorphismOrdersAndOrbitCharacters/Tensor.md). On any input first check the dimensions and concision, perform the decomposition, then check the number, format and rank of all terms, rejecting violations. This is total and unambiguous since the decomposition step works on every concise input. Fix sorting, basis and representative conventions throughout. This explains both the FUP bound and the deterministic bound with polynomial dependence on the characteristic.

Apply the operation to $D_0$ to obtain the paired old lines in the two spaces. Project the entire slice space to the product of the quotients by the old supports. Here the image is the two-dimensional diagonal space on $s,t$. Split it in the same way. For a lift of either rank-one line, further project the first factor modulo the old support and that line's first direction, leaving the second factor unchanged. Do the same separately on the second factor. For $s$ both tests give nonzero results, while for $t$ only the first does. This distinguishes the labels. To recover the new directions upstairs, contract a lifted slice on its second factor by a functional killing the old support and the *other* new quotient direction, nonzero on its own. This yields the actual first line upstairs since the only new cross terms use the other new index. The transposed test yields the actual second line.

Choose bases on all recovered lines and label the old pairs in a fixed order. Normalize each new slice at its own diagonal entry and remove its old diagonal with $D_0$, giving $S,T$ in positions $s,t$. If the input came from the construction, the first two changes of basis are now diagonal with factors $a_i,b_i$ up to the already chosen labeling. Set $a_t=b_t=1$ using $Z$. For any fixed distinct old $i,j$ put

$$
r=\frac{S_{it}S_{tj}}{S_{ij}}=\frac{1}{a_s b_s}.
$$

Thus for old $i$ recover $a_i=S_{it}/r$ and $b_i=S_{ti}/r$. Recover $a_s=T_{si}/b_i$, $b_s=1/(r a_s)$ and $F_{ij}=T_{ij}/(a_i b_j)$ for all distinct old indices. These identities follow directly by dividing the transformed $s$ and $t$ slices by $a_s b_s$ and $a_t b_t$ respectively. Recover the remaining mode by solving the linear slice equations. Reject any failed test, forbidden division, wrong format, or failure of the final transporter equation. This last check proves soundness even outside the promised image. For the simple graph versions check the adjacency conditions and, where applicable, the matching and path pattern and relabel accordingly. In the padded version take $n$ as given.

In particular, on the entire GL saturation of the first simple graph encoding, GI and ordinary tensor comparison are equivalent under deterministic polynomial-time reductions in bounded characteristic. In arbitrary characteristic the reverse reduction uses total FUP preprocessing and one GI test. For the doubled version, let $g_1,g_2$ carry two decoded encodings to the inputs. Every possible graph lift has determinant one. Thus on this saturation SL comparison requires GI and just the test that the componentwise determinant ratio of $g_2$ and $g_1$ belongs to

$$
\{(a^N,b^N,(ab)^{-N}):a,b\in K^\times\}.
$$

Check that the product is one and that the first two entries raised to $(q-1)/\gcd(N,q-1)$ are one. This follows from cyclicity. It handles arbitrary changes of basis even when those changes themselves were outside SL.

### One residue on tensors in arbitrary bases

Fix any finite field, prime $p$, modulus $m\ge2$ and residue $r$ modulo $m$. Give the input graph size $n$ and a tensor in arbitrary bases, using the padded construction with the first admissible prime. Reject if the tensor is outside the GL saturation of the padded simple graph construction. For either GL or SL ask whether

$$
\nu_p(|\operatorname{Aut}(T)|)\equiv r\pmod m .
$$

This language is many-one complete for deterministic polynomial time with $O(\log l)$ adaptive GI queries on inputs of length $l$. Here $\nu_p$ denotes the exponent of $p$, so for example the case $p=m=2$ asks for a bit of the exponent of two. The same theorem holds for the total number of prime factors with multiplicity.

Indeed, for a fixed field, recognition and decoding are deterministic polynomial time by the preceding proof. Reject impossible sizes before allocating the output graph. On the recognized orbit the SL order equals the graph order, and the GL order differs by the constant factor $(q-1)^2$. Conjugation preserves both orders since SL is normal. Subtract the valuation of that factor in the ordinary case, and use [Theorem 4 on graph order residues](Recovery.md) for membership. Conversely apply the graph hardness result at the adjusted residue and encode its output directly. This proves completeness even with the prescribed rejection rule. By the same theorem, a UP verifier for just one fixed residue would suffice for two-sided unambiguous GI.

## A single changed coefficient

**Theorem.** Fix any finite field and $0<\varepsilon\le1$. Consider pairs of tensors of the same side $N$ in the GL saturation of the above encoding of loopless directed graphs with adjacency entries in $\{0,1\}$. Require that

$$
T_1-T_0=e_1\otimes e_2\otimes e_N,\qquad
\left|\log_2 a(T_1)-\log_2 a(T_0)\right|\ge N^{1-\varepsilon},
$$

where $a$ denotes either GL or SL stabilizer order. The promise problem asking if $a(T_1)>a(T_0)$ is in UP **if and only if** $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. The same proof works with the field supplied. Both tensors have full slice rank in every power, subrank at least $N-2$, and remain indecomposable over the algebraic closure. One can also require both to be binary and have the same determinant-one degeneration to the diagonal unit tensor when the field is $\mathbb F_2$. Over other fields the common degeneration still holds.

**Proof.** First assume two-sided unambiguous GI. The decoding procedure gives two directed graphs. The group order and generators for each are available in total FUP by prescribed point images, using colored incidence graphs with distinguished position vertices to encode directed edges. On graph vertices these tests are exact regardless of auxiliary permutations. The GL order is the graph order times $(q-1)^2$. For SL in odd characteristic just the even graph permutations can lift, by the determinant product, and each has $\gcd(N,q-1)^2$ lifts. Test for an odd generator to see if the even subgroup has index two. In characteristic two use the entire group. SL orders are invariant under GL changes of bases by normality. This proves the upper implication.

Conversely turn two arbitrary nonempty simple graphs of equal order $n$ into connected graphs $G,H$ of order $n+1$ by adjoining a universal vertex. This reflects isomorphism because any two universal vertices can be exchanged. Handle small or unequal sizes separately. Use the disjoint union of $k$ copies each of $G,H$ and $k$ isolated edges, assuming $n\ge2$. Use both directions for every edge. Add a vertex labeled 1. Its only incident arcs point outward to a marked set. Compare two choices.

* In graph $A$, mark every vertex in each copy of $G$ and nothing else.
* In graph $B$, mark one endpoint of every isolated edge and nothing else.

The vertex 1 is intrinsic as the only source of asymmetric arcs. Thus the two orders are the orders of the two setwise stabilizers in the same underlying group. Marking in $B$ costs index $2^k$. Marking in $A$ costs index one if $G,H$ are inequivalent, and $\binom{2k}{k}$ otherwise. The ratio of orders for $A$ over $B$ is therefore $2^k$ or $2^k/\binom{2k}{k}$ respectively. The latter is at most $(2k+1)2^{-k}$ by the binomial sum. The GL ratio is unchanged and passing to SL changes it by a factor of at most two in either direction. With $N=2k(n+1)+2k+3$ take $k$ a sufficiently large fixed polynomial in $n$ so that $k-1-\log_2(2k+1)>N^{1-\varepsilon}$.

The two encoded tensors differ exactly by $e_1\otimes v\otimes e_t$, with $v$ the difference of the two indicator vectors on the old coordinates. Order the new indices with $t=N$. For either requested ordering of $A,B$ take the corresponding signed $v$ and assign label 2 to a vertex marked only on the first side, so $v_2=1$. Choose the shear $P$ fixing every basis vector except $e_2$, which it sends to $e_2-\sum_{i\ne2}v_i e_i$. Apply $(I,P,I)$ to both tensors. Since $Pv=e_2$, their difference is now exactly the required single coefficient. This suffices for the orientation that accepts nonisomorphism and, by constructing anew with reversed order, for the orientation accepting isomorphism. A promise UP machine gives both certificates.

For the common degeneration start with weights $a$ equal to one on old positions and zero on new positions. Take weights $b$ equal to two on old positions except for one at position 2, and zero on new positions. Use $(a,b,-a-b)$ and make each list sum to zero by multiplying by $N$ and subtracting the original sum from each entry. The total weight of each triple is thereby multiplied by $N$. The shear creates only positive-weight terms from the diagonal and cannot decrease any weight. Hence both limits are the diagonal unit tensor. In particular every polynomial invariant for the determinant-one action of the algebraic group over the algebraic closure agrees on these inputs, since it agrees with its value on the common limit. This last assertion uses invariance over the algebraic closure, a stronger hypothesis than invariance under the finite group alone.

