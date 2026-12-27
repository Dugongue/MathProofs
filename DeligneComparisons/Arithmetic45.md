# Individual quartic twists over number fields

Let $A/k$ be an abelian variety of dimension $g$ over a number field. Assume a principal polarization over $k$, without requiring a representing line bundle over $k$. Let $F/k$ be cyclic of degree four, with intermediate quadratic field $L$. Choose a faithful character $\chi$ with values in $E=\mathbb Q(i)$. Use the character of the **arithmetic** Galois group to label the Hecke character, so that $\chi(\mathfrak p)$ is its value on arithmetic Frobenius. The Artin factor in cohomology acts by the inverse character on arithmetic Galois elements, giving $\chi(\mathfrak p)$ on geometric Frobenius. Put

$$
M=\operatorname{Res}_{k/\mathbb Q}\big(H^1(A)\otimes [\chi]\big).
$$

Here the restriction denotes induction of realizations. The finite $L$-function in the chosen embedding is $L(A/k,\chi,s)$, with all finite Euler factors. Write $\mathfrak f$ for the character conductor and $\mathfrak N$ for that of $A$.

**Theorem.** Suppose $\mathfrak f$ and $\mathfrak N$ are coprime. Use the ordinary leading coefficient and finiteness results [1,2] and the continuation and rank comparison [3, Theorem 1.1]. Assume the usual functional equations for $A/k$ and its twists by the powers of $\chi$, with root numbers given by local epsilon factors. Then

$$
\frac{L(M,1)}{(2\pi i)^{g[k : \mathbb Q]}c^-(M)}
\in E\subset E\otimes_{\mathbb Q}\mathbb C.
$$

The same holds after Tate shifts at the shifted critical integer. In particular this gives individual coefficient descent for quartic Dirichlet twists in arbitrary dimension under the stated inputs. The argument also gives a leading-term formula at positive order. It uses the two different quadratic layers of the extension. The order in the lower layer controls a Gaussian square class in the upper layer.

## The point lattice and finite factors

Write $r_L=\operatorname{rank}A(L)$ and $d=\operatorname{ord}_{s=1}L(A/k,\chi,s)$. The conjugate character has the same order. Let $U=A(F)/A(F)_{\rm tors}$ and let $\gamma$ generate $\operatorname{Gal}(F/k)$. The lattice

$$
U_1=\ker(1+\gamma^2:U\to U)
$$

is free over $\mathbb Z[i]$ of rank $d$ with $i$ acting by $\gamma$. Indeed $U\otimes\mathbb Q$ splits into the invariant and anti-invariant spaces for $\gamma^2$, and [3] gives multiplicity $d$ to each faithful character. The invariant space is spanned by the image $U_0$ of $A(L)$, by trace. Put $I=[U:U_0+U_1]$. The sum is direct and of finite index.

Use the Poincaré pairing via the polarization, summed over the field as in [3, §1.3]. On $U_1$ the Hermitian form

$$
h_F(x,y)-i h_F(\gamma x,y)
$$

has real part $h_F$ and is linear in the first argument, since $\gamma$ is an isometry squaring to $-1$ there. Let $D$ be its positive determinant in a Gaussian basis, one in rank zero. It is unchanged by basis changes and by replacing $\gamma$ with its inverse. In the corresponding basis and its multiples by $i$, the real Gram determinant is $D^2$. The summands are orthogonal, and the $L$-height is multiplied by two on passing to $F$. Thus the ordinary regulators satisfy

$$
\frac{\operatorname{Reg}_F}{\operatorname{Reg}_L}
=2^{r_L}D^2/I^2.
$$

The quotient of the finite factors in ordinary BSD is a positive rational square. The torsion denominators are squares by the polarization. For the finite Tate–Shafarevich groups, the characteristic class of the polarization restricts to the corresponding class after base change. Its self-pairing belongs to $\frac12\mathbb Z/\mathbb Z$ and multiplies by the extension degree under restriction [7, Lemma 3.4]. Hence it vanishes over both $L$ and $F$. The two group orders are squares by [4, Theorem 8]. Ramified primes have good reduction. At an unramified prime write $c_j$ for the component count over the unramified extension of degree $j$ of the base completion. For Frobenius order one, two or four in the quartic extension the ratios are respectively

$$
c_1^2,\qquad c_2^2/c_1^2,\qquad c_4/c_2.
$$

For the last one, let $T$ act by Frobenius on the geometric component group $C$. Use the perfect symmetric invariant pairing supplied by the polarization and Grothendieck duality over a finite residue field, as in [3, proof of Lemma 10.5]. Composing in one argument with $T^j-T^{-j}$ gives an alternating pairing, including on the 2-primary part, since the two diagonal evaluations agree. Its radical is $\ker(T^{2j}-1)$. Hence $|C|/c_{2j}$ is a square by the order formula for a finite group with a perfect alternating pairing. Taking $j=1,2$ proves the assertion. It is important here that both residue degrees in the inert ratio are even.

## The period and its Artin scalar

Write $a=N_{k/\mathbb Q}\mathfrak f$, and let $\Delta$ be the discriminant of $k$. Use a $k$-basis of invariant differentials, with exterior product $\omega$. First form the following determinant $P$ over the archimedean places, before restriction of scalars and before inserting Artin period factors.

* At a real place take the period determinant on a rational basis of the sign subspace of homology with sign $\chi(c_v)$ for local conjugation $c_v$.
* At a complex pair take a full rational homology basis at one embedding and the transported basis at its conjugate. Stack the period matrix at the first embedding and its complex conjugate, giving a square matrix of size $2g$.

Multiply these determinants. They are nonzero by real uniformization. The product of the BSD volumes satisfies

$$
\frac{\Omega_F}{\Omega_L}
\in |\Delta|^{-g}a^{-g} P^2\cdot\{\pm 1\}\mathbb Q^{\times 2}. \tag{1}
$$

Indeed $|\Delta_F|/|\Delta_L|=|\Delta|^2a^2$ by the conductor-discriminant formula. Minimal differentials remain minimal at unramified places by étale base change, and at ramified places by good reduction. The finite differential factors for $\omega$ thus have quotient the square of those over $k$.

At a real place the quadratic field splits since complex conjugation has order at most two. If the quartic field splits too the ratio is the square of the real volume. Otherwise the ratio is the square of complex volume divided by the square of real volume. The real volume is the absolute value of the plus determinant times a positive rational, by replacing the plus basis by an integral basis and counting components. The complex volume is the absolute value of the stacked determinant times a positive rational, by the measure $2\,dx\,dy$ on each complex coordinate. Using plus and minus cycles in this stack shows that it is also a positive rational times the product of the absolute values of the two sign determinants. Thus the real-place ratio gives exactly the asserted square up to sign and rational squares. At a complex place the ratio is complex volume squared. The plus periods are real, the minus periods purely imaginary entrywise, and conjugation of a stack interchanges its two blocks. Consequently all absolute squares differ from ordinary squares at most by sign. This proves (1).

Choose a normal basis generator $y$ for $F/k$. At each embedding $\sigma:k\to\mathbb C$ choose an extension $\tilde\sigma$ to $F$ and write

$$
u_\sigma=\sum_{\eta\in\operatorname{Gal}(F/k)}
\chi(\eta)^{-1}\tilde\sigma(\eta y),\qquad R=\prod_\sigma u_\sigma.
$$

These resolvents are nonzero by the normal basis isomorphism after scalar extension. In a complex pair choose conjugate extensions. A representative for the critical denominator $c^+(M(1))$ at our embedding, up to $E^\times$, is

$$
\mathcal P=\delta^{-g}P R^{-g},\qquad
\delta=\det(\sigma(b_j))_{\sigma,j}
$$

where $(b_j)$ is a rational basis of $k$. Indeed the polarization identifies $H^1(A)(1)$ with homology, whose de Rham quotient is the Lie space. The generator $\sum_\eta\chi(\eta)^{-1}\eta y$ of the Artin de Rham line in $F\otimes E$ evaluates on the embeddings $\tilde\sigma h$ as $u_\sigma\chi(h)$. The function $h\mapsto\chi(h)$ is a Betti basis for the inverse arithmetic character under permutation of embeddings. The Betti-to-de Rham map therefore contributes $u_\sigma^{-1}$ per Lie coordinate. At complex pairs the plus cycles are the simultaneous pairs of a cycle and its conjugate, giving precisely the stack used above. Expanding the Lie basis in $(b_j)$ contributes $\delta^{-g}$. We have $\delta^2\in\Delta\mathbb Q^{\times2}$. This is the period convention of [5, §§1–2].

## The functional equation and a finite Gauss sum

Write $\chi_v$ for the local idèle characters in arithmetic reciprocity convention. Let $\tau$ be the product of the finite local root numbers of $\chi$ times $\sqrt a$, with the standard global additive character. Then

$$
\tau R\in E^\times. \tag{2}
$$

To see this, at a ramified finite place the unnormalized Gauss sum has terms proportional to $\chi_v(x)^{-1}\psi_v(x/c)$ for unit residue classes modulo the conductor, with the scalar character value at $c$ accounting for the conductor and different. At unramified places only a character value occurs. This is the one-dimensional epsilon formula [6, §3.4]. Thus $\tau$ is algebraic, and for an automorphism fixing $E$ acting on roots of unity by exponent $t$, its ratio of transformed to original value is $\prod_{v\mid\mathfrak f}\chi_v(t)$ by changing the unit variable. Here $t$ is taken in the local units at the underlying rational primes.

Work in a finite Galois field containing the normal closure of $F$, $E$ and the roots of unity occurring in these sums. By Chebotarev it suffices to evaluate automorphisms over $E$ realized as arithmetic Frobenius at rational primes $p$ outside a fixed finite set, allowing a choice of prime above $p$. Their action on $R$ permutes the embeddings of $k$ and multiplies the resolvent by $\chi(h)$ upon changing the extension by $h$. Around each cycle the accumulated multiplier is the character of arithmetic Frobenius at the corresponding prime of $k$ over $p$, since the cycle length is its residue degree. The product is $\chi(p\mathcal O_k)$. Triviality of the idèle character on the positive rational element $p$ makes this the inverse of $\prod_{v\mid\mathfrak f}\chi_v(p)$. The Gauss factor cancels it, proving (2).

Write $\epsilon_0$ for the untwisted root number and $\epsilon_\chi$ for that of the twist. The coprime twist rule gives

$$
\epsilon_\chi=\epsilon_0\chi(\mathfrak N)(\tau/\sqrt a)^{2g}.
\tag{3}
$$

Indeed the unitary normalization of the local representation at good places has determinant one by the polarization. Where $\chi$ ramifies, twisting that unramified representation gives the $2g$-th power of the character root number. At the other finite places the unramified twist contributes the character on the conductor of $A$, including the monodromy term, times the $2g$-th power of the unramified character root number for the chosen additive character. These are the rules of [6, §§5.5, 8.12], also used in [3, Theorem 10.6]. At a real place twisting the weight-one induced Weil representation by sign preserves its isomorphism class, and at a complex place the finite character is trivial. This explains why only finite character factors occur.

The same calculation for $\chi^2$ gives

$$
(-1)^{r_L}=\epsilon_0\epsilon_{\chi^2}=\chi^2(\mathfrak N).
\tag{4}
$$

In fact this quadratic character is trivial at infinity and its global root number is one by the quotient of the two Dedekind zeta functional equations. The first equality follows from factorization over $L$ and the ordinary rank formula.

## Extracting the individual value

Let $C_\chi$ denote the first nonzero Taylor coefficient at one. Conjugacy of coefficients and uniqueness of continuation give $C_{\bar\chi}=\overline{C_\chi}$. The functional equation gives $C_\chi/\overline{C_\chi}=(-1)^d\epsilon_\chi$ since the completion factors agree and are positive at the center. Artin formalism including bad factors gives

$$
C_\chi^2=(-1)^d\epsilon_\chi\frac{\mathrm{BSD}(A/F)}{\mathrm{BSD}(A/L)}.
$$

Use (1), the finite and regulator calculations, and (3). Since $-1$ is a square in $E$, this gives

$$
\left(\frac{C_\chi}{D\mathcal P}\right)^2
\in 2^{r_L}\chi(\mathfrak N)\left(\frac{\tau R}{a}\right)^{2g} E^{\times 2}.
$$

By (2) the Gauss expression is a square. If $r_L$ is even then $\chi(\mathfrak N)=\pm1$ by (4). If it is odd then $\chi(\mathfrak N)=\pm i$, and $2i=(1+i)^2$. Thus the entire right side is the square class of one. Both complex square roots belong to $E$, proving

$$
C_\chi/(D\mathcal P)\in E^\times .
$$

For coefficient bases fixed over $E$, the two period coordinates are complex conjugates. This follows directly from comparison on the plus Betti subspace, since conjugating the entries acts by infinite Frobenius on the cycles and conjugates the coefficients. Equivalently in the displayed formula for $\mathcal P$, conjugating swaps each complex pair of rows both in the stack and in $\delta$, with cancelling signs. At a real place the sign from the cycles cancels the sign from changing the chosen extension by conjugation in the resolvent. As $D$ is real, the normalized leading coefficients therefore give a single diagonal element of $E$. If $d=0$, then $D=1$. If $d>0$, both central values vanish. This proves the theorem.

## Gaussian coefficient descent in abelian towers

Let $T/k$ be a finite abelian extension of 2-power degree ramified only at finite places of good reduction and possibly at infinity. The same critical-value conclusion holds for the induction to $\mathbb Q$ of $H^1(A)$ tensored by **any** $E$-representation of $\operatorname{Gal}(T/k)$, assuming the theorem's inputs for the relative quartic extensions used below.

Indeed each irreducible $E$-representation corresponds to a Galois orbit over $E$ of linear characters. For a character $\theta$ of order $2^h$ with $h\ge2$, let $T_0$ be the cyclic field cut out by it, and $k'$ the subfield fixed by the order-four subgroup of $\operatorname{Gal}(T_0/k)$. The orbit consists precisely of $\theta^j$ with $j\equiv1\bmod4$. These are the extensions of the restriction to the order-four subgroup. Their sum is the character induced from this single quartic character over $k'$. That induction is already defined over $E$, and equality of characters gives the isomorphism over $E$ by semisimplicity and scalar extension. Tensor compatibility of induction and transitivity identify the required realization with the theorem applied to $A_{k'}$ and $T_0/k'$. Good reduction persists under base change.

The remaining characters are trivial or quadratic. They give first cohomology of the original variety or of its quadratic twist by inversion. After restriction of scalars to $\mathbb Q$ this is first cohomology of an abelian variety over $\mathbb Q$. In rank zero ordinary BSD gives its value divided by the plus integration determinant in $\mathbb Q^\times$, since the real component count and all finite factors are rational and the regulator is one. In positive rank the central value vanishes. Periods and finite functions multiply on direct sums, giving the claim.

In particular this applies at each finite level of a $\mathbb Z_2$-extension with the indicated reduction and functional-equation hypotheses. At order $2^h$ it separates the two primitive products indexed by $1$ and $3$ modulo four. It does not separate individual characters within one of those products for $h>2$.

The synthetic cohomology input in [3, §§8–9] compares individual orders through the projected height and local Frobenius spaces. Here the arithmetic calculation uses only its order consequence and ordinary BSD. The phase requires the additional functional equation. The proof resolves neither phase determination without that equation nor the coefficient problem for general motives. In larger coefficient fields a single product and a conjugate ratio need not determine the individual moduli.

## Removing the coprimality restriction

**Extension.** It suffices that $A$ have semistable reduction at the finite primes dividing $\mathfrak f$. Retain all the other hypotheses. This applies also to the abelian tower conclusion, since semistability persists under extension.

Write $\mathfrak N'$ for the part of $\mathfrak N$ away from $\mathfrak f$. At $v\mid\mathfrak f$ let $e,f$ be ramification index and residue degree in $F/k$, and let $t_v,s_v$ be toric and split toric dimensions. Define
$$
u=\sum_{e=4}s_v+\sum_{e=2,\ f=2}t_v.
$$
We claim that the finite quotient previously a square is now $2^u$ times a square. Only Tamagawa numbers at these primes require attention. Use Betts and Dokchitser, [Finite quotients of lattices and Tamagawa numbers of semistable abelian varieties](https://arxiv.org/abs/1405.3151), §§2.4, 3.1–3.2.

* If $e=4$, both local extensions over the base are totally ramified. By Corollary 3.2.4 the ratio is $2^{s_v}|\mathfrak B[4]|/|\mathfrak B[2]|$ for their base-field group. By Theorem 3.2.3(c) and §2.4 the two torsion orders have the same square class. Indeed multiplying a perfect antisymmetric pairing by an even integer $j$ gives a perfect alternating pairing on the quotient by the $j$-torsion.
* If $e=2,f=1$, there are two identical local ratios since the quadratic layer splits.
* If $e=f=2$, the quadratic layer is unramified. On the geometric component groups for the two layers Frobenius acts by the square of the base Frobenius on the semistable lattices. More explicitly the groups are the quotients by the monodromy lattice and by twice that lattice in the same rank-$t_v$ ambient lattice. This follows from the semistable component description in §3.1, since ramification scales the monodromy map and the toric character module is unramified. The base Frobenius is an isometry on each quotient for the discriminant pairing of the corresponding scaled form. Thus the order of the fixed group under its square has the square class of the whole group by the alternating-pairing argument above. The quotient of geometric orders is $2^{t_v}$.

Minimal differentials still base change by semistability, so (1) is unchanged. The calculation of (2) is independent of reduction. In (3) replace $\mathfrak N$ by $\mathfrak N'$ and insert the sign $(-1)^{\sum_{v\mid\mathfrak f}s_v}$. Indeed at every such prime the unramified Weil part has unitary determinant one and the ramified twist removes all inertia invariants, hence the monodromy factor. The original root number there is $(-1)^{s_v}$ by the determinant of minus Frobenius on the toric space, as in [the cubic calculation](Descent45.md).

For $\chi^2$ the ramified primes are precisely those with $e=4$. Where $e=2$ the character is unramified and takes value $-1$ on Frobenius exactly when $f=2$. The conductor exponent there is $t_v$. The same global quadratic root-number cancellation as in (4) therefore gives
$$
(-1)^{r_L}=(-1)^u\chi^2(\mathfrak N').
$$
The residual square class in the Gaussian field is now $2^{r_L+u}\chi(\mathfrak N')$, since all signs are squares. This is trivial by the last identity and $(1+i)^2=2i$. This proves the extension, including the leading-term assertion. In particular the correction at residue degree two uses the entire toric dimension even for a nonsplit torus.


## References

1. OpenAI, [The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026), Theorem 1.1.
2. OpenAI, [Finiteness of Tate–Shafarevich groups of abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026), Theorem 1.1.
3. OpenAI, [Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/tree/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026), §§1.3, 7–10. The cubic calculation in §10.4 motivates the regulator and local comparisons.
4. B. Poonen and M. Stoll, [The Cassels–Tate pairing on polarized abelian varieties](https://arxiv.org/abs/math/9911267), Theorems 5 and 8.
5. P. Deligne, *Valeurs de fonctions L et périodes d'intégrales*, Proc. Sympos. Pure Math. 33, part 2 (1979), 313–346.
6. P. Deligne, *Les constantes des équations fonctionnelles des fonctions L*, Lecture Notes in Mathematics 349 (1973), 501–597.
7. K. Česnavičius, [The ℓ-parity conjecture over the constant quadratic extension](https://www.imo.universite-paris-saclay.fr/~kestutis.cesnavicius/constant-quadratic.pdf), Lemma 3.4.
