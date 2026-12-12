# An explicit one-node triquadric for the companion construction

*Research draft. The local calculation here fixes every coefficient of the auxiliary K3 equation. Neither a genericity assumption nor a specialization theorem for Picard ranks is needed.*

## 1. The model

In $(\mathbb P^1)^3$ separately homogenize to degree $(2,2,2)$ the polynomial
$$
 F(x,y,z)+xyz/11,\qquad
 F=x^2+(y+2z)(y+z)+x^2y+y^2z+z^2x
       +x^2y^2+y^2z^2+z^2x^2+3x^2y^2z^2 .
$$

**Proposition.** Over $\overline{\mathbb Q}$ the only singularity is the ordinary node at the all-zero vertex. Each projection forgetting one coordinate is finite of degree two. Blowing up the node gives a K3 surface $S/\mathbb Q$ on whose exceptional curve $D$ the three deck involutions act in order as
$$
 -t,\qquad 1/t,\qquad 2/t
$$
in a single rational parametrization. The argument uses reduction at 11 to exclude singularities of the characteristic-zero equation. It does not assert good reduction there.

## 2. The boundary over the residue field

Consider the rational function $f=F/(xyz)$ on the product. Its denominator in homogeneous coordinates is the product of the six coordinate sections vanishing at zero or infinity. Work on the blowup of the zero vertex over $\mathbb Z_{11}$. The total boundary, including the exceptional divisor, is a relative simple normal crossings divisor. At the blown-up vertex the numerator vanishes to order two and the denominator to order three. After canceling the square of a local exceptional parameter we can therefore write
$$
 f=N/(r_1\cdots r_j)
$$
near any boundary point using the local equations $r_i$ of the boundary components through that point and absorbing units into $N$.

We claim that on every boundary stratum over $\overline{\mathbb F}_{11}$ the restricted numerator has smooth zero locus of codimension one or is nowhere zero. Here strata mean intersections of components with all other components removed.

On the exceptional plane the numerator cuts the conic $x^2+(y+2z)(y+z)=0$. This conic is nonsingular, avoids the coordinate vertices and meets the coordinate lines transversely. Indeed the three binary restrictions have discriminants $1,-8,-4$ in some order, and all pure-square coefficients are nonzero.

For the other strata let $(X,Y,Z)$ run over the cyclic permutations of $(x,y,z)$. Write $A$ for the coefficient of $X^2$ and $(a,b,c)$ for the three coefficients on $Y^2,YZ,Z^2$ in the initial quadratic. The possibilities are
$$
 A\in\{1,2\},\qquad
 (a,b,c)\in\{(1,3,2),(2,0,1),(1,0,1)\}.
$$

* At $X=0$ with $Y,Z$ units, divide by $Y^2Z^2$ and put $u=1/Z,v=1/Y$. The numerator becomes $au^2+buv+cv^2+u+1$. Four times its homogeneous matrix determinant is $4ac-b^2-c$, respectively $-3,7,3$. All are units at 11.
* At $X=\infty$ with $Y,Z$ units the numerator is $A+Y+Y^2+Z^2+3Y^2Z^2$. A singular zero would force $Y^2=-1/3$ by the $Z$ derivative and then $Y=1/3-A$ by the equation. This would give $(3A-1)^2+3=0$, whereas the two possible integers are $7,28$.
* With two coordinates zero and the third a unit, a pure square remains. With two infinite the equation is $1+3t^2=0$ in the remaining unit coordinate. With one zero and one infinite the equations are of the form $A+t^2=0$ or $A+t+t^2=0$ with $A=1,2$. All the indicated roots are simple. The seven vertices other than the blown-up one have nonzero numerator, by the pure squares, the pairwise fourth-degree terms and the coefficient three.

The same calculations hold for these strata in characteristic zero. In particular on the original boundary away from the zero vertex, any point of our surface lies on a stratum where the restricted equation has nonzero tangent derivative, since the $xyz/11$ section restricts identically to zero there. The zero vertex is an ordinary node by the tangent conic.

## 3. Excluding a torus singularity

Suppose a geometric singular point existed on the torus. Embed its field of definition into a finite extension of $\mathbb Q_{11}$ and specialize on the proper blown-up ambient variety. At the point we have $f=-1/11$ and $\mathrm df=0$. The negative valuation forces the specialization to lie on the boundary. Use the expression of §2 there with $j\ge1$, completing the $r_i$ to relative coordinates by parameters $s_l$. One may work in the ordinary coordinate charts of the blowup. The critical equations at the original point imply
$$
 r_i\,\partial_{r_i}N=N,\qquad \partial_{s_l}N=0 .
$$
All these functions are regular at the specialization and each $r_i$ reduces to zero. Thus $N$ and all its derivatives tangent to the stratum vanish after reduction. This contradicts §2.

## 4. No whole coordinate line

A whole $X$-line would have its two end coefficients and its middle coefficient zero for fixed $Y,Z$. Specialize the pair $Y,Z$ at 11 in the proper product of two projective lines. The end coefficients are the separate homogenizations of
$$
 L=aY^2+bYZ+cZ^2+Y^2Z+Y^2Z^2,\qquad
 U=A+Y+Y^2+Z^2+3Y^2Z^2 .
$$
Both must vanish modulo 11. If $Y$ or $Z$ reduces to zero, $L=0$ forces both to be zero and $U=A$ is nonzero. If both are infinite $L$ has value one. If just $Y$ is infinite we obtain $a+Z+Z^2=1+3Z^2=0$, impossible by the same $7,28$ test as in §2. If just $Z$ is infinite then $c+Y^2=1+3Y^2=0$, impossible for $c=1,2$.

Hence both $Y,Z$ are units. But the middle coefficient has the nonintegral term $YZ/11$ and all its other terms are integral. This contradiction proves the finiteness assertion in every direction.

## 5. Deck actions and the invariant subspace

The hypersurface is connected by its defining exact sequence and normal by the isolated singularity, hence geometrically integral. Its resolution is K3 by adjunction, the crepant resolution of the node and the same sequence for $H^1(\mathcal O)$. Each finite double projection has its quadratic exchange defined on the normal model and fixing the unique singularity. Hence the exchange lifts to $S$. On $D$ it acts by exchanging the roots of the tangent quadratic in the corresponding coordinate, since the coefficient of that pure square is nonzero.

To identify the three actions use the basis
$$
 \begin{pmatrix}-1&0\\0&1\end{pmatrix},\qquad
 \begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 \begin{pmatrix}0&2\\1&0\end{pmatrix}
$$
of trace-zero matrices. Negative determinant is the tangent quadratic. Its zero conic parametrizes nilpotent directions by their kernel lines. Conjugation by any of these invertible matrices fixes its own direction and negates the orthogonal plane, as seen by diagonalizing. Projectively this is the same as reflecting the corresponding coordinate in the quadratic form. The actions on kernel lines are therefore exactly the three stated in §1.

There is a useful rank-independent consequence. Let $\pi\colon S\to(\mathbb P^1)^2$ omit the first coordinate, $\tau$ its exchange and $H_2,H_3$ its two ruling classes. Then
$$
 \big(\operatorname{NS}(S_{\overline{\mathbb Q}})_{\mathbb Q}\big)^\tau
 \cap D^\perp=\langle H_2,H_3\rangle_{\mathbb Q}.
$$
Indeed on removing the image of $D$ the finite double cover satisfies the divisor identity $\pi^*\pi_*\xi=\xi+\tau^*\xi$, including ramification multiplicities. Globally the difference is supported on $D$. If $\xi$ is orthogonal to $D$ the difference has intersection zero with $D$, so vanishes since $D^2=-2$. Invariance then gives $2\xi=\pi^*\pi_*\xi$, as claimed.

In particular an automorphism preserving $D$ and carrying $H_2,H_3$ into this invariant subspace permutes their rays by isotropy and nefness, since $H_2H_3=2$. It permutes the classes themselves because integral lattice automorphisms preserve primitive generators, and each ruling class is primitive. For the latter, $h^0(H_i)=2$ by the hypersurface sequence and normality. A nontrivial division $H_i=mB$ with $m>1$ would yield two sections of $B$ by K3 Riemann–Roch and therefore at least $m+1$ independent sections of $H_i$. The stabilizer in question lies in a finite group. It preserves $n(H_2+H_3)-D$, ample for large $n$ by the finite projection on the singular model and relative ampleness of $-D$ on the resolution. A polarized K3 has finite automorphism group in characteristic zero by projective linear realization and vanishing of global vector fields.

## 6. A model with two specified primes of good reduction

For [the sixfold](Sixfold.md) use the following second equation, with the same convention on homogenization.
$$
\begin{aligned}
0={}&x^2+(y+2z)(y+z)\\
   &+221(x^2y+y^2z+z^2x+xyz/11)\\
   &+x^2y^2+y^2z^2+z^2x^2+223x^2y^2z^2 .
\end{aligned}
$$

The preceding proof over $\mathbb Q$ applies here. Indeed $221\equiv 1$ and $223\equiv 3$ modulo 11. After removing the term $221xyz/11$ the reduced numerator on the blown-up ambient space is unchanged. The critical value in §3 is now $-221/11$ and the middle coefficient in §4 still has negative valuation on units. For the characteristic-zero boundary, the determinant test at $X=0$ and the edge discriminants are still units at 11. At $X=\infty$ the necessary equation for singularity becomes $(223A-1)^2+223\cdot221^2=0$, again excluded by reduction to $7,28$. The vertices and tangent cone give the same tests. Thus all of §§1–5 apply with these changed coefficients.

**Good reduction.** The resolution of this second surface has good reduction at both 13 and 17. In either residue characteristic the equation becomes
$$
 x^2 L(y,z)+G(y,z)=0,\qquad
 L=1+y^2+z^2+2y^2z^2,\quad
 G=y^2+3yz+2z^2+y^2z^2 .
$$

On the torus $G=0$ is smooth by dividing by $y^2z^2$ and passing to reciprocal coordinates, which gives a nondegenerate binary quadratic plus one. On the finite axes the only zero is the node at the origin. At $y=\infty$ and $z=\infty$ the restrictions are $1+z^2$ and $2+y^2$ with simple roots, and the double infinity is off $G$. The curve $L=0$ is smooth. Its torus critical points would have $y^2=z^2=-1/2$, where $L=1/2$. Its edge equations are $1+t^2$ and $1+2t^2$ with simple roots and all corner values are nonzero.

The two curves meet only on the torus, by these edge restrictions. On the torus use étale coordinates $u=y/z$, $v=z^2$. Along $G=0$ one has $v=-(u+1)(u+2)/u^2$. Substituting in $u^2 L$ gives
$$
 u^4+9u^3+24u^2+21u+6 .
$$
Its discriminant is $-2943=-27\cdot109$ (the classical quartic invariants are $I=81$, $J=-1485$, with discriminant $(4I^3-J^2)/27$). Consequently all intersections are transverse in both characteristics.

For finite nonzero $x$ a singular point would require $L=G=0$ by differentiation in $x$, which transversality excludes by the remaining derivatives. At $x=\infty$ use smoothness of $L$, and at $x=0$ use the calculation for $G$. This leaves only the origin, with the original smooth projective tangent conic. In the blowup of the ambient space along the origin section, divide by the square of the exceptional parameter in each chart. Along the exceptional plane the resulting equation restricts to the smooth conic, giving a nonzero relative derivative there. Away from this plane the preceding smoothness tests apply. This gives the required smooth proper model.

**Arithmetic consequence.** At either prime the geometric Néron–Severi representation is unramified. For an auxiliary prime $\ell$ different from the residue characteristic, the Kummer sequence embeds the geometric divisor lattice tensored with $\mathbb Q_\ell$ into $H^2_{\mathrm{ét}}(S_{\overline{\mathbb Q}},\mathbb Q_\ell(1))$. Use smooth proper base change and unramifiedness of the twist. See also [Liedtke and Matsumoto on good reduction of K3 surfaces](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/9296E569F340B0BA56C0293FF6F5CCB3/S0010437X17007400a.pdf/good_reduction_of_k3_surfaces.pdf#page=6).

Thus the field fixed by the kernel of the lattice action is unramified at 13 and 17. Every quadratic subfield of $\mathbb Q(\sqrt{13},\sqrt{17})$ ramifies at one or both, giving disjointness. Locally $17\equiv4\bmod 13$, $13\equiv8^2\bmod 17$, and $17\equiv1\bmod8$. At every other odd prime one of the two units or their product is a square, and both are positive. This proves all the square-class requirements for the specific triple $13,17,221$.
