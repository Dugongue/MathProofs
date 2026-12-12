# A two-dimensional socle already retains the full determinant problem

Let $k=\mathbb F_q$ be fixed, $q>2$. For an $N$-dimensional local algebra $B$ with residue $k$, the socle means $\operatorname{Ann}_B(\operatorname{rad} B)$. We use its multiplication as a three-tensor, allowing independent bases in the three spaces.

**Theorem.** The unrestricted reduction from special-linear TI to ordinary TI over $k$ is equivalent to the same reduction on the following class, both for polynomial-time Turing and for polynomial-time many-one reductions.

* The two inputs are concise cubes of geometric border rank equal to their side $N$. They are multiplication tensors of commutative associative unital local algebras with residue $k$ and **socle dimension exactly two**.
* In each of two modes there is an invertible contraction. In the third the maximum contraction rank is $N-n$, where $N=(2l+1)n$. This maximum is the same over $k$ and its algebraic closure.
* One can fix any $l\ge2$, or for any fixed $\epsilon>0$ choose $l$ growing polynomially so that $n\le N^\epsilon$. In particular the third maximum rank can be within $N^\epsilon$ of full.

This sharpens [Smooth](Smooth.md). There is a contrast with the one-dimensional socle case in [Frobenius](Frobenius.md), where the desired reduction holds in characteristic two. Section 5 explains that this positive result covers **all** cubes of minimum border rank admitting invertible contractions in each of the three modes in characteristic two, even when these contractions are only known to exist over the algebraic closure. The question is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The equivalence above leaves the unrestricted direction open.

## 1. Two dual modules of different lengths

Use a pair $A,A'$ of dimension $n$ from [Smooth](Smooth.md), for any one desired character of the three original comparison determinants. We recall the properties needed here.

1. The algebras are local commutative associative with identity and residue $k$, and $q-1\mid n$. They have split smoothings. Their socles have dimension greater than one, since in (2) there the last copy of the large space $K$ is annihilated by the maximal ideal.
2. The determinants of unital isomorphisms $A\to A'$ are exactly the set $S_\chi$ of values of the chosen character on the original comparisons.

For an algebra $C$ let $C^*$ mean its $k$-dual with action $(c f)(v)=f(cv)$. Form
$$
                 C=A[t]/t^l,\quad M=C^*\oplus A^*,\quad
                 B=C\oplus M .
$$
The last module uses the projection $\pi:C\to A$ setting $t=0$. Use the square-zero extension law
$$
                  (c,x)(d,y)=(cd,cy+dx).
$$
Use the same fixed order on both sides, with dual bases where appropriate. These are local algebras since the new ideal is nilpotent and $C$ is local. An element of the socle must have $C$-part zero by faithfulness of $C^*$. In each dual summand the annihilator of the radical is the dual of the residue, a line. This gives dimension two.

The construction has a natural lift of an isomorphism $\phi:A\to A'$. Apply $\phi$ coefficientwise on $C$, then use the inverse transposes of that map and of $\phi$ on the two duals. The determinant is $(\det\phi)^{-1}$. We must show that **every** isomorphism has this form at the determinant level, even if the displayed summands are mixed.

## 2. An intrinsic quotient from maximum-rank contractions

For $\lambda\in B^*$ let $P_\lambda(x,y)=\lambda(xy)$. In the decomposition $C\oplus M$ its matrix has a zero $M,M$ block, so rank is at most $2ln=N-n$. Write the restriction of $\lambda$ to $M$ as evaluation at $(u,v)\in C\oplus A$.

The cross block is the map $C\to C\oplus A$ given by $c\mapsto(cu,\pi(c)v)$. Full rank $ln$ of this block is necessary and sufficient for $P_\lambda$ to have rank $2ln$. Indeed its transpose kernel in $M$ is always in the radical, and for an injective cross map this is the whole radical. If $u$ is a unit the map is injective. If $u$ is not, $t^{l-1}$ times any nonzero socle vector of $A$ lies in its kernel. This also works over the algebraic closure since the original radical stays nilpotent with one-dimensional residue quotient.

Take the sum $H$ of the radicals of all maximum-rank forms $P_\lambda$. We have
$$
          H=\pi^*(A^*)\oplus A^*\subseteq M,\qquad
          I=\operatorname{Ann}_B H=tC\oplus M,\qquad B/I=A .
                    \tag{1}
$$
In fact a radical for unit $u$ consists of $(f,g)\in M$ with $uf+\pi^*(vg)=0$. Thus it lies in the indicated sum, and the choices $u=1,\ v=0,1$ suffice to span it. Faithfulness of the dual of $A$ over $A$ proves the annihilator assertion. This recovers the original algebra as a quotient under every unital isomorphism without assuming any splitting is respected.

## 3. Determinants on the powers of the annihilator

Given a comparison of algebras $B\to B'$, compose with the inverse natural lift of its induced quotient isomorphism. We may now consider just an automorphism acting trivially on $B/I$. It acts $A$-linearly on each $I^j/I^{j+1}$. For $2\le j\le l$ the product law gives
$$
            I^j=t^j C\oplus t^{j-1} C^*,\qquad I^{l+1}=0 .
$$
Thus we have the following layers.

$$
       I^j/I^{j+1}\ \simeq\
          \begin{cases}
               A\oplus A^*\oplus A^*,&j=1,\\
               A\oplus A^*,&1<j<l,\\
               A^*,&j=l .
          \end{cases}
$$
Here $C^*$ has $l$ copies of $A^*$ with $t$ shifting the copies in reverse order.

Every $A$-linear automorphism of a sum of copies of $A$ and $A^*$ has determinant one. For a direct proof the endomorphism rings of the two individual modules are both $A$ by regularity and duality. Hence both are indecomposable, and they are nonisomorphic since their socle dimensions differ. Any composite between the two and back is a nonunit, for an invertible composite would give an isomorphism by equal dimensions. In a block matrix of an automorphism use the first column and the first row of the inverse. The sum of their composites is the identity in a local endomorphism ring, so some term is a unit, providing an invertible block between like copies. Permute like copies to make it a pivot. This has determinant $(-1)^n=1$ if a swap is needed, by $q-1\mid n$. Block row and column additions eliminate the other entries of its row and column without determinant cost. Each individual pivot is multiplication by a unit of $A$ or its dual action. Its determinant is the $n$th power of the residue, hence one. Induction proves the assertion.

Multiplying over the layers gives determinant one on the kernel of the quotient action. Consequently the determinants of all $B\to B'$ isomorphisms are precisely $\{s^{-1}:s\in S_\chi\}$. As $q-1\mid N$, unit multiplications in $B$ also have determinant one. By [Smooth, Section 4](Smooth.md) the complete set for independent tensor comparisons is
$$
                     \{(s^{-1},s^{-1},s^{-1}):s\in S_\chi\}.
$$
The same conjunction of character tests and the same compilation of a fixed number of ordinary instances as there prove both reduction assertions once the border rank is verified.

## 4. Smoothability

We check the limit over the algebraic closure. In the construction of $C$ replace $t^l$ by
$$
                       \prod_{i=0}^{l-1}(t-\lambda_i)
$$
where $\lambda_0=0$ and the other roots vary. Use the same power bases and dual bases. Evaluation at zero still defines $\pi$. All structure constants of $B$ are polynomial in those of $A$ and the parameters, since reduction is by a monic polynomial and the actions on duals use transposes. Therefore it suffices to check the split case $A=k^n$ after scalar extension and distinct roots. Indeed the original $A$ is a limit of split algebras of that size by [Smooth, Section 3](Smooth.md), and distinct roots are dense in the parameter space fixing the first root. Polynomial maps send a closure into the closure of the image. This is the step requiring regularity of the construction through the degeneration. For context on varying bases and tensor operations see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).

In the split case $C$ is a product of $ln$ copies of the field. The first dual adds one square-zero direction at each point, and the second dual adds a further one at the $n$ points with root zero. The algebra is a product of algebras with basis $1,x_1,\ldots,x_r$ with zero products among the $x_i$, where $r=1$ or $2$. These are limits of split algebras by using $x_i^2=u x_i$ and $x_i x_j=0$ for distinct indices, then sending $u$ to zero. This proves that $B$ too lies in the closure of the split products. The diagonal tensor has rank $N$, and the identity forces all flattenings to have rank $N$ at the limit. The geometric border rank is exactly $N$.

## 5. The endpoint with three invertible contractions

Let $T:X\times Y\to Z$ be a concise $N$-cube over $k$ with geometric border rank $N$. Suppose there exists a rank-$N$ contraction in each mode over the algebraic closure. These are the three genericity conditions in the language of [Jelisiejew, Landsberg and Pal, *Concise tensors of minimal border rank*](https://arxiv.org/abs/2205.05713). We give a short field-independent descent proof using the centroid, also called the 111-algebra with the appropriate duals.

The centroid has dimension at least $N$. Indeed over the closure the tensor lies in the closure of the diagonal orbit. Sums of $N$ pure tensors with all three lists of factors bases are dense among sums of $N$ pure tensors by polynomial parametrization. On that orbit the centroid has dimension $N$, and the linear equations for the centroid can only increase their kernel dimension in a limit.

Work first over the algebraic closure. Choose $x_0,y_0$ such that $T(x_0,-)$ and $T(-,y_0)$ are isomorphisms. For a centroid triple $(a,b,c)$,
$$
                  T(ax_0,y)=T(x_0,by)=cT(x_0,y).
$$
If $ax_0=0$ then $b=c=0$ and concision gives $a=0$. Thus evaluation at $x_0$ is injective into $X$, hence an isomorphism. The same holds at $y_0$, and evaluation on $T(x_0,y_0)$ likewise by invertibility. The centroid is a commutative algebra. For two triples move their actions to opposite inputs in
$$
       cc'T(x,y)=T(ax,b'y)=c'cT(x,y).
$$
Spanning gives $cc'=c'c$ and moving products to either input gives the centroid triple of componentwise products. The evaluations now identify $T$ with multiplication. The third contraction is a perfect product pairing, so the algebra is Frobenius.

The centroid equations commute with scalar extension and the algebra identities descend. Each of the three original modules is free of rank one over this algebra already over $k$. Indeed in a local factor with maximal ideal $J$ the dimension of the quotient by $J$ times the module equals the dimension of the residue field over $k$, since after extending scalars this dimension equality holds by the regular-module description. The generator argument of [Frobenius, Section 1](Frobenius.md) applies. Likewise the annihilator of the extended ideal $J$ in that factor has this dimension by orthogonality for the perfect pairing after extension. Computing the annihilator commutes with extending scalars, so the socle over the residue field has dimension one. Thus the algorithm there applies over $k$ without any supplied contractions or extension-field queries. It is polynomial with ordinary TI decisions in characteristic two, and under the diagonal dimension bound there in odd characteristic.

This proof in fact only uses the centroid dimension lower bound together with the invertible contractions and concision. The construction of Sections 1–4 shows why weakening the third rank condition to a deficit even as small as $N^\epsilon$ would have consequences for the unrestricted problem.

