# A gap between absence and spanning of rank-one matrices

*Written proof for review. No formal verification or priority claim.*

We prove a promise reduction for symmetric matrix spaces, strengthening the rank-one basis property used by [D. Ganz, Chapters 3–5](https://hexagonmath.org/pdf/2612.02001v1). The new feature is that the negative spaces contain **no** nonzero rank-one matrix. This concerns the rank-one locus inside the slice space. It does not imply a fixed relative gap between two border ranks.

**Lemma.** Given a nonempty simple graph $G$, one can construct a rational symmetric matrix space $L$ in deterministic polynomial bit time with these alternatives.

* If $G$ has a proper three-coloring, $L$ has a basis over the rationals consisting of matrices $w w^{\mathsf{T}}$ for zero-one vectors $w$.
* Otherwise $L$ after extension to the complex numbers contains no nonzero matrix of rank one.

## Coordinates and equations

Take a homogenizing coordinate $t$ and five copies of the graph. Each copy $i$ has two selector bits $a_i,b_i$. A permitted selector pattern is any binary vector of length ten and weight six. In copy $i$, each graph vertex gives a part $P$ with five symbols, three genuine colors and two dummy symbols $D_0,D_1$. Write $x_{P,s}$ for the indicator of symbol $s$ in $P$.

Use all these coordinates as both row and column indices. Interpret each quadratic monomial $u v$ in the coordinates as the corresponding entry of a symmetric matrix, without a factor of two. Let $L$ be the common kernel of the following linear conditions in those entries.

1. For every coordinate $z$ other than $t$ impose $z^2=t z$. Multiply each linear equation $\sum_s x_{P,s}=t$ and $\sum_i(a_i+b_i)=6t$ by every coordinate and impose every resulting quadratic equation.
2. Set to zero the products of different symbols in one part and the products for equal genuine colors on adjacent vertices of the same copy. In copy $i$ set $a_i x_{P,D_0}=b_i x_{P,D_1}=0$.
3. Impose all homogeneous quadratics in $t$ and the ten selector coordinates that vanish on the permitted patterns at $t=1$. A basis of these equations is obtained once and for all from a constant-size evaluation matrix.

These constraints use only polynomially many coefficients of bounded bit size after the fixed selector equations are chosen. Kernel bases can be found by rational linear algebra in polynomial bit time, with the usual determinant bounds on bit lengths.

Every nonzero symmetric matrix of rank one over the complex numbers is a square of a vector. The Boolean equations imply that its $t$ coordinate is nonzero. Scale to $t=1$. A weight-six pattern must activate both bits of at least one copy. In that copy both dummy symbols are forbidden, so the chosen symbols give a proper coloring. This proves the negative assertion.

## Spanning in the positive case

Fix one coloring. Every permitted pattern can be realized, since all five copies can use the fixed coloring. A copy with its bits not both on can instead use any allowed dummy at every vertex.

Take a rational homogeneous quadratic $q$ vanishing at all valid binary assignments at $t=1$. We show that it is a linear combination of the imposed equations. All reductions below are in their linear span in degree two.

First consider distinct parts $P,Q$ and the coefficients $c(s,w)$ of their products in $q$. Set both bits of each of their copies to zero. This is possible since at least six other bits remain. In those copies take all other parts to be dummy, and in remaining copies use the fixed coloring. For every compatible pair $(s,w)$, switching independently between $s,D_0$ and $w,D_0$ gives four valid assignments. Their mixed difference yields

$$
c(s,w)=c(s,D_0)+c(D_0,w)-c(D_0,D_0).
$$

Incompatible products are already zero. By the part-sum equations multiplied by symbol coordinates, the entire interaction of these parts therefore reduces to terms $t x_{P,s}$ and $t x_{Q,w}$ and a multiple of $t^2$. After all pairs are treated, the same-part and Boolean equations leave

$$
q=q_0(t,a,b)+\sum_{P,s}x_{P,s}\ell_{P,s}(t,a,b)
$$

modulo the equations, where each $\ell$ is linear and $q_0$ is quadratic.

Fix part $P$ in copy $i$ and one reference genuine color $c$. For a genuine color $s$, the difference $\ell_{P,s}-\ell_{P,c}$ vanishes at every pattern with local status $00,01,10$. Indeed one can switch the symbol in $P$ while keeping all other parts of its copy at an allowed dummy. Other copies can use the fixed coloring.

At status $00$ the remaining eight bits range over the entire weight-six layer. Comparing patterns differing by a swap shows that their eight coefficients in the difference are equal. Subtracting a multiple of the total-weight equation leaves only terms in $t,a_i,b_i$. The statuses $00,01,10$ force all three coefficients to vanish. For $s=D_0$ the same argument at $00,01$ leaves only a multiple of $a_i$, which is killed upon multiplication by $x_{P,D_0}$. For $s=D_1$ use $00,10$ and the corresponding equation for $b_i$.

Thus the contribution of $P$ reduces to $t\ell_{P,c}$ by the part sum. The entire quadratic now depends only on $t$ and the selector coordinates. It vanishes on all permitted patterns, so it belongs to the third group of equations.

The annihilator of the squares of the valid assignments is exactly the imposed equation space under the coefficient-entry pairing. Taking annihilators again proves the spanning assertion, and a basis can be selected from this finite spanning set. $\square$
