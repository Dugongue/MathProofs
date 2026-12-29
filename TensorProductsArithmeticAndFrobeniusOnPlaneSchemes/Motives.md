# A balanced pair with constant stable motivic homotopy type

The key calculation upgrades the trace cancellation in [the simultaneous comparison theorem](../SimultaneousPlaneSchemesAndTensorIsomorphism/transport.md). We use affine parameters throughout. Constancy for a family is stronger here than having the same finite point counts.

## 1. Statement

Let $k$ be a perfect field of characteristic $p>0$, let $x,y,B$ be equal-length columns, and let $z$ represent any further coordinates. Use an arbitrary fixed homogeneous form $R(x,y,z)$ of degree $p+1$. Write $J$ for the universal degree-$p+1$ form on one column, with coefficients varying over an affine space $C$. A superscript $\sigma^2$ on a form raises the **coefficients only** to their $p^2$-th powers. Consider the projective family
$$
     X_J\colon\quad y^{[p]t}B+x^tB^{[p]}+R(x,y,z)
                            +J(y)-J^{\sigma^2}(x)=0.               \tag{1}
$$
For every prime-field coefficient list this is the ordinary difference of the two copies. In families the twist on the second copy is essential.

**Theorem.** For $f:X\to C$, the object $f_*\mathbf 1_X$ in $\mathrm{SH}(C)[1/p]$ is pulled back from $\operatorname{Spec} k$, including its commutative algebra structure. Thus smooth projective fibers over the same field have isomorphic suspension spectra with $p$ inverted, and over perfect fields isomorphic Chow motives with $\mathbb Z[1/p]$ coefficients, compatibly with the cohomological multiplication and hyperplane class. When the family is smooth of constant dimension this comparison also preserves the trace. The result holds after any substitution for the coefficients by base change, with the same indicated twist.

## 2. Translations over the projection

Remove the pure $B$ center, which is a fixed projective space, and project to $\mathbb P(x,y,z)$. Work on a disjoint stratification by standard charts so one base coordinate is one and $B$ is an affine vector. We compare to $J=0$ by translating $B$ by $u$ with
$$
                  y^{[p]t}u+x^tu^{[p]}=J(y)-J^{\sigma^2}(x).
$$
Additivity in $B$ gives an isomorphism wherever $u$ is regular.

* If $y\ne0$ and $x=\lambda y^{[p^2]}$, write $a=J(y)$ and take $y^{[p]t}u=a-\lambda a^p$. This is solvable on a pivot chart. Its left side in the required equation is $(a-\lambda a^p)+\lambda(a-\lambda a^p)^p=a-\lambda^{p+1}a^{p^2}$, as required.
* If $x$ and $y^{[p^2]}$ are independent, adjoin coordinate $p$-th roots $w$ of $x$ to the chart. This is a finite surjective radicial cover independent of the parameter. On a nonzero minor of the two rows $y^{[p]t},w^t$ solve
$$
             y^{[p]t}u=J(y)-J^{\sigma^2}(x),\qquad w^tu=0 .
$$
  Their independence follows by raising the minors to the $p$-th power.
* If $y=0,x\ne0$, on the same cover solve $w^tu=-J^\sigma(w)$, since its $p$-th power is $-J^{\sigma^2}(x)$. At $x=y=0$ use zero.

All strata and covers of the projection base can be chosen independently of $J$. In particular fibers have identical classes in the Grothendieck ring modulo universal homeomorphisms. We make no assertion of equality in the ordinary ring.

## 3. From the strata to the family

Here are the categorical inputs. We use affine homotopy invariance, localization, base change for exceptional direct image, and smooth proper duality as in [Hoyois, Theorem 1.1](https://arxiv.org/pdf/1509.02145#page=4) with trivial group. After inverting $p$, pullback along a universal homeomorphism is an equivalence by [Elmanto–Khan, Theorem 2.1.1](https://arxiv.org/pdf/1812.07506#page=2). In particular for our finite covers the direct image of the unit is the unit, since direct image is the inverse equivalence and the covers are proper. These facts also allow passage to reductions of strata.

For $q:C\to\operatorname{Spec}k$ the functor $q^*$ is fully faithful and exact. Its essential image is closed under extensions. Indeed the connecting map between two objects in that image descends by fullness, and the fiber of the descended map pulls back to the required middle object. It is also closed under retracts by idempotent completeness. These arguments apply equally over a fixed projection base in place of $\operatorname{Spec}k$.

On each stratum the compact direct image to $C$ is constant by Section 2, invariance under the finite universal homeomorphisms, and base change for the product of a fixed stratum with $C$. Refine to a finite filtration by locally closed pieces and apply localization successively. Including the pure $B$ center gives $f_!\mathbf1$ constant, and $f_!=f_*$ by properness. The same proof for the complement of the center gives constancy relative to the projection base. Since $q^*$ is fully faithful and symmetric monoidal, its image is full and closed under tensor products. The algebra operations and their coherences on the constant object therefore descend. This last step uses full faithfulness on mapping spaces, rather than a comparison only of Grothendieck classes.

For a smooth proper fiber the pushforward of the unit is dual to its pointed suspension spectrum with disjoint basepoint. Thus duality gives the stable statement. With $R_0=\mathbb Z[1/p]$, passage to motivic cohomology modules gives the corresponding cohomological motive. For smooth proper fibers one may first dualize and apply the symmetric monoidal functor on suspension spectra. We use [Cisinski–Déglise, Theorem 3.1 and Corollary 3.2](https://arxiv.org/pdf/1410.6359#page=11) on regular bases and the full embedding of Chow motives in geometric motives over a perfect field, as in [Bondarko, Proposition 3.1.1](https://arxiv.org/pdf/1002.2651#page=17). Equivalently, maps between smooth projective motives in the indicated degree are the corresponding Chow correspondences. The multiplication is induced by the diagonal. The hyperplane class comes from the ambient projective space via the relative restriction map, a map between constant objects. For a smooth proper family the relative trace in oriented motives likewise descends, since its target is a constant Tate twist. This proves the compatibility assertions. No integral claim at $p$ is made.

## 4. Whole plane schemes and classification

In [the entire plane construction](../SimultaneousPlaneSchemesAndTensorIsomorphism/planes.md) at $P=p$ take the second rows $x_2,y_2,B_2$ as $x,y,B$. The remaining terms have no $B_2$. Use the twisted coefficient family (1) for the two variable terms. The original smoothness proof still applies. The $B$ derivatives force the special $y$ block to vanish, the $y$ derivatives then kill the special $A$ block, and the $A$ derivatives kill $x$ before the derivative of the second variable form is needed. For prime-field endpoints the equations are literally the original equations. The earlier full-plane theorem and its split comparison therefore coexist with the constant stable and Chow invariants for all tensor inputs of fixed format and fixed prescribed plane scheme. In particular the group-encoding variant permits any finite group of a fixed order as a split automorphism quotient within a single such motivic class.

## 5. The varieties of lines in characteristic two

For a smooth relative cubic $X/C$ of dimension $d\ge3$ as above, the cohomological motives of the length-two Hilbert scheme and of the line scheme are constant in $\mathrm{DM}(C,\mathbb Z[1/2])$, with multiplication and relative tautological classes. Here are details of the relative summand argument from [the earlier line calculation, Section 5](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/structure.md), related to [Galkin–Shinder](https://arxiv.org/abs/1405.5154).

The line scheme $F$ is smooth over $C$ of relative dimension $2d-4$ wherever nonempty. The normal derivatives of a smooth cubic along a line are basepoint-free quadrics. Over an algebraic closure two combinations can be chosen coprime, so their linear multiples span all binary cubics. The restriction section is transverse. The length-two Hilbert scheme $H$ is smooth of relative dimension $2d$, as is seen in local étale coordinates at a double point by using one coordinate generating the rank-two algebra, its monic quadratic relation and a linear expression for each remaining coordinate. Away from double points use the étale ordered-pair cover.

The relative blowup of $X\times_C X$ along the diagonal maps to $H$ by the unordered pair with limiting tangent direction. The span line extends since its wedge coordinates generate the diagonal ideal on the affine charts. The divisor given by the sum of the two points on that line extends as well. On the dense distinct-point locus the map has degree two. Proper push-pull gives twice the identity by the projection formula, including with smooth projective test factors. Thus $H$ is a retract after inverting two, and the relative blowup formula expresses the source by constant motives of $X$, its square and Tate twists.

Let $S$ be the tautological rank-two bundle on the Grassmannian. The relative variety $J=\mathbb P(\operatorname{Sym}^2 S^\vee)|_F$ of lines of quadrics over $F$ maps by $g$ to $F$ and by a codimension-two regular embedding $j$ to $H$. In the full projective bundle, $H$ is the vanishing of the cubic modulo multiples of the selected quadratic. On $H$ the remaining section of $\mathcal O(-1)\otimes S^\vee$ cuts out $J$, so this is its normal bundle on $J$. In Chow correspondences the composite $g_*j^*j_*g^*$ is the identity because the pushforward of the top Chern class of that bundle integrates to one on the projective-plane fibers. The projection formula works after taking products with test factors, giving the corresponding motivic retract with Tate shift. Hence $F$ too is constant. Full faithfulness along the affine parameter space then descends multiplication and the Plücker class. This argument asserts constancy in motives for $H,F$, without claiming stable sphere-spectrum retracts for them.

## 6. What the purely inseparable step can conceal

Even over the prime field, let $\Delta$ be a homogeneous difference of degree $p+1$ containing a monomial with every exponent below $p$. Then there is no rational translation over the independent variables $x,y$ satisfying
$$
                  y^{[p]t}u+x^t u^{[p]}=\Delta(y)-\Delta(x).
$$
Substitute $y=t z$ with independent $z$. If the smallest $t$-adic order of the entries of $u$ is negative, say $r$, then the second term has order $pr$, by independence of the $x_i$ over the $p$-th powers in $k(x,z)$. The first has order at least $p+r>pr$, impossible. Specializing at $t=0$ now requires $-\Delta(x)=\sum x_i u_i(0)^p$. Monomials in $x,z$ with exponents in $[0,p-1]$ are a basis over the $p$-th powers. The indicated monomial of total degree $p+1$ cannot occur on the right.

In the whole family this yields an actual difference over an imperfect function field for **fibers of the projection**. Set $y_2=0$, $x_2=x$ generic, and all other base coordinates zero except a single $U$ pair $(1,b)$ with $b^p+b=J(x)$. This uses only a finite separable extension of $k(x)$. The equation on the projected fiber is $x^t B_2^{[p]}=0$ for $J$ but $x^t B_2^{[p]}=J'(x)-J(x)$ for $J'$. The first has the zero solution. The second has none if the difference has the indicated monomial, since a $p$-basis stays independent after a separable extension. This is a relative solubility distinction despite constancy after inverting $p$.
