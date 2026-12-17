# Lines on smooth rational blowups as Boolean witnesses

Work over the integers with $n\ge2$. In projective space with coordinates $[t:x_1:\dots:x_n]$ impose $x_i(x_i-t)=0$ and any further homogeneous equations. The resulting center $Z$ lies in the chart $t=1$, since the complementary closed subscheme has empty Proj. The Boolean equations split its affine algebra as a product of copies of the integers. Use further equations whose values at Boolean points generate either zero or the unit ideal on each factor. Thus $Z$ consists of disjoint sections.

For a width-$k$ CNF use the product of the falsity factors $t-x_i$ for positive literals and $x_i$ for negative literals in each clause, padding with $t$ to degree $k$. The sections are precisely the models. For fixed $k\ge3$ the following presentation is polynomial in the explicit input size.

Multiply each defining form by all monomials needed to reach degree $k$. The resulting list generates the ideal sheaf twisted by $k$. Take the closure of the graph of this list off the center, in the product of projective space with its target projective space. Embed the product by $\mathcal O(2,1)$. Denote the graph closure by $X$.

**Theorem.** This is a smooth projective family of geometrically rational $n$-folds. For every $1\le j<n$ its relative scheme of projective $j$-planes is

$$
F_j(X)\simeq Z\times\operatorname{Gr}(j+1,n).
$$

In particular $F_{n-1}(X)=Z$ up to canonical identification. All empty-center inputs of the same dimensions give the same polarized projective space.

**Proof.** The graph closure is the blowup along $Z$ by the Rees algebra description, polarized by $(k+2)H-E$ with $H$ pulled back from the source and $E$ the exceptional divisor. Locally at a section this is the blowup of affine space at the coordinate origin after translation. Its standard charts are affine spaces over the base. The exceptional components are projective $(n-1)$-spaces with normal bundle $\mathcal O(-1)$ and linear embedding in the target since the generators span the conormal fibers. The construction commutes with passage to fields by these charts.

On a geometric line the two projection degrees satisfy $2a+b=1$ with $a,b\ge0$. Thus the first projection is constant, so every line lies in an exceptional component. Any two points of a positive-dimensional plane lie on a line, giving the same conclusion for planes.

The exceptional components give a closed immersion of the stated disjoint Grassmannians into the Fano scheme. In each geometric fiber the tangent space at a plane $P$ is $H^0(P,N_{P/X})$. The normal sequence inside the exceptional component has last term $\mathcal O_P(-1)$ with no sections. Thus the tangent dimension equals that of the Grassmannian. Since the underlying support already agrees, the fiber is regular at closed points and the immersion is a fiberwise isomorphism. The quotient structure sheaf of the immersion is flat over the integers. Its ideal therefore remains injective on fibers and vanishes by Nakayama. This proves the scheme assertion.

## Compression as a function of dimension

Here the varying parameter $n$ measures the dimension of the smooth variety. Inputs give the Boolean generator list by its clauses. No expanded implicit equations of the graph are required. The following transfers use the stated results of [One Bit per Triple, Theorems 1 and 2](https://mkanat.github.io/axioms/complexity/comparability/sat_bits.html).

* A deterministic polynomial-time code of length $\binom nk+o(n^k)$ preserves the entire polarized isomorphism class. Decode the truth table in the form of an equivalent CNF by the cited upper theorem. Equal model sets give the same center and polarization, even if the target coordinates change.
* Assuming NP differs from coNP and the cited lower theorem, for infinitely many dimensions every fixed correct deterministic polynomial-time compressor for line existence has at least $2^{\binom nk-o(n^k)}$ distinct outputs **on presentations of a single polarized variety** $(\mathbb P^n,\mathcal O(k+2))$. Indeed apply that theorem to the composite on CNFs. Its separating family consists entirely of unsatisfiable formulas. The decoder may be arbitrary. In particular some line-free input costs at least $\binom nk-o(n^k)$ bits. The same holds for any chosen allowed plane dimension.

The claim concerns succinct presentations. Equality of polarized varieties does not imply equality of the given graph coordinates.

## The graph subfamily

Over the rationals impose $\sum_i x_i=h t$ and $x_i x_j=0$ for each missing edge of a graph on $n$ vertices, together with the Boolean quadrics. Use degree two generators. The sections are exactly the $h$-cliques. All geometric arguments above apply over this field. A reader supplies the presence bits of the edges, with one meaning that the corresponding constraint is omitted. On these bits line existence is literally CLIQUE. The following consequences inherit the assumptions and circuit models of the linked notes.

1. With $b=\binom n2-\log_2(n!)$ and polynomial-time prescribed $3\sqrt n\le h=o(n)$, [How Many Bits Can CLIQUE Forget?](https://mkanat.github.io/axioms/complexity/clique/clique_savings.html) gives a $b-h^2/256$ upper bound for sufficiently large $n$. The returned graph up to relabeling or an explicit negative answer recovers the polarized variety up to isomorphism, since a negative answer gives the empty center. Under NP different from coNP, infinitely often some negative input needs $b-O(h^2)$ bits even for decision.
2. At $h=\lceil n/2\rceil$, [A Two-Thirds Exponent, Theorem 1](https://mkanat.github.io/axioms/complexity/clique/split_symbols.html) gives size $2^{\Omega(n^{2/3}/\log n)}$ for binary monotone real gates, including bounded-error random choice.
3. At the same threshold [Near-Optimal Negation Bounds, Theorem 1](https://mkanat.github.io/axioms/complexity/clique/negations_for_clique.html) requires at least $2\log n-2\log\log n-2\log\log\log n-O(1)$ NOT gates in polynomial-size Boolean circuits, with base-two logarithms.

These last transfers are exact substitutions on the specified input bits. They give no lower bound for arbitrary encodings of smooth varieties.
