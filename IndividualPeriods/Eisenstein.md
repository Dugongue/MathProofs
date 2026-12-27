# Individual cubic twists over arbitrary number fields

Let $A/k$ be a principally polarized abelian variety of dimension $g$ over a number field. Let $\chi$ have order three and cut out the cyclic extension $F/k$. Use $E=\mathbb Q(\zeta_3)$ with $\zeta_3=\exp(2\pi i/3)$. Label the character by its values on arithmetic Frobenius, and write

$$
M_\chi=\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes[\chi]),
$$

where the brackets give the **inverse** arithmetic character on cohomology and restriction means induction of realizations. The geometric Euler factors thus use $\chi(\mathfrak p)$ at unramified primes. Include all finite factors, taking inertia invariants after tensoring.

**Theorem.** Assume semistable reduction wherever $F/k$ ramifies at a finite place. Use the finiteness, ordinary leading coefficient and Artin order results [1–3] over $k,F$. Assume the usual functional equations of $A/k$ and its $\chi$-twist, with the standard local epsilon factors. Then

$$
\frac{L(M_\chi,1)}{(2\pi i)^{g[k : \mathbb Q]}c^-(M_\chi)}
\in E\subset E\otimes_{\mathbb Q}\mathbb C .
$$

More precisely, let $C(\chi)$ be the pair of first nonzero Taylor coefficients at one, taken separately at the two embeddings. Put $P(\chi)=c^+(M_\chi(1))$, in the period convention of [4, §§1–2]. Extend the polarized height $h_F$ summed over $F$ as in [3, §1.3] bilinearly to the two complex realizations of $U_E=A(F)\otimes_{\mathbb Z}E$. Let $R(\chi)$ be the pair of determinants of the pairing between the arithmetic $\chi$ and $\chi^{-1}$ eigenspaces in $U_E$, using $E$-bases. Then

$$
C(\chi)/(P(\chi)R(\chi))\in E^\times
$$

diagonally. The spaces have common dimension the order of vanishing by [3, Theorem 1.1] and rationality of the point representation. The pairing is perfect by invariance and nondegeneracy of the height. At order zero the empty determinant is one, and at positive order the central values are both zero. This gives the first assertion, also with the corresponding shifts for Tate twists.

## 1. Eisenstein height and finite terms

Put $r=\operatorname{rank}A(k)$, $d=\operatorname{ord}_{s=1}L(A/k,\chi,s)$, and $U=A(F)/A(F)_{\rm tors}$. For a generator $\gamma$ with $\chi(\gamma)=\zeta_3$ put

$$
U_0=\operatorname{im}(A(k)\to U),\qquad
U_1=\ker(1+\gamma+\gamma^2:U\to U),\qquad
I=[U:U_0+U_1].
$$

The trace shows $3U\subset U_0+U_1$. These summands are orthogonal and $U_1$ is free of rank $d$ over the Euclidean ring $\mathbb Z[\zeta_3]$ via $\gamma$. As in [3, Definitions 10.2–10.3], on its real span let $J=(2\gamma+1)/\sqrt3$. Then $J^2=-1$ and $J$ is skew-adjoint. Write $D$ for the positive determinant of

$$
h_F(x,y)-i h_F(Jx,y)
$$

in an Eisenstein basis $x_j$. It is one in rank zero. The conjugate embeddings give conjugate matrices. The bases $x_j-iJx_j$ and $x_j+iJx_j$ of the two eigenspaces are defined over $E$, since $i/\sqrt3\in E$. Their bilinear pairing matrix is twice the displayed Hermitian matrix. Hence $R(\chi)$ is represented by $(D,D)$ modulo diagonal rational factors and the usual $E$-basis changes. On the underlying real space the Gram determinant is $D^2$ in the basis $x_j,Jx_j$. Replacing $Jx_j$ by $\gamma x_j$ costs $3/4$ per pair in the determinant. Heights of points from $k$ scale by three. Thus

$$
\operatorname{Reg}_F/\operatorname{Reg}_k=3^r(3/4)^dD^2/I^2.
$$

Let $\mathfrak f$ be the conductor of $\chi$, $a=N\mathfrak f$, and $\mathfrak N'$ the factor of the conductor of $A$ supported away from $\mathfrak f$. For $v\mid\mathfrak f$ let $s_v$ be the split toric dimension, and put $s=\sum_{v\mid\mathfrak f}s_v$. In ordinary BSD write $S_K$ for the product of the order of the Tate–Shafarevich group and the finite Tamagawa numbers divided by the squared torsion order. We have

$$
S_F/S_k\in 3^s\mathbb Q^{\times2}.
$$

Indeed each ramified local extension is totally ramified of degree three. By [5, Corollary 3.2.4 and Theorem 3.2.3(c)] its component count ratio is $3^{s_v}|\mathfrak B_v[3]|$, with the 3-primary part of $\mathfrak B_v$ perfectly alternating. Its elementary divisors occur in pairs by splitting off a maximal-order element and a partner pairing primitively with it. Thus the extra factor is square. Unramified inert places give squares by [3, Lemma 10.5], and split places give the square of the original count. For the odd primary parts of the Tate–Shafarevich groups use the perfect alternating Cassels–Tate pairing. On the 2-primary part restriction identifies the base group with the invariants by restriction and corestriction, since three is invertible. The quotient is killed by the group trace and is a finite module over $\mathbb Z_2[\zeta_3]$, whose simple modules have size four. This argument, as in [3, §10.4], requires no line bundle representing the principal polarization over $k$.

## 2. The cubic period

Write $\Omega_K$ for the ordinary BSD period including the discriminant and finite differential factors of [3]. All archimedean places split completely over $k$. The conductor-discriminant formula gives $|\Delta_F|=|\Delta_k|^3 a^2$. Minimal differentials remain minimal by unramified base change and by base change of the connected semistable Néron model at ramified places. Consequently

$$
\Omega_F/\Omega_k^3=a^{-g}.
$$

Choose a normal basis generator $y$ for $F/k$, and extensions $\tilde\sigma$ of the embeddings $\sigma:k\to\mathbb C$, conjugate in pairs. Put

$$
u_\sigma=\sum_{\eta\in\operatorname{Gal}(F/k)}\chi(\eta)^{-1}\tilde\sigma(\eta y),
\qquad B=\prod_\sigma u_\sigma .
$$

The normal basis isomorphism makes each resolvent nonzero. We claim that $P(\chi)$ is represented by the pair

$$
(\Omega_k B^{-g},\,\Omega_k\overline B^{-g}).
$$

Indeed the Betti basis on the Artin line over $\sigma$ is the function $h\mapsto\chi(h)$ on embeddings $\tilde\sigma h$. The de Rham generator $\sum_\eta\chi(\eta)^{-1}\eta y$ evaluates as $u_\sigma\chi(h)$, giving $u_\sigma^{-1}$ per Lie coordinate in Betti-to-de Rham comparison. The Artin line has trivial real conjugation at every real place. For a complex pair the Betti plus basis joins each cycle with its conjugate, so both embeddings enter the product once.

For precision, identify $H^1(A)(1)$ with homology via the polarization and use a $k$-basis of invariant differentials. Let $P_0$ be the product of real determinants on rational plus cycles and of stacked determinants at complex places, each stack consisting of a full period matrix and its conjugate. Expanding the Lie basis in a rational basis $b_j$ of $k$ contributes $\delta^{-g}$ for $\delta=\det(\sigma(b_j))$. With $r_2$ complex pairs the conjugation signs of $P_0$ and $\delta^g$ are both $(-1)^{gr_2}$. Thus $\delta^{-g}P_0$ is real. Its absolute value agrees with $\Omega_k$ up to positive rational factors, since $|\delta|/|\Delta_k|^{1/2}$ is rational, plus lattices and real component counts change volumes rationally, and stacking conjugate matrices gives the complex volume with measure $2\,dx\,dy$ in each coordinate. The finite differential factors are rational as well. This comparison uses the same rational multiplier in both embeddings. Conjugating the character conjugates the product of the resolvents by the choice of extensions. This proves the claim and avoids taking an unspecified square root of a signed discriminant.

## 3. Matching the phase

Let $\tau$ be $\sqrt a$ times the product of the finite local root numbers of $\chi$ in arithmetic reciprocity convention, using the standard global additive character. Then

$$
\tau B\in E^\times.
$$

By [6, §3.4], at ramified places the finite Gauss sums after removal of the norm denominators have summands $\chi_v(x)^{-1}\psi_v(x/c)$ on unit classes, with a scalar character factor at $c$ accounting for conductor and different. Unramified factors are character values. Thus for an automorphism fixing $E$ acting on roots of unity by exponent $t$, the ratio of its transform of $\tau$ to $\tau$ is $\prod_{v\mid\mathfrak f}\chi_v(t)$ by change of variable. Work in a finite Galois field containing the normal closure of $F$, $E$ and the roots used. Represent the automorphism by an arithmetic Frobenius at a rational prime $p$ outside the exceptional places by Chebotarev. The action on $B$ permutes the embeddings of $k$. Around each cycle, composition of the changes in the chosen extensions gives arithmetic Frobenius at the prime of $k$ corresponding to the cycle, since the cycle length is its residue degree. The product of character multipliers is $\chi(p\mathcal O_k)$, inverse to $\prod_{v\mid\mathfrak f}\chi_v(p)$ by triviality on principal idèles. This proves the assertion.

For the twist the root number is

$$
\epsilon_\chi=(-1)^{r+s}\chi(\mathfrak N')(\tau/\sqrt a)^{2g}.
$$

Away from $\mathfrak f$ use the unramified twisting rule including the monodromy term and the character factor from the different [6, §§5.5, 8.12]. At a ramified place the unitary Weil part of the semistable representation is unramified of determinant one. Twisting eliminates all inertia invariants, leaving the character root number to the power $2g$. The original phase there is $(-1)^{s_v}$, since the monodromy determinant has the phase of minus Frobenius on the toric character space. Nonreal eigenvalues pair off and exactly the invariant directions contribute negative signs. The archimedean character is trivial and the original global sign is $(-1)^r$ by the rank formula and functional equation. This proves the formula, including common conductor primes.

At the chosen embedding put $C=C_\chi$. The inverse character gives $\overline C$ by conjugating the finite functions. The completion factors agree and are positive at one, so the functional equation gives $C/\overline C=(-1)^d\epsilon_\chi$. By Artin formalism $C\overline C$ is the ratio of the ordinary BSD leading coefficients over $F$ and $k$. Combining the comparisons,

$$
\left(\frac{C}{D\Omega_k B^{-g}}\right)^2
\in (-3)^{r+d+s}\chi(\mathfrak N')
\left(\frac{\tau B}{a}\right)^{2g}\mathbb Q^{\times2}.
$$

This is a square in $E$ since $(1+2\zeta_3)^2=-3$ and squaring permutes the cube roots of unity. Both possible roots lie in $E$. The other component is its complex conjugate, proving simultaneous descent.

## References

1. OpenAI, [The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026), Theorem 1.1.
2. OpenAI, [Finiteness of Tate–Shafarevich groups of abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026), Theorem 1.1.
3. OpenAI, [Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/tree/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026), Theorem 1.1 and §10.4. Theorem 10.6 there gives the cubic formula over the rationals with coprime conductors.
4. P. Deligne, *Valeurs de fonctions L et périodes d'intégrales*, Proc. Sympos. Pure Math. 33, part 2 (1979), 313–346.
5. L. A. Betts and V. Dokchitser, [Finite quotients of Z[C_n]-lattices and Tamagawa numbers of semistable abelian varieties](https://arxiv.org/abs/1405.3151), §3.2.
6. P. Deligne, *Les constantes des équations fonctionnelles des fonctions L*, Lecture Notes in Mathematics 349 (1973), 501–597.
