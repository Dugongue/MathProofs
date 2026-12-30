# Odd-degree point tests on a connected orbit of smooth quartics

There is a distinction between the index and existence of a point over an odd-degree extension. Write $\operatorname{ind}V$ for the gcd of degrees of closed points of a projective scheme $V$, with value zero for the empty scheme.

For a proper complete intersection $X$ of two quartics the index divides $16$ by a complementary linear section. For a finite extension $E/k$, base change and pushforward of zero-cycles give
$$
 \operatorname{ind}X_E\mid\operatorname{ind}X,\qquad
 \operatorname{ind}X\mid [E:k]\operatorname{ind}X_E .
$$
Consequently **odd-degree extensions preserve the index** for every such pair. We show that the point sets over all odd-degree number fields can nevertheless be prescribed at any finite list of iterates.

## 1. Statement

Let $R$ be rotation by $(3+4i)/5$ on a plane. Write $\theta_m$ for its $m$-th projective angular displacement in $[0,\pi/2]$. Choose distinct positive integers $m_1,\ldots,m_b$ and arbitrary projective schemes $W_1,\ldots,W_b$ over $\mathbb Q$. Choose any sufficiently large positive multiple $K$ of five so that
$$
 \alpha=2\arctan(1/K)<\min_j\theta_{m_j}.
$$
For every $l\ge2$ there is one smooth quartic $Y\subset\mathbf P^{N-1}$ over $\mathbb Q$. With $T$ acting by $R$ on every coordinate pair, put $X_m=Y\cap T^{-m}Y$. The following describes its points for **every odd-degree number field** $E$.

* If $\theta_m<\alpha$ there is already a rational point.
* If $m=\pm m_j$ then $X_m(E)$ is naturally in bijection with $W_j(E)$.
* For every other $m$ outside the arc, $X_m(E)$ is empty.

There are no boundary iterates. The index of $X_m$ is one inside the arc, $\gcd(2,\operatorname{ind} W_j)$ at $m=\pm m_j$ and two elsewhere. The same index formula holds after every odd-degree extension.

For $m\ne0$ these are geometrically integral terminal Fano complete intersections of type $(4,4)$ with singular codimension and minimal log discrepancy at least $l$ along the singular locus, including on their affine cones. The whole adelic set survives étale Brauer–Manin descent and is nonempty after arbitrary number-field extension. There are simultaneous smooth points at all finite places. Outside the arc all real points are singular. The construction is unconditional.

For example at a marked time one can arrange index one and no rational point, with points over odd-degree number fields precisely when the field contains a root of $x^3-2$. More generally taking a disjoint union of spectra of odd-degree fields implements the existence of an embedding of any one of them into the test field.

## 2. A block supported at two iterates

We use the [connected rotation proof](../ConnectedRotation/README.md). Keep its planar quartic $C$, its first array block $B$ and its independent auxiliary pairs $w$. For each $j$ add a separate block, described here with the index suppressed. Put
$$
 r=m_j,\qquad v_0=(1,0),\qquad v_1=R^r v_0.
$$
These two rational vectors are independent since the projective directions never repeat. Define a cubic pair $H$ by
$$
 H(a v_0+b v_1)=a^3 v_0-b^3 v_1 .
$$
This pair has no common nonzero geometric zero. It satisfies
$$
 H(v_0)+R^{-r}H(R^r v_0)=0,\qquad
 H(v_1)+R^r H(R^{-r}v_1)=0 .
$$

Embed $W=W_j$ in a projective space with coordinates $x$ by quadrics, using a high Veronese as in [the sphere proof, §6](../SphereTerminal/README.md). For a planar vector $v$, use array coordinates $y=v\otimes x$, with one planar pair per coordinate of $x$. Take quadrics $D_0$ imposing the Segre equations and
$$
 \det(v,v_0)\det(v,v_1)=0
$$
multiplied by all degree-two monomials in $x$. These equations cut out the disjoint union of two linear projective spaces, scheme-theoretically on the Segre charts. Enlarge them to $D$ by adding the quadrics defining $W$ multiplied by all degree-two monomials in $v$, expressed in the array coordinates. Thus $V(D)$ is a disjoint union of two copies of $W$.

For every planar rotation $S$ of projective angle at least $\alpha$ one has uniformly
$$
 \|H(y)+S^{-1}H(Sy)\|
 \le B_0\|y\|\big(\|D_0(y)\|+\|D_0(Sy)\|\big)
 \tag{1}
$$
where $H$ acts pairwise. To verify this, normalize $\|y\|=1$. On that sphere the norm of $D_0$ bounds the distance to the unit tensors of the two linear spaces up to a fixed factor, by the implicit function theorem at their smooth points and compactness elsewhere. Write $\eta=\|D_0(y)\|+\|D_0(Sy)\|$. For small $\eta$ we may approximate $y,Sy$ within $O(\eta)$ by $v_i\otimes x,v_k\otimes x'$ respectively, with $x,x'$ unit vectors. The directions $[Sv_i]$ and $[v_k]$ then differ by $O(\eta)$, by projecting onto the perpendicular of $v_k$ in the first slot. Thus $i\ne k$ since comparisons on the same line would require projective angle tending to zero. For $i=0,k=1$ the rotation $S$ is within $O(\eta)$ of $\pm R^r$, and for the reverse case within $O(\eta)$ of $\pm R^{-r}$. At those exact rotations the left side vanishes on the corresponding unit tensors by homogeneity and the identities for $H$. Changing $y$ and $S$ by $O(\eta)$ costs $O(\eta)$ by bounded derivatives. Away from small $\eta$ compactness suffices. In particular the estimate requires no smoothness of $W$.

Add an array $z$ of the same shape and define the block
$$
 B_j(y,z)=\sum_i(z_{i1}^4+\rho_j z_{i2}^4)
      +z\cdot H(y)+A_j\|D(y)\|^2+B'_j\|y\|^2\|z\|^2.
$$
Choose rational $\rho_j>0$ and sufficiently large positive $A_j,B'_j$. By (1) the sum $B_j(y,z)+B_j(Sy,Sz)$ is nonnegative and vanishes exactly at
$$
 z=0,\qquad D(y)=D(Sy)=0 .
 \tag{2}
$$
Indeed the mixed terms are bounded by $B_0\|z\|\|y\|\eta$ and absorbed with strict slack by the two penalties. At $S=R^m$ outside the arc a nonzero contact requires $R^m$ to carry one of the two projective directions to the other. The nonrepetition of directions means $m=r$ with source direction $[v_0]$, or $m=-r$ with source direction $[v_1]$. In either case (2) realizes precisely the chosen $W$ on that direction. Conversely this is a closed embedding of the corresponding scheme into the two zero loci by zero extension, over the rationals.

## 3. Combining blocks without extra ordered points

Use $U_0=u$ for the planar variable of $C$, and $U_1$ for all variables of the original block $B$ in [the connected construction, §3](../ConnectedRotation/README.md). Use $U_{j+1}$ for the variables of $B_j$. Denote these forms in order by $F_i$. Set
$$
 F=\sum_i F_i(U_i)
    +M\sum_{i<j}\|U_i\|^2\|U_j\|^2
    +\sum_{k=1}^s (w_{k1}^4+w_{k2}^4),
 \qquad s\ge\max(150,8(l+2)).
$$
All norms here represent polynomial squared norms. All arrays rotate simultaneously, including $u,w$.

Fix an exterior angle and a point where not all the $U_i$ vanish. Choose $i$ with largest norm. Use weight $\lambda=1$ when $i\ne1$. For $i=1$ use the weight $\lambda\in[K^{-2},K^2]$ of (4) in the connected construction. Then $F_i(U_i)+\lambda F_i(SU_i)$ is nonnegative, strictly positive on nonzero $u$ if the chosen index is zero. Each other block contributes at worst $-C_1\|U_j\|^4$ for a common uniform constant. Taking $M>C_1$ absorbs these possible losses strictly for every nonzero other block since $\|U_i\|\ge\|U_j\|$. The independent fourth-power sum forces $w=0$ at any common real zero. The case with all $U_i=0$ gives no projective solution.

Thus all common real points are supported on exactly one array block, obeying its equality conditions. The original array block gives real contacts at all exterior angles. They require a square root of two in the field of definition since the factor $[x]$ in (2) of the connected proof is recovered by coordinate ratios. Each extra block gives just the prescribed test at its two times. At such a contact the gradients of the two global equations are dependent. The nonnegative sum on its active block has vanishing derivative there, and all derivatives in the other blocks vanish. The original array block has dependent gradients by the connected proof.

These real descriptions test any odd-degree number field $E$ by choosing a real embedding of $E$. Coordinates vanishing in that embedding vanish in $E$, and the original array block is impossible since $\sqrt2\notin E$. At a marked time, projection along the rational direction $[v_0]$ or $[v_1]$ gives the label over $E$ itself, with inverse the indicated linear embedding. This proves the outer point assertions.

## 4. Smoothness, local points and indices

To verify smoothness of $Y=V(F)$, set all penalty coefficients and $M$ to zero for a specialization. The remaining blocks are independent. The original ones are smooth by the connected proof. In each new block choose $\rho_j$ by the same finite-direction argument. For a nonzero critical pair of the constituent form
$$
 z_1^4+\rho_j z_2^4+z\cdot H(y)
$$
both $z$ and $y$ must be nonzero, and the $y$ derivatives force $z$ to annihilate the Jacobian image of $H$. This requires $y$ to lie on a ramification direction of the separable cubic map of projective lines, hence in a finite list. Euler's identity gives $z\cdot H(y)=0$, determining $[z]$ at each candidate. The $z$ derivatives then require $z_1^4+\rho_j z_2^4=0$, avoided by a positive rational choice outside a finite list. Thus smoothness holds on a nonempty Zariski open. The strict inequalities for the block penalties and then for $M$ hold on a nonempty real open, taking the earlier parameters in bounded neighbourhoods. Rational density gives simultaneous choices.

All costs for the added $w$ pairs and the inner-arc points in [the connected proof, §4](../ConnectedRotation/README.md) remain unchanged. In detail, set all arrays to zero and use a unit bisector for $u$ and the five scaled pairs there for a real point inside the arc. Finite-place points have only horizontal $w$ pairs nonzero with fourth-power sum zero. At any nonzero iterate the two gradients on one nonzero horizontal pair are independent, giving the required smoothness. The affine gradient-defect codimension is still at least $s-1>144$ and Birch supplies rational points inside the arc. The same rational point as in that proof works at zero. Since the independent auxiliary pairs are unchanged, the proof of geometric integrality, terminality, discrepancy bounds, adjunction and descent given there applies to every nonzero power.

Finally the simultaneous point over $\mathbb Q(i)$ with horizontal entries $1,1,1,1,1+i$ gives index dividing two. Outside the arc, any odd-degree closed point yields a point over an odd-degree number field. By §3 this is possible exactly at a marked time whose scheme $W_j$ has an odd-degree closed point. Conversely such a point embeds into the intersection. This proves the asserted index formula and completes the proof.
