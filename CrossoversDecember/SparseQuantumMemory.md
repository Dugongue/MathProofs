# Sharp correlation orders for controlled quantum memory

Fix a finite nonempty menu of quantum channels $T_s$ on $D$ by $D$ matrices with positive definite Choi matrices and a common stationary density matrix $\rho$. At each step with chosen control $s$, a source applies a fixed channel $\Psi_s$ emitting a qubit and keeping memory with marginal channel $T_s$. Start in $\rho$. Data of order $k$ are all reduced output states on at most $k$ selected sites, with arbitrary gaps and control strings.

**Theorem.** Let $m$ be the maximum number of strict inclusions in a chain from zero to the real space $V$ of traceless Hermitian matrices of subspaces invariant under all $T_s$. The least order at which agreement of two sources guarantees identical outputs for every control string is

$$
2m+1.
$$

Strict Choi positivity is needed only in the construction. The same formula holds for classical binary emissions. For quantum emissions the examples can even have identical computational-basis instruments.

For a single channel the answer is $2D^2-1-2c$ where $c$ counts conjugate pairs of nonreal eigenvalues with algebraic multiplicity. Indeed each successive quotient of a longest chain has dimension one or two by taking real and imaginary parts of an eigenvector. The two-dimensional quotients account precisely for the nonreal pairs, by block triangularity. For jointly irreducible controls on nonzero $V$, three sites suffice and two can fail, regardless of dimension.

## Upper bound

On $H=\mathbb R\rho\oplus V$ a Hermitian output test $A$ acts by

$$
B_{s,A}(X)=\operatorname{Tr}_{\rm out}((A\otimes I)\Psi_s(X)).
$$

Successive tests followed by trace give product expectations by repeated partial trace. Such observables span. Discarding uses $A=I$, giving $T_s$.

On the direct sum of the two sources' spaces let $R_k$ span all vectors reached from $(\rho,\rho)$ with at most $k$ tests and arbitrary discards in parallel. These spaces are invariant under doubled discards. $R_0$ is a line, and equality at consecutive stages implies stability forever since then the space is closed under tests as well. Invariant chain lengths add for an invariant subspace and its quotient. Indeed concatenate chains for one inequality, and observe that each strict step increases either the intersection with the subspace or the projection to the quotient by the dimension formula. Applying this to $V$ in $H$ and then to the two copies gives total length $2(m+1)$. Thus $R_{2m+1}$ contains every reachable vector. Agreement says the difference of traces vanishes there. Gaps of length at most $2D^2-1$ suffice since adjoining all images under one discard repeatedly to any nonzero span stabilizes within that many steps.

## Matching examples

For $D=1$ use two distinct constant emissions diagonal in the Pauli $X$ basis. Otherwise split the flag linearly into summands $W_1,\ldots,W_m$ with invariant prefix sums. Choose $u_i\in W_i$ and functionals $f_i$ there with $f_i(u_i)=1$, extended by zero on the other summands and $\rho$. With $\tau$ the trace, form the maps

$$
C=u_1\tau+\sum_{i=1}^{m-1}u_{i+1}f_i+\rho f_m,\qquad L=u_1 f_m.
$$

Extend complex linearly. For $b=0,1$ use operations $T_s/2\pm\epsilon(C+bL)$ and emit the corresponding eigenstates of Pauli $X$. The two operations sum to $T_s$ and have positive definite Choi matrices for sufficiently small common $\epsilon>0$ by Hermiticity preservation and finiteness. Computational-basis readout gives $T_s/2$ for each outcome in both sources.

Expand the probability of any string of retained signs. A differing term must use $L$. Before its first use at least $m$ copies of $C$ are needed to reach the last summand since $T_s$ fixes $\rho$ and preserves prefixes. After its last use at least $m$ copies of $C$ are needed to return from $W_1$ to nonzero trace since discards preserve tracelessness. This proves agreement below the stated order, including quantum marginals by diagonality. At $2m+1$ consecutive plus signs the difference is exactly $\epsilon^{2m+1}\tau C^mLC^m\rho=\epsilon^{2m+1}$.

## Consecutive blocks

For any one fixed channel under the same assumptions, the sharp consecutive block length is always $2D^2-1$. The span argument without free discards gives the upper bound by dimension.

Every real operator has a tridiagonal basis. Split into cyclic summands by rational canonical form. On $\mathbb R[x]/(p)$ of dimension $r$ choose a functional $\lambda$ such that the form $\lambda(fg)$ is nondegenerate on every prefix $1,x,\ldots,x^{j-1}$ for $1\le j\le r$. Each determinant polynomial is nonzero since taking the coefficient of $x^{j-1}$ in the reduced representative gives zeros before the antidiagonal and ones on it. Their product has a nonzero real evaluation. Orthogonalize in order. Multiplication by $x$ is self-adjoint for this possibly indefinite form and raises degree by at most one, hence is tridiagonal. Concatenate the bases.

Use these lines on $V$ as the summands with $m$ replaced by $n=D^2-1>0$. Now each step, even a channel factor, advances at most one line, and the channel still preserves both $\rho$ and tracelessness. The same path count therefore requires $2n+1$ consecutive steps. At this length the product of Pauli $X$ tests gives difference $(2\epsilon)^{2n+1}$ since each test transfer is $2\epsilon(C+bL)$. This proves sharpness.
