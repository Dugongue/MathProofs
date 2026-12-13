# Integral motives of Hilbert squares and finite quotients

Let $A$ and $A_I$ be positive-dimensional complex abelian varieties with $A_I\times A\simeq A^2$, as in [D. Ganz, §§7 and 11](https://hexagonmath.org/pdf/2612.01162v1#page=125). Set $x=[A_I]-[A]$. We prove that the integral Chow motivic measure vanishes on the ideal generated from $x$ by ring operations and all positive Kapranov operations. We also prove an integral stable isomorphism of the Chow motives of the Hilbert squares for $\dim A\ge 2$.

We use the [isogeny criterion](../StableIntegralMotivesOfAbelianVarieties/). For a functor $F$ on isogenies that inverts every degree $d$ isogeny after tensoring morphisms by $\mathbb Z[1/d]$, the product hypothesis gives $F(A_I)\oplus F(A)\simeq F(A)^{\oplus 2}$ integrally. It suffices to work in a given dimension since all quasi-isogenies in that proof preserve dimension.

This is a written proof without formal verification. The localization problem in the Grothendieck ring of varieties remains open here.

## Hilbert squares under isogeny

**Proposition.** For a complex abelian variety $A$ of dimension $g\ge2$ put $X_A=A^{[2]}$. An isogeny $f:A\to B$ of degree $d$ induces a rational map $X_A\dashrightarrow X_B$ by taking images of pairs with distinct images. Its graph closure defines a covariant correspondence $G_f$ of integral Chow motives. These correspondences compose functorially and become isomorphisms over $\mathbb Z[1/d]$. This retains the prime 2 for all odd-degree isogenies.

**Geometry of the graph.** Write $X=X_A$, $Y=X_B$, $K=\ker f$, and $E_A,E_B$ for the reduced divisors of nonreduced length-two subschemes in $X,Y$. Let $L\subset X$ consist of unordered pairs of distinct points with the same image under $f$. This is a closed smooth subvariety, finite étale of degree $\binom d2$ over $B$ when $d>1$. Indeed the ordered pairs are the disjoint graphs of translations by nonzero elements of $K$, and the switch acts freely. They are proper and disjoint from the diagonal. If $d=1$, take $L$ empty. There is a diagram
$$
 X\xleftarrow{p} Z=\operatorname{Bl}_{L}X\xrightarrow{q} Y,
$$
where $q$ is finite flat of degree $d^2$ and $G_f=q_*p^*$, with transpose $F_f=p_*q^*$.

To verify the diagram, use the [description of a Hilbert square](https://link.springer.com/article/10.1007/s00029-019-0482-y) as the quotient of the blowup of the ordered square along the diagonal by exchange. Blow up $A^2$ along all the graphs of translations by elements of $K$, including zero. This is the étale base change of $\operatorname{Bl}_{\Delta} B^2$ along $f\times f$. Quotienting by exchange gives $Z$, since the additional blowup centers lie in the free locus of the first quotient and blowup commutes with étale base change. The induced map $q$ is finite by passage to finite group quotients. Its generic degree follows by counting pairs, and flatness follows from smoothness and equal dimension by miracle flatness. The divisor $E_A$ remains unchanged under $p$ and maps to $E_B$ by the projectivized differential, finite étale of degree $d$. The extra exceptional locus maps into $E_B$. The pushforward of $[Z]$ to $X\times Y$ is the graph closure with multiplicity one by the description on the open locus.

If $f$ is followed by another isogeny $u$, the fiber product $Z_f\times_Y Z_u$ is finite flat over $Z_u$. Hence the correspondence intersection has the expected dimension, and every top component meets the open locus where both maps are defined with distinct images. There it calculates the graph of the composite with multiplicity one. Thus $G_uG_f=G_{uf}$ integrally.

**A right inverse.** Use coefficients $R=\mathbb Z[1/d]$, and take products with any smooth projective test variety $W$ throughout this paragraph. The map $q_*$ surjects on Chow groups since $q_*q^*=d^2\,\mathrm{id}$. For any class $z$ on $Z\times W$, the difference $z-p^*p_*z$ is supported on the extra exceptional locus by localization. Its pushforward is represented by a class on $E_B\times W$ pushed into $Y\times W$. All such classes are already in the image of $q_*p^*$, by pulling back along $E_A\to E_B$, dividing by $d$, and pushing forward into $X$. Here $p$ is an isomorphism over a neighborhood of $E_A$. Thus $G_f$ surjects for every test variety. Taking $W=Y$ and lifting the diagonal gives a right inverse in Chow motives.

**A left inverse.** Let $\alpha$ be the correspondence from $X$ to $A^2$ defined by the ordered blowup $C=\operatorname{Bl}_{\Delta}A^2$, let $\beta$ be its transpose and let $\tau$ exchange the two factors of $A^2$. Then $\alpha\beta=1+\tau$, since $C\times_X C$ is finite flat over $C$ and generically consists of the two graphs. Also $\tau\alpha=\alpha$, so $U=\beta\alpha$ satisfies $U^2=2U$.

Now $F_fG_f$ is represented by $Z\times_Y Z$ pushed to $X\times X$. This fiber product is finite flat over $Z$, so its cycle is determined over the generic open locus and all generic multiplicities there are one. A pair $\{a,b\}$ is related to the pairs $\{a+k,b+l\}$ for $k,l\in K$. If $k=l$ the graph is translation by $k$ on $X$. If $k\ne l$, the two choices of ordering for a fixed unordered shift pair $\{k,l\}$ give the correspondence $\beta T_{k,l}\alpha$, with $T_{k,l}$ translation by $(k,l)$ on $A^2$. Indeed this last composition uses the fiber product of two ordered blowups over $A^2$ with centers the diagonal and its translate by $(k,l)$. Those centers are disjoint, so this fiber product is the blowup along their union, has the expected dimension and is the closure of the generic incidence with multiplicity one.

Both sorts of translations act identically as correspondences over $R$. For any action of an abelian variety $D$ on a smooth projective $V$, the map $(a,v)\mapsto(v,a\cdot v)$ pushes $([t]-[0])\times[V]$ to the graph difference. The first factor is killed by $d$ for $dt=0$ by [Ganz, Lemma 7.4](https://hexagonmath.org/pdf/2612.01162v1#page=76). Use $D=A$ acting on $X$ and $D=A^2$ acting on itself. We obtain
$$
 F_fG_f=d\,1+\binom d2 U.
$$
For $c=\binom d2$, the inverse is $d^{-1}1-cd^{-3}U$, since $U^2=2U$ and $d+2c=d^2$. This gives a left inverse to $G_f$, proving the proposition.

## Symmetric powers and permutation quotients

**Proposition.** Let $f:A\to B$ be an isogeny of positive-dimensional complex abelian varieties of degree $d$. For every $n\ge1$ and every subgroup $G\subseteq S_n$, the map
$$
 q:X=A^n/G\longrightarrow Y=B^n/G
$$
induces an isomorphism of Voevodsky motives over $\mathbb Z[1/d]$. No factor of $|G|$ needs to be inverted separately.

**Correspondences.** All the permutation quotients used here are normal, since finite groups preserve normality of invariant rings. By [Voevodsky, Cancellation theorem, §2](https://arxiv.org/pdf/math/0202012#page=2), in characteristic zero finite correspondences with normal source are freely generated by integral closed subvarieties finite over and surjective onto a component of the source. Thus a finite surjection $r$ between our quotients has an integral transpose $r^t$. To check identities of finite correspondences it suffices to compare at a geometric generic point of the source. We apply the functor sending a scheme $V$ to the presheaf of finite correspondences into $V$ restricted to smooth tests, followed by passage to its motive $M(V)$. All quotients here are projective, so $M(V)=M^c(V)$.

**Translation.** If an abelian variety $D$ acts on one of these normal quotients $V$ and $t\in D[d]$, then $d(M(T_t)-1)=0$. Indeed $d([t]-[0])=0$ in $\mathrm{CH}_0(D)$ by [Ganz, Lemma 7.4](https://hexagonmath.org/pdf/2612.01162v1#page=76). To see why this also works for singular $V$, express the relation using divisors of rational functions on smooth projective curves mapping to $D$. Each nonconstant function gives a finite flat map to $\mathbb P^1$. After changing coordinates so zeros and poles lie over 0 and 1, restrict to $\mathbb A^1$ and take the product with $V$. The finite correspondence from $\mathbb A^1\times V$ to $V$ obtained by transposing this cover and applying the action has endpoint difference equal to the sum of the corresponding translation graphs with divisor multiplicities. The endpoint maps agree in motives by homotopy invariance. This proves the claim without using intersection theory on a singular target.

**Orbit decomposition.** Write $K=\ker f$. For each $G$-orbit in $K^n$ choose a representative $k$ and let $H_k$ be its stabilizer. Write $r_k:A^n/H_k\to X$ for the quotient map. Translation by $k$ descends to $A^n/H_k$ and belongs to the action of the abelian variety $(A^n)^{H_k}$, a product of copies of $A$ indexed by the coordinate orbits. Integrally in finite correspondences,
$$
 q^t q=\sum_{k\in G\backslash K^n}r_k T_k r_k^t,
 \qquad qq^t=d^n\,1_Y.
$$
Indeed for a generic tuple $a$ representing a point of $X$, the preimages of $q([a])$ are the $[a+v]$ for $v\in K^n$. The summand for $k$ lists precisely the shifts in $Gk$, once apiece, as the lifts of $[a]$ to $A^n/H_k$ range over the cosets. These calculations take place on the finite étale locus. The translation argument now gives, in motives after inverting $d$,
$$
 q^t q=\sum_k r_k r_k^t
      =\sum_k [G:H_k]1_X=d^n\,1_X.
$$
Thus $d^{-n}q^t$ is the required inverse.

**Application.** Applying the stable patching lemma to each of the functors above gives
$$
 h(A_I^{[2]})\oplus h(A^{[2]})\simeq h(A^{[2]})^{\oplus 2},
 \qquad
 M(A_I^n/G)\oplus M(A^n/G)\simeq M(A^n/G)^{\oplus 2}
$$
with integral coefficients. The first statement is in Chow motives and the second in geometric motives. By [Bondarko’s weight complex theorem](https://www.cambridge.org/core/journals/journal-of-the-institute-of-mathematics-of-jussieu/article/abs/differential-graded-motives-weight-complex-weight-filtrations-and-spectral-sequences-for-realizations-voevodsky-versus-hanamura/5A05AE9823C91ECF8637788DBC9BE126) the associated Grothendieck groups of effective geometric motives and effective Chow motives agree. Taking $G=S_n$ proves equality of every coefficient of the two Kapranov series after the integral Chow motivic measure. Consequently this measure kills every positive coefficient of their ratio, including the tests proposed in [Ganz, Question 11.24](https://hexagonmath.org/pdf/2612.01162v1#page=125). None of these equalities implies equality of the localized classes of varieties.

**Extension to finite integral linear actions.** Both the quotient proposition and its stable consequence hold for every finite $G\leq\mathrm{GL}_n(\mathbb Z)$ acting by integer matrices on $A^n$. The action is faithful since $A$ has positive dimension. The same orbit decomposition holds on the generic free locus, using equivariance of $f^n$. The fixed groups $(A^n)^{H_k}$ may now be disconnected, so one more argument is needed.

For a prime $p\nmid d$ let $P$ be a Sylow $p$-subgroup of $H_k$. The image of $\sum_{g\in P} g$ acting on $A^n$ is a connected abelian subvariety fixed pointwise by $P$. It contains $|P|k$, hence $k$, since $dk=0$ and $\gcd(|P|,d)=1$. Its action on $A^n/P$ gives triviality of $T_k$ in motives localized at $p$. For $s:A^n/P\to A^n/H_k$ one has
$$
 s T_k s^t=[H_k:P]T_k,
$$
with the translations on the respective quotients. This follows by equivariance and $ss^t=[H_k:P]$. The index is a unit at $p$, proving triviality on $A^n/H_k$ at $p$. Equivalently, integrally $d[H_k:P](T_k-1)=0$ for each such $P$. The indices for primes outside $d$ have no common prime divisor outside $d$, so $T_k=1$ after inverting $d$. This covers in particular $A/\{\pm1\}$. The same Grothendieck-group equality for the smooth Kummer resolutions follows for $g\ge 2$ by replacing each singular point by $\mathbb P^{g-1}$, since both varieties have $2^{2g}$ points of order dividing two.

## The ideal generated by Kapranov operations

Let $R=K_0(\mathrm{Var}_{\mathbf C})$ and let $\sigma_t$ be the Kapranov series with $\sigma_t([V])=\sum_{j\ge 0}[\mathrm{Sym}^j V]t^j$ and $\sigma_t(u+v)=\sigma_t(u)\sigma_t(v)$. Write $\chi$ for the integral Chow motivic measure, equivalently the class of the compactly supported motive under the Grothendieck group identification above. These descriptions agree by localization for compactly supported motives and the smooth projective generators in Bittner's presentation.

**Theorem.** The smallest ideal of $R$ containing $x$ and closed under all $\sigma^j$ for $j>0$ is contained in $\ker\chi$.

**Proof.** Allow a connected smooth projective variety $V$ carrying a finite group action and set
$$
 Z_C=(C^m\times V)/G,\qquad m\ge1,
$$
where the same finite group $G$ acts on $C^m$ by a representation into $\mathrm{GL}_m(\mathbb Z)$ and diagonally on the product. Let $J$ be the additive subgroup generated by $[Z_{A_I}]-[Z_A]$ for all such data. It contains $x$. It is an ideal since multiplying by any connected smooth projective variety adds a factor with trivial action to $V$, and these multipliers generate $R$ additively.

The proof for integral linear actions applies with this additional factor. Divide out the kernel of the action on the product. This kernel is independent of the positive-dimensional abelian variety $C$ and acts trivially on $K^m$. The product is irreducible, so the effective action is generically free. The map induced by $f^m\times 1_V$ has generic degree $d^m$. For the orbit formula use the quotients $(A^m\times V)/H_k$. Above a generic $[(a,v)]$ the lifts in the correspondence $q^tq$ are $[(a+k,v)]$ as $k$ runs over $K^m$. They are distinct by generic freeness on the target. The connected norm image for each Sylow subgroup acts on the first factor and leaves $V$ fixed. The same integral transpose calculation therefore proves invertibility after adjoining $1/d$. By the isogeny criterion the two projective quotients have stably isomorphic integral geometric motives. Thus $J\subseteq\ker\chi$.

For $j>0$ the symmetric power of $Z_C$ is the quotient of $C^{mj}\times V^j$ by $G^j\rtimes S_j$. Indeed one first takes the quotient by the normal subgroup $G^j$, then permutes the copies. Its action on $C^{mj}$ is again by integral matrices, and $V^j$ is connected smooth projective. Hence the two series for $Z_{A_I}$ and $Z_A$ are equal modulo $J$. Their quotient is $1$ modulo $J$, since both constant terms are $1$. By the addition formula the same holds for the series of any integral linear combination of the generators of $J$. Thus $\sigma^j(J)\subseteq J$ for every $j>0$, proving the assertion. $\square$

This argument uses no assumption that the kernel of the Chow measure itself is closed under symmetric powers. For background on generalized symmetric powers with transfers see [Voevodsky, Motivic Eilenberg–MacLane spaces, §2.2](https://arxiv.org/pdf/0805.4432#page=37).
