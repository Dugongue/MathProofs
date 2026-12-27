# Odd-degree polarizations and quartic coefficient descent

Let $A/k$ be an abelian variety of dimension $g$ over a number field with a polarization $\lambda:A\to A^\vee$ over $k$ of **odd degree**. Let $F/k$ be cyclic of degree four with intermediate quadratic field $L$, ramified at finite places only where $A$ has good reduction. Let $\chi$ be a faithful character with values in $E=\mathbb Q(i)$, using the convention that the Hecke value at an unramified prime is the value on arithmetic Frobenius. Write $[\chi]$ for the Artin realization with inverse arithmetic action.

**Theorem.** Assume the ordinary BSD and finiteness results of OpenAI [1,2], the rank and continuation theorem for twists [3, Theorem 1.1], and the usual functional equations for $A/k$ and the powers of the twist with local epsilon factors. Then for

$$
M=\operatorname{Res}_{k/\mathbb Q}\big(H^1(A)\otimes[\chi]\big)
$$

one has

$$
\frac{L(M,1)}{(2\pi i)^{g[k : \mathbb Q]}c^-(M)}
\in E\subset E\otimes_{\mathbb Q}\mathbb C .
$$

No principal polarization in the isogeny class is required. The key point is an odd-primary parity identity **without any restriction on the degree of the polarization**. It pairs the two faithful characters by global duality. The separate orders of the Tate–Shafarevich groups need not be squares for this argument.

## The arithmetic factor

Write

$$
S_H=\frac{\#\mathrm{Sha}(A/H)\prod_{w\nmid\infty}c_w(A/H)}
{\#A(H)_{\rm tors}\ \#A^\vee(H)_{\rm tors}}\qquad (H=L,F).
$$

We may assume $L(A/k,\chi,1)\ne0$, since otherwise both conjugates vanish. The two faithful point spaces are then zero by [3], so $A(F)$ and $A(L)$ have the same rank, and likewise for the dual. We prove that $S_F/S_L$ is a rational square.

Fix an odd prime $p$. In the $p$-primary groups over $F$, the part invariant under $\operatorname{Gal}(F/L)$ identifies with the corresponding group over $L$. For torsion and Tate–Shafarevich groups use restriction and norm, whose composites are multiplication by two and the group trace. For the direct sum of local groups of residue-rational components use unramified base change of Néron models, with trivial groups at the ramified good places. Thus only the part where the involution acts by minus one contributes. For $p\equiv3\bmod4$ this part is a module over the unramified quadratic integer ring $\mathbb Z_p[i]$ and has even length over $\mathbb Z_p$.

Suppose $p\equiv1\bmod4$. Choose a faithful $p$-adic character $\xi$ of $G=\operatorname{Gal}(F/k)$ and put $\bar\xi=\xi^{-1}$. Subscripts on lengths denote the indicated idempotent, which is integral since $p$ is odd. Denote by $t_\xi,s_\xi,c_\xi$ the lengths over $\mathbb Z_p$ for torsion, Tate–Shafarevich group and direct sum of residue-rational component groups over $F$. Primes on these letters refer to $A^\vee$. Duality gives

$$
s'_\xi=s_{\bar\xi},\qquad c'_\xi=c_{\bar\xi}.
$$

For the first equality use the perfect Cassels–Tate pairing. For the second, at an unramified place choose one prime above it, let $f$ be its residue degree and $T$ arithmetic Frobenius on the geometric component group. The $\xi$-length is the length of the kernel of $T-u$, where $u$ is the value of $\xi$ on this Frobenius. Indeed $u^f=1$ and induction from the decomposition group accounts for all primes above the place. Under the perfect Grothendieck pairing [4] the adjoint is $T^{-1}-u$ on the dual group. Kernel and cokernel have equal order on a finite group, giving the required inverse character.

### An isogeny identity at a split prime

Let $b_\xi$ be the length of the $\xi$-part of $A[\lambda](F)[p^\infty]$. Use the $\lambda$-Selmer group over $F$, taking only the $p$-primary part. From the Kummer sequence its $\xi$-length is

$$
t'_\xi-t_\xi+b_\xi+
\ell_\xi\ker\big(\mathrm{Sha}(A/F)\to\mathrm{Sha}(A^\vee/F)\big).
$$

Here the point term uses the vanishing of the faithful free parts. By adjointness of isogenies under Cassels–Tate and $\lambda^\vee=\lambda$, the cokernel on the $\xi$-part of this map is dual to the kernel on the $\bar\xi$-part. Thus subtracting the two Selmer lengths gives

$$
(t'_\xi-t_\xi)-(t'_{\bar\xi}-t_{\bar\xi})+
b_\xi-b_{\bar\xi}+s_\xi-s_{\bar\xi}. \tag{1}
$$

Apply the Greenberg–Wiles formula [5, Theorem 1.8] over $k$ to the finite module $A[\lambda][p^\infty]\otimes\xi^{-1}$ with the local Kummer conditions obtained by projection from $F$. Restriction identifies cohomology with the indicated part over $F$ by inflation-restriction since four is a unit. This also holds locally with the sum over the places above a place. The Cartier dual has the opposite twist by the isogeny pairing. Local Tate duality makes the projected conditions exact annihilators, since the unprojected Kummer conditions for dual isogenies are annihilators and the local invariant maps scale by a unit under restriction. Away from finitely many places the conditions are unramified.

Consequently (1) is also $b_\xi-b_{\bar\xi}$ plus the sum of local terms. At a finite place $v$ the term is the $\xi$-length of the cokernel minus that of the kernel of $\lambda$ on $\prod_{w\mid v}A(F_w)$ mapping to the dual variety. We claim the sum over **all** places is $c'_\xi-c_\xi$. We check this by subtracting the untwisted formula for $\lambda$ over $k$, whose local terms sum to zero by self-duality, with no rank assumption over $k$.

* At a complex place the terms coincide. At a real place the invariant kernel length is unchanged when switching the signs of complex conjugation. Indeed the perfect alternating pairing on the $p$-primary polarization kernel has cyclotomic target, so the two sign spaces are perfectly paired. Local first cohomology is zero here.
* At finite places filter by the component group, connected special fiber and formal kernel. The first two quotients give all their rational points by Lang's theorem and smooth lifting. Cokernel length minus kernel length is additive by the snake lemma. Components give $c'_\xi-c_\xi$ after summing, since the untwisted component counts for dual varieties agree by the same Frobenius kernel argument.
* The connected special fibers contribute zero. At ramified places of good reduction inertia acts trivially on the residue group, so the faithful component vanishes. At unramified places it suffices to compare the lengths of the $T=u$ kernels on the two connected groups over the algebraic residue field. Their abelian and toric parts are respectively isogenous over the residue field. Indeed an isogeny and a quasi-inverse extend to Néron models with composites multiplication by an integer, and these induce inverse maps up to multiplication on the abelian and toric parts. The dimensions of the unipotent parts are then equal by smoothness. Taking rational points over the degree-$f$ residue extension is exact on the connected filtrations by Lang's theorem, and the character projection is exact. On abelian and toric parts the geometric $p$-primary points are sums of copies of $\mathbb Q_p/\mathbb Z_p$, possibly zero. The length of the $T-u$ kernel is the valuation of its determinant on the rational Tate module, identical for isogenous groups. This determinant is nonzero since the kernel is in the finite group over the degree-$f$ field. For unipotent parts only residue characteristic $p$ matters. Over the perfect finite field they have filtrations with additive quotients. Each quotient over the degree-$f$ field has a normal basis, giving the same length for each character. The untwisted connected terms vanish by the same argument with $f=1$.
* At places away from $p$ the formal kernels are pro-groups of residue characteristic and give zero. At places over $p$ use a sufficiently deep formal logarithm on both sides, with the same depth measured in powers of the base maximal ideal. The discarded finite quotients have equal character lengths by their tangent filtrations. Indeed the Lie lattices are obtained by base change, since the extension is unramified or reduction is good. Each layer on either side is therefore $g$ copies of the same coefficient quotient. In logarithmic coordinates the map is the base change of $d\lambda$ on the base Lie lattices. The $\xi$-part of $\prod_{w\mid v}\mathcal O_{F_w}$ is free of rank one over $\mathcal O_{k_v}$ by the normal basis theorem on fraction fields and torsion-freeness. Hence the character index is exactly the untwisted index.

This proves the claim. Cancel the $b$ terms in (1) and reduce modulo two. We obtain

$$
s_\xi+s_{\bar\xi}+c_\xi+c_{\bar\xi}
\equiv t_\xi+t_{\bar\xi}+t'_\xi+t'_{\bar\xi}\pmod2.
$$

Thus the quotient $S_F/S_L$ has even valuation at **every odd prime**, even one dividing the polarization degree.

### The prime two and the regulator

Now use odd degree. The polarization induces isomorphisms on 2-primary groups of torsion and components by the quasi-inverse of odd multiplier. Hence the torsion denominators have even valuation. At inert primes the component ratio is $c_4/c_2$ in the notation of residue degrees. On the geometric 2-primary component group the polarization supplies a perfect symmetric invariant pairing by [4]. Composing with $T^j-T^{-j}$ gives an alternating pairing with radical $\ker(T^{2j}-1)$. The quotient has square order for $j=1,2$, giving even valuation of $c_4/c_2$. The other unramified splitting types give squares by repetition. At ramified primes both groups are trivial.

By [6, Theorem 3.2 and Lemma 3.4], for a polarization of odd degree the 2-primary Tate–Shafarevich order is a square over either even-degree extension $L,F$. Indeed the characteristic self-pairing multiplies by the extension degree and thus vanishes. This completes the square calculation.

Put $r_L=\operatorname{rank}A(L)$. The ordinary Poincaré regulators satisfy

$$
\frac{\operatorname{Reg}_F}{\operatorname{Reg}_L}=\frac{2^{r_L}}{II'},
$$

where $I,I'$ are the indices on the free point lattices for the variety and its dual. Indeed the summed heights double on restriction. Both indices are powers of two by trace and equality of ranks. The odd-degree polarization identifies the two inclusions over $\mathbb Z_2$, hence $I=I'$.

## Conclusion and remaining obstruction

Use the period, Gauss sum and functional equation comparisons of [7, equations (1)–(4)]. They require only a rational polarization isomorphism, which $\lambda$ supplies. Explicitly for the chosen period representative $\mathcal P$, $a=N_{k/\mathbb Q}\mathfrak f_\chi$, finite Gauss sum $\tau$ and product of character resolvents $R$, they give

$$
\frac{\Omega_F}{\Omega_L\mathcal P^2}
\in a^{-g}R^{2g}E^{\times2},\qquad
\epsilon_\chi=\epsilon_0\chi(\mathfrak N_A)(\tau/\sqrt a)^{2g},
\qquad \tau R\in E^\times,\qquad
\chi^2(\mathfrak N_A)=(-1)^{r_L}.
$$

Here $\epsilon_0=\pm1$ is a Gaussian square. The functional equation gives $L(A/k,\chi,1)^2=\epsilon_\chi\,\mathrm{BSD}(A/F)/\mathrm{BSD}(A/L)$. Substitution leaves $2^{r_L}\chi(\mathfrak N_A)$ modulo Gaussian squares. This is a square by the last displayed parity and $(1+i)^2=2i$. Thus the individual quotient belongs to $E$, and the other coordinate is its conjugate by comparison on plus cycles. The tower argument of [7] therefore applies to critical values with odd-degree polarizations as well.

Even without odd degree, in the nonvanishing case this calculation leaves exactly one possible extra square class, namely that of $2$. In fact $I,I'$ remain powers of two, and the odd-primary argument was unrestricted. The remaining condition is precisely

$$
v_2(S_F/S_L)\equiv v_2(II')\pmod2 .
$$

This is necessary as well as sufficient since $2$ is not a square in $\mathbb Q(i)$. The calculation does not prove this last parity for arbitrary even-degree polarizations.

## References

1. OpenAI, *The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields*, December 25, 2026, Theorem 1.1.
2. OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026, Theorem 1.1.
3. OpenAI, *Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture*, December 25, 2026, Theorem 1.1 and §§8–10.
4. T. Suzuki, [Grothendieck's pairing on Néron component groups](https://arxiv.org/abs/1410.3046), Theorem C.
5. A. Smith, [Galois cohomology and the Greenberg–Wiles formula](https://www.asmith-math.org/CRMnotes.pdf), Theorem 1.8.
6. K. Česnavičius, [The ℓ-parity conjecture over the constant quadratic extension](https://arxiv.org/pdf/1402.2939), Theorem 3.2 and Lemma 3.4.
7. *Individual quartic twists over number fields*, period and Gauss sum comparisons and the section on abelian towers.
