# Completing nearly maximal equiangular systems

A line is represented by the orthogonal projector $P=uu^*$ of a unit vector. We work over $\mathbb F=\mathbb R$ or $\mathbb C$, with real trace pairing on symmetric or Hermitian matrices. Then $\operatorname{tr}(P_iP_j)=|u_i^*u_j|^2$. Put
$$
 \begin{array}{c|cc}
 &N&\beta\\ \hline
 \mathbb R & d(d+1)/2&1/(d+2)\\
 \mathbb C & d^2&1/(d+1).
 \end{array}
$$
Here $d\ge2$. In the complex case a family of $N$ lines of squared overlap $\beta$ is a symmetric informationally complete system, or SIC. We ask when missing lines can be recovered from the others. The answer uses a residual operator whose rank is bounded from **both** sides.

## 1. The residual and the completion theorem

Suppose $N-k$ lines have pairwise squared overlap $\beta$, where $1\le k\le N$. Let
$$
 S=\frac Nd I-\sum_{i=1}^{N-k}P_i,\qquad r=\operatorname{rank}S .
$$

**Theorem 1.** One always has
$$
 S\ge0,\qquad
 \frac{k}{1+(k-1)\beta}\le r\le k.
$$
If $r=k$, a completion by $k$ more lines exists and is unique up to reordering. In particular this holds whenever $(k-1)^2\beta<1$. If $r\le2$, a completion also exists, without the uniqueness assertion. Thus every system missing at most three lines can be completed. For example, in complex dimension $d\ge4$, any $d^2-3$ such lines force the remaining three uniquely.

The squared overlap hypothesis is essential to the statement. The theorem makes no assumption that a full system is known in the given dimension.

**Step 1. A completion by matrices.** In either case the real space of self-adjoint matrices has dimension $N$. Subtract $I/d$ from each known projector. The centered matrices are in the traceless hyperplane and have the Gram data of a regular simplex with $N$ vertices, squared norm $1-1/d$ and off-diagonal inner product $\beta-1/d=-(1-1/d)/(N-1)$. Extend these to a full simplex. Indeed take a fixed model simplex and extend the isometry on the span of the matched vertices to an orthogonal map of the hyperplane. Add back $I/d$. Call the additional matrices $A_1,\ldots,A_k$. They are self-adjoint of trace one and squared norm one, but their ranks are as yet unknown.

Write $B_1,\ldots,B_N$ for the entire collection. Then
$$
 \sum_i B_i=\frac Nd I,\qquad
 \sum_i\operatorname{tr}(B_iX)B_i
 =(1-\beta)X+\frac{N/d-(1-\beta)}{d}\operatorname{tr}(X)I .
$$
The first equation follows by centering. The second holds on traceless matrices because the centered simplex Gram matrix is $(1-\beta)(I_N-\mathbf1\mathbf1^{\mathsf T}/N)$, and on the identity by the first equation.

Consequently the additional matrices satisfy
$$
 \sum_j (x^*A_j y)(z^* A_j w)
 =
 \sum_j (x^*A_j w)(z^* A_j y) . \tag{1}
$$
Indeed apply the second identity to $X=wz^*$, then pair with $x,y$. Over $\mathbb C$ extend complex linearly to all matrices, since self-adjoint matrices span them. Both terms $(x^*w)(z^*y)$ and $(x^*y)(z^*w)$ have coefficient $1-\beta$. Over $\mathbb R$ take the symmetric part of $wz^*$ instead. The three pairings of the four vectors all have coefficient $(1-\beta)/2$. Both expressions are unchanged when $y,w$ are exchanged. Each known rank-one projector satisfies (1) by itself, so subtract their contributions.


**Step 2. Positivity and the rank lower bound.** In (1) let $y=z$ run through an orthonormal basis and sum. Since each $A_j$ has trace one, this gives
$$
 S=\sum_j A_j=\sum_j A_j^2\ge0.
$$
Every vector in the kernel of $S$ is therefore killed by every $A_j$. They are all supported on $H=\operatorname{im} S$. Furthermore
$$
 \operatorname{tr}S=k,\qquad \operatorname{tr}(S^2)=k+k(k-1)\beta .
$$
Cauchy–Schwarz on the nonzero eigenvalues gives the stated lower bound. It exceeds $k-1$ if $(k-1)^2\beta<1$.

**Step 3. A rank lemma.** On $H$ set $D_j=S^{-1/2}A_j S^{-1/2}$. These matrices sum to the identity and satisfy (1) with $D_j$ in place of $A_j$, by substituting $S^{-1/2}$ times each argument. We now use only these two properties and self-adjointness.

For $x\in H$ put
$$
 L_x:H\longrightarrow\mathbb F^k,\qquad L_x y=(x^*D_j y)_j .
$$
Thus $L_x^{\mathsf T}L_z=L_z^{\mathsf T} L_x$, with ordinary transpose in both fields. Pick $x$ maximizing $\operatorname{rank}L_x$. For any $y\in\ker L_x$ we claim $L_y y\in\operatorname{im}L_x$. Indeed, $\operatorname{rank}(L_x+tL_y)\le\operatorname{rank}L_x$ for real $t$. In bases reducing $L_x$ to a leading identity block and zeros elsewhere, the linear terms in all minors bordering this block force the bottom right block of $L_y$ to vanish. This says exactly that $L_y$ takes $\ker L_x$ into $\operatorname{im}L_x$.

But for every $v$,
$$
 (L_x v)^{\mathsf T} L_y y=(L_x y)^{\mathsf T}L_y v=0.
$$
Hence $L_y y$ is orthogonal to itself for the bilinear dot product. Its entries are real by self-adjointness, so it vanishes. As their sum is $\|y\|^2$, we have $y=0$. This proves $r\le k$.

**Step 4. Simultaneous diagonalization at equality.** Suppose $r=k$. Then $L_x$ is invertible. For $z\in H$ let $C_z=L_z L_x^{-1}$. The symmetry of $L_z^{\mathsf T}L_w$ gives
$$
 C_z^{\mathsf T} C_w=C_w^{\mathsf T} C_z.
$$
Since $C_x=I$, the $C_z$ are symmetric and commute. To transfer commutativity back to the $D_j$, observe that $\mathbf1^{\mathsf T}L_z=z^*$. For the $j$th standard vector $e_j$ take $w_j^*=e_j^{\mathsf T} L_x$. Thus $\mathbf1^{\mathsf T}C_{w_j}=e_j^{\mathsf T}$. Now
$$
 z^*D_j L_x^{-1}=e_j^{\mathsf T} C_z
 =\mathbf1^{\mathsf T}C_{w_j}C_z
 =\mathbf1^{\mathsf T}C_z C_{w_j}
 =z^* L_x^{-1}C_{w_j}.
$$
Consequently $D_j=L_x^{-1}C_{w_j} L_x$. The $D_j$ commute, and being self-adjoint have a common orthonormal eigenbasis $f_a$.

**Step 5. Recovering the missing lines.** Let $v_a=(f_a^*D_j f_a)_j\in\mathbb R^k$. Each row sums to one. Distinct rows are orthogonal by (1), applied with $x=y=f_a$, $z=w=f_b$, since all mixed entries vanish. Write $O$ for the real orthogonal matrix with rows $v_a/\|v_a\|$. Then
$$
 Q_a=\sum_j O_{aj}A_j=\|v_a\|S^{1/2}f_a f_a^*S^{1/2}
$$
is positive of rank one. Its trace $\tau_a$ is the row sum of $O$. The Gram matrix of the $Q_a$ is
$$
 (1-\beta)I_k+\beta\tau\tau^{\mathsf T}.
$$
Each diagonal entry is also $\tau_a^2$, so positivity forces $\tau_a=1$. Thus the $Q_a$ are projectors with the correct mutual overlaps and $\operatorname{tr}(P_iQ_a)=\beta$.

The space
$$
 V=\{X=X^*\mid \operatorname{tr}(P_i X)=\beta\operatorname{tr}(X)
                  \text{ for all known }i\}
$$
has real dimension $k$. Indeed, the defining functionals evaluated on known projectors give $(1-\beta)I_{N-k}$. Thus $V$ is spanned by the $k$ linearly independent $A_j$. In particular, every possible new projector is supported on $H$. When $r=k$, congruence by $S^{-1/2}$ on $H$ takes $V$ onto the full real diagonal space in the basis $f_a$. There are only $k$ positive rank-one rays in that space. The trace condition therefore makes the completion unique up to ordering.

Finally, for $r\le2$, trace one and squared norm one force each $A_j$ to have rank one, since in dimension two the product of the two eigenvalues must vanish. This finishes the theorem.

## 2. A residual intersection criterion

In all ranks, the space $V$ and $S$ can be determined from the given lines alone. The complete set of one-line extensions is
$$
 \mathcal E=\{X\in V : \operatorname{tr}X=1,\ \text{all order-two minors of }X|_H\text{ vanish}\}.
$$
Indeed the support assertion above applies to every element of $V$. The minors enforce rank at most one, and the trace gives a positive projector. This reduces the search to a real affine space of dimension $k-1$, even in complex dimension $d$.

If $(k-2)^2\beta<1$ and $k\ge2$, **a single point of $\mathcal E$ suffices** for a full completion. Each point belongs to exactly one unordered completion, by applying Theorem 1 after adjoining it. Hence $\mathcal E$ is a disjoint union of blocks of $k$ points. Two distinct points belong to the same block precisely when their trace pairing equals $\beta$. For the converse here one adjoins both and uses Theorem 1 on the remaining $k-2$ positions if any.

For arbitrary $k$, all ordered completions are obtained by taking
$$
 O\in O(k,\mathbb R),\qquad O\mathbf1=\mathbf1,
 \qquad \text{all order-two minors of }
 \left.\left(\sum_j O_{aj} A_j\right)\right|_H
 \text{ vanish for every }a.
$$
Sufficiency follows from the Gram matrix and trace constraints. Conversely expand any completion in the basis $A_j$ of $V$ with real coefficient matrix $O$. The traces give $O\mathbf1=\mathbf1$, and preservation of the Gram matrix $(1-\beta)I_k+\beta\mathbf1\mathbf1^{\mathsf T}$ forces $OO^{\mathsf T}=I_k$. If $r=2$ the minors hold automatically for every such $O$ by the trace and norm argument. For $k\ge3$ this gives infinitely many distinct unordered completions in this rank.

The spectral consequences hold even before solving any intersection problem. The known frame operator is bounded above by $(N/d)I$, and its eigenvalue $N/d$ has multiplicity $d-r\ge d-k$. These are constraints on partial systems regardless of whether the missing projectors exist.
