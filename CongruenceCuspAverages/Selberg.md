# The principal-level Casimir bound and the full Selberg eigenvalue question

**Scope.** The implication proved here takes as its sole deep input the real rank-two assertion in the fourth conjunct of `Results.ramanujan_selberg` in [constantterm/gln, Results/Main, lines 127–130](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Main.lean#L127-L130). It yields precisely [ProofAtlas, edition v36 status 12, rank 90](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). This is a transfer of the cited result, with no independent proof of the deep input or claim of priority. [Sutherland's verification record](https://math.mit.edu/~drew/gln/) concerns formal statements. The link to the classical eigenvalue problem is the point of the argument below.

## The exact input

Let $G=\mathrm{GL}_2(\mathbb R)$, $N$ a positive integer, $\Gamma(N)$ the principal subgroup of $\mathrm{SL}_2(\mathbb Z)$ and $u(t)=\left(\begin{smallmatrix}1&t\\0&1\end{smallmatrix}\right)$. Write $D_{ab}F(g)=\partial_t F(g\exp(tE_{ab}))|_{t=0}$. The assertion we use is the following.

> If $F:G\to\mathbb C$ is smooth, bounded, nonzero, left $\Gamma(N)$-invariant and right invariant by every $o$ satisfying $oo^t=rI$, and
> $$\int_0^N F(\gamma u(t)g)\,dt=0\qquad(\gamma\in\mathrm{SL}_2(\mathbb Z),\ g\in G),$$
> then any eigenvalue on $F$ of $-\frac12\sum_{a,b=1}^2D_{ab}D_{ba}$ is real and at least $1/4$.

Indeed, [EveryPlace/Statement, lines 475–476](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L475-L476) gives the bound $(n^3-n)/24$. At $n=2$ the only proper cut is $i=1$ and the integration block has a single entry. The elementary derivative for the real field has zero imaginary correction and real dimension one. See [the definitions](https://math.mit.edu/~drew/gln/challenge/Challenge.lean) at lines 3918–3926, 4000–4007, 4166–4173 and 4231–4235. There is no choice of local correspondence in this conjunct.

One can see the same threshold from the internal argument in [LaplaceJacquetShalika.key](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AutomorphicForms/GeneralLinear/Proofs/LaplaceEigenvalues/JacquetShalikaEigenvalueBound.lean) and [LaplaceEigenvalueLowerBound.main](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AutomorphicForms/GeneralLinear/Proofs/LaplaceEigenvalues/EigenvalueLowerBound.lean). In their reduction $c=(n^3-n)/24-x/2$ with $x\le\sum_j(\Re z_j)^2$ for a Maass parameter. The bound follows when every $\Re z_j=0$. The two internal lemmas have hypotheses, so the external input here is the assembled fourth conjunct.

## The residual issue

**Theorem.** Under that input, every congruence subgroup of $\mathrm{SL}_2(\mathbb Z)$ has no nonzero $L^2$ Laplace eigenvalue below $1/4$, for the positive hyperbolic Laplacian $\Delta=-y^2(\partial_x^2+\partial_y^2)$.

**Proof.** A contrary eigenfunction pulls back nontrivially through a finite cover to $\Gamma(N)\backslash\mathbb H$ with $N\ge 3$. Its eigenvalue has the form $s(1-s)$ for $1/2<s<1$. Call this smooth eigenfunction $f$, using elliptic regularity. The issue is that the quoted bound requires zero cusp averages. We derive these simultaneously on the cover.

Represent a cusp by $\sigma\in\mathrm{SL}_2(\mathbb Z)$ with cusp point $\sigma\infty$. Its width is $N$ by normality and the translation stabilizer at infinity. Its label is the bottom row $r_\sigma=(0,1)\sigma^{-1}\bmod N$, up to sign. These labels give exactly the set $V$ of primitive rows modulo $N$ up to sign. Indeed every primitive residue row lifts to a coprime integer row. Choose a nonzero lift of the first entry and adjust the second by multiples of $N$ to avoid the finitely many primes dividing the first entry and coprime to $N$, using the Chinese remainder theorem. The remaining primes already cause no problem. Complete the row to a unimodular matrix. Two equal labels after a sign change give $\sigma'^{-1}\sigma$ with bottom row $(0,1)\bmod N$, hence congruent to a translation, which is exactly the cusp equivalence. The converse is immediate.

At each cusp $v$ with representative $\sigma_v$ the Fourier expansion has the form
$$f(\sigma_v z)=b_v y^{1-s}+O(e^{-\eta y}),$$
with the same exponential remainder estimate for the first derivatives, allowing a smaller $\eta>0$. In fact the constant mode solves the Euler equation with roots $s,1-s$ and $L^2(d x\,d y/y^2)$ excludes $y^s$. A nonzero mode $j$ is a linear combination of $\sqrt y\,I_{s-1/2}(2\pi |j|y/N)$ and $\sqrt y\,K_{s-1/2}(2\pi |j|y/N)$. Square integrability eliminates the growing solution. For the remaining terms, dividing by the values of the positive $K$-solution at one fixed large height $Y$ bounds the ratios by $O(e^{-2\pi |j|(y-Y)/N})$ by the usual large-argument Bessel asymptotic. First derivatives cost at most a factor $O(1+|j|)$. The smooth boundary values at $Y$ have rapidly decreasing Fourier coefficients.

For a label $r\in V$ take either representative and use the full lattice test
$$H_r(z,w)=\sum_{(c,d)\equiv r\bmod N}\frac{y^w}{|cz+d|^{2w}}\qquad(\Re w>1).$$
Sign does not matter. The zero row is absent. The series is $\Gamma(N)$-invariant and has eigenvalue $w(1-w)$, since each term is a constant times a transform of $y^w$. At $\sigma_v z$ its indexing residue becomes $r\sigma_v=(a,b)$. Its expansion continues to $\Re w>1/2$, away from $w=1$, in the form
$$H_r(\sigma_v z,w)=A_{rv}(w)y^w+B_{rv}(w)y^{1-w}+O(e^{-\eta y}),$$
where
$$A_{rv}(w)=\sum_{\substack{k\ge1,\ (k,N)=1\\ kv=r\text{ in }V}} k^{-2w}.$$
Indeed $c=0$ contributes the rows $(0,\pm k)$, and exactly one sign matches if $kv=r$, since $N\ge3$ and the row is primitive.

For completeness, with $c\ne0$ apply Poisson summation in $d\equiv b\bmod N$ to $h(t)=(t^2+c^2 y^2)^{-w}$. The zero frequency, including the factor $y^w/N$, gives
$$B_{rv}(w)=\frac{\sqrt\pi\,\Gamma(w-1/2)}{N\Gamma(w)}
\sum_{\substack{c\equiv a\bmod N\\ c\ne0}} |c|^{1-2w}.$$
The latter series continues by subtracting the mean $2/N$ from the periodic multiplicity of each positive $|c|$, leaving bounded partial sums and the term $(2/N)\zeta(2w-1)$. For $j\ne0$ the Fourier transform at $j/N$ is
$$\frac{2\sqrt\pi}{\Gamma(w)}
\left(\frac{\pi |j|}{N|c|y}\right)^{w-1/2}
K_{w-1/2}(2\pi |jc|y/N).$$
This follows from the gamma integral for $h$ and the Gaussian Fourier transform. The translated sum introduces only a unit phase and the prefactor $y^w/N$. Exponential decay gives local uniform convergence with all required spatial derivatives and exponential bounds at infinity, since polynomial factors in $|c|,|j|,y$ are harmless. Thus invariance and the eigenvalue identity continue to $w=s$.

Apply Green's identity bilinearly to $f,H_r(\cdot,s)$ on the quotient truncated at common cusp height $T$. The interior term vanishes. In each cusp the hyperbolic unit normal and boundary length cancel their factors of $T$, so using $f\partial_y H_r-H_r\partial_y f$ the limiting boundary term is $N(2s-1)b_v A_{rv}(s)$. Consequently $A(s)b=0$.

We can invert the whole system with a bound independent of the level. For $(k,N)=1$ let $P_k$ carry the coordinate vector at $v$ to that at $kv$. Then
$$A(s)=\sum_{(k,N)=1} k^{-2s}P_k,\qquad
A(s)^{-1}=\sum_{(k,N)=1}\mu(k)k^{-2s}P_k,$$
where both sums are over positive integers. The permutation operators satisfy $P_kP_l=P_{kl}$. Absolute convergence in every $\ell^p$ operator norm, $1\le p\le\infty$, permits multiplication, and the divisor sum of the Möbius function gives the identity. In particular $\|b\|_p\le\zeta(2s)\|A(s)b\|_p$ independently of $N$. Thus every $b_v$ vanishes. This use of all lattice rows avoids assuming any result about poles of scattering matrices.

## The real-group lift and its normalization

For $g=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\in G$ put
$$p(g)=\frac{ac+bd+i|\det g|}{c^2+d^2},\qquad F(g)=f(p(g)).$$
The formula agrees with $g i$ for positive determinant and $g(-i)$ for negative determinant under fractional linear action. Hence $p(hg)=h p(g)$ for $h$ of positive determinant. It is right invariant by real similarities, as is also clear from the formula. The map is smooth and onto. The vanishing constant terms imply boundedness of $f$ by the cusp estimates and compactness of the truncated quotient. For every $\gamma$ in the integral modular group the function $f(\gamma z)$ has period $N$ and zero average on that period at every height by the Fourier equation. Thus $F$ satisfies exactly the group invariance, boundedness, nonvanishing and integral requirements above.

Finally $-\tfrac12\sum D_{ab}D_{ba}$ descends to $\mathbb H$. The tensor $\sum E_{ab}\otimes E_{ba}$ is invariant under simultaneous conjugation by trace duality, so the operator preserves right similarity invariance. It commutes with left translations. At the identity the images of $E_{11},E_{22},E_{12},E_{21}$ under $dp$ are $\partial_y,-\partial_y,\partial_x,\partial_x$, respectively. The induced principal part at $i$ is therefore $-(\partial_y^2+\partial_x^2)$. Invariance under $\mathrm{SL}_2(\mathbb R)$ identifies the principal part everywhere with that of $\Delta$. The difference kills constants and is an invariant vector field, necessarily zero as rotations at $i$ have no common nonzero fixed tangent vector. Thus $F$ has the prohibited eigenvalue $s(1-s)<1/4$. This proves the theorem.

If the gap is defined variationally, the essential spectrum has bottom at least $1/4$ by the cusp Hardy inequality $\int|\partial_y u|^2\,dx\,dy\ge\frac14\int |u|^2\,dx\,dy/y^2$ on compactly supported cusp tails. This follows by expanding $|\partial_y u-u/(2y)|^2$ and integrating. Indeed an orthonormal sequence in a spectral subspace below a fixed $\lambda<1/4$ has bounded energy and tends to zero in $L^2$ on each compact set by local compactness. Multiplying by a fixed cutoff equal to one far into the cusps and zero on the core preserves norm up to $o(1)$ and increases energy by at most $o(1)$ by Cauchy–Schwarz on the compact transition strips. Hardy gives a contradiction. Hence spectrum strictly below $1/4$ is discrete, and the zero eigenspace consists of constants by connectedness and the energy identity.

