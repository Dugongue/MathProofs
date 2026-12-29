# Bounded gaps and an exact obstruction for independent specialization fields

Written proof for independent review.

## 1. Statements

Let $K$ be a number field and $X\to\mathbf P^1_K$ a regular Galois cover with group $G$. Thus $X$ is a smooth projective geometrically integral curve, and all deck transformations are defined over $K$. Fix upper bounds $b,d,r$ for $[K: \mathbf Q]$, $|G|$ and the number of geometric branch values. All fields lie in a common algebraic closure of $K$.

Call $t\in K$ **full** if the cover is unramified above $t$ and its fibre is a field $E_t$ of degree $|G|$. Put $W=K^{\mathrm{solv}}$, the compositum of finite solvable Galois extensions of $K$, and let $P$ be the stable term of the derived series of $G$. It is perfect and $G/P$ is solvable. Call a set of full parameters **independent over** $B\supseteq W$ if

$$
 [B(E_t:t\in J):B]=|P|^{|J|}
 \qquad\text{for every finite subset }J.
$$

The substantive case is $P\ne1$. The constants below depend only on $b,d,r$ unless otherwise indicated.

**Theorem 1.** The following conditions are equivalent.

1. Every $X/N$ for $N\triangleleft G$ with $G/N$ nonsolvable has genus at least two.
2. All full parameters in $K$ admit a partition into finitely many sets independent over $W$.

When these hold, the number of sets is uniformly bounded. They always hold if $\sqrt5\notin K$, in particular over $\mathbf Q$. If they fail, there are infinitely many full parameters no two of which are independent over $W$.

**Theorem 2.** Assume condition 1. For every finite extension $L/K$ of degree $e$, take any finite or countable family of pairwise disjoint arithmetic progressions in $K$, with arbitrary nonzero steps, each containing at least

$$
 C(1+\log e)
$$

terms. There is a choice of one parameter per progression such that the entire selection is independent over $LW$. Consequently on every infinite progression there is such a sequence with gaps in indices at most $2\lceil C(1+\log e)\rceil$. If $P\ne1$ the logarithmic order in $e$ is optimal, even for one block and a fixed cover.

**Theorem 3.** Without condition 1, for every $0<\eta<1$ there is a single set independent over $W$ on any given ray $a+hn$, $n=1,2,\ldots$, $h\ne0$, whose successive indices have gaps $O_{b,d,r,\eta}(n^\eta)$ starting at index $n$. It meets the first $N$ positions in $\gg_{b,d,r,\eta}N^{1-\eta}$ points for all sufficiently large $N$, uniformly. For any further extension $L/K$ of degree $e$, deleting at most $\lfloor\log_2 e\rfloor$ of these points restores independence over $LW$.

### Scope and inputs

[Templeton, *Inertia commutators and strong diversity*, §13, Theorem 14](https://hexagonmath.org/pdf/2612.02679v1#page=20) proves a positive lower density selection for the positive integers and a fixed cover in the nonsolvable case, with the full product over the solvable closure of the constant field. We use his idea of recording nonsolvable Galois subfields. The step from pairwise to joint independence also appears in the [elliptic orbit argument, §4](../FiniteSymmetriesAndCongruence/Independence.md). Here we obtain a criterion on **all** field parameters, prescribed disjoint blocks, constants independent of coefficients and progression, and a sharp finite base change bound. The last theorem treats even the genus-zero obstruction on a single ray. For a fixed cover on a fixed progression, Templeton's integral-point argument in §13 already controls repeated nonsolvable fields there. The issue in Theorem 3 is uniformity in the cover and progression.

For Theorems 1 and 2 we use uniform Mordell in the form (U) in [Nguyen-Dang, *Uniform Hilbert irreducibility and Szegedy's problem*, §2](https://hexagonmath.org/pdf/2612.10995v1#page=3). This bounds the number of rational points on a smooth projective geometrically integral curve of genus $g\ge2$ over a number field of degree at most $D$ in terms of $D,g$ alone. See also the [Alpöge, Anonymous and Claude result, verification report by Sutherland](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/index.html). For Theorem 3 we additionally use Nguyen-Dang's Proposition 2.3 and its number field extension in §2.3, which use a truncated height inequality. These are external arithmetic inputs. The deductions below are relative to their stated forms.

## 2. The collision graph

For full $t$, the group of $WE_t/W$ is $P$. Indeed the maximal solvable quotient is $G/P$, and $E_t\cap W$ is Galois and solvable over $K$. Record for $t$ every intermediate field of $E_t/K$ Galois with nonsolvable group. Join distinct full parameters when their records have a common entry.

A set is independent over $W$ exactly when it spans no edge. An edge prevents independence since a shared nonsolvable field remains nontrivial over $W$. Conversely, for a nonedge $s,t$, the intersection $E_s\cap E_t$ is solvable over $K$. The group of $E_sE_t/K$ is the fibre product of the two copies of $G$ over the group of this intersection. It contains $P\times P$. This perfect subgroup survives passage to $W$, since the quotient by the image of the absolute Galois group of $W$ is solvable. Thus the pair has full product over $W$.

Suppose a smallest failing finite subset of an edgeless set has size $m>2$. Its image in $P^{m-1}\times P$ surjects on both sides. By Goursat's lemma, failure supplies a common nontrivial quotient of the sides with matching maps on the image. Pass to a simple quotient. It is nonabelian by perfectness. The images of the $m-1$ individual factors are commuting normal subgroups of this simple group. Exactly one maps onto it, contradicting pairwise independence.

For each fixed $t$ there are boundedly many entries. For a fixed entry $M$, any full $s$ recording $M$ gives a point of $(X/N)(M)$ over $s$ for some $N\triangleleft G$ with $G/N$ nonsolvable. Indeed the full fibre identifies the deck group with the Galois group up to a choice of identification, and taking the quotient fibre takes the corresponding fixed field. We have $[M: \mathbf Q]\le bd$. The genera of all quotient curves are bounded by Riemann–Hurwitz since their degrees are at most $d$ and their branch values lie among the original ones. Under condition 1, uniform Mordell bounds the number of $s$ per entry. Thus the graph has bounded maximum degree $\Delta$. Greedy coloring of its countable vertex set uses at most $\Delta+1$ colors, proving sufficiency.

## 3. The converse and the field of definition

A curve of genus one has only solvable finite automorphism groups in characteristic zero. Over an algebraic closure the translations are abelian and the origin stabilizer is cyclic. For genus zero the classification over the algebraic closure gives $A_5$ as the only nonsolvable possibility, see [Beauville, *Finite subgroups of PGL₂(K)*, introduction](https://arxiv.org/abs/0909.3942). A $K$-automorphism of order five on a genus-zero curve forces $\sqrt5\in K$, even for a conic without a $K$-point. Indeed on the three-dimensional space of global vector fields its trace after base extension is $1+\zeta+\zeta^{-1}$, by writing the automorphism as $z\mapsto\zeta z$ in a geometric coordinate for a primitive fifth root $\zeta$. This trace is in $K$ and $\zeta+\zeta^{-1}$ has minimal polynomial $x^2+x-1$ over $\mathbf Q$.

Now suppose condition 1 fails. Let $Y=X/N$ be a genus-zero quotient with nonsolvable group $H=G/N$. Take a full $t_0$ by Hilbert irreducibility. Over the open unbranched base $U$ consider the scheme $Z$ of $H$-equivariant isomorphisms from the constant family with fibre $Y_{t_0}$ to the varying fibre of $Y$. It is finite étale over $U$. Over an algebraic closure, evaluation at a chosen point of $Y_{t_0}$ identifies it with $Y|_U$, since the fibres are $H$-torsors. Hence its smooth completion has genus zero and, by the identity at $t_0$, a $K$-point. It is a projective line over $K$.

Pull the original cover back to $Z$. Its fibre at the identity point is connected, so the finite étale pullback is connected. Indeed every connected component maps surjectively to $Z$. Hilbert irreducibility over the new rational parameter gives infinitely many points of $Z(K)$ with connected pullback fibre, hence infinitely many distinct full parameters downstairs by finiteness. At each, the $H$-quotient field is the same as at $t_0$. This is an infinite clique, proving necessity.

The obstruction occurs. Take the icosahedral action of $A_5$ on the projective line over $\overline{\mathbf Q}$ and choose a number field of definition of its finitely many transformations. The quotient has genus zero by Riemann–Hurwitz and a rational point from the image of any rational point upstairs. Thus the quotient map gives a regular Galois cover of the required type with $N=1$.

## 4. Finite base changes and choosing representatives

**Deletion lemma.** If a family is independent over $W$, deleting at most $\lfloor\log_2 e\rfloor$ members suffices for independence over $LW$.

The full, possibly infinite, product of the groups over $W$ is the Galois group by finite projections and compactness. Restriction from $LW$ gives a closed subgroup $H$ of index at most $[LW:W]\le e$. If it is proper, some finite coordinate projection is deficient. Take an inclusion-minimal such projection and drop one coordinate $i$ from it and from the whole product. The factor at $i$ cannot have been contained in $H$, since the remaining coordinates of the minimal projection already have full image. Therefore the index after projection is the old index divided by $[P_i:P_i\cap H]\ge2$, using the embedded factor $P_i$. Iteration proves the claim.

In fact, when $P\ne1$ let $\mu$ be the least index of a proper subgroup of $P$. Each index reduction is by at least $\mu$, giving $\lfloor\log_\mu e\rfloor$ deletions. Here $\mu\ge5$ since smaller symmetric groups are solvable and a perfect group cannot act transitively on two to four letters. For a perfect $G=P$ with an independent selection this sharper bound is attained. Choose $j$ selected fields, take an index-$\mu$ subgroup in each and let $L$ be the compositum of their fixed fields. Independence over $W$ gives degree $\mu^j$ over $W$ after adjoining $W$, so $[L:K]=\mu^j$ as well. Each of the $j$ individual fields loses degree over $LW$, forcing all $j$ deletions.

**Block lemma.** In a countable graph, let disjoint finite blocks $B$ be given. Ignore edges within blocks and vertices outside the blocks. Suppose for each remaining vertex $v$,

$$
 \sum_{w\sim v}\frac{1}{|B(w)|}\le \frac1{16},
$$

where $B(w)$ is the block of $w$. Then there is an edgeless choice of one vertex per block.

For finitely many blocks choose uniformly and independently. An edge event that both endpoints are selected has probability $p=1/(|B||B'|)$ for its endpoint blocks. Assign it weight $x=2p$. The sum of weights incident to any block is at most $1/8$ by averaging the displayed bound over its vertices. Events depending on either endpoint block thus have total weight at most $1/4$. For each event $A$, the product of $1-x$ over its other dependent events is at least $3/4$, so $p_A\le x_A\prod(1-x)$.

For completeness, induction on the number of avoided events bounds the conditional probability of $A$ given their avoidance by $x_A$. First condition on avoiding those disjoint from its blocks, preserving $p_A$. Further conditioning on avoiding the others multiplies the upper bound by at most the reciprocal of their product of $1-x$, by the chain rule and the induction hypothesis. Positivity of all conditioning probabilities follows at each step since $x<1$. This proves simultaneous avoidance. The countable assertion follows by compactness of the product of the finite choice sets.

By [Nguyen-Dang, Lemma 2.1](https://hexagonmath.org/pdf/2612.10995v1#page=4), at most $O(m^{3/4})$ terms in any progression of length $m$ are nonfull. Indeed outside the branch locus a proper decomposition group fixes a coset for some proper subgroup $H<G$, so the parameter lifts to a $K$-point of $X/H$. Each such quotient is a geometrically integral cover of degree between two and $d$ with at most $r$ finite branch values. The difference set of the progression has size $2m-1$. Sum the lemma over the boundedly many subgroups and include the branch values.

Fix a uniform $m$ so large that every progression of length $m$ has at least $16(\Delta+1)$ full parameters. Split off $1+\lfloor\log_2 e\rfloor$ disjoint consecutive subprogressions of length $m$ in each prescribed progression. The full vertices in each subprogression form a block satisfying the block lemma by the degree bound. Select simultaneously, then apply the deletion lemma **once** to the entire resulting family. Each original progression still has a representative. Keeping one in each proves Theorem 2. For an infinite ray take consecutive blocks of equal length.

For sharpness take the compositum $L_m$ of all full fields from the first $m$ positions on one ray. Then $[L_m:K]\le |G|^m$, yet no position there works over $L_mW$ when $P\ne1$. These degrees go to infinity by the bounded gap result with $L=K$. Thus a bound $o(\log e)$ cannot suffice.

## 5. A single sequence in the presence of genus-zero quotients

For any fixed parameter in the graph, the number of its neighbors in any given progression of length $N$ is

$$
 O_{b,d,r,\epsilon}(N^\epsilon) \qquad(\epsilon>0).
$$

Use the same records as in §2. For each field $M$ in the record, count the points of $(X/N')(M)$ above the progression, where $N'\triangleleft G$ and $G/N'$ is nonsolvable. The progression lives in $M$ as well. Inertia above infinity is cyclic, hence of index at least three in the nonsolvable quotient group. There are thus at least three geometric poles, excluding a polynomial cover even after affine normalization. The asserted bound follows from [Nguyen-Dang, Proposition 2.3 and the passage to number fields](https://hexagonmath.org/pdf/2612.10995v1#page=5). The degree, genus and field degree in that estimate are uniformly bounded. This estimate concerns any vertex, including those outside the progression.

On the ray divide the index range $[2^j,2^{j+1})$ into consecutive blocks with lengths between $\lceil 2^{\eta j}\rceil$ and $2\lceil 2^{\eta j}\rceil$, merging a final short remainder. Use only $j\ge j_0$ for a sufficiently large uniform $j_0$. By the nonfull bound in §4 each block retains at least half its positions as full vertices. For each vertex the total reciprocal block size of its neighbors is at most

$$
 C_\eta\sum_{j\ge j_0} 2^{-\eta j/2}
$$

by the preceding estimate with $\epsilon=\eta/2$. Take $j_0$ large enough for the block lemma. Its single simultaneous selection has the asserted gaps, including at boundaries of successive dyadic ranges. Counting the blocks of the last complete dyadic range gives the lower bound for every large $N$. The deletion lemma completes Theorem 3.

## 6. Consequences for point fields

Suppose $H<G$ is core-free, so $G$ acts faithfully on $G/H$. For any selection above, choose arbitrarily one geometric point $Q_t$ over each selected parameter on $X/H$. If $B$ is the field over which independence holds, then

$$
 [B(Q_t:t\in J):B]=[P:P\cap H]^{|J|}.
$$

Indeed the full product over $B$ acts coordinatewise, and the orbit sizes are equal because $P$ is normal. When $P\ne1$ this base is at least two by faithfulness. Thus for regular Galois closures over $\mathbf Q$ with nonsolvable group, every interval of sufficiently many consecutive indices on any rational progression yields exponential compositum growth even for arbitrary choices of the points. For $L=K$ the exponent is uniformly linear in interval length. This is the setting of [Bilu and Luca, Conjecture 1.5](https://arxiv.org/pdf/1607.00904#page=3) with the additional regularity and group hypotheses. No assertion about solvable nonabelian monodromy is needed.

For instance, in the [construction with alternating specialization fields](../RigidSectionsAndArithmeticLoci/Independent.md), the regular $A_n$ cover for odd square $n\ge9$ comes from

$$
 x^n-\frac{2n}{n-1}x^{n-1}+\frac{n}{n-2}x^{n-2}-t.
$$

Here $P=A_n$. The cover has at most three branch values since the derivative in $x$ is $nx^{n-3}(x-1)^2$. Theorem 2 supplies jointly independent splitting fields over $L\mathbf Q^{\mathrm{solv}}$ with bounded gaps on every rational progression. In the rigid-section application, take $L$ to contain the fixed auxiliary Galois field $M$ of the construction. The designated finite summand at every selected parameter is then a single point of degree $[M: \mathbf Q]|A_n|$, simultaneously for every value of the other parameter, by disjointness from $M$. This consequence uses the hypotheses of that construction for the sections. The selection of fields itself requires no elliptic rank condition and makes no assertion about rank on the selected progression.
