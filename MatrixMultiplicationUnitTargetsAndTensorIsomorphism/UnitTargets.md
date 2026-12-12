# Rational degeneration to a fixed unit tensor

## 1. Statement

Write $U_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i$. Let $Q_K(S)$ be the largest $r$ such that three linear maps over $K$ send $S$ to $U_r$. Let $\underline Q^{\,\mathrm{curv}}_K(S)$ allow maps over $K((t))$ whose output is regular at zero with value $U_r$. Equivalently one can use polynomial maps with leading tensor coefficient $U_r$ at some order, by truncating Laurent entries and clearing powers of $t$. The first two maps may be independent even when all slices are symmetric.

**Theorem.** For every sufficiently large fixed $r$ there are a fixed $m$ and an integral affine line of $r\times r\times m$ tensors $S_n$ with symmetric slices such that

* $Q_{\mathbb Q}(S_n)=r-1$ for every $n$, with a supplied restriction,
* $\underline Q^{\,\mathrm{curv}}_{\mathbb Q}(S_n)$ is either $r-1$ or $r$, and deciding whether it is $r$ is computably enumerable complete on $n\ge0$,
* when it is $r$ the first two maps can be identical, polynomial of degree one, and the third polynomial of degree two, with output $t^2 U_r+O(t^3)$,
* over the reals and every $\mathbb Q_p$ there is always such a degeneration to $U_r$. The same holds over $\mathbb Q(\sqrt{13})$ and the algebraic closure.

Only one slice needs to vary. The arithmetic input uses the [Bhargava–Burungale preprint](https://arxiv.org/abs/2611.16130v2) on a Diophantine definition of $\mathbb Z$ in $\mathbb Q$. The reduction from projective quadratic systems is independent of that input.

The [fixed unit source problem](../TensorProofComplexityRestrictionAndIsomorphism/UnitCurves.md) concerns curve rank. Here the unit tensor is the **target**, so the parameter is curve subrank. The exact subrank can be specified in advance even when the curve question is undecidable.

## 2. A necessary rational point for symmetric slices

**Lemma 1.** Let $K$ be infinite and $L\subseteq\operatorname{Sym}_r(K)$ the span of the slices of $S$. If $S$ degenerates to $U_r$ by Laurent maps, then $L$ contains a nonzero rank-one matrix over $K$.

**Proof.** Write the output slices as
$$
                 N_i=A M_i B^t=E_{ii}+O(t)
$$
with $M_i\in L\otimes K((t))$. Both square matrices are invertible since $\sum N_i$ is. First multiply on the left by $(\sum N_i)^{-1}$, which is identity modulo $t$. For distinct $\lambda_i\in K$ the correspondingly transformed sum with weights $\lambda_i$ reduces to a diagonal matrix with distinct entries. Its characteristic roots lift uniquely in $K[[t]]$ by Hensel's lemma. For each lifted root take an eigenvector with corresponding coordinate one, solving on the complementary minor invertible modulo $t$. The eigenvector matrix reduces to identity. Conjugate by this change of basis.

Absorb both changes into $A,B$. The combinations are now exactly $I$ and a diagonal matrix with distinct entries, and still $N_i=E_{ii}+O(t)$. Write $B=C A$. Since
$$
             M_i=A^{-1}N_i C^{-t}A^{-t},
$$
every $N_i C^{-t}$ is symmetric. The two diagonal combinations imply $C^{-t}$ is symmetric and commutes with the second diagonal, hence equals $\operatorname{diag}(d_j)$ with every $d_j\ne0$.

Write $v_j$ for column $j$ of $A^{-1}$, $a_j$ for the least order of its entries and $b_j$ for the order of $d_j$. Choose $i$ minimizing $2a_j+b_j$, and let this minimum be $s$. In the expansion of $M_i$ the term $(N_i)_{ii}d_i v_i v_i^t$ has order $s$. All other diagonal terms have larger order. For $j\ne k$ the coefficient of $v_j v_k^t$ is
$$
              (N_i)_{jk}d_k=(N_i)_{kj}d_j .
$$
It has order at least $1+\max(b_j,b_k)$. Adding $a_j+a_k$ gives at least $1+s$ by averaging the two diagonal bounds. Thus $t^{-s}M_i$ reduces to a nonzero scalar times the square of the leading vector of $v_i$. Since the constant linear equations for $L$ hold coefficientwise, this rank-one matrix belongs to $L$. $\square$

## 3. A sufficient condition with low-degree maps

**Lemma 2.** Suppose $v,w_2,\ldots,w_r$ is a basis, $vv^t\in L$, and for $2\le j\le r$ there are $R_j\in L$ with
$$
           R_j=w_jw_j^t+v z_j^t+z_j v^t
$$
for some vectors $z_j$. Then $S$ degenerates to $U_r$ with the bounds in §1. Even omitting $vv^t\in L$, there is an exact restriction to $U_{r-1}$.

**Proof.** In the indicated basis project off the first coordinate for the exact assertion. For the curve use $\operatorname{diag}(t,1,\ldots,1)$ after the inverse basis change on both sides. Select slices $vv^t,t^2 R_2,\ldots,t^2 R_r$ by the third map. The leading term is $t^2 U_r$. $\square$

## 4. Making the quotient easy at every solution

Let $W\subseteq\operatorname{Sym}_k(\mathbb Q)$ be any matrix space. Assume the last row and column of every member vanish, adding a dummy coordinate if necessary. Use vector coordinates $(h,x,y,z)$ of lengths $1,k,k,l$ with $l\ge5$. Thus $r=1+2k+l$. In symmetric matrices $M$ define $L$ by
$$
 M_{xy}\in W,\qquad
 \operatorname{tr}M_{xy}=M_{hh},\qquad
 \operatorname{tr}M_{xx}+\operatorname{tr}M_{yy}+\operatorname{tr}M_{zz}=9M_{hh}.
 \tag{1}
$$
Subscripts indicate blocks. In particular the $xy$ block itself is symmetric. Take a tensor with basis slices for $L$.

A rational rank-one symmetric matrix is a rational scalar times $vv^t$, by using a nonzero diagonal pivot. For $v=(h,x,y,z)$ the last equation gives
$$
                 x^t x+y^t y+z^t z=9h^2 .
$$
Hence a nonzero rational solution has $h\ne0$. Then $xy^t\in W$ is a nonzero rank-one point since $x^t y=h^2$. In particular the last coordinates of $x,y$ are zero. An exact restriction to $U_r$ would require both square maps invertible and thus $r$ rank-one matrices in $L$ whose column vectors span. This is impossible since all such vectors have the indicated coordinates zero.

Conversely suppose $W$ contains a rational rank-one matrix. Write it as a multiple of $xx^t$ and rescale $x$ rationally so that $1\le x^t x\le4$. Set $h=1$ and $y=x/(x^t x)$. Then $x^t y=1$ and $9-x^t x-y^t y>0$. Write this rational number as a sum of four rational squares by clearing a square denominator and using four squares. This supplies $z\ne0$ with $vv^t\in L$.

Now let $v$ be **any** vector with $h=1$ and $z\ne0$. Let $w_j$ range over all standard coordinate axes other than $h$, so they complete $v$ to a basis. Choose $b$ supported on the $z$ coordinates with $2v^t b=-1$. Then
$$
                     R_j=w_j w_j^t+v b^t+b v^t\in L .
$$
Indeed the $xy$ and $hh$ blocks vanish, and the last trace equation reads $1-1=0$. This proves Lemma 2 applies at the constructed solution. Independently, choosing the fixed $v$ with $h=1,x=y=0,z=e_1$ gives an exact restriction to $U_{r-1}$ on **all** inputs.

Combining the two lemmas gives the equivalence
$$
 \underline Q^{\,\mathrm{curv}}_{\mathbb Q}(S)=r
 \quad\Longleftrightarrow\quad
 W\text{ contains a rational matrix of rank one}.
$$
In particular homogeneous quadratic feasibility reduces directly to this question. Linearize its forms on symmetric matrices by $x_i x_j\mapsto M_{ij}$ and take their common kernel, then append the zero row and column. All size increases are polynomial.

## 5. One varying slice and local solutions

We recall the specific arithmetic input from [Unit curves, §5](../TensorProofComplexityRestrictionAndIsomorphism/UnitCurves.md). There are fixed symmetric matrices spanning $H$ and an affine matrix $G_n$ such that $W_n=H\oplus\mathbb Q G_n$ contains a rational rank-one point precisely on a computably enumerable complete set of nonnegative integers. In addition, in every field of characteristic zero containing a square root of some $D\in\{13,17,221\}$, it contains the square of the vector supported on the corresponding four coordinates with entries
$$
                       (\sqrt D,1,n\sqrt D,n).
$$

For clarity, the construction starts from a universal integral polynomial and the cited Diophantine definition, keeping the parameter as a separate variable. [Poonen's Lemma 8.1](https://math.mit.edu/~poonen/papers/chatelet.pdf#page=9) restricts rational points in a projective presentation to the affine chart. Segre–Veronese coordinates give fixed quadrics with further quadratic forms $A,B$ such that $A$ is nonzero on rational points and $B/A$ reads the parameter. For each $D$ adjoin $a^2=D b^2,c^2=D d^2$, adding $b^2,bd$ to $A,B$. These coordinates vanish over $\mathbb Q$. The linearized equations together with $B=nA$ define $W_n$, and $A=B=0$ defines its fixed hyperplane within the fixed equations. In the block for 13 one may take $G_n$ with diagonal $13,1,0,0$ and symmetric $b,d$ entry $n$, other entries zero. The old coordinates are zero there. This gives $A=1,B=n$. The displayed local vector verifies the same equations.

Append the dummy coordinate. In (1), for each basis element $P$ of $W_n$ use a slice with $M_{xy}=P$, $M_{yx}=P^t$, $M_{hh}=\operatorname{tr}P$, and first $zz$ diagonal entry $9\operatorname{tr}P$, all other entries zero. Complete with a fixed basis of the kernel of projection to $M_{xy}$. Only the slice from $G_n$ changes. A fixed common multiple clears denominators without affecting any claim over these fields.

Every completion has a root of at least one of the three constants. At odd primes away from 13 and 17 use the two unit square classes, at 13 use $17\equiv4$, at 17 use $13\equiv8^2$, and at 2 use $17\equiv1\bmod8$. For the displayed vector $x$ its norm is the nonzero rational number $(D+1)(1+n^2)$. Thus the rescaling and four-square argument of §4 use only rational scalars, even for the local vectors. This proves the local and extension claims. Increasing $l$ covers all sufficiently large $r$. Enumeration of rational polynomial witnesses proves membership and finishes the theorem. $\square$

**Consequences.** On this family arbitrary Laurent maps, a single diagonal weight after a constant basis change on the two large modes, and the indicated bounded degrees give the same decision. No computable bound in input length on coefficient heights of those bounded-degree witnesses exists on positive instances. Otherwise finite enumeration would decide the complete set. The failure of a local criterion persists when a decomposition giving exact subrank $r-1$ is included with every instance.
