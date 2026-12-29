# From cuspidal coefficients to simultaneous local operator bounds

**Scope.** We give an implication from a specific spectral assertion of [constantterm/gln at revision 2e2c0bfdd88e](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Main.lean#L127-L130) to [ProofAtlas v36 status 12, rank 47](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), including ramified and infinite places. The argument gives the regular representation norm bound with constant one for matrix-valued test functions on arbitrary finite products of places. The spectral assertion is the deep input and is not independently proved here.

## Reading the input

Use the second conjunct of `Results.ramanujan_selberg`, specifically the field `OverField.spectrum` in [Eigenforms/Statement, lines 28–34, 69–70, 87–94](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/AutomorphicForms/Eigenforms/Statement.lean). This statement is independent of any choice of local correspondence data. Its field variable runs over number fields inside an algebraic closure of $\mathbb Q$. Every number field has such a model. An isomorphism transports completions, adeles, Haar measures up to scale and all the conditions used here.

For a number field $F$ and $n\ge1$ set $G=\mathrm{GL}_n(\mathbb A_F)$, $Z$ its centre and $D=\mathrm{GL}_n(F)Z$. Let $\omega$ be a unitary idele class character. In the cuspidal space of central character $\omega$ write $R$ for right translation and use the invariant probability measure on $D\backslash G$. The spectral assertion used here reads as follows.

> For smooth cuspidal vectors $f,f'$ of central character $\omega$, every place $v$ and every $p>2$, the function
> $$g\longmapsto |\langle R(j_v(g))f,f'\rangle|$$
> belongs to $L^p(\mathrm{PGL}_n(F_v))$, where $j_v$ is the single-place inclusion.

Here the inner product is linear in the first argument. To check this reading, the source uses a left invariant probability on $G/D$. Inversion sends it to the right invariant probability on $D\backslash G$. Its integral of $f(y^{-1}j_v(g))\overline{f'(y^{-1})}$ is independent of the representative of $yD$ by rational invariance and unitarity of the common character. The norm integral descends for the same reason. A smooth cuspidal vector in the usual automorphic realization has measurable representatives with these equivariances and zero averages along the unipotent radicals of the standard maximal parabolics. Each radical is a rectangular additive matrix block, and the average on its adelic quotient is unchanged up to a scalar by changing Haar measure or fundamental domain. These are the required [square integrability and cusp conditions](https://math.mit.edu/~drew/gln/challenge/Challenge.lean) at lines 20263–20276. The three parts of `AtEveryPlace` run over all finite, real and complex places. The [definition of the coefficient bound](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/AutomorphicForms/Eigenforms/Defs.lean#L14-L18) explicitly uses the quotient by the centre. It is the absolute value that descends, even when the character is nontrivial.

The polarization step in [Eigenforms/CuspidalSpectrum, polar and along](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/AutomorphicForms/Eigenforms/CuspidalSpectrum.lean) is important for using several tests simultaneously. For a sesquilinear form $B$ linear in its first variable with $Q(x)=B(x,x)$ one has
$$4B(x,y)=Q(x+y)-Q(x-y)+iQ(x+iy)-iQ(x-iy).$$
Thus diagonal estimates for all vectors give the mixed estimates. Only the assembled spectral assertion above is used as an external input.

## The transfer

Let $\pi=\bigotimes'_v\pi_v$ be a cuspidal automorphic representation of $\mathrm{GL}_n(\mathbb A_F)$ with unitary central character, in its unitary cuspidal realization. We use the usual restricted tensor product description of the local components (D. Flath, *Decomposition of representations into tensor products*, Proc. Sympos. Pure Math. **33**, part 1, 1979, 179–183).

**Theorem.** Given the spectral assertion, for every finite nonempty set $S$ of places, write $H=\prod_{v\in S}\mathrm{GL}_n(F_v)$ and $\rho=\bigotimes_{v\in S}\pi_v$. For every positive integer $r$ and $h=(h_{ij})\in M_r(C_c(H))$,
$$
\big\|(\rho(h_{ij}))_{i,j}\big\|\le
\big\|(\lambda_H(h_{ij}))_{i,j}\big\|,
$$
where the entries are integrated against the same Haar measure and $\lambda_H$ is the left regular representation. Taking a singleton and $r=1$ gives weak containment in the regular representation, hence temperedness at every place.

**Proof.** At a single place take smooth, maximal-compact-finite vectors $a,b$ of $\pi_v$, and freeze the other factors at the same smooth unit pure tensor for both. The inner product of the translated global vectors is exactly $\langle\pi_v(g)a,b\rangle$ by factorization. The vectors used here span a dense subspace locally. The spectral assertion therefore gives the mixed coefficient bound for a dense linear subspace at each place. Taking products and then finite sums, Fubini gives
$$
|\langle\rho(\cdot)\xi,\eta\rangle|\in L^p(H/Z_H),\qquad p>2,
$$
for all $\xi,\eta$ in the algebraic tensor product of those dense subspaces. This step uses a common tensor for the omitted factors. No uniform bounds on the individual $L^p$ norms are required.

We give the norm argument to account for the noncompact centre $Z_H$. Let $K\subset H$ be compact and $k\ge1$. Every fibre of $K^k$ over $H/Z_H$ has central Haar volume at most $C_K(1+k)^{|S|}$. Indeed for each $v$ choose $M$ with $|\log|\det x_v|_v|\le M$ on $K$. On $K^k$ the bound is $kM$. In a coset $x Z_H$ the quantity $\log |z_v|_v$ for the scalar $z_v$ lies in an interval of length $2kM/n$. Multiplicative Haar measure gives $O(1+k)$ on such a set by compactness of the unit group and the usual logarithmic coordinate, discrete at finite places. Multiply these estimates. Choose quotient measure by the Haar integration formula.

Fix $h=h^*$ with entries supported on $K$, where $h^*(x)=h(x^{-1})^*$ since $H$ is unimodular. Put $T=(\rho(h_{ij}))$ and $U=(\lambda_H(h_{ij}))$. For matrix-valued functions write $\|a\|_{p,e}$ for the $L^p$ norm over $H$ and the counting measure on its $r^2$ entries. Write $a=h^{*k}$ for the $k$-fold convolution power with matrix multiplication. Then
$$
\|a\|_{1,e}\le\|h\|_{1,e}^k,\qquad
\|a\|_{2,e}\le\|U\|^{k-1}\|h\|_{2,e}.
$$
The first follows by expanding and applying the triangle inequality. For the second, apply $U^{k-1}$ to each column of $h$ and sum squares. For $p>2$ let $q=p/(p-1)$, so $1/q=1-1/p$. Logarithmic convexity of norms gives
$$
\|a\|_{q,e}\le \|a\|_{1,e}^{1-2/p}\|a\|_{2,e}^{2/p}.
$$

For a unit vector $X=(\xi_j)_{1\le j\le r}$ with entries from the dense subspace, the integral of $|\langle\rho(g)\xi_j,\xi_i\rangle|^p$ over $K^k$, summed over $i,j$, is at most $C_{X,p,K}(1+k)^{|S|}$ by the fibre bound. Thus for even $k$, Hölder gives
$$
0\le\langle T^k X,X\rangle\le
\big(C_{X,p,K}(1+k)^{|S|}\big)^{1/p}\|a\|_{q,e}.
$$
The spectral theorem and convexity give $\|TX\|\le\langle T^k X,X\rangle^{1/k}$. Taking $k\to\infty$ first,
$$
\|TX\|\le\|h\|_{1,e}^{1-2/p}\|U\|^{2/p}.
$$
The conclusion also holds when $\|U\|=0$ by the second moment bound. Now send $p\downarrow2$ and use density. General $h$ follows by applying the self-adjoint case to $h^*\ast h$, the convolution of the adjoint and the original matrix. This proves the theorem.

The spectral moment argument is related to M. Cowling, U. Haagerup and R. Howe, *Almost $L^2$ matrix coefficients*, J. reine angew. Math. **387** (1988), 97–110, Theorem 1. The argument above retains the finite family of tests and the central quotient throughout. Its exact operator constant does not depend on the number or character of the places, the number of test functions or their supports.

