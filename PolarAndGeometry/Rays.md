# Two independent rank spectra on the two rays of one integral tensor line

The same family will have constant rank over every completion of the rationals and modulo every integer greater than one. Over suitable regular extensions of transcendence degree one, its two half-lines can have incomparable decision degrees. The values are unchanged even if the conversion is allowed an arbitrary returned direct summand.

## Statement and external dependence

For an order-three tensor $T$ over a commutative ring, use ordinary tensor rank, the minimum length of a sum of pure tensors. Let $\Delta_j=\sum_{a=1}^j e_a^{\otimes3}$. Given another order-three tensor $C$, put
$$
 \rho_C(T)=\min\{j : \Delta_j\oplus C\longrightarrow T\oplus C\},
$$
where the arrow means exact restriction by three linear maps over the ground ring. The zero auxiliary gives ordinary rank.

**Theorem (using Yan's arithmetic existence theorem).** There are fixed integers $r$ and fixed dimensions, an integral order-three tensor $T_0$ and one coordinate tensor $E$ such that $T(t)=T_0+tE$ has the following properties.

* Over $\mathbb R$, each $\mathbb Q_p$, each $\mathbb Z_p$ and each $\mathbb Z/m$ with $m>1$, $\rho_C(T(t))=r$ for every integer $t$ and every $C$.
* Given any two computably enumerable Turing degrees $\mathbf a,\mathbf b$, there is a computable Euclidean domain $R$ with every $R/mR$ canonically $\mathbb Z/m$, with computable formally real fraction field $K$ regular of transcendence degree one over $\mathbb Q$, on which the following holds. For every $t\ne0$, $\rho_C(T(t))$ is either $r$ or $r+1$, independently of $C$ and of the choice between $R$ and $K$. The two sets
$$
 \{t>0:\rho_C(T(t))=r\},\qquad
 \{t>0:\rho_C(T(-t))=r\}
$$
have degrees $\mathbf a$ and $\mathbf b$ respectively. In particular this assertion holds for ordinary tensor rank.

The arithmetic input is [Junmin Yan, *Cubic and Quartic Equations over Euclidean Domains with Prescribed Congruence Quotients*, main theorem and the displayed families in its proof](https://hexagonmath.org/2701.01429v1). We use that preprint as a hypothesis. We give the full reduction, including the single varying coordinate and uniform one-rank gap. Related general reductions are [H. Derksen, Matrix Completion and Tensor Rank](https://arxiv.org/abs/1302.2639), [Shitov](https://arxiv.org/abs/1611.01559) and the one-entry construction of [Ganz](https://hexagonmath.org/2612.02756v1).

## An arithmetic selector

Use the two fixed polynomials
$$
 A(t,x,y)=(t^2+22)^3(5x^3+9y^3+10)+12(t^2+82)^3(x+y+1)^3,\qquad
 B(t,x,y)=x^4-2(y^2+8)^2-t.
$$
Yan's theorem supplies $R,K$ as above with the following simultaneous properties. On either structure the positive-parameter solvability set of $A$ has degree $\mathbf a$, and that of $B$ has degree $\mathbf b$. Indeed the lower reductions on the computable sequences $r_i,p_i$ are given there, with the redundant variable in the cubic set to zero. The upper reductions use the full cubic problem and the smooth plane quartic problem respectively. For $t>0$ the quartic is smooth: at infinity the four roots are distinct, and in the affine chart a singularity would require $x=0$ and either $y=0$ or $y^2=-8$, giving $t=-128$ or $0$. We will use the field answers for the two polynomials. To make them apply even over the ring without assuming equality of integral and field local tests, homogenize each in $x,y$ with a third variable $z$, and require
$$
 hx+jy+kz=1 .
$$
A field point at infinity on either curve is impossible: for the cubic this follows from the absence of rational points on the Poonen curves used by Yan, since the points at infinity are algebraic and $K$ is regular. For the quartic it would imply a fourth root of two. Thus a nonzero projective solution over $K$ is equivalent to affine solubility there. Over the PID $R$ one can clear denominators and divide by the gcd to obtain a unimodular solution. Conversely any such solution over $R$ gives a projective point over $K$.

Let $D_A(t)$ be the sum of squares of the homogenized cubic, the error in the unimodularity equation and $t-\sum_{i=1}^4 u_i^2$. Form $D_B(-t)$ analogously with the quartic and fresh variables. Set
$$
 P=D_A(t)D_B(-t)(w^2-17)(w^2-89)(w^2-17\cdot89).
$$
Over $K$ the last three factors never vanish by regularity. Formal reality makes a sum of squares zero exactly when each summand is zero. By the four-square theorem, on the positive ray precisely the cubic branch can contribute and on the negative ray precisely the quartic branch can contribute. This works over $R$ as well. In contrast one of the last three factors has a root over every $\mathbb Z_p$. At odd primes away from 17 and 89 use the square classes of units and Hensel lifting. At 17 use $89\equiv4$, at 89 use quadratic reciprocity, and at 2 use $17\equiv1\bmod8$. Real solubility is immediate. This gives roots modulo every $m$ by the Chinese remainder theorem.

## Encoding the selector in a rank gap

Here are details ensuring only one entry varies. Use a fixed arithmetic circuit with a single register for $t$ and a final fresh register for $P$. Addition and multiplication suffice with signed integer constants. Form a partial matrix with anchor $I_3$ in its top left. Entries against the anchor prescribe individual coordinates of row and column vectors of length three. All other specified entries prescribe dot products. Over a field, completion of rank three is equivalent to satisfying these prescriptions by the Schur complement. Over any ring such vectors give a factorization of length three.

For each register of value $a$ introduce a row $(a,1,0)$ and a column $(1,-a,0)^T$ with mutual product zero. Here and below occurrences of variable entries start as separate blank positions. Only the leading coordinate of the register row is prescribed for a constant or for the input $t$, and the output register is left free at this stage. Synchronize copies by the following zero products, suppressing transposes.

* A row $(a,1,1)$ tested against $(1,-a,0)$ fixes its first coordinate. Testing that row against a new column $(1,0,-a)$ fixes the latter. Test a new row $(a,0,1)$ against this column.
* Test a row $(a,a,1)$ against $(1,0,-a)$ and the fixed column $(1,-1,0)$, then use that row to fix the column $(0,1,-a)$.
* A fresh row $(a,b,1)$ is now imposed by $(1,0,-a)$ and $(0,1,-b)$. A fresh column $(1,-c,-d)$ is imposed by rows $(c,1,0)$ and $(d,0,1)$. A zero at their intersection enforces $a=bc+d$. Use constants zero and one to implement the gates.

Finally test the output register row against a new column $(1,0,0)$ with required dot product zero. The input $t$ occurs as a prescribed entry only once. Regardless of solubility one can evaluate the circuit at arbitrary inputs and change just the last test entry of the resulting product to zero. Thus a completion of length at most four always exists.

If the partial matrix has $s$ blank positions, make a tensor with first slice the matrix with blanks zeroed, and $s$ other slices the corresponding matrix units. Set $r=s+3$. A completion of length $h$ gives a tensor decomposition of length $s+h$ over any ring, by using the unit slices also to correct the first slice. Over a field, in a decomposition of length $l$, the coefficient rows of the $s$ unit slices have full row rank by independence. Subtract their linear combination from the first coefficient row to kill $s$ pivot columns. The resulting first slice is a completion of rank at most $l-s$. This proves the exact gap, with the anchor giving the lower bound $r$ in all characteristics.

By [exact cancellation](Tensors.md) no returned direct summand changes this test over an infinite field. Over $R$ the upper bounds follow from the unimodular lifts or length-four construction. The lower bounds follow by extending any proposed conversion to $K$ and cancelling there. The same argument over $\mathbb Z_p$ uses $\mathbb Q_p$. Modulo $m$, reduce a proposed conversion at a prime divisor and extend to the algebraic closure of its residue field before cancelling. This proves the theorem.
