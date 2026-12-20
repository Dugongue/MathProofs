# Closed convex selection detects reflexivity

Let $K=2^{\mathbb N}$ be Cantor space, $B=\mathbb N^{\mathbb N}$ Baire space and $E$ a separable real Banach space. A Borel probability kernel $\mu$ assigns a probability law $\mu_x$ to each input, with $\mu_x(H)$ Borel in $x$ for every Borel set $H$.

**Theorem.** The following are equivalent.

1. $E$ is reflexive.
2. Every closed $F\subseteq K\times E$ with nonempty convex sections in the unit ball admits a Borel selector.
3. For every such $F$ there is a Borel probability kernel with $\mu_x(F_x)>0$ everywhere.

In the nonreflexive case one closed $F$ defeats every countable family of Borel kernels simultaneously on a Cantor set of inputs. The Cantor set can depend on the family. All sections can be taken infinite dimensional.

The proof gives a direct version of [Novikov's failure of Borel uniformization](https://www.math.cm.is.nagoya-u.ac.jp/~kihara/pdf/paper/uniformization.pdf#page=3) and transfers it to convex sets by encoding probability distributions without loss of mass. No priority claim is intended.

## A closed relation that defeats random choice

There is a closed $R\subseteq K\times B$ with every section nonempty such that for each Borel kernel $\nu$ on $B$, some Cantor set of $x$ satisfies $\nu_x(R_x)=0$.

Identify $B$ with $K\times B\times B$ by splitting streams and separating a parity bit in each coordinate. Write its points as $(a,w,v)$. Regard $x\in K$ as a sequence of codes for Borel subsets of $K$ together with a spare Cantor coordinate, by a fixed rearrangement of bits. For each coded set require $w$ to certify one of two alternatives.

* An infinite active branch witnesses ill-foundedness of that code.
* A truth assignment evaluates the code at $x$ and gives the corresponding bit of $a$ at the root.

Here are explicit coding details. Each node of the full countably branching tree has a two-bit label meaning union of all children, complement of child zero, empty set, or a basic cylinder indexed by the last entry of the node (use index zero at the root). Starting at the root activate only the indicated children. Well-founded active trees code every Borel set. Indeed at any node one can obtain any cylinder by a union having a single nonempty child, and the operations are closed under complement and countable union. For every union marked true supply the index of a true child. A union marked false must have all children false. Check leaves and complements directly. Encode all tags, branches, truth values and indices in $w$. Violations have finite witnesses, so $R$ is closed. A branch or well-founded recursion always supplies a certificate. Leave $v$ free.

Given $\nu$, choose a Borel stream $b(x)\in K$ by repeatedly extending a prefix by whichever bit gives smaller $\nu_x$-mass in the $a$ coordinate, breaking ties by zero. This is Borel by induction, and its length $n$ cylinder has mass at most $2^{-n}$. Fix valid codes for the sets $\{x:b(x)(j)=1\}$ for all $j$. At every $x$ with these codes, truth is unique and forces $a=b(x)$ throughout $R_x$. The spare coordinate gives the required Cantor set. A positive weighted mixture handles countably many kernels. Taking point masses already proves nonuniformization.

## A closed affine copy of the probability simplex

Suppose $E$ is nonreflexive. We construct a bounded sequence $(u_i)$ in its unit ball such that
$$
T(p)=\sum_i p_i u_i,\qquad
\Delta=\{p\in\ell^1:p_i\ge0,\ \sum_i p_i=1\},
$$
is an affine homeomorphism from $\Delta$ onto a norm-closed subset of $E$.

Choose a unit $z\in E^{**}\setminus E$ under the canonical identification. The hyperplane $\ker z\subset E^*$ separates points of $E$, since its annihilator in the bidual is the line through $z$. By second countability choose a countable total sequence $(h_j)$ in this hyperplane, taking a countable subcover of $E\setminus\{0\}$ by sets $\{h\ne0\}$. Fix $f\in E^*$ with $z(f)=1$.

At step $i$ choose $u_i$ of norm at most one agreeing with $z/2$ on $f,h_0,\ldots,h_i$ and all earlier functionals $g_j$ constructed below. Such finite interpolation follows from Hahn–Banach. In the quotient by the common kernel of the finite list, the prescribed evaluations define a vector of quotient norm at most $1/2$, by finite dimensional duality. Lift it with norm below one. Include also, before choosing $u_i$, finitely many members of $\ker z$ separating the finite dimensional span of the previous vectors. Then $u_i$ lies outside that span since $f(u_i)=1/2$. Choose $g_i\in\ker z$ vanishing on the earlier vectors and taking value one on $u_i$. This is possible because the restrictions of $\ker z$ to any finite dimensional subspace span its dual. Thus $g_i(u_j)=\mathbf 1_{i=j}$.

If $T(p^k)\to y$, each coordinate tends to $p_i=g_i(y)$, with $p_i\ge0$ and $\sum p_i\le1$. Every $h_j$ sees only finitely many terms, so totality gives $y=\sum p_i u_i$. Applying $f$ gives $\sum p_i=1$. Coordinate convergence of probabilities to a probability implies $\ell^1$ convergence by cutting off a finite head of mass arbitrarily close to one. This proves the assertion.

## Convexification with recovery

Index the simplex by finite strings $s$ of naturals. Encode a law on $B$ by assigning to $s$ its cylinder mass multiplied by $2^{-|s|-1}$. Write $m_s=2^{|s|+1}p_s$. Impose
$$
m_{\varnothing}=1,\qquad m_s=\sum_{j\ge0}m_{s^\frown j}.
$$
These are closed affine constraints in $\ell^1$, since the weights are constant within each level. For each basic rectangle $U\times[s]$ disjoint from $R$, require $m_s=0$ whenever $x\in U$. This too is closed in $(x,p)$ since $U$ is open. The resulting sections are convex and contain the encodings of all point masses from $R_x$. They have infinite affine dimension since the free coordinate gives arbitrarily many distinct points, distinguishable by disjoint cylinders at one level.

Send $p$ to $T(p)$. Closedness of the image and continuity of the inverse give the required closed graph $F$. From any valid vector recover a branch by always taking the least child of positive mass. The branch belongs to $R_x$, since otherwise some forbidden rectangle would meet its positive prefixes at $x$. This decoder is Borel and independent of $x$ on the closed image of consistent laws. Extend it by a constant elsewhere. Pushing any countable family of kernels through the decoder proves the asserted simultaneous zero-mass conclusion. In particular (3) implies (1).

**Transfer principle.** The same construction works verbatim for every closed relation $R\subseteq X\times B$ on a Polish input space $X$. Its convex replacement has a Borel selector exactly when $R$ does. In the forward direction use the decoder. In the reverse direction send a selected branch to its point mass, a continuous operation on branches since agreement through level $n$ leaves only a geometric tail in the simplex norm.

Consequently, in *each* separable nonreflexive space there is one closed family of bounded convex selection problems, all with nonempty sections, for which existence of a Borel selector is $\boldsymbol\Sigma^1_2$-complete in the parameter. Indeed apply the transfer with $X=B\times B$ to the closed relation $C$ constructed in [the accompanying uniformization theorem](Topology.md), retaining its parameter as the first coordinate. The two selector transformations work separately on every parameter slice.

## The reflexive direction

For reflexive separable $E$ the weak unit ball is compact metrizable, and its Borel sets agree with the norm Borel sets since norm balls are countable unions of weakly closed balls and the norm topology is second countable. Each norm-closed convex section is weakly closed by Hahn–Banach. The graph is therefore Borel in the product with the weak ball and has compact sections. The [Arsenin–Kunugui theorem, Theorem 5.12.1](https://eclass.uoa.gr/modules/document/file.php/MATH305/%CE%92%CE%BF%CE%B7%CE%B8%CE%B7%CF%84%CE%B9%CE%BA%CF%8C%20%CF%85%CE%BB%CE%B9%CE%BA%CF%8C/SynolaBorel.pdf#page=231) yields a Borel selector. Its point masses prove (3).

