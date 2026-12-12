# Full first-order arithmetic of directions reduces to finite graph realization

## A family of equivalences over localized CM fields

Fix a CM field $K$ with a chosen complex embedding, a finite conjugation-stable set $S$ of finite primes and $R=\mathcal O_{K,S}$. Put
$$
D=\{z\in R:z\bar z=1\}.
$$
Assume that $K$ contains a primitive sixth root of unity. The graph on $R$ joins $x,y$ when $x-y\in D$. This setup extends the localization in [Fang, *Additive colourings of localized heptagon unit-distance graphs*, §1](https://hexagonmath.org/pdf/2612.01379v1), where $K=\mathbb Q(\zeta_{42})$ and $S$ consists of the primes above 7.

Use the structure
$$
\mathcal A=(R,0,1,+,-,D,\ \{(u,v,w)\in D^3:uv=w\}).
$$
Only integer scalar maps are implicit. There are no extra named algebraic constants and no product with an unrestricted argument.

**Theorem 1.** For fixed $K,S$, the following problems are Turing equivalent.

1. The full first-order theory of $\mathcal A$.
2. Given a finite simple graph, does it have an **injective induced** realization in the unit-distance graph of $R$?
3. Given a finite system of unit-distance requirements and disequalities between points, is there a realization in $R$? The input contains no pinned points.
4. Given nonzero integers $a_1,\ldots,a_n$, return the complete finite list of tuples in $D^n$ satisfying
   $$
   \sum_j a_j u_j=1
   $$
   with no nonempty vanishing subsum on the left.

For the list problem this means Turing equivalence using a function oracle with a canonical finite output order. In particular the full theory is Turing reducible to the halting problem. Decidability is equivalent to the existence of a computable function of $n$ bounding the least denominator layer needed to realize every realizable induced graph on $n$ vertices. Here layer $h$ permits valuations at least $-h$ at the primes of $S$. The assertion requires neither an effective Subspace Theorem nor height hypotheses.

One direction is immediate. Either finite graph problem is an existential sentence in $\mathcal A$. Also problem 3 reduces to problem 2 by trying every partition into equality classes consistent with the disequalities and the required edges, then every completion to a simple graph on the classes. We prove the other reductions.

## Copying an edge with unit distances and disequalities

In the complex plane, suppose $x,y,z,w$ in cyclic order have consecutive distances one and $x\ne z$, $y\ne w$. Then $x+z=y+w$. Indeed $y,w$ are the two distinct intersections of the unit circles about $x,z$, so the two midpoints agree. In particular the oriented edge from $x$ to $y$ has the same displacement as that from $w$ to $z$.

Let $o$ be an unpinned base point and represent a direction $u$ by a point $o+u$ adjacent to $o$. We can copy this displacement onto an edge starting at a point $p$ reached from $o$ by a path of at most $k$ unit steps. Choose a path $o=p_0,\ldots,p_m=p$ of length at most $2k$, introduce $q_0=o+u,\ldots,q_m$, and impose the preceding four-edge and two-disequality test on
$$
p_j,\ q_j,\ q_{j+1},\ p_{j+1}.
$$
For length zero identify endpoints. Every realization forces $q_m=p+u$. Conversely the given path to $p$ can be modified to avoid steps parallel to $u$. For any parallel step $v$, replace it by $\rho v,\bar\rho v$, with $\rho$ a primitive sixth root, using $\rho+\bar\rho=1$. Now $q_j=p_j+u$ gives distinct diagonally opposite vertices in every quadrilateral. All new points belong to $R$. The choices of lengths are a finite disjunction, implemented by finitely many oracle queries.

This tests arbitrary integer linear equalities and disequalities of directions. Start at $o$, append one copy per occurrence in a sum, and compare endpoints. Move negative coefficients to the other side. At each step the current prefix length gives the required bound $k$. The construction can be large for binary coefficients, which is immaterial for this Turing reduction. Represent the constant 1 by a single common direction $e$. Although its orientation is unspecified, multiplying every displacement by $e^{-1}=\bar e\in R$ normalizes it to 1 and preserves the graph. No pins are needed.

**Recovering the list in problem 4.** Finiteness follows from [Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*, Theorem 1.1](https://arxiv.org/abs/math/0409604). Indeed $D$ is a subgroup of the finitely generated $S$-unit group. For each positive integer $k$ ask whether there exist $k$ distinct solutions. Use $k$ copies sharing the same $e$, exclude each vanishing subsum by a disequality, and for each pair of tuples choose a coordinate where they differ. All these are tests just constructed. The first negative answer determines the cardinality. Enumerating tuples of directions until that many solutions have been found produces the complete list. Shared normalization and cardinality queries avoid the need to name previously found algebraic points.

## From the lists to arbitrary quantifier alternations

The group $D$ has effective coordinates as a finitely generated abelian group. For clarity, the following construction only needs ordinary number-field computations. At primes fixed by conjugation a direction has valuation zero. At exchanged pairs its valuations are opposite. The kernel of this valuation map consists of roots of unity, by the CM property and Kronecker’s theorem. For one prime $\mathfrak p$ in each exchanged pair, a generator $a$ of a principal power $\mathfrak p^h$ gives a direction $a/\bar a$ with valuation $h$ in that coordinate and zero at the others. Such powers can be found by enumeration. To decide which residue vectors modulo these $h$ occur, for each candidate vector impose the specified valuations and zero elsewhere, with $u\bar u=1$. The associated fractional ideal is a lattice in the Minkowski embedding, and every conjugate of a direction has modulus one. Enumerate the lattice points in this bounded region and check exactly. This is effective by an inverse embedding matrix with outward-rounded rational bounds. These finitely many representatives and the principal-power directions give a unique normal form by fixing one representative per realized residue vector and allowing a final root-of-unity factor. Group operations are Presburger in these coordinates using the finite carry table.

Use a direction sort and temporarily allow affine congruences modulo positive integers in $R$. Eliminate an innermost unrestricted quantifier $\exists x$, possibly containing direction quantifiers in its scope. In an equality involving $x$ write the expression as $a x+b$ with $a$ a nonzero integer. Either such an equality is attained for some values of its internally quantified directions, or none is. In the first case enumerate the atom, introduce fresh existential direction witnesses for those values, impose $b\in aR$ and substitute $-b/a$ throughout the original scope, preserving its internal quantifiers. In the second case make all equalities involving $x$ false and try all residues modulo the common multiple of the congruence moduli. Every residue class has a representative avoiding all the equalities, since for fixed outer parameters the forbidden values remain bounded as the directions vary. Quotients $R/dR$ are finite and computable by ideal factorization, discarding the inverted primes.

After clearing denominators, equalities still have only integer coefficients and integer constants. Extra residue representatives are needed **only in congruences**. In particular the generic case replaces equalities containing $x$ by false before trying residues. Congruences remain congruences on substitution, with the modulus multiplied by $|a|$. This proves the invariant through all alternations. Universal quantifiers are treated by negation.

In the resulting direction formula the congruences depend only on residues of units in finite groups. Group equations are already Presburger. For a linear equality group the integer constant into one term with fixed direction 1, omitting zero coefficients. Partition the terms into minimal vanishing blocks. In a block choose a distinguished term $a_0u_0$ and divide by $-u_0$, obtaining
$$
\sum_{j\ne0}(-a_j)(u_j/u_0)=a_0.
$$
Here we must account for the fact that problem 4 has **integer** coefficients and right side 1. The following normalization does this without enlarging the oracle.

For an arbitrary nonzero integer right side $c$ and nondegenerate equation $\sum_j a_j v_j=c$, append $|c|$ copies of the term $-\operatorname{sgn}(c)\cdot1$. Partition this vanishing sum into minimal vanishing blocks. Each block containing a variable term must contain a constant term, since no nonempty subsum of the variable terms vanishes. A block of constant terms alone cannot vanish. In each block move one such constant to the right and multiply by its sign to obtain right side 1, treating every remaining term including the remaining constants as a coefficient times a direction variable. Minimality implies nondegeneracy for problem 4. Filter the returned lists by the required constant coordinates, recombine, and test the original equation and its nondegeneracy. Thus the normalized block ratios are effectively available. For each original block the prescribed ratios are group equations on directions. Taking the finite disjunction over partitions finishes the Presburger translation and proves Theorem 1.

**Denominator criterion.** If a computable bound on layer height exists, decide induced realization by enumerating that layer’s finitely many unit steps as in the lattice argument. For each component place one vertex at zero and enumerate steps along a spanning tree. Distinct components can be separated by large integer translates. Conversely a decision algorithm allows one to enumerate the finitely many positive graphs of each order and search for a realization of each. The largest layer found gives a computable bound. Finally finite induced realization is computably enumerable, giving the halting upper bound for the entire first-order theory.

## A conditional algorithm for all finite sets of primes

**Theorem 2.** Assume the effective Subspace assertion specified below for $K$ in every dimension. Then all four problems are decidable for every permitted $S$. Under this hypothesis first-order decidability also holds with **all constants of $R$ and all fixed scalar maps**.

The input is a special case of the announced [Alpöge and collaborator archive, file EffectiveSubspace.lean](https://alpo.ge/statements_only.tar.gz), proposition ExplicitBounds.SubspaceTheorem.exists_hyperplane_of_singleBound at precision parameter $n=0$. The [description of the archive hosted by Rubinstein](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/) explains its statements-only status. This section is conditional. The mathematical input needed here can be stated as follows.

Let $T$ include the archimedean places and finitely many finite places. In dimension $r\ge2$ use the $r$ coordinate forms and their sum. For each $v\in T$ select $r$ linearly independent forms $L_{iv}$ from this list. Use the normalized product-formula absolute values, with a complex embedding counted twice, and put $H(x)=\prod_v\max_j|x_j|_v$ for relative projective height. Assume that if $0\ne x\in K^r$ satisfies
$$
\prod_{v\in T}\prod_{i=1}^r
\frac{|L_{iv}(x)|_v}{\max_j|x_j|_v}
\ \le\ H(x)^{-(r+1)},
$$
then either $x$ has effectively bounded projective height or it lies on a homogeneous hyperplane over $K$ of effectively bounded projective height. The bounds are computable from $K,T,r$ and the listed forms. This is the required specialization because the archive uses the average logarithmic height $\log H/[K: \mathbb Q]$. In the large-height alternative its coefficient-vector bound is $4^r(r+1)^2(1+\text{listHeight})$ in those logarithmic units.

Here is the reduction, including the effective descent through the hyperplanes. It suffices to list nondegenerate solutions in $T$-units of $\sum_{j=1}^r x_j=1$. Nonzero coefficients can be absorbed by enlarging $T$ to include their prime supports, and additional prescribed conditions such as $x_j/a_j\in D$ can be checked afterward. One term is immediate.

At each $v\in T$ replace a coordinate of largest absolute value by the sum form. The selected forms are independent. Before replacement the product in the hypothesis equals $H(x)^{-r}$ by the product formula for the $T$-units. Replacement contributes precisely $H(x)^{-1}$ since the sum is 1. Thus the stated exponent applies with equality. Enumerate the bounded-height projective points and all the bounded-height hyperplanes. These are effective finite searches by normalizing one nonzero coordinate to 1 and enumerating algebraic elements of bounded height and degree via bounded integer minimal polynomials. For points the sum condition fixes the scale.

On a hyperplane $\sum b_j x_j=0$ choose a minimal vanishing subset $J$ among the nonzero terms, trying every subset of size at least two. Dividing by the negative of one term gives an equation in $|J|-1<r$ terms with no vanishing subsum. By induction with the enlarged prime support this gives finitely many possible ratios $x_j/x_{j_0}$ for $j\in J$. In the **original** sum their contribution is $c x_{j_0}$ where $c$ is the sum of these ratios. Discard $c=0$ by original nondegeneracy. The collapsed sum now has $r-|J|+1<r$ terms and remains nondegenerate, since a vanishing subsum would expand to one in the original equation. Induction again and final exact filtering complete the list. This proves the conditional algorithm.

With all fixed scalar maps the same quantifier elimination uses $a\in R$ in place of an integer. Membership in $aR$ is a finite residue test by taking a nonzero integral multiple of $a$ and using its absolute field norm. The list procedure just proved admits arbitrary field coefficients, so the integer-coefficient normalization is no longer needed.

**Why the hypothesis enters.** The classical finiteness theorem bounds the number of nondegenerate solutions. A cardinality upper bound alone gives no stopping rule when fewer solutions occur. The cardinality queries above supply exactly that stopping rule. Classical logarithmic-form methods solve two-term unit equations, and the two-place argument in [the heptagon case](Arithmetic.md) works for arbitrarily many terms there. Neither argument here bounds all the higher-rank lists. The general effectivity issue is also discussed in [*Norm Form and Decomposable Form Equations Are Effectively Solvable*, introduction](https://hexagonmath.org/pdf/2612.01090v1), which likewise invokes the announced effective Subspace Theorem. No claim of a general unconditional effective Mordell–Lang theorem is used.
