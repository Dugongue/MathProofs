# Full special-linear difficulty with an invertible Koszul map

Fix a finite field $k=\mathbb F_q$ of **odd** characteristic. A tensor is a linear map $T:Y\to A\otimes Z$ with comparison equation $T'f=(g\otimes h)T$. Consider the square map
$$
      L_T:A\otimes Y\to\bigwedge^2 A\otimes Z,\qquad
            L_T(x\otimes y)=x\wedge T(y).
$$
Here $n=\dim A,\ \dim Z=2n,\ \dim Y=n(n-1)$.

**Theorem.** For every character $\chi$ of the three input determinants given by a monomial, a polynomial construction on arbitrary same-format pairs produces concise tensors of the above format with $q-1\mid n$ and the following properties.

1. Both $L_T$ and $L_{T'}$ are invertible. Their determinants in the constructed bases are equal independently of the input entries.
2. The determinant set of the resulting comparisons, in order $(g,h,f)$, is exactly
$$
                      \{(s,s^2,s^{2(n-1)}):s\in S_\chi\},
$$
where $S_\chi$ is the set of values of $\chi$ on the original comparisons.
3. The tensors are extensions of two copies of the same fixed alternating inclusion. The extension data can be confined to a map with image dimension $2n/5$.

Thus over each such field the existence of a polynomial-time Turing reduction from special-linear TI to ordinary TI is equivalent to its existence just on this class. In particular invertibility of the square map alone cannot serve as the last hypothesis in an argument using [Orientation](Orientation.md) or [Extraction](Extraction.md) unless it deals with the full question. The determinant character of the square map is trivial here. This leaves room for other computations using its inverse.

The construction uses the [finite-symmetry cube](../FiniteSymmetryTensorTransport/Finite.md). The background question is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 1. An alternating map with one marked output line

Use a concise cube $S:U\times V\to W$ of side $d\ge2$ divisible by $2(q-1)$, with the following three properties.

* The comparison determinants in order $U,V,W$ range over $(s,1,1)$ for $s\in S_\chi$.
* All pair adjoints in all orientations consist of scalar pairs.
* There is a specified line in $W$ carried to the corresponding target line by all comparisons.

For precision, take $U$ to be the column space of the cited cube, $V$ the dual of its row space and $W$ the dual of its label space. Its equation $H P_A(w)=P_B(\Phi w)G$ is exactly comparison by $G,H^{-t},\Phi^{-t}$ after this reordering. Use exponent rows $1,\chi,1$ in the order label, column, row, where $1$ denotes the trivial character. The scalar adjoint statement follows by setting one of the three infinitesimal actions to zero and using the scalar infinitesimal stabilizer in Section 6 of that construction. The marked line is a dummy tag covector in the label dual, preserved by Section 5.1 there. Use the padding of Section 4 there to get divisibility by $2(q-1)$. More explicitly the side has the form $N_0+\sum_j(2D_j+1)$ with the number of terms chosen to make this even. Varying one $D_j$ by an integer between zero and $q-2$ gives the required residue while preserving the reserved gaps and size inequalities.

Put $H_0=U\oplus V^{\oplus2}$ and $K=W^{\oplus2}$. Form the alternating map onto $K$, where onto refers to its linearization,
$$
  \beta((u,v_1,v_2),(u',v'_1,v'_2))
            =\big(S(u,v'_i)-S(u',v_i)\big)_{i=1,2}.
$$
It has zero radical by concision. In the first copy of $W$ take the specified line with any chosen generator $\ell$.

Every alternating comparison $D\beta=\beta'(B-,B-)$ has $B$ preserving the subspace $V^{\oplus2}$. To see this use adjoint pairs $a,b$ with $\beta(ax,y)=\beta(x,by)$. Their blocks from $V^{\oplus2}$ into $U$ vanish by testing two different copies of $V$. The two sides are then supported in different output copies, so each vanishes and concision applies. Testing $U$ against one $V$ at a time gives diagonal actions by a scalar on $U$ and another common scalar on the two copies of $V$, by the pair adjoint property and concision. This statement concerns the diagonal blocks only. Thus every rank-$2d$ idempotent appearing as a first component has image $V^{\oplus2}$. Such a first component exists, namely projection to that subspace paired with projection to $U$. Conjugation transports this characterization.

Let $G$ be the induced map on the quotient $U$. Each pair of corresponding blocks $P_{ij},D_{ij}$ of the restriction to $V^{\oplus2}$ and the output satisfies
$$
                  D_{ij} S(u,v)=S'(Gu,P_{ij}v).
$$
An inverse comparison gives reverse blocks of the same kind. Some product of a reverse and forward block on $V$ is nonzero since the diagonal of the product is identity. Such a product with its output counterpart is a scalar adjoint pair, so both factors of that forward pair are invertible. Denote them by $P,Q$. Composing every block with this inverse shows all pairs equal the same scalar multiple of $P,Q$ within each block. Thus the two matrices are $R\otimes P,R\otimes Q$ for one $R\in\mathrm{GL}_2(k)$. Consequently
$$
                  \det B=\det G=s,\qquad \det D=1,
$$
using $q-1\mid d$ and the first property of $S$. Conversely every cube comparison gives such maps with $R=I_2$ and no off-diagonal shear, carrying $k\ell$ to the chosen target line.

## 2. A single small-rank correction

Let $A=H_0\oplus K$, so $n=5d$. Extend $\beta$ by zero on $K$ and define
$$
          C: \bigwedge^2 A\to S^2 A,\qquad C(x\wedge y)=\ell\,\beta(x,y)
$$
by multiplication in the symmetric algebra. Its rank is $2d$. Its alternating radical is exactly $K$, and the common linear divisor of its image is uniquely $k\ell$ since $\dim K>1$.

For $J\in\operatorname{End}(A)$ write
$$
                \partial J(x\wedge y)=x(Jy)-y(Jx).
$$
This map is zero for scalars. Otherwise choose $x$ with $x,Jx$ independent. Then $x(Jy)=y(Jx)$ implies $y\in kx$ by divisibility in the polynomial ring, so $\operatorname{rank}\partial J\ge n-1$. Two corrections of rank $2d$ cannot have nonzero difference of this form since $4d<5d-1$.

Consider the equation
$$
                  (S^2g)C=\nu C'(\bigwedge^2g),\qquad \nu\in k^\times .
                  \tag{1}
$$
Every solution induces maps $B$ on $A/K$ and $D_0$ on $K$. Also $g\ell=\mu\ell'$ with $\mu\ne0$, so $(\mu/\nu)D_0$ with $B$ gives an alternating comparison. Since $q-1$ divides $\dim K$, we obtain $\det D_0=1$ and $\det g=s$. Conversely the lifts from Section 1 give (1) by taking $g=B\oplus D$ and $\nu$ the multiplier of the marked line. This proves that the determinant set of (1) is $S_\chi$.

## 3. Two identical diagonal blocks

Put $Z=A\oplus A,\ Y=\bigwedge^2 A\oplus\bigwedge^2 A$. Let $\iota(x\wedge y)=x\otimes y-y\otimes x$, and let $\widetilde C$ be any linear lift of $C$ to $A\otimes A$ under the symmetric quotient. It has rank $2d$ if chosen by applying a fixed section. Set
$$
           T(u,v)=(\iota u+\widetilde C v,\ \iota v).
$$
It is injective, and all rows and columns are used by the alternating diagonal blocks. More explicitly the first block already has no annihilator in $A^*$ or the first $Z$ dual summand, and then the second block rules out an annihilator in the other summand.

The Koszul matrix is block triangular with identical diagonal blocks
$$
  A\otimes\bigwedge^2 A\to\bigwedge^2 A\otimes A,\quad
  x\otimes(y\wedge z)\longmapsto
             (x\wedge y)\otimes z-(x\wedge z)\otimes y.
$$
A kernel element viewed in $A^{\otimes3}$ is skew in the last two indices and symmetric in the first two. The braid identity for the two adjacent transpositions then makes it equal to its negative, hence zero in odd characteristic. The map is square, proving both invertibility and the assertion about its fixed determinant.

## 4. Recovering the comparison without a block promise

Recover the second projection from $Z$ by considering all maps $N=(N_1,N_2):Z\to A$ such that $(1\otimes N)T$ takes values in $\iota(\bigwedge^2 A)$. This is intrinsic since $N$ transports by $gNh^{-1}$. On the first input block the condition says $\partial N_1=0$, so $N_1=cI$. On the second it says $c C+\partial N_2=0$. The rank gap forces $c=0$ and $N_2$ scalar. Thus the projection is recovered up to scalar and
$$
                         h=\begin{pmatrix}P&J\\0&b g\end{pmatrix}
$$
with $b\ne0$. Comparing on the first input block now gives $P=a g$ with $a\ne0$, since $(g\otimes P)\iota$ has alternating image exactly when $\partial(g^{-1}P)=0$. The induced $f$ is upper triangular with diagonal blocks $a\bigwedge^2g$ and $b\bigwedge^2g$.

Project the upper right comparison equation to the symmetric quotient and transport the output back by $S^2g^{-1}$. This gives
$$
                a C+\partial(g^{-1}J)
                   = b(S^2 g^{-1}) C'(\bigwedge^2 g).
$$
The rank gap from Section 2 kills the middle term. Thus (1) holds for $\nu=b/a$. Conversely for any solution of (1) take $a=1,b=\nu,J=0$. The remaining discrepancy in the upper right block lies in the alternating inclusion and is absorbed by a unique upper right block of $f$. This proves both directions.

Finally $q-1$ divides both $n$ and $\binom n2$ by the padding choice. Therefore
$$
             \det h=(\det g)^2,\qquad
             \det f=(\det g)^{2(n-1)}.
$$
In particular a special-linear comparison of the new tensors is exactly a positive answer to the character test $1\in S_\chi$.

Run the tests for all characters, a constant number over fixed $k$. The original determinant set is empty or a coset of a subgroup of $(k^\times)^3$. The empty case fails even the trivial character. In the nonempty case the coset contains the identity exactly when each character attains one somewhere on it. Indeed a nonidentity class in the quotient is detected by some cyclic factor, which embeds in $k^\times$ by the exponent bound. The tests are on the restricted special-linear problem, so the unrestricted reduction to ordinary TI is still open.

The restriction to odd characteristic is used in the diagonal Koszul map. In characteristic two the sign argument fails, and for three distinct basis labels their full permutation sum already lies in its kernel under the indicated inclusion.
The same equivalence holds for polynomial-time many-one reductions to ordinary TI. Apply a hypothetical restricted reduction separately to the character tests, then use disjoint spaces for the resulting ordinary TI instances in an ordered tensor system. System isomorphism is their conjunction. Compile it using [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). The number of tensors depends only on the field, as required for the stated polynomial bound. For degenerate formats with a zero input dimension the original problem has the constant affirmative answer and can be handled separately.
