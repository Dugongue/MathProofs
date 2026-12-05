# Smooth hypersurfaces whose congruence models agree and integral counts do not

**Theorem.** There is one explicitly constructible polynomial family of affine hypersurfaces
\[
V\longrightarrow\mathbb A^2_{\mathbb Z}
\]
with parameters \(i,n\), which is smooth over \(\mathbb A^2_{\mathbb Q}\) and has nonempty geometrically integral fibres there. For every integer \(n\ge0\), the two fixed-format fibres \(V_{0,n},V_{1,n}\) satisfy the following.

- Both have integral points, real points, and \(\mathbb Z_p\)-points for every prime \(p\).
- They are isomorphic as schemes over \(\mathbb Q\) and over \(\widehat{\mathbb Z}\). In particular their reductions over every \(\mathbb Z/m\) are isomorphic by maps commuting with reduction. The isomorphisms on the ambient affine spaces use the same formulas for every \(n\).
- The fibre \(V_{1,n}\) has exactly one integral point. The fibre \(V_{0,n}\) has either one or countably infinitely many. Determining whether it has infinitely many is c.e.-complete. Determining equality of the two integral counts is co-c.e.-complete.

All coefficients and the ambient dimension are fixed once a polynomial for a c.e.-complete language has been fixed. Smoothness is asserted for the characteristic-zero family.

## 1. A scheme with an integral count discrepancy

Take the forms \(q_0,q_1\) and the matrices \(T,T_2\) of [IntegralExtensionCounts.md](IntegralExtensionCounts.md). Thus \(q_0\circ T=q_1\) over \(\mathbb Z[1/2]\) and \(q_0\circ T_2=q_1\) over \(\mathbb Z_2\), with both matrices of determinant \(1\). Take an integer polynomial \(P(n,\mathbf w)\) with c.e.-complete integral solvability on nonnegative \(n\). Let \(q_i=q_0+i(q_1-q_0)\) and use the following finite list \(f_j\) in variables \(x,y,\mathbf w,a,e\), where \(a\) is a free coordinate:
\[
e(e-1),\quad q_i(x,y)-e,\quad (1-e)a,\quad
(1-e)w_j\ \text{for each }j,\quad eP(n,\mathbf w).
\]
At an integral solution \(e=0\) or \(1\). In the first case positive definiteness forces \(x=y=0\) for the two values of \(i\) under consideration, and \(\mathbf w,a\) also vanish. This is a unique point. In the second case \(\mathbf w\) is a witness for \(P\), \(a\) is free, and \(q_i(x,y)=1\). The form \(q_1\) never represents \(1\) over \(\mathbb Z\), and \(q_0\) represents it exactly twice. These integral point sets have the advertised cardinalities. All equations depend on \(x,y\) through \(q_i\). Therefore the indicated change of basis preserves the entire list, before taking any quotient or counting any solutions.

## 2. An explicit finite étale curve model

Let \(E\) be the smooth projective elliptic curve \(Y^2=X^3+X\). Its affine rational point set is \(\{(0,0)\}\). One proof is the classical descent for a square plus a fourth power: if \(X=a/b>0\) is in lowest terms, then \(ab(a^2+b^2)\) must be a square integer. Its three factors are pairwise relatively prime, so \(a,b,a^2+b^2\) are each squares. The resulting equation \(A^4+B^4=C^2\) with \(A,B>0\) is impossible by Fermat's descent. Negative \(X\) makes \(X^3+X\) negative.

The function \(t=Y/(X+1)\) has a simple pole at infinity, where \(Y\) has pole order three and \(X\) pole order two. It also has simple poles at the two points above \(X=-1\), where \(Y\neq 0\) and \(X+1\) is a local parameter. Its finite affine graph is
\[
P_0(t,X)=X^3+X-t^2(X+1)^2=0.
\]
Indeed on that graph \(X+1\) is nowhere zero over \(\mathbb Q\), since \(P_0(t,-1)=-2\), and \(Y=t(X+1)\) reconstructs the curve, excluding the poles. The discriminant \(\Delta(t)\in\mathbb Z[t]\) of this monic cubic satisfies \(\Delta(0)=-4\neq0\). Restrict to \(D(\Delta)\) in the \(t\)-line. The cubic becomes a free finite étale algebra of rank three by the discriminant test.

Define the following polynomial by expanding and clearing the indicated denominators:
\[
Q(t,z)=4^3\Delta(t)^3 P_0\!\left(t,z+\frac14+\frac1{\Delta(t)}\right)
\in\mathbb Z[t,z].
\]
Over \(\mathbb Q\) it has no fibre on \(\Delta=0\), because its residue there is \(4^3\). Over \(D(\Delta)\) it gives exactly the same finite étale curve model after a translation. It has the unique rational point \(t=z=0\), for which the old coordinate is \(X=0\). In particular \(Q(0,0)=0\) as an integer identity.

## 3. The smooth family

Let
\[
h(u)=(u^2-13)(u^2-17)(u^2-221),\qquad
F=h(u)\left(u^2+\sum_j f_j^2\right),
\]
where the \(f_j\) are the equations of Section 1. Take the family \(V\) with equation \(Q(F,z)=0\). The monic polynomial \(F\) has degree eight in \(u\), for every specialization of the two parameters and of the other coordinates. Over \(\mathbb Q\), the family is finite étale over the open \(D(\Delta(F))\) in relative affine space in the coordinates other than \(z\). This open is smooth over the base, which proves the smoothness assertion.

For geometric integrality, specialize the parameters to any algebraically closed field \(K\) of characteristic zero. Write \(B\) for the domain of the open curve in Section 2. The fibre is equivalently the spectrum of
\[
B[x,y,\mathbf w,a,e,u]/(F-t).
\]
On the fraction field of \(B\), take the valuation at the simple pole of \(t\) at infinity. Extend it by the Gauss valuation to the rational function field in the indeterminates \(x,y,\mathbf w,a,e\). The coefficients of \(F\) have nonnegative valuation, its leading coefficient in \(u\) is \(1\), and the reversed degree-eight polynomial
\[
t^{-1}U^8(F(U^{-1})-t)
\]
has unit leading coefficient, every other coefficient in the valuation ideal, and constant coefficient of valuation one. It is Eisenstein. Thus \(F-t\) is irreducible over the indicated rational function field. The displayed quotient injects into the quotient over this fraction field, by its monic normal form in \(u\). It is a nonzero domain, proving geometric integrality and nonemptiness in every geometric fibre. This is the simple-pole argument for smooth arithmetical traces, specialized here to an explicit curve and a uniform monic expression. [Earlier smooth trace construction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/OverallProofCrossovers/Arithmetic.md)

At any rational point of \(V\), the curve forces \(F=z=0\). The polynomial \(h\) has no rational root, and a rational sum of squares vanishes precisely when each square vanishes. Hence \(u=0\), and every \(f_j=0\). Conversely these conditions give a point. The reconstruction appends the two coordinates \(u=z=0\), so it preserves integral points exactly. The required count profile follows from Section 1.

At every completion choose a root \(r\) of \(h\), set \(u=r,z=0\), and set the remaining affine coordinates to zero. For odd primes outside \(13,17\), one of the three radicands is a nonzero square modulo \(p\), because \(221=13\cdot17\). At \(13\) use \(17\equiv 4\), and at \(17\) use \(13\equiv 8^2\). Hensel lifting gives \(\mathbb Z_p\)-roots. At \(2\) use \(17\equiv1\bmod 8\), and at \(\mathbb R\) all the radicands are positive. These give the claimed local integral points. Finally \(F\) depends on \(x,y\) only through the displayed \(q_i\). Applying \(T\), or the single product of the integral local matrices \(T\) and \(T_2\), gives an actual polynomial change of coordinates for the two hypersurface equations over \(\mathbb Q\) and \(\widehat{\mathbb Z}\), respectively. Since the equations have integral coefficients, the latter map and its inverse reduce compatibly at every modulus, including primes of bad reduction. The base variable \(n\) is left unchanged.

