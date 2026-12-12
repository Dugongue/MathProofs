# When polynomial preprocessing cannot expose the determinant

Let $k=\mathbb F_q$ with $q>2$ fixed. Let $X$ consist of any number of vectors in $k^n$ with the simultaneous natural action on their rows, plus arbitrary fixed coordinates. A tensor input in which we change just one mode fits this setup by concatenating its columns. A comparison partner can be included in the fixed coordinates.

Consider a function $B$ on $X$ whose value is an ordered system of tensors of order at most $a$ on a fixed list of auxiliary spaces and their duals. The total auxiliary dimension is polynomial in $n$. The tensors may include auxiliary data independent of the input. Write $H$ for the product of the general linear groups on the auxiliary spaces.

**Lifting assumption.** For each $g\in\mathrm{SL}_n(k)$ there exists an $h\in H$ such that
$$
                    B(gx)=hB(x)\qquad\text{for every }x.
                 \tag{1}
$$
The lifts can be nonunique. We do not assume an action of the special linear group on any of the auxiliary spaces. The quantifier order in (1) is essential. In particular the hypothesis is stronger than an affirmative answer to an isomorphism question for each $x$ separately.

**Theorem.** For constant $a$ and a fixed polynomial dimension bound there is a constant $c$ such that for all sufficiently large $n$ the following holds. Suppose each monomial of the reduced coordinate functions of $B$ uses at most $n-c$ rows of the moving input. Then (1) holds with $\mathrm{GL}_n(k)$ in place of $\mathrm{SL}_n(k)$.

There is no bound on total degree in this assertion. Missing rows can depend on the monomial. Even the following weaker condition suffices. For each prime $\ell\mid q-1$, put $m$ equal to the full $\ell$-part of $q-1$. In each monomial, at least $c$ of the row degrees must be zero modulo $m$. The sets of these rows may be different for different primes.

This is an obstruction to preprocessing for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The answer to any invariant question about $B(x)$, including ordinary isomorphism between two disjoint output systems, cannot distinguish two inputs related by the full general linear group. For disjoint systems take the two output copies with independent spaces so the comparison question is invariant under their two changes of bases. Section 3 gives an adaptive version and an application to hidden kernel and image spaces.

## 1. Simultaneous local lifts

Use one prime power $m$ at a time. Choose a generator $\zeta$ of the subgroup of order $m$ in $k^\times$. Write $D$ for the diagonal matrices of powers of $\zeta$ whose exponents sum to zero modulo $m$. The alternating group $A_n$ permutes the positions. The group
$$
     \{(g,h)\in(D\rtimes A_n)\times H:
                    B(gx)=hB(x)\ \text{for all }x\}
$$
projects onto $D\rtimes A_n$. The same argument works when only this subgroup is assumed in (1).

We use the local construction in [Marginals, Sections 1–3](Marginals.md). For precision we give the exact properties used and explain why the changes of group and size are legitimate. Use the sum of the auxiliary spaces and the marked $n$-space as the ambient representation. Take an inclusion-minimal subgroup surjecting onto $D\rtimes A_n$. The proof in Section 2 there gives a normal $\ell$-group $P$ surjecting onto $D$, by taking a Sylow subgroup of the preimage. Decompose the auxiliary spaces over the algebraic closure into $P$-isotypic components. Every type has a support of size at most a constant $s$. Indeed choose $s$ larger than the exponent in the polynomial bound on the total dimension including the marked space. Then all three inequalities in (2) of that proof hold with this constant $s$, using $\max(1,a)s$ as the largest union size. The normalizer argument requires only that $P$ is an $\ell$-group.

In particular, for $u,v$ distinct and outside a union $U$ of at most $a$ such supports, there is an element of $P$ which acts trivially on the components in question and projects onto the difference $e_u-e_v$ in exponent notation. To see this directly choose a five-set off $U$ containing $u,v,w$ with $w$ distinct. Use the supported lift of a three-cycle there sending $u$ to $v$ and fixing $w$. It centralizes the image of $P$ on each of the components, by [Marginals, Section 2](Marginals.md). Conjugate a lift in $P$ of $e_u-e_w$ by this permutation lift and take the ratio in the appropriate order. This gives the assertion, since conjugation permutes the projected coordinates.

There are also simultaneous auxiliary invertible maps $h_*$ over $k$ with the following property. On any list of at most $a$ isotypic components with union of supports $U$, these maps agree with one common element $p_U\in P$ whose exponent vector on $U$ agrees with $e_1$. Indeed apply the consistent words of [Marginals, Section 3](Marginals.md), starting with an element projecting onto $e_1-e_2$. On each component use the word for its smallest support. The word for $U$ agrees with each of these by (3) there. Its projection at each coordinate of $U$ agrees with the singleton prescription by including the marked space, whose coordinate characters have singleton supports. Evaluation respects duals and the assembled maps descend by Frobenius. These steps use differences of exponent vectors and identities of group words. The difference generators, their singleton supports and the identities hold unchanged over $\mathbb Z/m\mathbb Z$ for every prime power $m$ considered here. None of these local-lift arguments uses a bound on the number or order of equations defining the original subgroup. The arity bound enters only through the number of components on which simultaneous agreement is needed.

## 2. The input monomial does not use up the support budget

Write
$$
                       B(x)=\sum_M b_M M(x)
$$
in the reduced basis of polynomial functions. For a monomial $M$ write $\alpha_i$ for its degree in the moving entries of row $i$, modulo $m$.
Since a diagonal element scales monomials, every $p\in P$ of projected exponent $d$ satisfies
$$
                         p b_M=\zeta^{\sum_i d_i\alpha_i} b_M .
                   \tag{2}
$$
These are vector equalities by uniqueness on the grid. Consider one output tensor at a time and project onto a tensor product of isotypic components in its factors. Projection commutes with $P$, so (2) holds for this piece as well.

If the piece is nonzero, the difference lifts of Section 1 imply that $\alpha_i$ is constant outside the union $U$ of its supports. Taking $c=as+1$, at least one of the guaranteed zero entries is outside $U$. Thus **all** of the exponents outside $U$ are zero modulo $m$. Consequently $h_*$ acts on this piece by $\zeta^{\alpha_1}$, by applying (2) to $p_U$. Summing the pieces and then the monomials proves
$$
                     B(\operatorname{diag}(\zeta,1,\ldots,1)x)=h_*B(x).
$$
Doing this separately for every prime divisor gives lifts of a generating set of determinants. Composing with (1) proves the theorem.

There is a size tradeoff. For bounded $a$ one can allow total dimension up to $\exp(\eta\sqrt n\log n)$ and require $c=O_a(\sqrt n)$, choosing $\eta$ sufficiently small depending on the field and $a$. This follows by taking the original support size in [Marginals](Marginals.md). In particular a fixed positive fraction of missing rows suffices throughout that size range.

## 3. Consequences for algorithms

An adaptive decision tree may choose a fresh preprocessor and a fresh invariant question at each node. It suffices that each chosen preprocessor satisfies the hypotheses as a function on the **whole** input space, with common size and arity bounds. Each question can have arbitrary computational cost. Identical transcripts on general-linear translates follow by induction, without any bound on the depth. The conclusion persists for random choices whenever the hypotheses hold for each fixing of the coins. This model allows exact ranks, simultaneous TI decisions and comparisons of computed auxiliary structures. It requires that branching on the raw input also occur only through the allowed tests.

In particular an invariant question may use the actual image or kernel of an output matrix, with its induced structures and any further intrinsic operations. These need not have fixed dimensions and need no polynomial choice of bases. For example take a tuple of matrices and maps satisfying (1) jointly with the usual domain and range actions. On a general-linear translate the simultaneous lift supplied by the theorem also transports all the images and kernels. Any yes/no question unchanged by these simultaneous transports has the same answer. This applies even when large defects prevent use of the inverse argument of [Words](Words.md). The joint lift assumption matters when auxiliary structures are coupled.

For a concrete pair that must be distinguished in special-linear TI, take arbitrarily large concise cubes with **every** comparison to themselves having all determinants one. Such cubes result from [the finite symmetry construction](../FiniteSymmetryTensorTransport/Finite.md) with all three exponent rows zero. Dualizing to the natural three-tensor action does not change this property. If $T$ is such a cube and $g$ acts on just one mode with determinant different from one, the pairs $(T,T)$ and $(gT,T)$ have different special-linear answers, by composition. Apply the theorem with the second cube fixed. No decision tree of the above kind distinguishes them with success probability greater than one half on both inputs.

One can also state the conclusion without algorithmic assumptions. If a function satisfying (1) distinguishes such a pair by its output orbit, then for some prime divisor there is a reduced monomial whose row degrees equal the same **nonzero** residue modulo the corresponding prime power on all but at most $as$ positions. Indeed if every coefficient piece in Section 2 had zero outside residue for every prime, the same extension would work.

This constraint is on actual functions on finite inputs. A high formal degree due to field equations alone cannot evade it. Compare [PointCost](PointCost.md), where a formal circuit lower bound from the [OpenAI Hamiltonian cycle preprint](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026) is applied to a specific relative character under additional restrictions. Here the output can be an entire orbit of systems, and no circuit lower bound is invoked.

The theorem leaves room for preprocessing without simultaneous lifts, for monomials using nearly every row with aligned nonzero residues, and for methods that work on a restricted domain without global equivariance. In particular an arbitrary reduction to ordinary TI is free to exploit the coordinates of the input in ways that violate (1).

