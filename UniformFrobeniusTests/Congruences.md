# Uniform Frobenius laws for simultaneous linear congruences

Let $K$ be a number field and $\Gamma$ a compact $p$-adic analytic quotient of its absolute Galois group, unramified outside finitely many primes. Write $g_v$ for geometric Frobenius in this quotient up to conjugacy, and $\mu$ for Haar probability. Fix a finite clopen partition into analytic coordinate balls and a finite-dimensional $\mathbf Q_p$-space $W$ of functions given on each ball by restricted power series in its coordinates.

A test accepts $g$ if there is **one** $y\in\mathbf Z_p^r$ satisfying

$$
\sum_{j=1}^r a_{ij}(g)y_j-b_i(g)\in p^{m_i}\mathbf Z_p
\qquad(1\le i\le s).
$$

All entries belong to $W$. Row count $s$, coefficients and precisions $m_i\ge0$ can vary freely. We require the acceptance set $D$ to be invariant under conjugation. The individual rows and witnesses need not be invariant.

**Theorem 1.** For fixed $\Gamma,W,r$, the absolute discrepancy

$$
\sup_D\left|\frac{1}{\pi_K(X)}\sum_{Nv\le X}1_D(g_v)-\mu(D)\right|
$$

tends to zero. Sums and prime counts omit the same fixed finite exceptional set. There are $c,C>0$ such that on coordinate grids of depth $n$ all the cells on which any one test takes both values have combined measure at most $Cp^{-cn}$. With unbounded witness dimension the conclusion fails even for affine functions on the cyclotomic image.

**Theorem 2.** Fix an abelian variety $A/K$ of positive dimension and the usual Sato–Tate group $S$ defined using one prime $\ell$ and complex embedding. Let $x_v$ denote its normalized Frobenius class, in the geometric convention on first cohomology. For each continuous class function $f$ on $S$, the assertion

$$
\sup_D\left|
\frac{1}{\pi_K(X)}\sum_{Nv\le X} f(x_v)1_D(g_v)
-\int_J f(x)1_D(g)\,d\mu_J(x,g)\right|\longrightarrow 0
\tag{1}
$$

follows from ordinary Sato–Tate over $K$ for the varieties $B_L=A\times\operatorname{Res}_{L/K} A_L$ as $L$ ranges over finite Galois subextensions of the extension defining $\Gamma$. The compact group $J$ below retains the common finite quotient of the two observations.

Thus ordinary Sato–Tate for all abelian varieties is equivalent to (1) for all these data. Theorem 1 is unconditional. Theorem 2 is an implication. The final section identifies a specific external arithmetic input sufficient for (1).

## Compression with a common witness

Divide each augmented row $(a_{i1},\ldots,a_{ir},-b_i)$ by $p^{m_i}$. In $W^{r+1}$ their $\mathbf Z_p$-span is finite free of rank at most $d=(r+1)\dim W$. At most $d$ of the original scaled rows generate it, by taking a basis modulo $p$ and applying Nakayama's lemma. Integrality of their evaluations on $(y,1)$ implies integrality for every row, for each $g,y$. This keeps the full set of possible corrections. Separate row tests would even allow the incompatible pair $y=0,1\bmod p$.

Write $A_0,b$ for the scaled system with $t\le d$ retained rows. The condition becomes

$$
b(g)\in M(g)\mathbf Z_p^{r+t},\qquad M=[A_0\mid I_t].
$$

The column lattices before and after adjoining $b$ are nested and of full rank. By elementary divisors they are equal exactly when the minimum valuations of their maximal minors agree. For $t=0$ every point passes. Otherwise the bounded list of minors lies in the fixed finite-dimensional span $U$ of products of at most $d$ elements of $W$, including the empty product.


## Uniform control of the cells

On one chart identify coordinates with $\mathbf Z_p^h$. Give the space of restrictions of $U$ the Gauss norm, the maximum absolute value of the series coefficients. A nonzero restricted series cannot vanish on an open subball, by uniqueness of power series one coordinate at a time. Zero-dimensional charts have no mixed cells.

For each norm-one $u$ and point $z$ some primitive integral direction $e$ and $k\ge0$ give a nonzero coefficient of $T^k$ in $u(z+Te)$. Indeed the first nonzero homogeneous Taylor term cannot vanish in every direction over an infinite field. On a product neighborhood of $(u,z)$ the absolute value of this coefficient is bounded below by some $a>0$. All Taylor coefficients along integral directions are bounded by one. Shrink the ball about $z$ to radius $\rho<a$. For any $k+1$ distinct collinear points in this ball parallel to $e$, the order-$k$ divided difference in the line parameter has absolute value at least $a$. Expand at the first point. The monomial of degree $k$ gives its coefficient and each higher term contributes its coefficient times a complete homogeneous polynomial of positive degree in the parameter differences, of size at most $\rho$. Lower powers contribute zero. For $k=0$ use the value bound itself.

Compactness of the norm-one sphere times the ball gives a finite such cover. On each relevant line the sublevel set $|u|\le p^{-n}$ cannot contain $k+1$ points with mutual distances greater than $(p^{-n}/a)^{1/k}$ for $k>0$, by the interpolation formula for divided differences. It is covered by at most $k$ balls of that radius. For $k=0$ it is empty for large $n$. Complete the primitive direction to an integral basis and integrate in transverse coordinates. Haar measure has bounded density on compact analytic charts by the invariant volume form. Summing yields

$$
\mu\{z: |u(z)|\le p^{-n}\}\le C_0p^{-cn}
$$

on the chart, uniformly over norm-one restrictions, with some $c>0$.

Normalize each nonzero minor separately on this chart. A series of Gauss norm one is 1-Lipschitz for the maximum metric by the monomial difference identity. Its valuation is constant on a depth-$n$ cell unless the entire cell lies in the sublevel set just bounded. Undoing normalization adds a constant to the valuation. Identically zero minors have constant infinite valuation. The union bound over the bounded list of minors proves the estimate.

Choose an open normal subgroup $N_n$ of $\Gamma$ whose cosets refine this grid, possible by compactness and the open normal subgroup basis. The inner and outer unions $D^-,D^+$ of cosets wholly contained in or meeting $D$ are conjugation invariant and have measure difference at most $Cp^{-cn}$. If $\Delta_n(X)$ is the largest absolute Chebotarev discrepancy over conjugation-invariant subsets of $\Gamma/N_n$, the discrepancy in Theorem 1 is at most $\Delta_n(X)+Cp^{-cn}$. Send $X$ to infinity first by finite Chebotarev, then $n$ to infinity.

For sharpness take the cyclotomic image over $\mathbf Q$ with coordinate $x\in\mathbf Z_p^\times$. The equation

$$
(x-a)y_a=p^{m-1}\pmod{p^m}
$$

is soluble exactly off the residue class $a\bmod p^m$. With one unknown per excluded residue one can discard every residue seen by the first $M$ primes while discarding Haar mass at most $M/\varphi(p^m)$. Taking $p^m/M$ to infinity gives discrepancy tending to one.


## Keeping the finite quotient in the Sato–Tate group

Use the definition in [Costa, Fité and Sutherland, first page](https://arxiv.org/abs/1910.00518). On $V=H^1$, dual to the rational Tate module, the multiplier is inverse cyclotomic. Dualizing identifies the two group conventions. Fix an embedding into $\mathbf C$. Let $G$ be the complex algebraic monodromy group, $H$ its multiplier-one subgroup, and $S$ a maximal compact in $H$. We use reductivity by Faltings semisimplicity and the inclusion of all homotheties in $G^0$ by Bogomolov's theorem. Superscript zero denotes the algebraic identity component.

For $Q=\Gamma/N$ a finite continuous quotient with field $L$, write $\rho$ for the action on $V$ and $\eta$ for the map onto $Q$. The joint algebraic closure $G_Q\subset G\times Q$ of $(\rho,\eta)$ is the union over $a\in Q$ of

$$
\rho(\sigma_a)G_L\times\{a\},\qquad
\eta(\sigma_a)=a,\qquad G_L=\overline{\rho(\ker\eta)}^{\rm Zar}.
$$

Indeed one takes closures on finitely many slices. The subgroup $G_L$ contains $G^0$ since finitely many translates cover $G$. In particular $(tI,1)$ belongs to $G_Q$ for every nonzero scalar. Thus $H_Q=G_Q\cap(H\times Q)$ maps onto both factors, onto $Q$ by scalar adjustment. It contains $H^0\times\{1\}$. Consequently

$$
J_Q=G_Q\cap(S\times Q)
$$

is maximal compact in $H_Q$. Indeed a maximal compact of a complex reductive group meets every component by Cartan decomposition. Hence $J_Q$ meets every slice and projects onto $S$. A compact overgroup has compact projection containing $S$, forcing equality. The groups $J_Q$ project onto each other under quotient maps. The algebraic groups do so by the slice formula and finite projection, and lifting an element leaves its first coordinate unchanged. Define $J$ as their inverse limit inside $S\times\Gamma$ with normalized Haar measure. Only the component of $x$ in $H$ can constrain the finite labels.


The first cohomology of $B_L$ is $V\oplus(V\otimes\mathbf Q_\ell[Q])$. Indeed the conjugate factors of the restriction of scalars are indexed by the embeddings of $L$ and permuted regularly. Thus $(h,a)$ acts by $\operatorname{diag}(h,h\otimes P_a)$ for the regular permutation matrix $P_a$. This is a closed embedding, since on each finite slice the second block is prescribed by the first and together the blocks recover $h$ and $a$. The product polarization with identical polarizations on conjugate factors has the original multiplier. Thus $J_Q$ is a Sato–Tate group of $B_L$.

At good places off $\ell$, geometric Frobenius on $H^1$ has eigenvalues of absolute value $\sqrt{Nv}$. Dividing both blocks by this scalar keeps $a$ unchanged. Conjugating the normalized semisimple pair into $J_Q$ therefore gives precisely $x_v$ and the conjugacy class of $g_v\bmod N$ under projection. Existence and uniqueness up to compact conjugacy follow from the maximal compact theorem applied to the compact closure of the powers and the usual conjugacy theorem for compact elements. Changing the Frobenius lift by conjugation preserves the joint class since one can scale the conjugating matrix into $H_Q$ without changing conjugation.

Apply ordinary Sato–Tate for $B_L$ to the product of $f$ and a class indicator on $Q$. This proves convergence for all the finitely many such indicators at level $N$. Use $N=N_n$ and replace $D$ by $D^-$. The sample and integral errors together are bounded by $\|f\|_\infty(2Cp^{-cn}+\Delta_n(X))$ using $D^+\setminus D^-$. The same order of limits proves (1). Conversely the unrestricted test recovers ordinary Sato–Tate. This is absolute discrepancy, with no relative conclusion for arbitrarily rare events.


## The precise input for ProofAtlas 91

In the [anonymous GL project at the revision examined by Sutherland](https://math.mit.edu/~drew/gln/), the internal [pure representation statement](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/SatoTate/Statement.lean) is called `SatoTateForPureRepresentations`. The implication [pure_of](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/GaloisRepresentations/SatoTateLaw/PureRepresentations.lean) uses the input [law](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/GaloisRepresentations/SatoTateLaw/MixedRepresentations.lean). This is a source-level identification. We do not assume that the verification of a list of headline statements independently certifies every internal result.

Take the following ordinary mathematical reading as an external hypothesis. For a continuous representation unramified off a finite set, suppose the geometric Frobenius polynomials there come from one number field, have integral coefficients in its ring of integers and have all roots of absolute value $(Nv)^{w/2}$ at every complex embedding for one nonnegative integer $w$. Then the unitary parts of the geometric Frobenius elements equidistribute in conjugacy classes of a maximal compact subgroup of the fibre at cyclotomic coordinate one of the joint Zariski closure. Here the unitary part acts by $z/|z|$ on the generalized $z$-eigenspace. The means are ordered by prime norm, as required for natural density.

For $A$ and every $B_L$, use $H^1$ with coefficient field for the polynomials equal to $\mathbf Q$, weight one, and exclude places of bad reduction and those above $\ell$. Smooth proper base change and the Weil theorem for abelian varieties give exactly these hypotheses. The cyclotomic coordinate is the inverse multiplier by the polarization pairing, so the joint closure is its graph. Taking the fibre at one gives the entire multiplier kernel, without removing components. The unitary part is the semisimple part divided by $\sqrt{Nv}$. The hypothesis therefore yields ordinary Sato–Tate in this convention for each choice of $\ell$ and embedding, hence (1) and [the rank 91 equidistribution statement](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). No identification of a common rational algebraic group across primes is asserted. The argument is an informal deduction from the stated input with no claim of priority.
