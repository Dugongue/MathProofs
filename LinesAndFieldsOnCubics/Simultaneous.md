# Two simultaneous incidence prescriptions on one rational cubic

Let $E_X(L)$ denote the scheme of projective linear spaces on $X$ containing a plane $L$ and of dimension exactly one more. Its ambient space is the projectivization of the quotient by the vector space of $L$. An extension is a line subbundle of that quotient, tested by the coefficients of the restricted equation. Work over $\mathbb Q$.

**Theorem.** The rational smooth Fano cubic of [the distance construction](RationalCubic.md) can simultaneously realize any projective morphism $V\to B$ over a projective base. There is a closed immersion of $B$ into a scheme of planes of $X$ for which the family $E_X(L_b)$ is exactly $V$ over $B$, compatibly with arbitrary base change. For $B=\mathbb P^1$ the Plücker image can be a rational normal curve in its span.

The three-line upper bound with polynomial heights holds for all rational points. All original chains persist, and the junctions of distinct marks on the designated arc over every ordered field are unchanged. This works with any projective family of quadratic labels in the distance construction and requires no arithmetic conjecture.

A direct sum would fail in both directions. Points of the second summand would be common neighbours of all the marks on the first. Points of the first would give unintended extensions of every plane on the second. We use separate coefficients of the two line restrictions to eliminate both problems.

## 1. Two conjugate planes in the incidence block

Adapt the equations of [one-step enlargement, §1](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/algebra.md). After base and relative Veronese embeddings write the family in $B\times\mathbb P^{h_0-1}$ as
$$
 \sum_{j=1}^s \tau_j q_{ij}(f)=0\qquad(1\le i\le a),
$$
where $a\ge2$, $\tau$ is the base vector and the $q_{ij}$ are quadratic. Raise the bidegrees of the generators to a common pair $(d_0,2e_0)$ by all complementary monomials. These multiples recover the original ideal sheaf on each chart. Include the relative Veronese quadrics multiplied by every base coordinate.

Take $Y=(C,D,f)$ with $c$ free slots in $C$, an $s$ by $a$ matrix $D$, and $h_0$ entries of $f$. Take $Y'$ of the same size. The marked plane has
$$
 Y'=f=0,\qquad D=\tau b^{\mathsf T},\qquad C,b\text{ free},
$$
with all outside coordinates zero. Its Plücker coordinates give every degree-$a$ monomial in $\tau$ with only signs, repetitions and zeros otherwise. This proves the immersion assertion, including the base line case by starting with a complete Veronese.

Give each two-row minor $\Delta_\nu$ of adjacent columns of $D$ a distinct coordinate $N_\nu$ of $C$. Give each slot $i$ outside $C$ a distinct squarefree quadratic monomial $M_i(C)$. Write
$$
 Q(Y)=\sum_\nu N_\nu(C)\Delta_\nu(D)+\sum_{j,i}D_{ji}q_{ij}(f).
$$
In each monomial of $Q$ replace a pair of factors $Y_iY_j$ by $Y_iY_j+Y'_iY'_j$ to obtain $\widehat Q$. Put
$$
 G_*=\sum_i Y'_i(Y_i^2+(Y'_i)^2)
 +\theta\left(\sum_{i\ \mathrm{outside}\ C}(M_i(C)+M_i(C'))Y'_i+\widehat Q\right),
$$
where $C'$ denotes the corresponding block of $Y'$. The cubic vanishes on $Y'=\pm\sqrt{-1}Y$. At $\theta=0$ it is smooth by the disjoint binary derivatives. Eventually $\theta$ will be nonzero.

## 2. Coupling the blocks

Use the notation of [RationalCubic, §§1–2](RationalCubic.md). The original core variables are $t=(s',x)$, the doubled ones $v=(s'',y)$, and the two final vectors $z,w$ have length $N=2r$ each. Let $l$ list all entries of $(t,v,z,w)$. In the common matrix $A$ enlarge its input $u=(x,v)$ to $(x,v,Y,Y')$. Keep $B(x),B(y),R,S$ in the distance formula unchanged. Add $G_*$ and
$$
 \alpha s_1(\|Y\|^2+\|Y'\|^2)
 +\sum_j \epsilon_j l_j\big(J_j(C)+J_j(C')\big).
 \tag{1}
$$
Here $J_j$ are distinct squarefree quadratic monomials disjoint from the $M_i$. Take $\alpha>0$, all $\epsilon_j\ne0$, and $\sum_j|\epsilon_j|<\alpha/2$. The new terms preserve the two complementary conjugate planes
$$
 v=\pm\sqrt{-1}t,\qquad w=\pm\sqrt{-1}z,\qquad Y'=\pm\sqrt{-1}Y
$$
with matching signs. Indeed the common matrix contributes equally on $z,w$ with opposite square scalings.

Choose the doubled core size first. For large $c$ one may take $r=c$. The enlarged input dimension of $A$ is $2c+O(1)$, so the rank avoidance inequality $(r-9)^2-r>\dim u+2r-1$ still holds. The monomials used number only $O(c)$ among $\binom c2$ available.

## 3. Reading the extension scheme

On a base chart with some $\tau_j=1$, lift a local generator of an extending quotient line to a vector $\xi$. Substitute a general plane vector plus $T\xi$. The part of the coefficient of $T$ independent of $b$ is
$$
 \sum_{i\ \mathrm{in}\ C} C_i^2 \xi_{Y'_i}
 +\theta\sum_{i\ \mathrm{outside}\ C} M_i(C)\xi_{Y'_i}
 +\alpha\sum_i C_i^2\xi_{s_1}
 +\sum_j\epsilon_j J_j(C)\xi_{l_j}.
$$
The last sum first forces $\xi_l=0$, including both final vectors. Next $\xi_{Y'}=0$. Modifications in $\widehat Q$ have two primed factors and no first-order effect. The part linear in $b$ now gives for each adjacent pair
$$
 b_i\,\tau\wedge(\xi_D)_{i+1}-b_{i+1}\,\tau\wedge(\xi_D)_i=0.
$$
The distinct $N_\nu$ separate row pairs. Each column is therefore a multiple of $\tau$. Subtract a plane vector, leaving only $\xi_f$. The entire remaining polynomial is
$$
 \theta T^2\sum_i b_i\sum_j\tau_j q_{ij}(\xi_f).
$$
Projection to this last block and inclusion give inverse maps on quotient lines. All pivots are units and comparisons are coefficient identities, proving equality of functors on nonreduced tests too.

## 4. Smoothness, rationality and distances

Specialize $\theta,\alpha,\epsilon_j$ to zero and make $A$ independent of $Y,Y'$. The equation is then the direct sum of a smooth distance cubic and the smooth binary blocks. Its gradient has no geometric projective zero. Thus at every nonzero fixed routing scale $M$ the full coefficient family contains a nonempty Zariski open of smooth cubics. This specialization only needs [the smoothness proof, §3](RationalCubic.md) with the old input dimension and the already enlarged $r$.

Choose bounded real coefficient neighbourhoods satisfying the inertia conditions of the distance proof for the enlarged input, with $\alpha$ near one and the smallness conditions of that proof. At marks the new coordinates vanish. In the polar subtraction of §4 there, normalized by the positive first-coordinate difference $\delta_1$, the only extra terms are
$$
 \alpha(\|Y\|^2+\|Y'\|^2)+
 \sum_{j\ \mathrm{in}\ s'}\epsilon_j
 \frac{\delta_j}{\delta_1}(J_j(C)+J_j(C')).
$$
Each ratio has absolute value at most one. Thus any junction over an ordered field must have $Y=Y'=0$, leaving exactly the old equations. Conversely setting both blocks to zero preserves every old chain over every field.

The two final coordinate planes still lie on the cubic. Terms in (1) involving $z,w$ are linear in them, so only change the first mixed coefficient of a line to either plane. Between the two planes they vanish. The second mixed forms are those in the original pencil argument with enlarged input. If both suitability tests of §5 fail after $s_1=1$, then $(x,v,Y,Y',z,w)$ is $O(1/M)$ in norm. Apart from the leading $\|s'\|^2$, the old core is $O(\|s'\|^2/M)$, the scaled matrix terms are $O(1/M^2)$ and the new terms outside the matrices are $O((1+\|s'\|)/M^2)$. These bounds are uniform and $\|s'\|\ge1$. Both tests cannot fail for sufficiently large $M$. When $s_1=0$ and both inputs vanish the exceptional points join every point of both planes by substitution. The pencil lemma and polynomial height estimates therefore still apply.

Fix such an $M$ and intersect the real opens with the smoothness open and $\theta\ne0$. Rational choices exist by density. The two complementary conjugate planes give rationality by the secant argument, and adjunction gives the Fano property.
