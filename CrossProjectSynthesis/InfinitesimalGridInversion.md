# Polynomial Calculus with inversion on infinitesimal grids

Let $F\supseteq\mathbb F_q$, let $x=(x_1,\dots,x_N)$, and put $r_i=x_i^q-x_i$. For an integer $\ell\ge1$, include as axioms all products $r^\alpha=0$ with $|\alpha|=\ell$. The quotient retains the Taylor coefficients of total order below $\ell$ at every point of the finite grid. In particular $\ell=1$ gives the ordinary finite-field axioms.

**Theorem.** Consider any sparse, fully annotated Polynomial Calculus with Inversion refutation from these axioms and a list of polynomial equations of degree at most $D$. For each inversion with square matrices $A,B$, assume that $\operatorname{rank}(AB-I)(a)\le k$ at every $a\in\mathbb F_q^N$. There is an ordinary PC refutation of sparse size
$$
  (2+N+q+D+S)^{O(k+\ell)},
$$
where $S$ charges the input, lines, matrices, premise references and binary exponents. The simulation is constructive under the rank hypothesis. For fixed $q,k,\ell$ and a fixed finite coefficient field it takes polynomial binary time for polynomially bounded $D$. Equivalently, a verifier may check the sufficient determinantal condition below by expanding and reducing all $(k+\ell)$-minors. The bound is independent of the degrees of the inversion annotations.

The result combines the finite-grid inversion simulation with the use of nilpotent filtrations in tensor transporter calculations. It replaces a condition on all infinitesimal coefficients of the inversion defect by a numerical rank condition at ordinary grid points, with a precise cost for retaining the jets. [Finite-field inversion simulation](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/IsomorphismAndProofComplexityCrossovers/proof-complexity.md) · [Symbolic-rank simulation](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/InversionProofComplexity/rank-sensitive.md) · [Local-ring filtration](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/FixedRingFour/Geometry.md) · [Original inversion rule](https://arxiv.org/html/2305.19320#S2.SS3)

## Rank on the thickening

Write $J=(r_1,\ldots,r_N)$. Evaluation and the Chinese remainder theorem give $J=\prod_{a\in\mathbb F_q^N}\mathfrak m_a$, where $\mathfrak m_a=(x_i-a_i)_i$. The ideals are pairwise comaximal, so $F[x]/J^\ell$ is the product of $F[x]/\mathfrak m_a^\ell$. In the factor at $a$, take an invertible minor of the defect $E=AB-I$ of size $s=\operatorname{rank}E(a)$, using the empty minor for $s=0$. Block elimination makes $E$ equivalent to $\operatorname{diag}(I_s,T)$ with all entries of $T$ in $\mathfrak m_a/\mathfrak m_a^\ell$. Any minor of size $k+\ell$ uses at least $\ell$ entries of $T$ in each surviving term. It vanishes, and Cauchy–Binet brings the vanishing back through the invertible changes of basis. Thus all $(k+\ell)$-minors vanish globally in $F[x]/J^\ell$. A direct determinantal certificate in that ring also suffices.

This estimate is sharp as a bound on general defect matrices from residue ranks alone. For $\ell>1$ and $N\ge1$, take $A=I$ and $B=I+\operatorname{diag}(I_k,r_1 I_{\ell-1})$. The residue rank is $k$, while the top minor $r_1^{\ell-1}$ survives in the thickening. The ordinary grid case admits $E=I_k$.

## Normal forms and sparse proof accounting

Temporarily use auxiliary variables $z_i$ with defining relations $x_i^q=x_i+z_i$ and truncation relations $z^\alpha=0$ for $|\alpha|=\ell$. The quotient is $F[x]/J^\ell$. As a module over $F[z]/(z)^\ell$ it has basis $x^\beta$ with $\beta_i<q$, by successive division by monic univariate polynomials. Its monomial basis is therefore $x^\beta z^\alpha$ with $|\alpha|<\ell$.

One raw $x$-monomial has at most $q^{\ell-1}\binom{N+\ell-1}{\ell-1}$ terms after normalization. In each coordinate where the $z$-exponent is zero, the remainder of a univariate power modulo $x_i^q-x_i$ is one monomial. A positive $z$-exponent can occur in at most $\ell-1$ coordinates, each with at most $q$ possible $x$-exponents. Compute univariate remainders by repeated squaring in the truncated module with $q\ell$ basis monomials and multiply across coordinates, discarding total $z$-degree at least $\ell$. This takes polynomial work per retained monomial and per exponent bit, with the displayed support bound.

Represent each original proof line by its normal form. A variable multiplication increases one $x$-exponent by one and can be reduced with one use of $x_i^q-x_i-z_i$ per affected term. A $z_i$-multiplication either retains the monomial or uses one truncation axiom. Thus normal multiplication by a basis monomial can be implemented by variable multiplications and reductions of these types. Each intermediate normalized support is bounded by the same single-monomial estimate times the number of input terms, since the basis monomial being applied merely changes the monomial to be reduced. The input equations normalize by iterating these operations along each original monomial of degree at most $D$. Explicitly, a derivation of the difference of a raw prefix and its normal form extends to the next prefix by multiplying the difference by the next variable and adding the single-step reduction. Summing the differences gives the normalized input axiom. Every such difference has at most one raw prefix on one side.

Put $K=k+\ell-1$. The adjugate identity over the quotient expresses each entry of $BA-I$ as a sum of entries of $AB-I$ multiplied by products of at most $O(K+1)$ sparse factors. Indeed, for
$$
 \det(I+tE)=\sum_j c_j t^j,\qquad
 \operatorname{adj}(I+tE)=\sum_j M_j t^j,
$$
the coefficients beyond $K$ vanish, because they are sums of minors. Comparing degree $K+1$ in the adjugate identity gives $EM_K=0$. With $J'=BA-I$, the universal identity $B E\operatorname{adj}(I+E)A=\det(I+E)J'$ gives
$$
 J'=BE\!\left(\sum_{j=0}^{K-1}M_j\right) A
       -J'\sum_{j=1}^{K}c_j .
$$
For $K=0$, the quotient has $E=J'=0$. For the second term when $K>0$, expose one entry of $E$ in each principal-minor expansion. Treat the entries of $J'$ in its multipliers as polynomials computed from $B,A$. The number of terms and the number of raw monomials obtained by expanding the multipliers are bounded by $(S+2)^{O(K+1)}$. Normalize each such monomial once, then multiply it into the already derived normalized premise using the variable procedure. Summing the results gives the normalized inversion conclusion. The single-monomial support bound contributes a factor $(N+q+2)^{O(\ell)}$ a bounded number of times per product, giving the stated exponent.

Finally substitute $z_i=r_i$ in this extended derivation. The defining axioms go to zero and the truncation axioms become input axioms. Multiplication by $z_i$ is simulated by multiplication $q$ times by $x_i$, multiplication once by $x_i$, and subtraction. Every displayed extended line has $z$-degree at most $\ell$: normal lines have degree below $\ell$, and each elementary reduction introduces at most one extra $z$. Substitution therefore increases monomial counts by at most $2^{O(\ell)}$. The translated last line is $1$, as required.

This is a written proof. The ordinary finite-grid simulation and the adjugate elimination are prior ingredients. Publication priority for the total-order jet version is unestablished.


Exact controls on 108 matrices over truncated polynomial rings in characteristics 2, 3 and 5 checked the adjugate identity and 1,656 minor vanishings.
