# One extremal line detects simultaneous ordinary reduction

## 1. Statement and status

Consider the following assertion for a fixed prime $\ell$.

**Range.** Let $U$ be a continuous semisimple $\overline{\mathbf Q}_\ell$-representation of $G_{\mathbf Q}$, defined over a finite coefficient extension, de Rham at $\ell$ and unramified outside a finite set. Suppose that away from a finite set the geometric Frobenius polynomials are monic in $\mathbf Z[X]$ and all their roots have complex absolute value $p^{w/2}$ for a fixed integer $w\ge0$. Then its de Rham weights are nonnegative. Our convention gives $\mathbf Q_\ell(1)$ weight $-1$.

This is the lower bound in the $F=E=\mathbf Q$ case of the GLn source's [HodgeTateRangeForPureRepresentations](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Local/Periods/HodgeTateRange/Statement.lean). See [hodgeTateRange and weights_of_isArithmeticRep](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Local/Periods/HodgeTateRange/Main.lean) and the filtration interpretation in [iff_fil_zero and iff_weights](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Comparison/NonnegativeWeights/Weights.lean). The source proof has an elliptic-curve input. We use the classical assertion above as an explicit hypothesis without independently certifying the formal development or its comparison with classical period rings.

**Theorem.** Assuming Range, every finite family of smooth projective varieties over number fields has infinitely many common rational primes $p$ of good reduction for which the following hold.

* At every place over $p$, in every degree, the crystalline Newton polygon equals the Hodge polygon. This persists under finite base extension.
* At all these places absolute Frobenius is bijective on every $H^i(\mathcal O)$.

Consequently [ProofAtlas 442](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) holds for every characteristic-zero field and every model in the question, even simultaneously for any finite family over the same base. The proof gives infinitude without a density estimate for rational primes.

**Unconditional reduction.** For any given family, one explicit integer trace detects the entire first conclusion one prime at a time. If there are only finitely many simultaneous ordinary primes, we construct a counterexample to Range with a unique negative weight, equal to $-1$ with multiplicity one. Only tensor and exterior powers of étale cohomology groups, Tate twists and semisimplification are needed. Section 5 gives an equivalence for this restricted class.

For background on the ordinary-prime problem see [Suh](https://arxiv.org/abs/2410.01182). The use of integrality after a Tate twist to force ordinary primes has a precedent in [Joshi's work on abelian varieties](https://arxiv.org/abs/1603.09407). Here we combine all the places, objects, degrees and strict Hodge breaks into a single representation with a one-dimensional lowest graded piece.

## 2. Reduction to rational primes

For each $X/F$ in the list, regard $X$ as a smooth projective $\mathbf Q$-scheme $Y$ by composition with the finite étale map $\operatorname{Spec}F\to\operatorname{Spec}\mathbf Q$. This operation preserves dimension and allows disconnected schemes. Spread everything out and exclude finitely many primes including $\ell$, primes ramified in any $F$ and those of bad reduction. Shrinking further, integral de Rham and Hodge cohomology are locally free and commute with base change, with Hodge-to-de Rham degeneration. This follows by spreading the characteristic-zero statements for finitely many coherent cohomology groups and differentials.

Index by $j=(Y,i)$ all nonzero groups

$$
V_j=H^i_{\mathrm{ét}}(Y_{\overline{\mathbf Q}},\mathbf Q_\ell),
\qquad b_j=\dim V_j,\qquad i_j=i.
$$

By smooth proper de Rham comparison, the weights of $V_j$ are

$$
h_{j,1}\le\cdots\le h_{j,b_j},
\qquad \#\{a:h_{j,a}=r\}=\dim H^{i-r}(Y,\Omega^r).
$$

At each remaining $p$, geometric Frobenius has monic integral characteristic polynomial, with all roots of complex absolute value $p^{i/2}$ by smooth proper base change and the Weil conjectures. By [Katz and Messing](https://collaborate.princeton.edu/en/publications/some-consequences-of-the-riemann-hypothesis-for-varieties-over-fi/) these roots also give the crystalline Frobenius polynomial of the special fibre. Let $\nu_{j,1}\le\cdots\le\nu_{j,b_j}$ be their valuations with $v_p(p)=1$. For every $k$ we have

$$
d_{j,k}(p)=\sum_{a=1}^k\nu_{j,a}-s_{j,k}\ge0,\qquad
s_{j,k}=\sum_{a=1}^k h_{j,a},\qquad d_{j,b_j}(p)=0.
\tag{1}
$$

This is the Newton-above-Hodge inequality for smooth proper good reduction, also available directly for the generic Hodge filtration by [Yao's comparison theorem](https://people.math.harvard.edu/~zyao/research/paper/Newton_above_Hodge.pdf).

The slopes for $Y$ are a sorted union of the slopes at places $v\mid p$ of $F$, the list for $v$ repeated $f_v=[\kappa(v):\mathbf F_p]$ times. Indeed, after extending the residue field to one splitting all these places we have a disjoint union of conjugate fibres. Taking a power of Frobenius and dividing the valuations by that power preserves the normalized slopes. The Hodge lists combine in the same way.

Equality in the union forces equality in each list. In fact for any one list, omitting indices $j$ and writing $d_0=d_b=0$, summation by parts gives

$$
\sum_a(h_a^2-\nu_a^2)
=\sum_a(h_a-\nu_a)^2+2\sum_{k<b}d_k(\nu_{k+1}-\nu_k)
\ge \sum_a(h_a-\nu_a)^2 .
$$

Apply this componentwise using (1) over each local field. The left sides sum with positive multiplicities to zero when the unions agree. This also explains why a change of the number field does not weaken the result.

## 3. One trace

For each $j$ use just the indices
$B_j=\{k:1\le k<b_j,\ h_{j,k}<h_{j,k+1}\}$.
At the two endpoints the polygons agree. Between successive Hodge breaks the Hodge polygon is a straight line and the convex Newton polygon lies below its chord. Hence equality at the chosen indices is equivalent to equality everywhere.

Form the single representation

$$
T=\bigotimes_j\ \bigotimes_{k\in B_j}
     \left(\bigwedge^k V_j\right)(s_{j,k}).
\tag{2}
$$

An empty tensor product denotes the trivial representation. In each exterior power the lowest weight $s_{j,k}$ has multiplicity one. Its graded piece is the determinant line of the entire collection of weight spaces through $h_{j,k}$. Thus $T$ has lowest weight zero with multiplicity one by the tensor rule. Its pure Frobenius weight is

$$
W=\sum_j\sum_{k\in B_j}(k i_j-2s_{j,k}).
$$

Each summand is strictly positive by Hodge symmetry, since the average of the first $k$ weights is strictly below the overall average $i_j/2$.

All Frobenius eigenvalues of $T$ are integral away from $p$ since only powers of $p$ have been divided out. At $p$ the minimum valuation is

$$
D(p)=\sum_j\sum_{k\in B_j}d_{j,k}(p)\ge0.
\tag{3}
$$

Indeed, eigenvalues in an exterior power are all products with the indicated number of distinct indices, counting multiplicity, and in tensor products every choice of indices in distinct factors is allowed. These assertions follow by triangularization. They hold for every embedding of the root field into $\overline{\mathbf Q}_p$. The characteristic polynomial has rational coefficients, since all the root multisets are stable under conjugation. It is therefore in $\mathbf Z[X]$.

If the polygons agree, exactly one root of $T$ is a $p$-adic unit, counted with multiplicity. In each exterior power the first $k$ Newton slopes are then separated by a strict gap from the rest. Every other choice has strictly higher valuation. If the polygons fail to agree even once, all roots have positive valuation by (3). We obtain the exact criterion

$$
\text{simultaneous ordinary reduction at }p
\quad\Longleftrightarrow\quad
p\nmid\operatorname{Tr}(\operatorname{Frob}_p\mid T).
\tag{4}
$$

In particular the test uses an integer independent of $\ell$. No compatibility between choices of unit roots at different primes is needed.

## 4. The obstruction

If the index sets are all empty there is nothing to prove. Otherwise $W\ge1$. Set $M=\max(2,\max_j b_j)$. Every positive gap in (1) is at least $1/M$. Indeed a Newton polygon of a rational polynomial has vertices with integer coordinates, so its ordinate at integral $k$ on a segment of horizontal length $r$ belongs to $\tfrac1r\mathbf Z$, with $r\le b_j$.

Suppose now that the nondivisibility in (4) occurs at only finitely many primes. Outside a finite set $D(p)\ge1/M$. Consider

$$
U=\left(T^{\otimes M}(1)\otimes_{\mathbf Q_\ell}
        \overline{\mathbf Q}_\ell\right)^{\mathrm{ss}}.
\tag{5}
$$

At these primes the smallest valuation in (5) is $MD(p)-1\ge0$. Integrality away from $p$ and rationality persist, hence all the polynomials are monic integral. The new pure weight $MW-2$ is nonnegative. The representation is unramified away from a finite set and continuous, since a composition series and all subquotient maps can be defined over a finite extension of $\mathbf Q_\ell$. Semisimplification preserves the Frobenius polynomials and also the multiset of de Rham weights by stability under subquotients and filtered exactness. Consequently the unique negative weight of $U$ is $-1$ with multiplicity one, contradicting Range. No semisimplicity assumption on geometric cohomology entered the argument.

## 5. A converse on geometric tensors

There is an unconditional equivalence between the following two assertions.

1. Every finite family as above has infinitely many rational primes of simultaneous equality of polygons.
2. Range holds for the semisimplifications of Tate twists of tensor products of exterior powers of the groups $V_j$, even if one only tests those with a one-dimensional lowest graded piece and lowest weight at least $-1$.

The second implies the first by (5). Conversely, use the first for the finite list of groups entering a proposed representation. At each such ordinary prime the multiset of valuations of Frobenius roots for the whole tensor expression equals its multiset of de Rham weights, by the identical addition, exterior power and twist rules. At one such prime outside the exceptional set its Frobenius polynomial is integral, so all those weights are nonnegative. This proves even the unrestricted geometric tensor version. The same argument gives the upper bound $w$ by Hodge symmetry.

## 6. From unit roots to the requested density

At a good place with residue field $\mathbf F_{p^f}$, integral crystalline cohomology is free after the exclusions in Section 2, by crystalline comparison for the smooth proper lift over the Witt vectors. Its reduction modulo $p$ identifies functorially with de Rham cohomology of the special fibre. In degree $i$, the $f$-fold Frobenius on this reduction kills the first Hodge filtration step, because pullback by absolute Frobenius annihilates positive-degree forms. On the quotient $H^i(\mathcal O)$ it induces the $f$-fold Frobenius on coherent cohomology. The multiplicity of nonzero roots in the reduced polynomial is exactly the number of unit roots before reduction. At equality of polygons this is $\dim H^i(\mathcal O)$. Thus the linear map on this quotient is invertible, and so is the original semilinear Frobenius.

Now let $A$ be any finitely generated $\mathbf Z$-subalgebra of a characteristic-zero field, with the given model or finite family of models. In every nonempty open of $\operatorname{Spec}A$, pass to a nonempty principal open where the models are smooth projective. Choose a closed point of its rational generic fibre. Its residue field is a number field $F$, and the point spreads to a map from $\operatorname{Spec}\mathcal O_F[1/N]$ to this open for some $N$. Apply the theorem to the resulting varieties over $F$. Images of the good finite places obtained are closed points since their residue fields are finite. Bijectivity of absolute Frobenius on coherent cohomology descends along the resulting extensions of finite fields by base change and perfectness. This gives the asserted Zariski density, including degree $i=\dim X$ required by the target.

Under the same Range hypothesis, [Bhatt, Schwede and Takagi, Theorems A and B](https://arxiv.org/pdf/1307.3763) now give their simultaneous test-ideal and multiplier-ideal comparison for all real exponents in Conjecture 1.3, and dense $F$-injective type for every finite type Du Bois scheme over a characteristic-zero field.
