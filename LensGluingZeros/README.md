# Exactly when can two gluing counts coincide?

**Conditional written theorem.** Given a finite grammar of fillings glued along the same boundary and two finite groups, one can compute the full semilinear set of rule multiplicities on which the numbers of free homotopy classes of maps into the two classifying spaces agree. In particular, one can decide whether there is even one agreement and produce a witnessing filling. This uses [OpenAI, *Vojta’s conjecture and strong Bombieri–Lang*, Theorem A, page 2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf#page=2) as a hypothesis. No complexity bound or formal verification is claimed.

The Lens comparison of individual multiplicative signatures uses ratios. Comparing totals allows cancellation among arbitrarily many signatures. We first give the reduction to unit equations and then prove the needed effectivity directly from Theorem A, including the exceptional locus. Effective unit equations have also been studied via a different hypothesis, the announced effective Subspace Theorem, as in [this earlier enumeration result](https://hexagonmath.org/pdf/2612.00881v1). We make no priority claim for that arithmetic step.

## Multiplicative coordinates and an additive observation

A finite ranked grammar has finitely many sorts, a start sort and rules $r$ each producing a sort from an ordered list of child sorts, possibly empty. We use finite derivation trees. Each rule has nonnegative integer weights $b_{ir}$ for coordinates $1\le i\le m$. For a tree with rule counts $n=(n_r)$ take the observation

$$
 F(n)=\sum_{i=1}^m c_i\prod_r b_{ir}^{n_r},\qquad c_i\in\mathbb Q,\quad 0^0=1.
$$

**Claim.** Under Theorem A one can compute all attainable $n$ with $F(n)=0$ as a finite union of sets $a+\mathbb N v_1+\cdots+\mathbb N v_k$, with all vectors nonnegative integral. One can impose any finite Boolean combination of such equalities and Presburger conditions on the counts. In particular two observations can be compared by subtraction. Even polynomial identities among finitely many observations are covered, by expanding products.

Split into finitely many cases specifying which $n_r$ are positive. Omit unused rules and identically zero terms on each case. If no terms remain the entire case works. Otherwise write $u_i=c_i\prod_r b_{ir}^{n_r}$ for the surviving terms and take $S$ to include every prime in any nonzero coefficient, denominator or surviving base. The $u_i$ are rational $S$-units, meaning rational numbers with zeros and poles only at these primes.

A sum vanishes precisely when the terms admit a partition into minimal zero sums. Existence follows by removing one inclusion-minimal vanishing subsum at a time. Enumerate all partitions without singletons. For each block with reference term $u_j$, list all nondegenerate solutions of

$$
 1+\sum_{i\ne j}x_i=0
$$

in rational $S$-units, with indices restricted to the block. Nondegenerate means that no nonempty proper subsum, including those involving the constant, vanishes. The next section supplies the algorithm. For each choice of solution require $u_i/u_j=x_i$. Check signs and impose the affine integer equations

$$
 \sum_r (\nu_p(b_{ir})-\nu_p(b_{jr}))n_r
 =\nu_p(x_i)-\nu_p(c_i/c_j)\qquad(p\in S).
$$

These tests are exact by unique factorization. Thus the zero set on unrestricted counts has a computable Presburger description.

To impose the grammar, output a terminal naming each rule before the ordered list of its child nonterminals. This context-free grammar spells precisely the preorder traversals. Its Parikh image is effectively semilinear by the [constructive Parikh theorem](https://arxiv.org/abs/1006.3825). Intersect in Presburger arithmetic. To obtain an explicit semilinear presentation one can even enumerate finite lists of linear sets and test equality of the formulas, using the equivalence of Presburger definability and semilinearity. After finding a feasible vector, enumerating trees of its specified total size recovers a witness.

## Effective unit equations from truncated Vojta

Here is a proof for rational $S$-units, sufficient for the claim. Work in the torus $T=\mathbb G_m^q$ with coordinates $x_1,\ldots,x_q$. Put $x_0=1$. Inside $\sum_{i=0}^q x_i=0$ discard the union $E$ of all proper nonempty subsum loci. We enumerate the desired points by dimension induction on closed irreducible subvarieties $Y$ of this hypersurface over $\mathbb Q$. Discard any $Y$ contained in $E$ and solve dimension zero by polynomial factorization.

**Why the logarithmic canonical bundle is big.** On the smooth locus of a positive-dimensional $Y$ of dimension $d$, translate the tangent planes to the identity using the differentials $dx_i/x_i$. The resulting map to the Grassmannian is generically finite onto its image. To prove this we may pass to a complex irreducible component. None lies in $E$ by conjugacy.

Suppose the general fibre has positive dimension. Through a general point take an irreducible algebraic curve in its fibre, so all logarithmic tangent vectors along the curve lie in a fixed plane $P$. On the smooth projective model of the curve at least one coordinate has a pole. The vector of orders of the coordinates there is a nonzero integer vector in $P$. Indeed every linear form annihilating $P$ gives an identically zero combination of logarithmic differentials on the curve. Taking residues gives the asserted orthogonality.

Thus on a nonempty open set each tangent plane contains some nonzero integer vector. For each fixed vector the incidence condition is closed. By the Baire theorem on a complex coordinate ball, one fixed vector $a$ works identically on the component. The derivation $\delta=\sum_i a_i x_i\partial_{x_i}$ therefore preserves the ideal of the component, by differentiation at smooth points. Put $a_0=0$. For every $k\ge0$ we have $\sum_i a_i^k x_i=0$ there, taking the zeroth powers as one. The Vandermonde matrix on the distinct $a_i$ forces the subsum at each distinct value to vanish. There are at least two values since $a\ne0$. This contradicts exclusion of $E$.

Compactify in $(\mathbb P^1)^q$ and use [resolution in characteristic zero](https://www.math.purdue.edu/~wlodarcz/singularities/Resolution.pdf) to obtain a smooth projective $X$ with morphism $f$ onto the closure, birational and an isomorphism over a computable dense open $U\subseteq Y$. Arrange that the **reduced inverse image of the toric boundary** is normal crossings and take this as $D$. Exceptional components over the interior mapping entirely into the torus are omitted from $D$. Pullbacks of the $dx_i/x_i$ have at most logarithmic poles on $D$, since locally each coordinate is a unit times a monomial in boundary parameters with integer exponents. Their $d$-fold wedges give sections $s_I$ of $L=K_X+D$. On the smooth isomorphism open their projective map is the Plücker form of the logarithmic tangent map. Its image has dimension $d$, so $L$ is big. Shrink $U$ to this open.

**Computing a proper set containing every relevant point.** Choose a sufficiently positive projective twist $B$ so that $B$ and $L\otimes B$ are generated by global sections. Choose generators $t_j$ of $B$ and include all products $s_I t_j$ among generators of $L\otimes B$. Present the height of $L$ as the difference of the resulting projective heights. On $U$ this gives the exact inequality

$$
 h_L(P)\ge h([s_I(P)]).
$$

Indeed dropping the extra coordinates decreases each local maximum, and the retained product coordinates give the sum of the two projective heights. This avoids an unspecified height comparison constant. The twists and generators can be found by increasing the twist and checking the base loci by projective elimination.

Use a projective model with the graph of $f$ and take the scheme inverse image of the toric boundary for the contact test. Its generic support is precisely $D$, as allowed in Theorem A. Enlarge the excluded prime set to cover $S$ and denominators of model data. A rational $S$-unit tuple in $U$ lifts to a rational $P$ whose reductions away from these exclusions have every torus coordinate finite and nonzero. Its truncated count is therefore zero, even if reduction meets an exceptional divisor above the interior. Its logarithmic root discriminant is also zero.

Apply Theorem A with degree bound one, $A=L$, the same presentation on both sides, and $\varepsilon=1/2$. The output is a proper closed $Z\subset X$ and a computable integer $C$. Outside $Z$ the projective height of the Plücker coordinates is at most $2C$. List the finitely many rational projective tuples of that height or less, allowing the larger primitive coordinate bound $2^{4C}$ if convenient. Each inverse image on $U$ is proper by the tangent-map argument. Take their closures in $Y$ together with $Y\setminus U$ and $f(Z)\cap Y$. The last set is closed by properness and has smaller dimension. These are computable by elimination and their union is proper. Recurse on its irreducible components, retaining exactly the desired unit points at the leaves. This accounts for the entire arithmetic exceptional set.

## Classifying-space counts with a common boundary

Take a connected finite CW complex $L$ with a basepoint and a finite list of connected finite CW complexes $P_r$ containing $L$ as a subcomplex. Assume explicit finite presentations of their fundamental groups and maps induced by inclusion, as obtained for example from finite simplicial data. For each node take its own copy of $P_r$ and identify all copies of $L$ by the specified markings. Write $X_t$ for the resulting filling. For a finite group $G$, consider free homotopy classes $[X_t,BG]$.

Let $\beta:\pi_1L\to G$ range over all homomorphisms. For each $g\in G$ centralizing the image of $\beta$, let $b_{(\beta,g),r}$ count homomorphisms $\pi_1 P_r\to C_G(g)$ restricting to $\beta$. These numbers are computable by finite enumeration. Then

$$
 |[X_t,BG]|=\frac1{|G|}\sum_{\beta}\sum_{g\in C_G(\operatorname{im}\beta)}
 \prod_r b_{(\beta,g),r}^{n_r}.
$$

Indeed based classes into a $K(G,1)$ correspond to fundamental group homomorphisms, by extending over the cells using the vanishing higher homotopy groups. Forgetting the basepoint takes conjugacy orbits. By van Kampen a homomorphism is exactly a compatible family on the pieces. Being fixed by conjugation by $g$ means each image lies in $C_G(g)$. Burnside averaging gives the formula, with no injectivity assumption on the boundary homomorphisms.

Consequently one can decide simultaneous polynomial identities among these counts for many groups and many fillings whose multiplicities are constrained together by Presburger conditions. For instance one can compute all sizes at which two targets admit equal counts somewhere in a grammar, and all sizes at which they do so on every filling, by projection and complementation. Both size sets are effectively ultimately periodic, taking size to mean the total number of pieces.

## What changes with commuting matrix weights?

The same conclusion holds for finitely many commuting rational matrices simultaneously diagonalizable over $\mathbb Q$, with a rational initial column and final row. In a common eigenbasis the scalar observation is the displayed exponential sum. Clear a positive denominator per rule in all coordinates and track the signs of the resulting integer bases by parity cases. A common eigenbasis can be found by successive eigenspace intersections.

There is an unconditional undecidability result close to this statement. For general commuting weights, even **one equality between two nonnegative scalar observations** can encode [Hilbert’s tenth problem](https://sites.math.rutgers.edu/~zeilberg/akherim/yvm.pdf). A regular word grammar suffices. Each transition is a zero-one matrix $I+N$ with $N^2=0$, and every product of five of the increments $N$ is zero.

To see this, express an integer polynomial equation over the naturals using auxiliary variables, additions, multiplications and constants. Equate the two sides after separating positive and negative terms. Summing squares of the resulting equations gives one polynomial $p$ of degree at most four with the same existential answer. For each variable $z_i$ use four distinct letters in the regular block $(a_{i1}a_{i2}a_{i3}a_{i4})^*$, concatenating these blocks in variable order. All four counts equal $z_i$.

For each monomial of degree $k\le4$ assign its occurrences to distinct copies of their letters. Take a basis indexed by subsets of those $k$ occurrences. For an assigned letter the increment adjoins its occurrence to a subset if absent, and sends the basis vector to zero if present. Unused letters have zero increment. The increments commute and square to zero. Any fivefold product vanishes. From the empty subset to the full subset the product of transition powers has entry exactly the monomial, by $(I+N)^z=I+zN$. The empty monomial uses dimension one. Take the direct sum, place one seed on each empty subset, and read the positive and negative coefficients separately on full subsets. Equality of the two nonnegative outputs is exactly $p=0$. This boundary concerns the matrix extension of the observation model. The finite-group filling formula uses scalar coordinates throughout.
