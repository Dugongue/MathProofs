# Sharp free-loop widths on unipotent torus bundles over a circle

Let \(A\in {\rm GL}_m(\mathbb Z)\) be unipotent, let \(s\) be its largest Jordan block size, and equip its compact torus mapping torus \(M_A\) with any Riemannian metric. Use the uniform topology on loops from a circle of length one. The width of a free homotopy is the supremum of the Lipschitz constants of its loop slices. Write \(\Lambda_L\) for the loops with Lipschitz constant at most \(L\), and write \(\Lambda\) for the full continuous free-loop space. Set
\[
       p_s=\max\{1,\,2-2/s\}.
\]

**Theorem.** A constant \(C\) depending on \(M_A\) suffices for the following two statements. Any two freely homotopic loops in \(\Lambda_L\) are joined by a free homotopy of width \(C(1+L)^{p_s}\). In every degree and with arbitrary coefficients, each class in \(\ker[H_i(\Lambda_L)\to H_i(\Lambda)]\) dies in \(H_i(\Lambda_{C(1+L)^{p_s}})\). For \(s\ge 3\) both exponents are sharp, with sharpness in *each* degree \(0\le i\le m\) over *every* field.

**Multiplicity.** For \(s\ge3\) there are \(c,C>0\) such that for every sufficiently large integer \(T\), at least \((T+1)\binom mi\) linearly independent classes born by scale \(C T^{1/(s-1)}\) survive at scale \(c T^{2/s}\) and die by scale \(C T^{2/s}\). In particular the logarithmic free-loop filtration has unbounded finite bar lengths. This supplies a quantitative answer to the free-loop portion of the nilmanifold question of Block, Manin and Weinberger for every unipotent torus mapping torus. Their filtration and tameness theorem apply to closed Riemannian targets. [Block, Manin and Weinberger, Question 1.4 and Theorem 2.6](https://arxiv.org/html/2505.16907v2#S1.SS3)

## Coordinates and controlled paths

Write \(V=\mathbb R^m\), \(N=\log A\) (the finite logarithm series), and set \(G=V\rtimes\mathbb R\) with product
\[
      (v,t)(w,u)=(v+e^{tN}w,t+u).
\]
The lattice \(\Gamma=\mathbb Z^m\rtimes_A\mathbb Z\) is discrete and cocompact. The quotient \(\Gamma\backslash G\) is the mapping torus, up to reversing the circle orientation. All Riemannian metrics on this compact quotient are bilipschitz comparable, so use one induced from a left-invariant metric. Choose rational Jordan chains for the rational nilpotent \(N\), scaled so that in each block \(Ne_j=j e_{j+1}\) for \(1\le j<d\), \(Ne_d=0\), with \(d\) the size of that block. In this basis every coordinate of every integral lattice vector has denominator dividing one fixed integer. The coefficient on \(e_{j+r}\) of \(e^{tN}e_j\) is \(\binom{j+r-1}{r}t^r\).

Give \(e_j\) weight \(j\) and the \(\mathbb R\) direction \(U\) weight one. A path from the identity of length \(L\) has \(|t|\le C L\) and \(|v_j|\le C(1+L)^j\) in each block. Indeed \(\dot v=e^{tN}u\) for left-invariant velocity \((u,\dot t)\), bounded on arclength parametrization, so every term contributing to \(\dot v_j\) is bounded by \(C(1+L)^{j-1}\).

Conversely there is a continuous path assignment \(B(v,t)\) from the identity to \((v,t)\), parametrized on \([0,1]\), with Lipschitz constant at most
\[
        C\bigl(|t|+\sum_{\rm blocks}\sum_j |v_j|^{1/j}\bigr).
        \tag{1}
\]
In a size \(d\) block the vectors \(e^{aN}e_1\) for \(a=0,\ldots,d-1\) span the block by the Vandermonde determinant. Conjugating the horizontal segment along \(b e_1\) by \(a U\) gives its endpoint \(b e^{aN}e_1\). Because \(V\) is abelian, a fixed finite horizontal word in such segments reaches \(e_j\). Choose a word for its negative as well. The automorphism scaling \(e_k\) by \(r^k\) and \(U\) by \(r\) scales the horizontal speeds by \(r\). Scale the sign-selected word for \(e_j\) by \(r=|v_j|^{1/j}\). Its path collapses uniformly as \(v_j\to0\). Concatenate the resulting words in fixed time slots and follow them by a segment along \(U\). This proves (1), including continuity at all zero coefficients.

## Free loops and conjugate displacements

Fix the monodromy \(\gamma=(a,\tau)\in\Gamma\) of a conjugacy class. Lift a loop in the class to a path from \(g\) to \(\gamma g\). Its starting lift is unique up to left multiplication by the lattice centralizer \(C_\Gamma(\gamma)\). Local lifting of paths makes its class \([g]\) a continuous function of the loop. This is an evaluation into \(C_\Gamma(\gamma)\backslash G\). A loop in \(\Lambda_L\) evaluates to a conjugate displacement \(g^{-1}\gamma g\) of length at most \(L\). Conversely the path \(g B(g^{-1}\gamma g)\) projects to a section of evaluation, with the Lipschitz control (1).

A loop with lift \(\eta\) deforms to this section: replace its prefix through \(\eta(r)\) by \(g B(g^{-1}\eta(r))\), followed by the remaining tail, as \(r\) runs from zero to one. Give each piece half the time and remove endpoint pauses by continuous reparametrizations. Fixed subdivisions, the preceding coordinate bounds and (1) bound the width by \(C(1+L)\). All formulas commute with the centralizer action and are continuous in the uniform topology, even on the full space of continuous loops if the width bound is omitted. Thus evaluation is a homotopy equivalence on each full component. For the filtered conclusion it suffices to deform the evaluation image through conjugate displacements having weighted coordinates \(O((1+L)^{j p_s})\) to a deformation retract of the full evaluation target. The section lifts this deformation back to loops. Labels by free homotopy class are locally constant. All constants below are independent of \(\gamma\).

Writing \(g=(v,t)\), the displacement equals
\[
 h=g^{-1}\gamma g=(b,\tau),\qquad
 b=e^{-tN}\bigl(a+(e^{\tau N}-I)v\bigr).
 \tag{2}
\]
Use a single \(R=C(1+L)\ge1\) so that initially \(|b_j|\le R^j\) in every block and \(|\tau|\le R\).

If \(\tau\ne0\), \({\rm im}(e^{\tau N}-I)={\rm im}(N)\), comprising all coordinates except the first of each block. The first coordinates of \(b\) equal those of \(a\). Let \(b_0\) retain just these first coordinates. Choose a linear right inverse \(J\) on the image of \(e^{\tau N}-I\). Replace \(g\) by \(g(rJ(b_0-b),0)\) for \(0\le r\le1\), where the juxtaposition denotes group multiplication. By (2) in the form \((w,0)^{-1}(b,\tau)(w,0)=(b+(e^{\tau N}-I)w,\tau)\), this linearly interpolates the displacement to \((b_0,\tau)\). The covariant change of \(g\) depends only on its conjugate, hence descends to the centralizer quotient. The displacement stays in its initial weighted box regardless of the size of \(J\). On the full quotient this same homotopy retracts onto the constant-displacement locus, a connected set since it is the continuous image of the connected quotient. That locus therefore connects any two normalized loops with a linear width bound and detects all persistent classes.

If \(\tau=0\) and \(Na=0\), the displacement is constant. The full quotient is already the one constant-displacement locus. In the remaining case \(\tau=0, Na\ne0\), the centralizer in the lattice is the entire fibre lattice \(\mathbb Z^m\) and has no element of nonzero height. Indeed \(e^{uN}a=a\) for \(u\ne0\) implies \(Na=0\) by the invertible constant term of \((e^{uN}-I)/(uN)\). The quotient is \(\mathbb T^m\times\mathbb R\), and the displacement coordinates are the one-variable polynomials \(P_j(t)=(e^{-tN}a)_j\) in each block. We now control every point between two allowed heights, even if the allowed heights form several disconnected intervals.

## An interpolation estimate on the whole convex hull

In a fixed block \(P'_j=-(j-1)P_{j-1}\). At any allowed height its \(\ell\)-th derivative consequently has size at most \(C_s R^{j-\ell}\), for \(0\le\ell\le j-1\). The degree \(d\) of each nonconstant \(P_j\) is at most \(j-1\); its nonzero leading coefficient has absolute value at least \(c>0\), since the coefficients are fixed integer multiples of rational coordinates with a common denominator. The constants depend only on the mapping torus and the chosen basis.

Let \(u<v\) be any two allowed heights and \(D=v-u\). A constant coordinate is unchanged and a linear coordinate remains between its endpoint values. For a coordinate \(P=P_j\) of degree \(d\ge2\), let \(k=\lfloor d/2\rfloor\) and \(Q(x)=P(u+Dx)\). Among all polynomials of degree at most \(d\), endpoint derivatives through order \(k\) at both 0 and 1 determine the polynomial. Their common vanishing would give zeros with combined multiplicity \(2k+2>d\). By norm equivalence in this fixed finite-dimensional space they bound both the supremum norm on \([0,1]\) and the absolute leading coefficient by a constant times their maximum. Applying the endpoint derivative bounds gives
\[
 \|Q\|_\infty,\ c D^d
       \ \le\ C_s R^j\max\{1,(D/R)^k\}.
\]
When \(D\le R\) this already bounds \(P\) by \(C_sR^j\). When \(D>R\), the second inequality gives \((D/R)^{d-k}\le C R^{j-d}\). Inserting it into the first yields
\[
 \sup_{[u,v]}|P|
 \le C R^{\,j+(j-d)k/(d-k)}
 \le C R^{\,2j-2}
 \le C R^{\,j(2-2/s)} .
 \tag{3}
\]
Here \(k/(d-k)\le 1\), \(d\ge2\) and \(j\le s\). This derivation also explains why a lower bound on the magnitude of a nonzero lattice leading coefficient is important for the *uniform* conclusion.

If the allowed heights form a nonempty set, choose one such \(t_*\). Straight-line interpolation of each allowed \(t\) to \(t_*\), leaving the torus coordinate fixed, encounters only heights covered by the preceding estimate on the segment between these two endpoints. For \(s\le2\) all coordinates are affine and the original box suffices. In every case this is a deformation through displacements of the required size to the torus section at \(t_*\), a deformation retract of the full \(\mathbb T^m\times\mathbb R\). Two section points may be joined at the same height with the same displacement. Together with the controlled section and prefix replacement this proves both uniform upper bounds. For homology, a transient class maps to zero on the final section since its inclusion into the full evaluation quotient is a homotopy equivalence; composing the homotopy with the loop section kills it at the asserted level.

## Sharpness, ranks and finite bars

Suppose \(s\ge3\). Use a block of maximal size. Let \(E=e_{s-2}\), \(Y=e_{s-1}\), \(Z=e_s\), and \(b=(s-2)(s-1)/2\). Choose an integer \(q>0\) making \(qE,qY,qZ\) lattice vectors. For integers \(n\ge1\), put
\[
       \gamma_n=\bigl(qE-qbn^2Z,0\bigr).
\]
Its displacement at any \(g=(v,t)\) is
\[
      q E-q(s-2)tY+qb(t^2-n^2)Z .
      \tag{4}
\]
The full centralizer quotient is \(\mathbb T^m\times\mathbb R\). The loop sections at \(t=-n,n\) have Lipschitz constant at most \(C n^{1/(s-1)}\). Each section is a copy of \(\mathbb T^m\) parametrized by the initial lift modulo the fibre lattice. Formula (4) and (1) give an explicit homotopy between the sections of width \(C n^{2/s}\), by varying \(t\) while keeping \(v\) fixed. At height zero a lift has central displacement magnitude \(qbn^2\), which requires length at least \(c n^{2/s}\) once \(n\) is large. Evaluation along any free homotopy between the two sections must cross height zero, since that height is a well-defined continuous function on the full component. This proves sharpness for pairs of loops. The lower displacement estimate at \(t=\pm n\) also gives endpoint lengths at least \(c n^{1/(s-1)}\).

Below \(c n^{2/s}\) the evaluate-at-start map has range in the disjoint open sign regions \(t<0\) and \(t>0\). Projecting to \(\mathbb T^m\) in each region detects each endpoint torus. Thus taking the difference of the two section maps induces an injection of \(H_i(\mathbb T^m;\mathbb F)\) into the image from the low level to that intermediate level. The cylinder homotopy kills the difference by \(C n^{2/s}\). These arguments hold for every field, including characteristic two. The \(\gamma_n\) belong to distinct conjugacy classes: their \(Y\)-coordinates vanish, so a conjugation between two must have \(t=0\), forcing their central coordinates to agree. For \(T\le n\le2T\), the resulting \(T+1\) injections thus lie in distinct component summands. Enlarging the birth and death constants and reducing the intermediate constant gives the stated simultaneous rank bound. The logarithmic gap is \((2/s-1/(s-1))\log T-O(1)\), which diverges precisely when \(s>2\). In the barcode interpretation, fixed smoothing makes the module pointwise finite-dimensional; the same independent transient images survive across the interval shortened by a fixed logarithmic amount. An interval decomposition then gives at least that many finite bars crossing the shortened interval. [Block, Manin and Weinberger, §§2.3–2.4](https://arxiv.org/html/2505.16907v2#S2.SS3)

For \(s=1,2\) the linear width upper bound is also sharp for pairs of loops, already because a homotopy includes its boundary loops and one may take loops with arbitrarily large Lipschitz constant. The superlinear lower bounds and finite-bar multiplicities above concern \(s\ge3\). This classification is for unipotent torus mapping tori; nilpotent groups with several independent base directions may have a different space of conjugate displacements.
