# One unresolved matrix action under simultaneous near-minimum rank constraints

Let $k=\mathbb F_q$ with $q\ge4$ fixed. Let $\epsilon>0$ be any fixed constant. Use the comparison equation $hT(x,y)=T'(fx,gy)$. Write $R$ for ordinary tensor rank over $k$.

**Theorem.** The unrestricted reduction question from special-linear TI to ordinary TI over $k$ is equivalent, both for polynomial-time Turing and for polynomial-time many-one reductions, to the same question on the following simultaneous restrictions.

* Both tensors are concise $N$-cubes of geometric border rank $N$. They are multiplication tensors of smoothable commutative local algebras with identity, residue $k$, and socle dimension two. Their nilpotency indices are bounded in terms of the field alone.
* They satisfy $R\le 2N-1+N^\epsilon$. They have invertible contractions in the two argument modes and contraction rank at least $N-N^\epsilon$ in the third.
* For the two dual layers of [TwoLayers](TwoLayers.md), the remaining generic cokernel is a **single simple module** of dimension at most $N^\epsilon$. Its endomorphism action from the two arrows is the full matrix algebra.

The last assertion concerns a computable algebra of pairs intertwining two matrices, without the higher algebra constraints. It does not mean that every matrix in this algebra lifts to an actual comparison. For $q=3$ the proof still gives all assertions except the upper bound on ordinary tensor rank.

This sharpens the location of [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). [LowProduct](LowProduct.md) and [TwoSocle](TwoSocle.md) establish separate rank restrictions. Here they hold together. In characteristic two the [two-layer algorithm](TwoLayers.md) gives polynomial work with ordinary TI for logarithmic size of that simple factor, independently of the much larger dimensions on the other factors. The theorem does not extend the algorithm to a positive power.

## 1. Construction

Fix a monomial character $\chi$ of the three determinants of the original comparisons. Take $A,A'$ of dimension $n$ from [Smooth](Smooth.md). These are split-residue local algebras with $q-1\mid n$, nilpotency index bounded in terms of $q$, and a split smoothing. Determinants of their unital isomorphisms form the required set $S_\chi$. Write $J$ for the radical of $A$, $M=A^*$ with the dual regular action and $s_0\in M$ for the residue functional.

Form $B=A\oplus H$ with $H=M\oplus M$ a square-zero ideal, using the dual actions for multiplication. Write $s=(s_0,0)\in H$. Choose a positive multiple $m$ of $q-1$. Take
$$
              D=B\oplus X\oplus Y,\qquad
              X=\langle x_1,\ldots,x_m\rangle,\quad
              Y=\langle y_1,\ldots,y_m\rangle .
$$
Retain the unit and give $X,Y$ zero products with the radical of $B$. Among the added basis elements take just
$$
                     x_i^2=y_i,\qquad x_i y_i=s
                    \quad(1\le i\le m)
$$
and the commuted versions as nonzero products. Use identical choices for $D'$. These rules are associative since on each added direction they are powers through degree three, the common third power is killed by the radical, and the different directions have zero cross products. The radical of $D$ is $J\oplus H\oplus X\oplus Y$, of bounded nilpotency index. Indeed powers of the radical of $B$ at step $j\ge1$ are $J^j\oplus J^{j-1} H$ and the additional products end at degree three. The dimension is $N=3n+2m$.

The socle consists of the two residue functional lines. Indeed annihilating $H$ forces the $A$ component to vanish by faithfulness, and annihilating all $x_i$ forces both added components zero. In $H$ annihilation by $J$ gives exactly those lines.

## 2. Recovering the quotient

Consider the product form $P_\lambda(v,w)=\lambda(vw)$ on $D$. Write the restriction of $\lambda$ to $H$ as evaluation at a pair $a,b\in A$. The block between $A$ and $H$ has rank at most $n$ and its transpose kernel in $H$ is in the radical of the entire form. Thus its rank on $D$ is at most $N-n$.

If $a$ is a unit, then this bound is attained. Indeed a radical vector must have zero $A$ component by testing against $H$. Pairing the remainder against $X,Y$ then forces both added components to vanish since $\lambda(s)$ is the nonzero residue of $a$. This leaves exactly
$$
                   \{(f,g)\in H:af+bg=0\}
$$
of dimension $n$. In particular taking $(a,b)=(1,0),(1,1)$ gives two radicals spanning $H$. Every maximum-rank form has its entire radical inside $H$, by the dimension bound from that transpose kernel. Thus $H$ is recovered intrinsically as the sum of these radicals. The calculation also gives the same maximum over the algebraic closure.

Consequently unital isomorphisms preserve the following spaces and induce an isomorphism $\phi$ between the original quotients.
$$
             C=\operatorname{Ann}_D H=H\oplus X\oplus Y,
               \qquad D/C=A .
$$
The action on $H$ is semilinear relative to $\phi$ for the two dual regular actions. Its determinant is $(\det\phi)^{-2}$. To verify this, factor out the two inverse transposes of $\phi$. An $A$-linear automorphism of $H$ is then dual to one of the free module $A^2$. On the layers of $A^2$ its determinant is that of the same residual two-by-two matrix raised to the layer dimensions of $A$, hence to the total power $n$, giving one.

Moreover $C^2=Y\oplus ks$, $C^3=ks$. Multiplication gives a perfect pairing
$$
            C/(H+C^2)\ \times\ C^2/(C^2\cap H)\longrightarrow C^3
$$
with identity matrix in the displayed bases. If the multiplier on $s$ is $\alpha$, the product of the two determinants is $\alpha^m=1$. These two spaces account for the determinant of the action on $C/H$. Thus the determinant of the whole unital map is $(\det\phi)^{-1}$, with common filtration reorderings cancelling. Conversely lift any $\phi$ by its two inverse transposes on $H$ and identity on the added coordinates. This works since the residue functional is transported without scaling.

Unit multiplications on $D$ have determinant one by $q-1\mid N$. As in [Smooth, Section 4](Smooth.md), the three independent comparison determinants are therefore exactly
$$
                   \{(u^{-1},u^{-1},u^{-1}):u\in S_\chi\}.
$$
This gives the reduction assertions by the character conjunction there.

## 3. Two rank bounds on the same tensor

Compute the product in $B$ by schoolbook multiplication using $(3n)^2$ scalar products, including the product of the residues in a basis starting with the unit. Write the residues of the two inputs as $a,b\in k$. For each $i$ denote its two coordinate pairs in $X,Y$ by $(v,w)$ and $(v',w')$. The extra outputs at $x_i,y_i$ and the contribution at $s$ are the degree-one through degree-three coefficients of
$$
                  (a+v t+w t^2)(b+v't+w't^2).
$$
The constant coefficient is already available. Four further scalar products suffice for $q\ge4$. Evaluate at three distinct nonzero field elements and take the leading coefficient $ww'$. Together with the constant these determine the polynomial, by ordinary interpolation after subtracting the leading term. Hence
$$
                 R(D)\le 9n^2+4m=2N-1+(3n-1)^2 .
$$
Choose $m$ large enough, still polynomial in $n$ for fixed $\epsilon$, that $(3n-1)^2\le N^\epsilon$. This also gives $n\le N^\epsilon$ in the third contraction bound of Section 2. The only use of $q\ge4$ as opposed to $q>2$ was the interpolation.

We prove the geometric border rank statement by smoothing the algebras over the closure. First $B$ is smoothable. Its construction depends polynomially on the multiplication of $A$ by using the two transpose actions. When $A$ is split, $B$ is a product of three-dimensional local algebras with square-zero radical, smoothable by replacing each radical basis square zero by the parameter times that basis element, keeping the cross products zero. This proves the assertion by taking the limit for $A$.

Here is a direct verification that adding the cubic chains preserves smoothability. In a parameter $t$, keep $x_i^2=y_i$ and change the next two products to
$$
                   x_i y_i=t y_i+s,\qquad
                   y_i^2=t^2 y_i+t s .
$$
All other rules are unchanged. These are the associative rules $x_i^3=t x_i^2+s,\ x_i s=0$. For $t\ne0$,
$$
                  e_i=t^{-3}(t y_i+s)
$$
are pairwise orthogonal idempotents, with $x_i e_i=t e_i$. Each gives a one-dimensional factor. On the complement, with unit $1-\sum_i e_i$, the original radical of $B$ is unchanged and the new directions $x_i-t e_i$ have square $-s/t$ and zero cross products. These elements with the original radical and the new unit span the complement by dimension and independence in the given basis.

Such a square attachment is itself smoothable. For a new vector $v_i$ of square $c s$ and zero products with the other new vectors and the old radical, replace its square by $u v_i+c s$. For $u\ne0$ the vector $(u v_i+c s)/u^2$ is an idempotent splitting off one copy of the field. Doing so for every vector leaves exactly $B$ on the complement.

Taking closures twice gives the claim for $D$. Equivalently these are successive polynomial families of algebra laws whose general members lie in the closure of the split laws. This is a direct check on the shared direction $s$ in the multiplication tensor. For the distinction between shared indices and separate copies in tensor operations see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). As in [Smooth](Smooth.md), the split product has tensor rank $N$ and the unit guarantees all three flattening ranks are $N$ on the limit. This proves the border rank and concision assertions.

## 4. What remains in the second dual layer

We compute the parameter in [TwoLayers, Section 3](TwoLayers.md) for this construction. Set
$$
        U=J/J^2,\qquad V=\operatorname{Ann}_A J,\qquad g=\dim U .
$$
Write $R$ for the radical of $D$ in this section and $D^*$ for its dual regular module. The first dual layer $D^*/R D^*$ is identified with the dual of the two-dimensional socle. The second $R D^*/R^2 D^*$ identifies with the dual of $\operatorname{Ann}_D R^2/\operatorname{Ann}_D R$. These identifications follow by testing the dual action on the displayed ideals. In the chosen coordinates,
$$
 \begin{aligned}
   P=R/R^2 &\simeq U\oplus (V^*)^2\oplus X,\\
   S=R D^*/R^2 D^* &\simeq V^*\oplus U^2\oplus Y^* .
 \end{aligned}
$$
Indeed $R^2=J^2\oplus JH\oplus Y$ since $s_0\in JM$ by duality with $V\subseteq J$.
The annihilator of $R^2$ has $A$ component $V$ because annihilating $JH$ requires annihilating $J$ by faithfulness. Its two dual components annihilate $J^2$, giving $U^*$ in each after removing the socle. Its remaining part is $Y$ since $X$ pairs perfectly with $Y$ into $ks$.

The pencil from the dual top $(a,b)$ has the formula
$$
       D_{a,b}(u,f,h,x)=(af+bh,\ au,\ bu,\ ax)
$$
where $X$ and $Y^*$ use the paired coordinate bases. This follows at once by multiplying first-layer representatives by the representatives in the annihilator of $R^2$. Thus whenever $a\ne0$ the only cokernel is
$$
                U^2/\{(au,bu):u\in U\}\simeq U.
$$
Every endomorphism of $U$ applied on the first source summand and simultaneously on both copies of $U$ at the target, zero on the other components, intertwines both arrows. On this cokernel it induces the given endomorphism. Even over the algebraic closure the action is therefore simple of dimension $g$, with full matrix image. For example take $(a,b)=(1,0)$ over the base field. Since $g\le n\le N^\epsilon$, this proves the stated simple-module assertion.

In particular, in characteristic two it would suffice to handle this one type with large multiplicity in the pencil. The pencil itself carries no information on how the higher multiplication constraints select a subgroup of its available general linear transformations. The calculation above keeps those constraints in the original unital comparison throughout.

