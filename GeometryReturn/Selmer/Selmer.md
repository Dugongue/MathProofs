# Seven independent cyclic cubic fields for Selmer's curve

**Scope.** The existence question for \(3x^3+4y^3+5z^3=0\) over a cyclic cubic extension was already answered by [Ronald van Luijk, introduction, page 2](https://pub.math.leidenuniv.nl/~luijkrmvan/cubics/cubics.pdf). He gives the lines in rows 1, 2 and 4 below. His Lemma 2.7, Proposition 2.9, Remark 2.10 and Example 2.13 supply the geometric framework. Here we give a short independent arithmetic certificate for **seven jointly linearly disjoint** cyclic cubic fields, an exhaustive computation through primitive line height one million, and a fixed-field distribution argument. Four rows extend the cited list. No priority claim is made. The certificate, distribution theorem and bounded computation are logically separate. The results do not show that infinitely many distinct fields occur.

## From a double plane back to seven number fields

For a primitive line \(ax+by+cz=0\), put \(X=a^3/3,\ Y=b^3/4,\ Z=c^3/5\). The oriented double plane has equation
\[
 s^2=3(4XY-(X+Y-Z)^2).
\]
The right side is symmetric in \(X,Y,Z\). For \(c\ne0\), direct expansion gives
\[
 f(t)=c^3(3t^3+4)-5(at+b)^3,\qquad
 \operatorname{disc} f=(180c^3)^2\,3(4XY-(X+Y-Z)^2).
\]
Indeed the four coefficients are \(3c^3-5a^3,-15a^2b,-15ab^2,4c^3-5b^3\). The same identity holds when the variables and their weights are cyclically permuted. The discriminant is a square precisely for cyclic cuts since the cubic is irreducible by Selmer's theorem. A zero coefficient precludes strict positivity, and by symmetry a positive right side forces \(XY,YZ,ZX>0\). We may thus take \(a,b,c>0\).

| \(a\) | \(b\) | \(c\) | \(s\) | \(p\) | shift |
|---:|---:|---:|---:|---:|---:|
|711|172|785|7252200|79|0|
|657|124|815|3626640|73|0|
|24309|79408|83315|81110926281600|37|0|
|4329|3988|2495|19880219880|997|1|
|50121|72412|88115|218647919951100|421|1|
|296739|112468|397565|610627112449200|307|2|
|334557|315664|541355|28089043128001440|109|1|

Each row satisfies the equation by integer substitution. For a direct check of irreducibility and independence, rotate \((a,b,c)\) and \((3,4,5)\) left by the indicated shift, calling the results \((A,B,C')\) and \((u,v,w)\). In each row \(p\mid A\), \(p\nmid uC'\) and \(p\) divides \(v(C')^3-wB^3\) exactly once. Thus the rotated polynomial \((C')^3(ut^3+v)-w(At+B)^3\) is Eisenstein at \(p\), so its root field is totally ramified there. In the original coordinates a point is
\[
 [t:1:-(at+b)/c],\qquad f(t)=0 .
\]
Rotating coordinates gives the same field since the two ratios are related by rational changes of coordinates on the same line. Irreducibility and square discriminant give Galois group \(A_3\).

In each row \(p\) divides none of the preceding \(180c s\). Hence every earlier field is unramified there. For clarity, a binary cubic with discriminant a unit at \(p>5\) has three distinct projective roots modulo \(p\) over a finite residue extension. They lift by Hensel's lemma in the two affine charts over an unramified extension. This argument also handles a nonunit leading coefficient. The compositum of the earlier fields remains unramified there. It intersects the new field trivially since the latter has prime degree. Induction proves that the compositum has degree \(3^7=2187\) and Galois group \((\mathbb Z/3)^7\). The seven row checks are implemented by `verify.py` with standard Python integers.

**Rank consequence.** The Jacobian of Selmer's curve has rank at least 14 over this compositum. Each field contributes at least two by the argument below. In rationalized Mordell–Weil groups the contributions form a direct sum. Indeed, summing over the subgroup fixing a given field multiplies its own summand by \(3^6\) and kills each other by the trace to \(\mathbb Q\).

## Exhaustive search via Eisenstein integers

**Computational result.** These seven lines are all cyclic cuts of primitive coefficient height \(\max(|a|,|b|,|c|)\le 10^6\). In particular the minimum is \(785\). Height here measures the rational line. It imposes no comparable lower bound on field conductors.

We justify the enumeration used for this finite computation. Let \(\omega^2+\omega+1=0\), \(\mathcal O=\mathbb Z[\omega]\) with norm \(N(x+y\omega)=x^2-xy+y^2\). This is norm-Euclidean by rounding both coefficients in the basis \(1,\omega\). Primes congruent to 2 modulo 3 are inert, those congruent to 1 split, as seen by reducing the defining polynomial. The prime 3 ramifies.

For any pair, e.g. \(Y,Z\), the double-plane identity gives
\[
 N\left(\frac{Y+Z-X+(s/3)\sqrt{-3}}2\right)=YZ.
\]
Thus at an inert prime the three valuations of \(X,Y,Z\) have the same parity. Moreover their minimum must be attained twice or more. Otherwise scale by a common rational factor to valuation minimum zero. Modulo an odd inert prime the right side of the double-plane equation would be \(-3\) times a nonzero square, impossible. At 2 it would be 5 modulo 8, also impossible, using the formula with \(Y,Z\) both even. At 3 a unique minimum likewise forces odd valuation of the right side.

At 2 the valuations are \(3v_2(a),3v_2(b)-2,3v_2(c)\). Primitivity and the repeated minimum force \(a,c\) odd and \(b\) even, with \(v_2(b)\) even by parity. At 5 they force \(a,b\) units and \(v_5(c)\) odd. At 3 the analogous minimum condition forces \(3\mid a,\ 3\nmid bc\). Hence write
\[
 a=3A,\quad b=4B,\quad c=5C,\qquad (X,Y,Z)=(9A^3,16B^3,25C^3).
\]
At every other inert prime a valuation is zero by primitivity, so all are even. Together these statements give even inert valuations for \(A,B,C\), precisely the positive integers represented by \(N\), with \(A\) prime to 10, \(B\) prime to 15 and \(C\) prime to 6.

**Enumeration lemma.** Under these conditions the square test is equivalent to
\[
 N\left((4\beta+5\gamma)/3\right)=A^3,\qquad
 N(\beta)=B^3,\quad N(\gamma)=C^3,\quad
 \beta\equiv\gamma\equiv 1\pmod{3\mathcal O}.
\]

To prove necessity, \(s\) is now integral, \(3\mid s\), and \(Y+Z-X,\ s/3\) have the same parity by the norm identity. Its displayed element lies in \(\mathcal O\) and has norm \(400 B^3 C^3\). Divide by 20 using inertness of 2 and 5. The resulting element of norm \(B^3 C^3\) factors as \(-\beta\bar\gamma\) of the indicated norms by unique factorization. At a split prime one simply assigns the required number of factors from either of the two primes above it, even if \(B,C\) share factors. At an inert prime the required exponents are forced. Taking traces gives \(N(4\beta+5\gamma)=9A^3\), so \(4\beta+5\gamma\in 3\mathcal O\) by ramification. Thus \(\beta\equiv\gamma\pmod{3\mathcal O}\), both units there. The six units of \(\mathcal O\) reduce bijectively onto these six residue units, and a simultaneous unit multiple normalizes both. Conversely \(-20\beta\bar\gamma\) has norm \(YZ\) and trace \(Y+Z-X\), which recovers the square condition. The branch value zero cannot occur on a rational line as a repeated root would be rational.

The accompanying `triangle.cpp` factors each integer \(B,C\). For a split prime of exponent \(k\) it generates all \(\pi^i\bar\pi^{3k-i}\), \(0\le i\le 3k\), finding \(\pi\) by \(4p=u^2+3v^2\). Inert primes of exponent \(k\) contribute the scalar \(p^{3k/2}\). After normalization the sign of the \(\omega\)-coefficient of \(\beta\) can be restricted to nonnegative by simultaneous conjugation. The code stores coordinates with offsets \(-1,+1\) respectively before division by 3 so their sum is exact. For each pair it looks up the norm modulo a power of two exceeding \(H/3\). Cubing on odd residues is bijective since the unit group has order a power of two. The recovered candidate is checked by integer equality and primitivity. For fixed \(\epsilon>0\) the number of pairs is \(O_\epsilon(H^{2+\epsilon})\) by the divisor bound applied to \(B^3,C^3\). This avoids a cubic scan in line height.

For \(H\le 10^6\) all coordinates in the final sum are bounded in absolute value by
\[
 \frac{2}{3\sqrt3}\left(4(250000)^{3/2}+5(200000)^{3/2}\right)<4\cdot10^8.
\]
The norm and intermediate products fit signed 64-bit arithmetic. During factor generation the partial norms are at most \(250000^3\), so those coordinates and products also fit.

Reproduction with a C++17 compiler and Python 3:

```text
g++ -std=c++17 -O3 triangle.cpp -o triangle
./triangle 1000000
python verify.py
```

The run used GCC 15.2 with native optimization. It gave 44,135 candidate \(A\)'s, 197,181 and 247,971 normalized representatives for \(B,C\), respectively, 48,895,169,751 pairs, and seven hits including multiplicity. The short certificate verifies the individual examples and independence alone. Completeness requires the enumeration.

## Beyond individual examples

Let \(C:3x^3+4y^3+5z^3=0\), \(h=\mathcal O_C(1)\), and \(E=\operatorname{Pic}^0(C)\). We use the classical facts that \(C(\mathbb Q)=\varnothing\) and \(E(\mathbb Q)=0\). Its Jacobian has the model \(X^3+Y^3=60Z^3\). In particular it has an automorphism of order three over \(\mathbb Q(\sqrt{-3})\) fixing the origin at infinity, obtained by scaling \(Z\). Its two nontrivial powers have the two primitive cubic roots of unity as derivatives, and are interchanged by complex conjugation.

**Fixed-field theorem.** Suppose \(K/\mathbb Q\) is cyclic cubic and \(P\in C(K)\). Then

* the cuts giving precisely \(K\) are dense among real lines meeting \(C\) in three distinct real points, and their oriented lifts are Zariski dense on the associated K3 surface,
* at any finite set of primes one can in addition approximate arbitrary points in some product of nonempty open subsets of the local line spaces, while retaining the real density,
* for \(r=\operatorname{rank}E(K)\), \(t=|E(K)_{\rm tors}|\), and \(R\) the determinant of the Gram matrix of the quadratic form \(\widehat h\) on a free basis, the number of these **unoriented** rational lines of primitive coefficient height at most \(H\) is
\[
 \frac{t\,\operatorname{vol}(B_r)}
 {3^{r/2+1}\sqrt R}(\log H)^{r/2}
 +O_K((\log H)^{(r-1)/2}),
\]
where \(B_r\) is the Euclidean unit ball and \(\widehat h\) is normalized for the divisor \([O]\). The real triples ordered by taking a point and its two successive conjugates, counting all three starting points, equidistribute for translated Haar probability on the torus of ordered real triples with divisor class \(h\).

**Proof.** Fix a generator \(\sigma\) and set \(D=\sigma P-P\). This is non-torsion. Indeed \(E(K)[3]=0\), since a nonzero finite 3-group with the action of a group of order three would have nonzero invariants by counting orbits. If \(D\) were torsion, choose \(T\) torsion with \(3T=D\). Then \((1+\sigma+\sigma^2)T=0\) since \(E(\mathbb Q)=0\), and \((1-\sigma)(2+\sigma)T=D\). This would make \(P+(2+\sigma)T\) rational. The same norm relation on \(E(K)\) makes the rationalized Mordell–Weil group a vector space over \(\mathbb Q(\zeta_3)\) with \(\sigma\) acting as \(\zeta_3\), so \(r\) is even and at least two.

For every \(Q\in C(K)\), the class of \(Q+\sigma Q+\sigma^2Q-h\) belongs to \(E(\mathbb Q)\), hence is zero. The three points are distinct and cut by a unique rational line, since all sections of \(h\) come from lines. Exactly three choices of \(Q\) give each line. Conversely a split real line with transverse intersections admits an ordered triple of this kind over the reals in the sense of the divisor-class condition. The space of such triples allowing coincidences is \(C(\mathbb R)^2\) by forgetting the uniquely determined third point. It is a torsor for \(E(\mathbb R)^2\), a real two-torus since \(E(\mathbb R)\) is connected by projection to \([X:Z]\). The pairs for \(P+nD\) move by \(n(D,\sigma D)\). No nonzero integer linear combination of these two coordinates is torsion by the vector-space description. Kronecker's theorem gives real density, also after restricting \(n\) to any arithmetic progression. Passing to lines yields the assertion on the transverse locus. Passing instead to cyclic orderings gives the two sheets of the oriented double plane there. Its smooth real locus contains a nonempty open subset so obtained, giving Zariski density on the resolution.

For a prime \(p\) put \(L_p=K\otimes\mathbb Q_p\) and take the kernel of the trace \(E(L_p)\to E(\mathbb Q_p)\). Near zero it is a two-dimensional analytic group, with logarithm the trace-zero subspace of \(L_p\) via an invariant differential over \(\mathbb Q\). The logarithm extends to the compact local group by taking multiples into the formal neighborhood and dividing. Its kernel is torsion. Write \(d=\log D\). If \(d,\sigma d\) are dependent over \(\mathbb Q_p\), then \(\sigma d=\lambda d\) with \(\lambda^2+\lambda+1=0\). The automorphism \(u\) above with derivative \(\lambda\) is then defined over \(\mathbb Q_p\). Thus \(\sigma D-uD\) is torsion locally and therefore algebraically, using any compatible embedding into \(\overline{\mathbb Q}_p\). Complex conjugation fixes the totally real field \(K\), so \(\sigma D-u^2D\) is also torsion. Subtraction contradicts the non-torsion of \(D\), since \(u-u^2\) is a nonzero isogeny.

Consequently, for a common positive integer \(M\) placing both generators in logarithm charts at all selected primes, the closure of \(M(\mathbb Z D+\mathbb Z\sigma D)\) contains a product of open neighborhoods of zero in those trace kernels by the Chinese remainder theorem. Translating by \(P\) imposes precisely the condition that the conjugate divisor have class \(h\). On the locus of distinct conjugates the map to lines is locally analytically invertible. Indeed after base change this is the finite étale ordering cover of the three simple intersection points, so its differential is an isomorphism over the local ground field as well. The initial triple is transverse at every place. For any prescribed finite precision the two integer coefficients can be chosen in congruence classes. Varying the first along the resulting progression gives simultaneous real density. This proves openness of the closure in the stated sense, without a claim of arbitrary local prescriptions.

Finally, three times the logarithmic line height is the sum of the three point heights for \(h\), up to \(O(1)\). To see this, the descent of the exterior tensor product of three copies of \(h\) to \(\operatorname{Sym}^3 C\) restricts on \(|h|\) to \(\mathcal O(3)\). Indeed a section cutting three distinct fixed points gives the sum of the three hyperplanes of divisors containing each point. The map \(\phi(Q)=[3Q-h]\) to \(E\) becomes multiplication by three after identifying the cubic with its Jacobian over the algebraic closure using a flex as origin, so \(\phi^*[O]\sim 9[O]\sim 3h\). Functoriality and additivity of heights give
\[
 \log H(\ell_Q)=h_h(Q)+O(1)=\tfrac13\widehat h(\phi(P)+3(Q-P))+O(1).
\]
Thus up to a bounded error in squared radius we count lattice points in a translated ellipsoid for \(3\widehat h\) of radius \(\sqrt{\log H}\). Counting fundamental cells, those crossing the boundary contribute \(O_K((\log H)^{(r-1)/2})\). Multiplying by \(t\) and dividing by three gives the formula. Translation by \(D\) changes only a boundary proportion tending to zero, hence any weak limit of the real triple measures is invariant under the dense rotation above. Haar probability is the unique such limit. \(\square\)

## References

* E. S. Selmer, “The Diophantine equation ax³ + by³ + cz³ = 0”, *Acta Mathematica* 85 (1951), 203–362. The Hasse principle counterexample.
* R. van Luijk, [“Cubic points on cubic curves and the Brauer–Manin obstruction for K3 surfaces”](https://pub.math.leidenuniv.nl/~luijkrmvan/cubics/cubics.pdf), introduction, Lemma 2.7, Remark 2.10 and Example 2.13. See also the [2007 Banff abstract](https://www.cecm.sfu.ca/~nbruin/banff2007/vanluijk.pdf).
* J. H. Silverman, [*The Arithmetic of Elliptic Curves*](https://doi.org/10.1007/978-0-387-09494-6), 2nd ed., Springer, 2009, Chapters IV, VII and VIII. Formal logarithms, local theory and heights.
* E. Kowalski, [*An Introduction to Probabilistic Number Theory*](https://people.math.ethz.ch/~kowalski/probabilistic-number-theory.pdf), discussion of the Weyl criterion and Kronecker equidistribution.
