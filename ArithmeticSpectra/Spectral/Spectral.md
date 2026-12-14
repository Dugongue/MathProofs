# Frobenius spectra from tensor witnesses and the loss of absolute phase

The curve model in [Eto, Section 3.4](https://hexagonmath.org/pdf/2612.01637v1) and the periodic orbit viewpoint of [Deninger, Sections 3 and 4](https://arxiv.org/abs/2301.11643) suggest a test. Which arithmetic spectra can counts of tensor transformations recover? Over finite fields they recover a symplectic Frobenius class. Two integrally soluble targets can have identical spacing statistics and disjoint spectra.

## 1. A fixed source

Fix $g\ge 1$. For a monic polynomial $f$ of degree $2g+1$ write $X_f=\{y^2=f(x)\}$. There is one integral source list $S_g$ of rank-one binary matrix slices and a target list $T_f$ affine linear in the coefficients of $f$. Write $r$ for their common length. For a finite commutative ring $R$ let $W_f(R)$ count triples of matrices $A,B,C$ satisfying

$$
 (T_f)_j=\sum_i C_{ij} A(S_g)_i B^{\mathsf t},\qquad C\in{\rm GL}_r(R).
$$

The other matrices are unrestricted, of prescribed rectangular sizes. For integers $a,b,d_j$ fixed by the construction for $g$ we have

$$
 W_f(R)=D_g(R)|X_f(R)|,\qquad D_g(R)=|R|^b |R^\times|^a\prod_j |{\rm GL}_{d_j}(R)|.
$$

Indeed, present powers by quadratic gates $x_{i+1}=x x_i$ with $x_1=x$, keeping all coefficient slots in the final equation for $y^2$. The gates are uniquely determined even over rings with nilpotents. The product theorem of GeometricConstraintSolvers/Arithmetic.md gives the count, affine dependence, a section from points to witnesses and split independence of both lists. Sizes grow polynomially in $g$.

## 2. A sharp extension degree

For odd $q$ and squarefree $f$ over $\mathbb F_q$, put

$$
 N_n=W_f(\mathbb F_{q^n})/D_g(\mathbb F_{q^n}),\qquad s_n=q^n-N_n.
$$

**Recovery.** The first $g$ raw counts determine the full normalized Frobenius spectrum and every later count, given $g,q$ and the fixed construction. For infinitely many $g$ the first $g-1$ counts fail even with all rotation-invariant spectral statistics supplied.

**Proof of sufficiency.** The smooth projective completion has genus $g$ and one rational point at infinity by the double cover branched at the roots and infinity. The Weil theorem for curves gives its zeta numerator

$$
 P_f(z)=\prod_{i=1}^{2g}(1-\alpha_i z)=\sum_{j=0}^{2g} c_j z^j,\qquad
 s_n=\sum_i\alpha_i^n,\qquad |\alpha_i|=\sqrt q .
$$

The point at infinity cancels the $+1$ in the projective count. Newton identities and reciprocity give

$$
 c_0=1,\quad j c_j=-\sum_{i=1}^j c_{j-i}s_i\quad (1\le j\le g),
 \qquad c_{g+j}=q^j c_{g-j}\quad (1\le j\le g).
$$

Thus one recovers $P_f$ exactly, and $-z P_f'(z)/P_f(z)$ generates the remaining traces. This bounds the required extension degree. Counting witnesses may still be expensive. The lower bound concerns counts alone, since target entries may give other information.

**Random matrix consequence.** The multiset of $\alpha_i/\sqrt q$ gives a class $U_f$ in the compact unitary symplectic group $\mathrm{USp}(2g)$. For fixed $g$, sample uniformly among monic squarefree polynomials of degree $2g+1$. For fixed positive indices $n_1,\dots,n_k$ and continuous $H$ on $[-2g,2g]^k$,

$$
 \lim_{q\to\infty,\ q\ {\rm odd}}
 \mathbb E_f H\left((s_{n_i}/q^{n_i/2})_{i=1}^k\right)
 =
 \int_{{\rm USp}(2g)}
 H\left(({\rm tr}(U^{n_i}))_{i=1}^k\right)\,dU .
$$

This follows from Katz-Sarnak equidistribution with Haar probability measure. See [Entin, Roditty-Gershon and Rudnick, Section 1.4, (1.20)-(1.22)](https://arxiv.org/pdf/1208.5962#page=5). When $q>4g^2$, every member has $N_1\ge q-2g\sqrt q>0$. Every target then has tensor rank $r$ over the base field. The split flattening gives the lower bound and the image of the source gives the upper bound. Thus rank stays constant while count fluctuations realize the symplectic law. The sampling is specific to this structured family.

## 3. Two integral targets with identical spacing statistics

Let $\ell=2g+1$ be prime congruent to $3$ modulo $4$. Consider two targets at parameters $-1,1$ of the integral pencil obtained from $f_\pm(x)=x^\ell\pm1$. Both have integral witnesses from $(\mp1,0)$ respectively. Both have rank $r$ over every field. At every prime $p\nmid 2\ell$ their normalized spectra differ by the scalar $\chi_p(-1)$, with $\chi_p$ the quadratic character. All statistics invariant under common rotation of the full eigenvalue multiset agree, including the multiset of pairwise eigenvalue ratios and every $|{\rm tr}(U^n)|^2$.

For primes satisfying

$$
 p\ge 5,\qquad p\equiv 3\pmod 4,\qquad {\rm ord}_{\ell}(p)=g,
$$

the spectra are disjoint. Moreover,

$$
 W_-(\mathbb F_{p^n})\ne W_+(\mathbb F_{p^n})
 \quad\Longleftrightarrow\quad n\equiv g\pmod {2g}.
$$

These primes have relative density $\varphi(g)/(2(\ell-1))$ among primes by cyclicity modulo $\ell$, the Chinese remainder theorem and the prime number theorem in arithmetic progressions. There are infinitely many choices of $\ell$ by Dirichlet's theorem.

**Proof.** Extend quadratic characters by zero at zero. Then $s_n^\pm=-\sum_x\chi_{p^n}(f_\pm(x))$. Substitution of $-x$ gives $s_n^+=\chi_p(-1)^n s_n^-$. Newton identities give the spectral rotation. Now impose the displayed prime conditions. If $g\nmid n$, the power map $x\mapsto x^\ell$ is bijective on $\mathbb F_{p^n}$ and $s_n^-=0$. At $n=g$, all nonzero $x$ fall into orbits of length $\ell$ under multiplication by $\ell$-th roots of unity. Only $x=0$ contributes modulo $\ell$, giving $s_g^-\equiv1\pmod\ell$ since $g$ is odd. In particular $s_g^-\ne0$.

Section 2 gives

$$
 P_-(z)=1+c z^g+p^g z^{2g},\qquad
 P_+(z)=1-c z^g+p^g z^{2g},\qquad c=-s_g^-/g\ne0 .
$$

They have no common root. To see that no odd multiple of $g$ is missed, write $P_-(z)=(1-u z^g)(1-v z^g)$. Then $s_{kg}^-=g(u^k+v^k)$. If $u/v$ were a root of unity, the rational number

$$
 c^2/p^g=2+u/v+v/u
$$

would be an algebraic integer between zero and four. It is nonzero. But $c$ is an integer, $p\ge 5$, and $g$ is odd, so $c^2=m p^g$ with $m\in\{1,2,3,4\}$ is impossible by valuation at $p$. Hence no such power sum vanishes. The sign rule proves the assertion.

**Adding nilpotents.** For a finite local ring $R$ with residue field $\mathbb F_{p^n}$ under the same prime conditions, the criterion for inequality of raw counts is identical. Each residue point on the affine curve has exactly $|\mathfrak m_R|$ lifts. Through successive powers of the maximal ideal the correction equation is linear with a unit partial derivative by smoothness, and each step contributes $|\mathfrak m_R^j/\mathfrak m_R^{j+1}|$ choices. Multiplication gives the formula. Thus every finite commutative ring of $p$-power cardinality strictly below $p^g$ gives equal counts by decomposition into local rings, while $\mathbb F_{p^g}$ distinguishes them. This proves sharpness even with these extra count queries.

## 4. Example and limits

At $p=11$ and $g=3$ the two numerators are $1\pm44z^3+1331z^6$. The first two normalized counts are $11,121$ in each case. The third counts are $1463$ and $1199$. Run `python -B Check.py` for direct enumerations over small fields and rings. The checker tests the curve counts and recurrence. The tensor translation is the separate input of Section 1.

Diagonal curves have a substantial literature, including [Remarks on the zeta function of some diagonal hyperelliptic curves](https://www.sciencedirect.com/science/article/pii/S002240490300210X). No priority claim is made for the zeta formulas. The comparison shows exactly which observations on tensor transformations can lose the central sign. The spectra belong to the varieties of transformations. This calculation is independent of proposed number field proofs and gives neither a quantum Hamiltonian for the Riemann zeros nor a transfer of the finite-field Weil bound to number fields.
