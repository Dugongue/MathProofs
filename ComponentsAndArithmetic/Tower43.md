# One Diophantine definition of constants on all Campana-special varieties

Fix an integer $e\ge1$. There is an integer polynomial $P_e(X,\mathbf Y)$ with the following property. Let $L$ be a characteristic-zero field with algebraic constants $k=L\cap\overline{\mathbb Q}$ of degree at most $e$. Suppose every finite subset of $L$ lies in a subfield admitting an embedding into $\overline{\mathbb Q}(X)$ for a smooth projective integral variety $X$ over $\overline{\mathbb Q}$ whose complexification is **special** in the sense of Campana. Then
$$
            k=\{x\in L: \exists\mathbf y\in L^N,\ P_e(x,\mathbf y)=0\}.
$$
In particular this covers function fields with special geometric model, their subfields, and directed unions subject to the constant bound. It includes all smooth projective varieties of Kodaira dimension zero, without needing minimal models, and all rationally connected varieties. The polynomial is uniform in dimension, irregularity and birational type.

We use specialness in the usual nonclassical sense. Equivalently for a smooth projective variety, every rank-one coherent subsheaf of $\Omega^p$ for $p>0$ has Kodaira dimension less than $p$. See [Campana on special varieties](https://arxiv.org/abs/math/0110051) for the theory and the inclusions just mentioned. The proof also gives the same polynomial on mixed towers with bad reduction described in §4.

## 1. Two elliptic curves suffice

Use the simultaneous tests of [the tower construction, §§1 and 3](../ShortestListsAndSmoothPoints/Arithmetic42.md), with precisely two geometrically nonisogenous positive-rank elliptic curves $E_1,E_2$ over $\mathbb Q$ and
$$
                   G(T)=\prod_{j=1}^6(T-j).
$$
We recall why the following geometric condition on an ambient function field suffices. For any nonconstant $f$ and any two points $P_i$ of the respective curves, affine with nonzero abscissae, find a discrete valuation $v$ trivial on the ground constants with
$$
                 v(G(f))>0\text{ odd},\qquad
                 v(x(P_i))=0\text{ for at least one }i.          \tag{1}
$$

Indeed set $D=3570G(f)\ne0$, take $P_i$ existentially, and for each $i$ require
$$
    u_i=D/(D+1/x(P_i)^2),\qquad c_i=2D/(D+u_i^2)^2,\qquad \Phi(c_i)
$$
with nonvanishing denominators. Here we use the preprint [Jaswal and Ryan, §3](https://hexagonmath.org/pdf/2612.03500v1), specifically the predicate and Lemma 3.1 and Proposition 3.3, using global minimal equations. A pole of $c_i$ at $v$ has even order. Yet for the unit abscissa in (1) one has $v(u_i)=v(D)$ and $v(c_i)=-v(D)$. Witnesses persist after embedding the subfield containing the finite data, so transcendental inputs cannot pass.

Every rational greater than seven with negative valuation at the primes dividing $3570$ passes with rational witnesses. Differences of passing elements therefore include every rational by translating both ends by a sufficiently large rational with sufficiently negative valuations at these primes. Ask that the input be a root of a monic degree-$e$ polynomial with coefficients among the differences. This accepts precisely $k$, by padding minimal polynomials. One polynomial suffices by the merging argument of Jaswal and Ryan, Proposition 3.4. For a prime $\ell>e$, $a^\ell-2b^\ell=0$ imposes both zero equations since $\sqrt[\ell]{2}$ has degree $\ell$ by Eisenstein. Disjunctions use products and inequations use inverse variables.

## 2. The special variety argument

First, on a smooth projective special complex variety $M$, every nonconstant rational function $h$ has a prime divisor where $G(h)$ has a positive odd order. If all positive orders were even, consider
$$
           \omega=\frac{(dh)^{\otimes2}}{G(h)},\qquad h\omega .
$$
These are regular symmetric differentials. At a zero of $h-j$ of order $a\ge2$ the first has order at least $2(a-1)-a\ge0$. At a pole of order $b$ the second has order at least $6b-2(b+1)-b\ge1$. No other divisors cause poles and regularity extends across codimension two. The saturation of the line spanned by $dh$ in $\Omega_M^1$ is a line bundle $\mathcal L$ by reflexivity on a smooth variety. At the generic point of each divisor this line splits off, so both tensors are sections of $\mathcal L^{\otimes2}$ there and hence everywhere. Their ratio is nonconstant, giving $\kappa(\mathcal L)\ge1$, a contradiction.

Take $X$ as in the theorem and work first on its complexification. Write $\pi:X\to A$ for its Albanese map, suppressing base change. Two properties of this map enter the argument.

* $\pi$ is surjective with connected fibres, and above each prime divisor of $A$ there is a component of multiplicity one dominating it, by [Campana's correction, Theorem 2.2](https://arxiv.org/pdf/2109.07147#page=1). We use this for the Albanese map itself.
* The general fibre of $\pi$ is special by [Campana and Claudon, Theorem 2.4](https://arxiv.org/pdf/1410.2958#page=3).

Each $P_i$ extends to a morphism by Weil's extension theorem and factors through $\pi$ by a translated homomorphism.

If $f$ is nonconstant on a general fibre, restrict to a general smooth special fibre. Each $P_i$ is constant on it, with finite nonzero abscissa for general base point. The preceding argument on this fibre gives a positive odd zero of $G(f)$. Hence some horizontal prime divisor on $X$ has positive odd order. Indeed restrict the divisor of $G(f)$ to a general fibre, avoiding vertical components. Horizontal prime divisors restrict generically reduced by separability and distinct ones have no common divisorial component by dimension. The indeterminacy also has codimension at least two there. Both abscissae are units at the resulting horizontal divisor.

Otherwise $f$ descends to $A$ by connectedness and normality. The abelian variety is special, so take a positive odd divisor of $G(f)$ on $A$. Some abscissa is a unit there. This holds immediately for a constant map, and when both are nonconstant the map from $A$ to $E_1\times E_2$ is a translated surjection because the curves are nonisogenous. Its fibres have codimension two. Thus the simultaneous inverse image of the finite sets of zeros and poles of the abscissae contains no divisor. Take a component of multiplicity one over the chosen divisor to obtain (1).

The divisor on $X$ is a component of the zero divisor of a function defined over $\overline{\mathbb Q}$. Its components and orders, and the unit property for the abscissae, are preserved by extending algebraically closed fields. This proves (1) over the original field, and hence the theorem.

## 3. Retaining a unit at bad reduction

Here is the additional local argument for towers. Let $F$ be a finitely generated extension of $\overline{\mathbb Q}$, $v$ a discrete valuation trivial on $\overline{\mathbb Q}$, and $F_v^{\rm sh}$ the fraction field of the completed strict henselization of its valuation ring. This extends $v$ with ramification index one and has algebraically closed residue field. Let $M/F$ be smooth projective geometrically integral. Assume $M$ has odd index over $F_v^{\rm sh}$, equivalently has a point over a finite odd-degree extension $B$ thereof.

Suppose that one abscissa from a point in $E_i(F(M))$ is to remain a unit. It will suffice that this point either comes from $E_i(F)$ with unit abscissa or is nonconstant on $M$ and $K_M$ is numerically trivial. Then $v$ extends to a discrete valuation on $F(M)$ with **odd** ramification index and the desired unit property.

In the constant case choose any $B$-point of $M$. In the nonconstant case write $P:M\to E_i$ for the morphism. The connected automorphism group $A_0$ of $M$ is an abelian variety and acts by translations through an isogeny onto the Albanese variety by [Kawamata's theorem as stated in Druel and Guenancia, Proposition 4.1](https://arxiv.org/pdf/1704.01800#page=7). In particular
$$
               P(a z)=P(z)+\theta(a)
$$
for a surjective homomorphism $\theta:A_0\to E_i$ over $F$. Indeed over the algebraic closure the difference is independent of $z$ by the translation description and Albanese factorization. It therefore descends, as does the homomorphism identity. The assertion about $A_0$ also descends since the connected automorphism group commutes with field extension in characteristic zero. The complex theorem applies geometrically by embedding a countable algebraic closure into $\mathbb C$.

By Poincaré reducibility over $F$ there is a homomorphism $\beta:E_i\to A_0$ with $\theta\beta=[n]$ for some $n>0$. This follows also by dualizing $\theta$ and using a polarization. The constant elliptic curve has good reduction, so translating the chosen point $z$ by $\beta(Q)$ shifts the reduction of $P(z)$ by $[n]Q$ for $Q\in E_i(\overline{\mathbb Q})$. Choose $Q$ avoiding the finite forbidden set on the reduction. This produces a $B$-point with unit abscissa.

To pass from a point to a valuation of the function field, take étale coordinates $T_1,\ldots,T_r$ at this point over $B$, zero there. In the completion of the Gauss field $B(U_1,\ldots,U_r)$ with independent residue variables, lift the coordinates
$$
                     T_j=\varpi^N U_j
$$
for a uniformizer $\varpi$ of $B$ and sufficiently large $N$. The nonarchimedean implicit function theorem at the point gives a lift arbitrarily close to it, preserving the unit condition. Explicitly, in a standard étale chart a simple root persists under sufficiently small coefficient perturbations by Hensel's lemma, with denominators still nonzero. The image is generic over $B$ by algebraic independence of the coordinates. This embeds $F(M)$ into the indicated completion. Its value group is a subgroup of $\mathbb Z$ containing the value group of $F$, which has odd index since $B/F_v^{\rm sh}$ is of odd degree and the residue characteristic is zero. Normalizing gives the claimed valuation.

## 4. Mixed towers

The same $P_e$ works when the ambient fields in the theorem are replaced by the tops of arbitrary finite towers. Begin with any of those ambient fields. At a step replace $F$ by $F(M)$ for a smooth projective geometrically integral $M/F$ satisfying one of the following conditions.

1. $M$ is geometrically rationally connected.
2. $K_M$ is numerically trivial and $M$ has odd index over $F_v^{\rm sh}$ for every discrete valuation $v$ trivial on $\overline{\mathbb Q}$. In particular any abelian variety works, and so does any such $M$ with an odd-degree zero-cycle over $F$.
3. $M$ is geometrically special and has a smooth projective model with geometrically connected fibres over each such valuation ring, on which the maps to the two constant elliptic curves extend. This includes steps given by smooth projective families with geometrically connected fibres over a smooth projective model of $F$ and special geometric generic fibre. Indeed each valuation has a centre there, and maps to elliptic curves extend on the smooth total space.

In cases 1 and 2 no good reduction is assumed. For case 1 the odd-index condition is automatic by [Esnault, Levine and Wittenberg](https://arxiv.org/abs/1207.1883), since the index over this complete field divides $\chi(M,\mathcal O_M)=1$. The Euler characteristic follows from the vanishing of positive-degree holomorphic forms by very free curves and Hodge symmetry.

We propagate (1) inductively. If $f$ is nonconstant on $M$, apply §2 to its geometric base change and contract the resulting prime divisor to $M$. We use geometric specialness over a complex embedding of an algebraic closure of $F$. The divisor is a component of the divisor of $G(f)$ and separability preserves multiplicities, so (1) holds on $F(M)$.

Otherwise $f\in F$ by geometric integrality. Use induction on $F$ for those $P_i$ coming from $F$, filling every other slot with any constant point having finite nonzero abscissa. Take the valuation given by (1) on $F$. If the good slot was filled, we must make its **actual** nonconstant point have unit abscissa on lifting. In case 1 no such slot can occur since a rationally connected variety has only constant maps to elliptic curves. In cases 1 and 2 the lift is now exactly §3. In case 3 take the generic point of the special fibre. This gives index one for the ramification. A nonconstant map stays nonconstant on that fibre since the degree of the pullback of an ample line bundle from the elliptic curve against the appropriate power of a relatively ample class is constant and positive in the smooth projective family. Thus the generic image has unit abscissa. This proves the assertion for all towers.

## 5. A variant including curves of unbounded genus

One can also admit, interspersed arbitrarily with the above steps, curves of **even** genus $g\ge2$, geometric gonality greater than $(2g-2)/5$ and geometrically simple Jacobian. Use a single modified polynomial throughout this enlarged class by replacing six in §1 by fourteen, and seven by fifteen. The argument for special varieties is unchanged since the increased degree only improves the estimates at poles.

Indeed there are no nonconstant maps from such a curve to either elliptic curve by simplicity. For a nonconstant function of degree $n$, if all zeros of the fourteen factors have even order, each of the fourteen fibres contributes at least $n/2$ to ramification. Riemann–Hurwitz gives $2g-2\ge5n$, contradicting gonality. For a function descending to $F$ use §3 as in case 1, now with $\chi=1-g$ odd. This variant requires neither a family model for the curves nor a genus bound.

For any fixed $g_0$ we may incorporate the smooth bounded-genus steps of [the preceding tower theorem](../ShortestListsAndSmoothPoints/Arithmetic42.md) as well. Use $2m$ factors with $m=\max(7,g_0+2)$, the rational threshold $2m+1$, and $\max(2,g_0+1)$ pairwise nonisogenous test curves as in that theorem. For a new step of genus at most $g_0$ require the model and extension properties of case 3 in §4. For a function nonconstant on that curve, all-even zeros would force degree $n\ge2$ and $(m-2)n\le 2g_0-2$, impossible. At least one test map must be constant since nonconstant ones give distinct elliptic factors of the Jacobian. For descending functions use the lift of case 3. All other proofs apply verbatim, with the special-variety argument using just the first two test maps.

Finally, for rational constants, under the Diophantine definition of the integers in the rationals used by Jaswal and Ryan in Corollary 1.4, the uniform constant definition gives a single existential definition of the integers throughout each stated class, by relativization. The constant-field assertions themselves use only their §3 inputs and do not require that further hypothesis.
