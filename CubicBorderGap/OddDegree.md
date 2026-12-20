# Exact rank formulas in every odd order

Let $s\ge1$, $d=2s+1$ and $Q$ be symmetric of size $m$. Choose scalars $\mu_0,\ldots,\mu_{2s-2}$ such that the Hankel matrix $H=(\mu_{i+j})_{0\le i,j<s}$ is invertible. Define a symmetric order-$d$ tensor by its polynomial
$$
 T_{\mu,Q}=\sum_{i=1}^m\sum_{j=0}^{2s-2}
 \binom dj\mu_j x_i^{d-j}z^j+
 \binom d2 z^{d-2}x^\top Qx+d z^{d-1}w.
$$
A polynomial encodes the symmetric multilinear array by evaluation on the diagonal. Keep the invariant
$$
 b_K(Q)=\min_{S\subseteq[m],\ D\ {\rm diagonal\ over}\ K}
 m-|S|+\operatorname{rank}(Q_{SS}-D).
$$

**Theorem.** Over $\mathbb C$ the ordinary and symmetric border ranks and both border cactus ranks of $T_{\mu,Q}$ equal
$$
 ms+2+b_{\mathbb C}(Q).
$$
Over $\mathbb R$ if $H$ is positive definite and the data are real, the ordinary and symmetric Euclidean border ranks equal $ms+2+b_{\mathbb R}(Q)$. The lower bounds allow arbitrary nonsymmetric summands. Taking $\mu_j=\mathbf1_{j=s-1}$ gives a binary array for the complex result whenever $Q$ is binary. Positive definite integer Hankel matrices for the real result are obtained by taking $\mu_j=\sum_{a=1}^s a^j$.

In particular for every fixed odd $d\ge3$ the [constant gap reduction](CubicGap.md) applies to these ranks. On binary complex instances it concerns symmetric input and unrestricted approximation by simple tensors. For the real result the fixed integer coefficients depend only on $d$. Indeed the matrix construction there has $m=O(n)$ and a linear difference in the matrix invariant between the affirmative threshold and the negative lower bound in the number $n$ of equations. Adding $ms+2$ preserves a constant multiplicative gap at fixed order.

## Lower bound by grouping slots

Group the $d$ slots into sizes $1,s,s$ and use the first for contraction by $a=(y,t,h)$ where $t,h$ correspond to $z,w$. In each large group keep the $ms$ ordered basis inputs consisting of $x_i^{s-j}z^j$ for $0\le j<s$. This notation denotes one tuple of coordinate vectors, with no multiplicity. Keep also the input $z^s$ in the row group and both $z^s,z^{s-1}w$ in the column group. Grouping and restricting preserve upper bounds on ordinary border rank. For border cactus one may use the multiplication representation of [Ganz, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10), multiplying the factors within each group. Equivalently grouping is the Segre embedding on grouped factors, and the indicated rows and columns can be selected within the representation.

Use reference $u=(\mathbf1,0,0)$. The leading block at $u$ is $I_m\otimes H$. Right multiply those columns by $I_m\otimes H^{-1}$. At $t=0$ the resulting leading block is
$$
 M(a)=\operatorname{diag}(y)\otimes I_s.
$$
Before eliminating the bottom row, its part on those columns, block $i$, is
$$
 (y_i c^\top+(Qy)_i e^\top)H^{-1},
$$
where $e$ selects the last coordinate and $c_j=\mu_{s+j}$ for $0\le j<s-1$, $c_{s-1}=0$. This follows by counting $s+j$ copies of $z$ and noting that the last position uses two $x$ inputs. Subtract the value of this row at $u$ times the normalized top rows. At $t=0$ the new bottom row on leading columns therefore has block
$$
 r_i(a)=((Qy)_i-y_i(Q\mathbf1)_i)e^\top H^{-1}.
$$

Write $N(a)$ for the top right block and $v(a)$ for the remaining bottom entries. In the last column $N(a)$ is identically zero and the last entry of $v(a)$ is $t$. At $t=0$ the penultimate entry of $v(a)$ is $h$ plus a linear form in $y$, and the top entries there are independent of $h$. If the rank under consideration is $ms+k$, the common-subspace identities in [the exact cubic argument](CubicExact.md) give a subspace $L$ of codimension at most $k$ with
$$
 r(a)M(b)=r(b)M(a),\qquad v(a)=r(a)N(u)\quad(a,b\in L).
$$
Thus $t=0$ and $h$ is determined by $y$. Since $e^\top H^{-1}$ is nonzero, the alternating identity on every block gives $(Qy)_i y_i'=(Qy')_i y_i$. Project $L$ injectively to the $y$ space. On its supporting coordinates $S$ there is a diagonal $D$ for which all projected vectors belong to the kernel of $Q_{SS}-D$. Therefore $b_K(Q)\le m-\dim L$. The inequality $\dim L\ge m+2-k$ proves the lower bound. In the real case use the ordinary split argument and compactness of real Grassmannians as in [the field version](CubicFields.md).


## A moment extension costing $s$ terms

Given any scalar $D_i$, append $\mu_{2s-1}=D_i$. Regard $H$ as the Gram matrix on polynomials in $X$ of degree below $s$, with $\langle X^j,X^l\rangle=\mu_{j+l}$. Define a self-adjoint operator $A$ by
$$
 \langle X^j,A X^l\rangle=\mu_{j+l+1},\qquad 0\le j,l<s.
$$
Then $A X^l=X^{l+1}$ for $l<s-1$. Hence $1$ is cyclic and $\langle 1,A^j1\rangle=\mu_j$ up to $j=2s-1$, by distributing powers over the two arguments, using the defining relation at $2s-1$. Extend the moments by the same expression through degree $d$.

Over the reals with $H$ positive definite, diagonalization gives $\mu_j=\sum_{\nu=1}^s a_\nu u_\nu^j$ through degree $d$ with real eigenvalues and nonnegative weights. Over the complex numbers the same representation holds for simple spectrum, by orthogonal eigenvectors of nonzero norm for this bilinear form. In general approximate $A$ by self-adjoint operators of simple spectrum for the fixed form. The discriminant is a nonzero polynomial on this linear space, as is seen in an orthonormal basis. The extended moments converge, even if the approximants no longer preserve the original initial data exactly. Thus the extended binary form in $x_i,z$ is a limit of $s$ terms $a_\nu(x_i+u_\nu z)^d$.

Subtract these extended forms for all $i$. The residual has the shape
$$
 \binom d2 z^{d-2} q + d z^{d-1}L+c z^d,\qquad q=x^\top(Q-D)x.
$$
For $b=\operatorname{rank}q$ choose $b+1$ weights and forms with $\sum a_i=1$, $\sum a_i v_i=0$, $\sum a_i v_i^2=q$ by the reflection construction in [the field version](CubicFields.md). The limit
$$
 \lim_{\delta\to0}
 \left(\delta^{-2}\sum_i a_i(z+\delta v_i+\delta^2 L)^d+(c-\delta^{-2})z^d\right)
$$
is the residual. Since $d$ is odd the real scalar weights also admit real $d$-th roots. This proves the upper bound for a cost attained without deletions. Finally a deletion set $J$ is realized by placing a divergent scalar diagonal on the $JJ$ block and adding its vanishing Schur correction to the complementary block as in [the exact cubic argument](CubicExact.md). Passing to the limit yields the full formula.

