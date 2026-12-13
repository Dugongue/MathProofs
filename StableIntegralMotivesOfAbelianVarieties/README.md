# Stable integral motives of abelian varieties

This is a proposed proof of the vanishing in Ganz, [Remark 7.8](https://hexagonmath.org/pdf/2612.01162v1#page=79). It answers the individual isomorphism part of Question 12.3 over the complex numbers and identifies a limitation on possible solutions of Question 12.1. The question of survival after inverting the affine line remains separate.

**Claim.** Let $A,B$ be complex abelian varieties and suppose $B\times A\simeq A\times A$. In ordinary integral Chow motives,
$$
h(B)\oplus h(A)\simeq h(A)^{\oplus2}.
$$
If $B\not\simeq A$ as varieties, then $h(B)\not\simeq h(A)$. In particular for $B=A_I$ of Ganz the difference of the two motives vanishes in the split Grothendieck group. The integral Chow realization cannot detect this localized nilpotent candidate.

The same stable isomorphism holds for noncommutative Chow motives and motivic suspension spectra. The last two sections establish these extensions. This is a written proof without formal verification. Reducedness of the entire split Grothendieck ring of integral Chow motives remains open here.

We give the details because prime-by-prime isomorphisms alone would not justify the stable conclusion.

## An elementary patching lemma

In a $\mathbf Z$-linear additive category let a subscript $R$ mean tensoring all morphism groups with $R$ and retaining the given objects. Let $M,N$ be objects, $E=\operatorname{End}(M)$, and $e:M_{\mathbf Q}\to N_{\mathbf Q}$ an isomorphism. For every prime $p$ assume there is an isomorphism $e_p:M_{(p)}\to N_{(p)}$, with coefficients in $\mathbf Z_{(p)}$, such that
$$
e^{-1}(e_p)_{\mathbf Q}\in[E_{\mathbf Q}^{\times},E_{\mathbf Q}^{\times}].
$$
Then $M\oplus M\simeq N\oplus M$ integrally. Morphism groups may be infinitely generated and have unbounded torsion.

**Proof.** Choose a finite set of primes $S$ such that $e$ lifts to an isomorphism $e_0$ over $R=\mathbf Z[1/S]$. Clear denominators in both directions and invert primes annihilating the two torsion errors in the composites.

For $p\in S$, the matrix $D_p=\operatorname{diag}(e^{-1}(e_p)_{\mathbf Q},1)$ is a product of elementary matrices over $E_{\mathbf Q}$. Indeed, for units $u,v$, put $H(u)=\operatorname{diag}(u,u^{-1})$. Then $H(u)=w(u)w(-1)$ with $w(u)=e_{12}(u)e_{21}(-u^{-1})e_{12}(u)$, where $e_{ij}$ denotes a transvection. Also
$$
H(u)H(v)H((vu)^{-1})=\operatorname{diag}(uvu^{-1}v^{-1},1).
$$

Concatenate the finitely many words for $D_p$, writing every factor as $e_{ij}(z_i a_i)$ with $a_i\in E$ integral and $z_i$ a scalar variable. Denote the resulting word by $W(z)$. For each $p\in S$ it has a rational specialization $z^{(p)}$ giving $D_p$, by setting all variables in the other words to zero. Consider simultaneously
$$
F(z)=\operatorname{diag}(e_0,1)W(z),\qquad
G(z)=W(z)^{-1}\operatorname{diag}(e_0^{-1},1).
$$
Both are finite polynomials in the scalar variables with coefficients in the corresponding morphism groups over $R$, since each transvection is inverted by negating its entry.

Write $X=M^{\oplus2}$ and $Y=N\oplus M$. Choose $z\in R^r$ sufficiently close to $z^{(p)}$ at every $p\in S$ that in rational morphism groups
$$
\begin{aligned}
F(z)-F(z^{(p)})&\in p\,\operatorname{im}(\operatorname{Hom}(X,Y)_{(p)}),\\
G(z)-G(z^{(p)})&\in p\,\operatorname{im}(\operatorname{Hom}(Y,X)_{(p)}).
\end{aligned}
$$
In detail, write each polynomial as a finite sum of integral morphisms with scalar rational polynomials as coefficients. Require every scalar coefficient difference to have valuation at least one. Continuity gives such neighborhoods, and $R$ is dense in $\prod_{p\in S}\mathbf Q_p$ by clearing the prescribed denominators and applying the Chinese remainder theorem.

At a given $p$, lift the rational $F(z)$ to a local morphism $F_p$ by adding a multiple of $p$ to $\operatorname{diag}(e_p,1)$, and lift $G(z)$ to $G_p$ the same way using $\operatorname{diag}(e_p^{-1},1)$. The errors $G_p F_p-1$ and $F_p G_p-1$ are both torsion since they are zero rationally. Each error $T$ lies in $p\operatorname{End}_{(p)}$, hence is nilpotent. Indeed $T=pU$ and $p^kT=0$ give $T^{k+1}=U^k p^kT=0$. Thus both composites are units, so $F_p$ is an isomorphism with rational inverse $G(z)$.

Glue $F(z)$ over $R$ and $F_p$ over each $\mathbf Z_{(p)}$, and likewise glue their actual inverses. For any abelian group $H$ the requisite exact sequence is
$$
0\longrightarrow H\longrightarrow H_R\oplus\bigoplus_{p\in S}H_{(p)}
\xrightarrow{(u,(v_p))\mapsto(u-v_p)_p}
\bigoplus_{p\in S}H_{\mathbf Q}\longrightarrow0.
$$
For $H=\mathbf Z$ the kernel is the intersection of the subrings, and surjectivity follows from simultaneous approximation modulo $\mathbf Z_{(p)}$. Tensoring with $H$ preserves exactness since the right term for $\mathbf Z$ is flat. Apply injectivity to the composites to see the glued maps are mutually inverse. This proves the lemma.

## Getting the commutator from the product isomorphism

Translate the given product isomorphism to preserve the origin, so that it is an isomorphism of abelian varieties. With $\mathcal O=\operatorname{End}(A)$ and $D=\mathcal O\otimes\mathbf Q$, write it as
$$
P=\begin{pmatrix}a&b\\c&d\end{pmatrix}:A^2\longrightarrow B\times A.
$$
We can arrange that $c$ is a unit of $D$. By Poincaré complete reducibility $D$ is semisimple, and $cD+dD=D$ by the inverse matrix. The linear algebra argument in the next paragraph, applied over $D$ with the two entries interchanged, gives $s\in D$ with $c+ds$ invertible. For an integer $m>0$ clearing denominators of $s$, the determinant of left multiplication by $c+zds$ is a polynomial nonzero at $z=1$. Choose an integer multiple $z$ of $m$ where it is nonzero. Add column two times $zs$ to column one, an integral elementary operation, and retain the same letters for the resulting entries. The zero-dimensional case is immediate.

At each prime $p$ choose $t\in\mathcal O$ for which $u=ct+d$ is invertible over $\mathbf Z_{(p)}$. Here $c\mathcal O+d\mathcal O=\mathcal O$ by the second column of $P^{-1}$. To see the choice, reduce modulo $p$ and then the Jacobson radical. In each matrix ring over a division ring in the resulting semisimple quotient the images of $c,d$ span the column space $V$. On a complement of $K=\ker(V\xrightarrow{d} V\to V/\operatorname{im}c)$ take $t=0$. On $K$ choose $ct$ to be an isomorphism $K\to\operatorname{im}c$ minus $d|_K$, possible by the dimension equality. Then $ct+d$ is invertible. Lift through the radical and then to $\mathcal O$. Left multiplication by $u$ on the finite free $\mathbf Z_{(p)}$-module $\mathcal O_{(p)}$ has determinant prime to $p$, which gives the required unit.

Add the first column times $t$ on the right to the second. Elimination with pivot $u$ shows $a-(at+b)u^{-1}c$ is an isomorphism $A\to B$ over $\mathbf Z_{(p)}$ in the category of abelian varieties with localized Hom groups. So is
$$
\phi_p=(a-(at+b)u^{-1}c)u=(ac^{-1}d-b)u^{-1}cu.
$$
Consequently $\phi=(ac^{-1}d-b)c$ is a rational quasi-isogeny and
$$
\phi^{-1}\phi_p=c^{-1}u^{-1}cu
$$
is a single commutator. This is an identity in the rational category of abelian varieties, prior to passing to motives.

## A criterion for functors on isogenies

Let $M$ be any functor from complex abelian varieties and isogenies to an additive category such that $M(f)$ becomes invertible over $\mathbf Z[1/\deg f]$. The preceding calculation implies the same stable isomorphism for $M$. Indeed $M(f/n)=M(f)M([n])^{-1}$ gives a functor on rational quasi-isogenies, by clearing denominators and using centrality of multiplication by integers. Write the local inverse pair as $f/n,g/r$ with denominators prime to $p$. Since $gf=[rn]$, both degrees are prime to $p$. Thus $M(\phi_p)$ lifts to a local isomorphism. Apply the patching lemma to $e=M(\phi)$, since functors preserve the multiplicative commutator identity. No additivity on isogenies or compatibility with products is assumed. The opposite target category handles contravariant functors as well.

## Integral Chow motives

Use covariant graph correspondences. For an isogeny $f$ of degree $m$, the graph has inverse $m^{-1}{}^t\Gamma_f$ with $\mathbf Z[1/m]$-coefficients, as in [Ganz, Lemma 7.4 and Theorem 7.5](https://hexagonmath.org/pdf/2612.01162v1#page=76). One composite before division is $m$ times the diagonal and the other is the sum of graphs of translations by kernel points. The translation graphs equal the diagonal after inverting $m$ by pushing the torsion point relation along the action on the diagonal.

Finally, an isomorphism of the individual integral Chow motives would induce an isomorphism of integral Hodge structures on $H^1$. Dualizing recovers the integral lattice and complex structure of each torus, hence a complex analytic isomorphism and therefore an algebraic one by projectivity. This contradicts the nonisomorphism of the specified pair, as also reflected in [Ganz §7.2(a)](https://hexagonmath.org/pdf/2612.01162v1#page=75). A stable isomorphism alone carries no such implication.

## Extension to integral noncommutative Chow motives

Let $U(X)$ denote the noncommutative Chow motive of the dg category of perfect complexes on a smooth projective complex variety. Use integral coefficients and retain all correspondences. We claim that the same patching argument gives
$$
U(A_I)\oplus U(A)\simeq U(A)^{\oplus 2}.
$$
This strengthens the noncommutative part of [Ganz, Theorem 7.7](https://hexagonmath.org/pdf/2612.01162v1#page=78), which passes to numerical equivalence.

The morphism group from $U(X)$ to $U(Y)$ is $K_0(X\times Y)$, with convolution of kernels as composition. See [Cisinski and Tabuada, §§3–4](https://arxiv.org/pdf/1111.0257#page=4). Sending $f$ to $F_f=[\mathcal O_{\Gamma_f}]$ respects identities and composition, by the graph formula for pushforward. We include a proof of the local step in [Ganz, Proposition 8.6](https://hexagonmath.org/pdf/2612.01162v1#page=87).

**Lemma.** For a degree $d$ isogeny $f:X\to Y$ of complex abelian varieties, $F_f$ is invertible after adjoining $1/d$.

**Proof.** Write $G_f$ for the transpose kernel. Flat base change and the projection formula give
$$
G_f F_f=[\mathcal O_{X\times_Y X}]
 =\sum_{t\in\ker f}[\mathcal O_{\Gamma_{t_t}}],
\qquad
F_f G_f=\Delta_{Y*}[f_*\mathcal O_X],
$$
where $t_t$ denotes translation by $t$. The fiber product is a disjoint union since $f$ is finite étale. By [Ganz, Lemma 7.4](https://hexagonmath.org/pdf/2612.01162v1#page=76), $d([t]-[0])=0$ in $\mathrm{CH}_0(X)$. The map $[x]\mapsto[\mathcal O_x]$ descends to $K_0(X)$ from zero cycles modulo rational equivalence. Indeed, on a normalized integral curve the zero and pole divisors of a rational function have equal structure sheaf classes by their divisor exact sequences. Push these classes forward to $X$ and use smoothness to identify $G_0(X)=K_0(X)$. Pulling back by the smooth difference map $(x,y)\mapsto y-x$ now gives $G_fF_f=d\,1_{U(X)}$ after adjoining $1/d$.

The vector bundle $E=f_*\mathcal O_X$ has rank $d$. The element $[E]-d$ is nilpotent in $K_0(Y)$. To see this, filter $G_0(Y)$ by dimension of support. Tensoring with $[E]-d$ lowers this filtration strictly, since $E$ is trivial on a dense open of each integral support and localization applies on that support. Iterating on $[\mathcal O_Y]$ proves nilpotence. Hence $[E]$ is a unit after adjoining $1/d$. The map $a\mapsto\Delta_{Y*}a$ is a unital ring homomorphism for convolution, so $F_fG_f$ is invertible too. The two composites give a left and a right inverse for $F_f$, which coincide. $\square$

Thus rational quasi-isogenies act functorially after tensoring by $\mathbf Q$, and denominators and isogenies of degree prime to $p$ give invertible maps over $\mathbf Z_{(p)}$. Apply the same elementary matrix patching to these graph kernels. In particular every additive invariant factoring through integral noncommutative Chow motives gives equal split Grothendieck classes on $A_I$ and $A$. This does not imply that the derived categories are equivalent or that their classes agree in the Grothendieck group defined by semiorthogonal decompositions.

## Integral motivic suspension spectra

Set $\Lambda=\mathbf Z[1/d]$ for an isogeny $f$ of degree $d$. The image of $\Sigma^\infty_T f_+$ under motivization with these coefficients is invertible. Indeed smooth projective motives and their graph maps are the images of Chow motives and graph correspondences in geometric motives, so the two diagonal identities proved above give the inverse there as well. The cone of the localized suspension map is compact since both endpoints are compact. By [M. Bondarko, On Infinite Effectivity of Motivic Spectra and the Vanishing of their Motives, Corollary 2.3.2](https://ems.press/content/serial-article-files/26542?nt=1#page=19), motivization with these coefficients is conservative on compact objects over the non-orderable field $\mathbf C$. Thus this cone is zero.

Between compact objects localization at $d$ tensors morphisms by $\Lambda$. Indeed the localized target is the telescope of repeated multiplication by $d$, and maps out of a compact source commute with this telescope. Hence the isogeny criterion applies in the integral stable motivic homotopy category, giving
$$
\Sigma^\infty_T B_+\oplus\Sigma^\infty_T A_+\simeq(\Sigma^\infty_T A_+)^{\oplus 2}.
$$
An isomorphism of the individual spectra would, upon integral motivization, identify their geometric motives. The fully faithful embedding of pure Chow motives into geometric motives in characteristic zero would identify their Chow motives, contradicting the degree-one Hodge argument for a nonisomorphic pair.
