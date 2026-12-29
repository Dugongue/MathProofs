# A sign test in a family with only central stabilizers

This note concerns the $D=0$ case of [the kernel theorem](Kernel.md), with $r=m-1$, over $k=\mathbb F_q$. It gives a quantitative statement internal to this family. No density statement about the space of all cubes is intended.

Write
$$
 B_Q=\operatorname{Hom}(Q\otimes Q,Q)/
 \{(y,x)\mapsto\ell(y)x+\mu(x)y\},\qquad
 Z=U\otimes R\otimes B_Q.
$$
The shear parameters are independent by testing independent $y,x$. Hence $\dim B_Q=m^3-2m$. On writing $B=y\otimes\rho$ the class of $F$ modulo (2) in the kernel theorem is a vector $\beta$ in $Z$. Every vector occurs, and $\beta\ne0$ is exactly nonsplitting.

For $m\ge5$ define
$$
 b=m(m-1)(m^2-2m),\qquad a=2m^2+(m-1)^2.
$$
**Theorem.** Among all choices of $F$, a fraction at least $1-q^{a-b}$ give nonsplit cubes whose rational stabilizer consists exactly of the central triples $(uI,vI,uvI)$. If $\gcd(m,q-1)=1$, the determinant-one decision on every ordinarily equivalent pair from this family in arbitrary frames is given by $b_A=b_{A'}$ in the notation of the kernel theorem. In particular for $q=3$ and odd $m$ this recovers the sign even in the scalar-only case.

## Proof

The comparison equation in the kernel theorem identifies the action on the quotient as
$$
 P\otimes L\otimes S_{\rm bil},\qquad
 S_{\rm bil}[H]=[S H(S^{-1}-,S^{-1}-)] .
$$
The scalar triples on these three small spaces act trivially exactly for $P=uI,L=lI,S=vI$ with $ul=v$. They lift precisely to the stated central triples. In fact the off-diagonal parts are unique, by independence of the two shear parameters in each $U,R$ coordinate. It suffices to bound the union of fixed spaces of all other triples.

For an invertible operator $A$ over the algebraic closure let $e(A)$ be the maximum dimension of one eigenspace. For any invertible $C$,
$$
 e(A\otimes C)\le e(A)\dim C.
$$
Triangularize $C$ and solve a single eigenvector equation by back substitution. Each successive block admits at most $e(A)$ extra free coordinates. A nonscalar $A$ has $e(A)\le\dim A-1$.

If $P$ or $L$ is nonscalar, the fixed-space codimension on $Z$ is at least $(m-1)(m^3-2m)\ge b$. If $S$ is nonscalar, apply the same estimate before quotienting to the factor $S$ on $Q\otimes Q^*\otimes Q^*$. The codimension of every eigenspace there is at least $m^2$. On the quotient it is at least $m^2-2m$, since the rank of an operator minus a scalar drops by at most the dimension removed. Tensoring with the other two factors gives codimension at least $b$. A scalar triple outside the kernel fixes only zero.

The fixed-space bounds over the closure apply to rational dimensions as well. There are fewer than $q^a$ rational triples. The union therefore has at most $q^{a-b}|Z|$ elements, including zero. Every class has equally many representatives. The determinant assertion follows from (3) in the kernel theorem with $D=0$ and central correction. For a concrete negative comparison, rebase just one original mode by determinant $-1$ in odd characteristic. Every ordinary comparison to that new presentation then has ratio $-1$. This example applies to every nonsplit member over $\mathbb F_3$, regardless of its stabilizer size.
