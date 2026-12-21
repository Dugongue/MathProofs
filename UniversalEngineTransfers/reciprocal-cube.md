# Countably many independent reciprocal coordinates on the minimal graph spectrum

This note gives a simultaneous infinite version of a spectral coordinate construction. It also supplies a shorter route to an embedded Hilbert cube in the minimal spectrum. The graph family is fixed once for the entire countable list of coordinates. Every finite expression in this family has an exact capacity formula.

Write $\Delta$ for the asymptotic spectrum of finite simple graphs, with pointwise convergence. Its points are normalized nonnegative graph invariants, additive on disjoint unions, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs. Let $\mathcal M$ be the pointwise minimal elements. For nonempty graphs all evaluations lie between one and the graph order. We use [Zuiddam's duality](https://arxiv.org/abs/1807.00169), which identifies Shannon capacity $\Theta$ with the minimum of these evaluations. We write $G\vee H$ for complete join and $E_a$ for an edgeless graph of order $a$.

**Theorem.** Prescribe any sequence of powers of two $L_i\ge2$. There exist connected graphs $X_i,Y_i$ of diameter two, powers of two $A_i,B_i$, and a continuous map
$$
u: \prod_{i\ge1}[1,L_i]\longrightarrow\mathcal M
$$
such that
$$
u(t)(X_i)=A_i t_i,\qquad u(t)(Y_i)=B_i/t_i.
\tag{1}
$$
For every $\phi\in\Delta$ there is a single $t$ in this box for which
$$
\phi(X_i)\ge A_i t_i,\qquad \phi(Y_i)\ge B_i/t_i
\quad\text{for every }i.
\tag{2}
$$

Consequently for every finite expression $P$ in these graphs using disjoint sum, strong product, complete join and positive integer constants,
$$
\Theta(P(X_i,Y_i))=\min_{1\le t_i\le L_i}P(A_it_i,B_i/t_i),
\tag{3}
$$
where the scalar operations are addition, multiplication and maximum. The embedded box is a retract of the full spectrum. For every finite index set $S$ the minimum face of $\prod_{i\in S} X_iY_i$ projects onto precisely the reciprocal box on those indices. The whole embedded box is contained in the intersection of all these minimum faces.

Finite polytope realizations are studied in [*Universal inequalities*, Theorem 10.3](https://hexagonmath.org/pdf/2612.03090v1). The point here is to realize all the independent parameters at once by an infinite family, with a continuous choice of minimal points.

## 1. Spectral tools

We use logarithmic interpolation. Given finitely many $\phi_j\in\Delta$ and probability weights $c_j$ there exists $\phi\in\Delta$ with
$$
\log\phi(F)\le\sum_j c_j\log\phi_j(F)
$$
on every nonempty graph $F$. The same holds for countably many points by compactness, moving all but finitely many weights to the first point and taking a limit, since every individual evaluation is bounded.

For completeness the finite statement follows by a type-class argument. On $F^n$ take $a_n$ to be the maximum of $\prod_j\phi_j(F^n[T])^{c_j}$ over all sets $T$ of words with given letter counts, using induced graphs. Concatenation makes $a_n$ supermultiplicative. Its root limit has the required upper bound. Normalization and monotonicity follow since maps send each type class into a type class. For a disjoint sum the maximum is $\max_k\binom nk a_k(F)a_{n-k}(H)$ by distinguishing placements of the two alphabets, with $a_0=1$. The binomial theorem gives the sum of root limits, using for the lower bound the largest term for the two limiting weights. For a strong product every joint type lies in the product of its marginal types. Conversely choose maximizing marginal types. A largest joint type occupies a reciprocal polynomial fraction of their Cartesian product. Independent permutations of the two marginal words' positions act transitively by automorphisms on that product. Polynomially many translates of the chosen joint type cover the product, by a union bound over exponentially many vertices. Assigning vertices to covering translates and dropping edges between classes bounds the product's value for every $\phi_j$ by the same polynomial times its value on the joint type. Taking weighted products and root limits gives multiplicativity. This proves the interpolation statement.

We also use the elementary minimal-join rule. For $\psi\in\mathcal M$,
$$
\psi(G\vee H)=\max(\psi(G),\psi(H)).
$$
Indeed $\psi(T)=\sup_Z\Theta(TZ)/\psi(Z)$. To prove this, take a neighborhood where $\phi(T)>\psi(T)-\epsilon$. By minimality and compactness there are finitely many $D_j$ and $\gamma>1$ such that each outside point exceeds $\gamma\psi(D_j)$ on some $D_j$. Use
$$
Z=E_{bM}+\sum_j\lfloor M/\psi(D_j)^q\rfloor D_j^q.
$$
Choose $b$ large compared with the number of terms divided by $\epsilon$, then $q$ with $\gamma^q>2b|V(T)|$, then $M$ large enough to lose at most half of each multiplier to rounding. At $\psi$ the value of $Z$ is at most $(1+\epsilon)bM$, everywhere at least $bM$, and outside the neighborhood above $bM|V(T)|$. Apply duality and let $\epsilon$ decrease to zero to obtain the claimed supremum, the reverse bound being immediate.

In a code on $(G\vee H)^nZ^n$ fill the unused side of each joined coordinate freely. The resulting blocks in $G^n H^n Z^n$ are disjoint and anticomplete since all distinctions were supplied by $Z^n$ or by two letters on the same side of the join. A word using $a$ letters from $G$ contributes a copy of $H^aG^{n-a}$. Applying $\psi$ to their disjoint union bounds code size by $\psi(Z)^n\max(\psi(G),\psi(H))^n$. Taking roots, limits and the preceding supremum proves the rule. Only this minimal-point version will be used.

## 2. A pair separated by one characteristic

Let $p$ be a large odd prime, $q=p^4$, $m=4q$. Take binary words of length $m$ with first bit zero and even weight. Join two in $G$ when their Hamming distance equals $2q$. Write $H$ for the complement. There are $N=2^{m-2}$ vertices. The even words with fixed first bit zero act transitively by translations. Set
$$
D=\sum_{j=0}^{q-1}\binom{m-1}{j}.
$$

Both graphs have explicit independent sets. For $G$ take all words whose last $m-1$ bits have even weight at most $q-1$, together with complements in those last coordinates of all words of odd weight at most $q-1$. These vectors have even weight and total count $D$. Within each group distances are below $2q$, and across groups they exceed $2q$. For $H$ use a Hadamard matrix of order $4p^4$, which exists by [Muzychuk and Xiang](https://arxiv.org/abs/math/0501026). Normalize its first row and column to all ones and translate signs to bits. The rows have pairwise distance $2q$ and belong to the vertex set, giving $m$ independent vertices of $H$.

Let $\sigma_p$ be the fractional Haemers spectral point over $\mathbb F_p$, and $\sigma_0$ the one over the rationals. We use the fitting-matrix upper bound and spectral property from [Bukh and Cox](https://arxiv.org/abs/1802.00476) and Zuiddam. The modular rank argument is related to the orthogonality-graph bounds discussed by [Ihringer and Tanaka](https://arxiv.org/abs/1901.04860).

In characteristic $p$ the matrix indicating distance divisible by $q$ fits $G$. Indeed among even distances from zero to $4q-1$ the only multiples are zero and $2q$. Its rank is at most $D$. To see this, the functions $\binom{d}{j}$ modulo $p$ for $0\le j<q$ depend only on $d$ modulo $q$, by $(1+z)^q=1+z^q$. They form a triangular basis on the residues. For fixed row word, $\binom{d}{j}$ counts $j$-subsets of the mismatching positions, so is a polynomial of degree at most $j$ in the last $m-1$ bits of the column word. All rows therefore lie in the span of the $D$ squarefree monomials of degree at most $q-1$. This proves $\sigma_p(G)=D$.

In characteristic zero or any odd prime characteristic different from $p$, the sign-vector dot product fits $H$ after dividing by $m$. Its rank is at most $m$, so $\sigma_l(H)=m$ for those characteristics $l$.

For every spectral point the fractional clique cover bound and vertex transitivity imply $\phi(G)\le N/m$ and $\phi(H)\le N/D$, using the translates of the displayed independent sets in the opposite graphs. The diagonal code in $GH$ gives $\phi(G)\phi(H)\ge N$. Thus
$$
(\sigma_p(G),\sigma_p(H))=(D,N/D),\qquad
(\sigma_l(G),\sigma_l(H))=(N/m,m)\quad(l=0\text{ or another odd prime}).
\tag{4}
$$

The ratio $R=N/(mD)$ grows without bound as $p$ increases. For example $D\le3^{q-1}(4/3)^{4q-1}$ by weighting the binomial sum with $(1/3)^j$, and $3(4/3)^4<16$.

## 3. A continuous choice on an infinite box

Choose different odd primes $p_i$ in turn, and attach subscripts $i$ to all the data in Section 2. For nonnegative $\lambda_i$ with $\sum_{i\ge1}\lambda_i\le1$, interpolate the points $\sigma_{p_i}$ with these weights and $\sigma_0$ with remaining weight $\lambda_0$. By (4), the resulting point satisfies
$$
\phi(H_i)\le m_iR_i^{\lambda_i},\qquad
\phi(G_i)\le (N_i/m_i)R_i^{-\lambda_i}.
$$
Their product is at least $N_i$, so every inequality is an equality. This proves simultaneous realization of the entire countable probability simplex in these coordinates.

To ensure continuity of a minimal choice, restrict $\lambda_i$ to $[b_i,(1+1/i)b_i]$ with $b_i=2^{-i-3}$. Then $\lambda_0$ is bounded away from zero. Within the nonempty compact fiber defined by the preceding equalities minimize
$$
J(\phi)=\sum_{j\ge1} 2^{-j}\phi(F_j)/|V(F_j)|,
$$
where $F_j$ enumerates the nonempty graphs up to isomorphism. The minimum is unique. Interpolating two distinct minimizers with equal weights keeps both coordinate bounds, hence the entire fiber by the product lower bounds, and strictly lowers $J$ by strict arithmetic-geometric mean at a graph where the two differ. A point below the minimizer also stays in the same fiber, so the minimizer is pointwise minimal in the whole spectrum.

For continuity, if $\lambda^{(n)}\to\lambda$ in the restricted product box, then $\lambda^{(n)}_0\to\lambda_0$ by summability and
$$
\sup_{i\ge0}\big|\lambda_i^{(n)}/\lambda_i-1\big|\longrightarrow0.
$$
Indeed the relative widths in the tail tend uniformly to zero. Consequently $\lambda^{(n)}=(1-\epsilon_n)\lambda+\epsilon_n\mu^{(n)}$ for probability vectors $\mu^{(n)}$ on the whole simplex and $\epsilon_n\to0$. One can take $\epsilon_n$ to be the largest relative shortfall, omitting the trivial case of equal vectors. Interpolate the minimizer at $\lambda$ with any realizing point for $\mu^{(n)}$. The result belongs to the fiber at $\lambda^{(n)}$ and has objective at most $(1-\epsilon_n)J(\phi_\lambda)+\epsilon_n$ by arithmetic-geometric mean. Any limit point of the corresponding minimizers is therefore a minimizer at $\lambda$. Uniqueness proves continuity.

## 4. Clipping the two coordinates

Choose each prime sufficiently large that
$$
R_i^{b_i/i}>2L_i.
$$
There is then a power of two $A_i$ with $[A_i,A_iL_i]$ contained in $[m_iR_i^{b_i},m_iR_i^{(1+1/i)b_i}]$. Since the latter upper endpoint is at most $N_i/D_i$, the integers $A_iL_i$ divide $N_i$. Put $B_i=N_i/A_i$ and form
$$
X_i=H_i\vee E_{A_i},\qquad
Y_i=G_i\vee E_{B_i/L_i}.
$$

Both added alphabets have at least two vertices for the chosen large primes. The graphs are connected of diameter two. For the assigned input $t$, choose $\lambda_i$ by $m_iR_i^{\lambda_i}=A_it_i$ and use the preceding continuous minimal section. The minimal-join formula gives (1).

For any $\phi\in\Delta$, clamp $\phi(H_i)/A_i$ to $[1,L_i]$ to obtain $t_i$. Induced subgraph monotonicity gives $\phi(X_i)\ge\max(\phi(H_i),A_i)$ and $\phi(Y_i)\ge\max(\phi(G_i),B_i/L_i)$. With $\phi(G_i)\phi(H_i)\ge N_i$ these imply (2). The clamping map is a continuous left inverse to the section, hence gives the claimed retraction after composition. The lower bound in (3) follows by monotonicity of each scalar operation and the lower bound by maximum for any spectral evaluation on a join. Its reverse follows from (1) and the minimal-join formula. Finally equality in the minimum of a finite product of pairs forces equality in each of the two bounds of (2) on those indices. This gives the exact projected minimum faces and completes the proof.

## 5. A direct optimization consequence

Every finite maximum of Laurent polynomials with nonnegative rational coefficients on a box $\prod_i[1,L_i]$ has minimum equal to a rational multiple of the Shannon capacity of one graph. Replace $t_i$ by $X_i/A_i$ and $t_i^{-1}$ by $Y_i/B_i$ in the formal expression, and clear all denominators with a single common factor. Now implement sums by disjoint unions, products by strong products and the maximum by complete join. Equation (3) gives the equality. The same fixed family of graph pairs serves every finite subset and every choice of coefficients.
