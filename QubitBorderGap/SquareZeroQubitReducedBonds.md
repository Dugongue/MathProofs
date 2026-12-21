# Square-zero boundaries on qubit cycles with reduced internal bonds

**Theorem.** Fix a field $K$ and an integer $r\ge1$. Put $n=2^r$ and $m=n^2$. There is an explicit binary tensor $T_n$ on a cycle of $6r$ qubit sites with exactly $2m-1$ nonzero coefficients such that it lies in the algebraic border, but not the exact realization set, for the following bond dimensions. Between the three consecutive blocks of $2r$ sites the bond is $n$. Inside each block, after its $j$th qubit, the bond is
$$
 b_j=n+2^{r-\min(j,2r-j)},\qquad 1\le j<2r.
$$
The claim holds after any field extension. The algebraic border is the Zariski closure of the realization image over an algebraic closure of $K$; the exhibited family is defined over $K[t]$. For $r=1$ this gives six qubits with alternating bonds $(3,2,3,2,3,2)$.

**The target tensor.** Label the $m$ binary words of length $2r$ by ordered pairs $(a,b)\in[n]^2$, using $r$ bits for each coordinate. Let $\omega=(n-1,n-1)$ be the all-ones word and let $\pi(a,b)=(b,a)$ swap the two $r$-bit groups. The nonzero entries are
$$
 T_{\omega,\omega,\omega}=1,\qquad
 T_{\omega,q,\pi(q)}=T_{q,\omega,\pi(q)}=1\quad(q\ne\omega).
$$
All other entries vanish. The $2m-1$ displayed entries are distinct over every field.

Let $A_0=K1\oplus V$ be the unital algebra with $\dim V=m-1$ and $V^2=0$. Identify the unit $1$ with physical word $\omega$ and its remaining basis vectors with the other words $q$. The tensor before the $\pi$ permutation in its third factor is exactly the multiplication tensor of $A_0$.

**Matrix degeneration.** Let $E_{ab}$ be the matrix units of $n\times n$ matrices. For $t\ne0$, define $\Phi_t(1)=I$ and $\Phi_t(e_{ab})=tE_{ab}$ for $(a,b)\ne\omega$. These form a basis of $\operatorname{Mat}_n(K)$: the omitted $E_{n-1,n-1}$ equals $I-\sum_{a<n-1}E_{aa}$. Pull multiplication back by $\Phi_t$. Products of nonunit basis vectors have coefficients divisible by $t$ on the nonunit directions and by $t^2$ on the unit direction. Thus its structure constants form a polynomial family $C_t\in K[t]^{m\times m\times m}$ with $C_0$ equal to multiplication in $A_0$.

The triangle graph tensor with bond $n$ has nonzero physical entries at $((a,b),(b,c),(c,a))$. Its third factor is the transpose of the multiplication output index $(a,c)$. Write $P_t$ for the matrix of $\Phi_t$ from the algebra basis to the matrix-unit basis. The local maps of the bit-swapped tensor $T_t(i,j,k)=C_t(i,j,\pi^{-1}(k))$ are
$$
 L_1(q;a,b)=L_2(q;a,b)=(P_t)_{(a,b),q},\qquad
 L_3(q;c,a)=(P_t^{-1})_{\pi^{-1}(q),(a,c)}.
$$
Direct contraction over $a,b,c$ gives $T_t$. For $t\ne0$ these local maps give an exact triangle realization; $T_0=T_n$.

**Internal ranks.** Split each physical word into its $2r$ qubits in the displayed row-then-column order. At an internal cut after qubit $j$, reshape a local map into a matrix with row `(left external bond, first j physical bits)` and column `(remaining physical bits, right external bond)`. Let $I(q;a,b)=1$ if $q=(a,b)$ and zero otherwise. Its reshape has rank at most
$$
 d_j=2^{r-\min(j,2r-j)}.
$$
Indeed, when $j\le r$, each nonzero row requires the physical row prefix to equal the prefix of $a$; rows with the same remaining suffix of $a$ are identical, leaving at most $n/2^j$ independent rows. When $j\ge r$, each nonzero row requires the full physical row to equal $a$; rows with the same prefix of the physical column are identical, leaving at most $2^{j-r}=n/2^{2r-j}$ independent rows.

For $L_1,L_2$, the unit basis choice gives the exact decomposition
$$
 L_1(q;a,b)=tI(q;a,b)+R_t(q;a,b),\quad
 R_t(q;a,b)=\mathbf1_{q=\omega}\bigl(\mathbf1_{a=b}-t\mathbf1_{(a,b)=\omega}\bigr).
$$
The correction has a fixed physical word $q=\omega$ and is supported on the $n$ choices $a=b$, so every reshape of it has rank at most $n$.

For $L_3$, swapping the physical row and column groups cancels the triangle's output transpose. Its exact decomposition is
$$
 L_3(q;c,a)=t^{-1}I(q;c,a)+S_t(q;c,a),
$$
where $S_t$ is supported only at the external bond pair $(c,a)=\omega$. This follows from
$$
 \Phi_t^{-1}(E_{n-1,n-1})=1-t^{-1}\sum_{d<n-1}e_{dd},
$$
while $\Phi_t^{-1}(E_{ab})=t^{-1}e_{ab}$ for $(a,b)\ne\omega$. The correction has at most $n$ nonzero physical words, namely the diagonal ones, so every reshape has rank at most $n$. Thus all three local maps have internal cut rank at most $n+d_j=b_j$ over $K(t)$, in every characteristic. Successive rank factorizations split each triangle vertex into a $2r$-qubit chain with the stated internal bonds. Consequently $T_t$ has an exact cycle realization for $t\ne0$, and the polynomial limit $T_n$ belongs to the algebraic border.

**Exact exclusion.** If $T_n$ had an exact realization with these bonds, contract each block of $2r$ qubits to a triangle vertex and undo the third factor's permutation $\pi$. The resulting multiplication tensor of $A_0$ would have a triangle realization with bond $n$. All three flattenings of a unital $m$-dimensional multiplication tensor have rank $m$: multiplication by the unit recovers either input, and products span the output. Therefore each triangle local map from $K^{n^2}$ to $K^m$ would be invertible, so $A_0$ would be isotopic to $\operatorname{Mat}_n(K)$.

Such an isotopy between unital algebras yields an isomorphism. Indeed, if $h(xy)=f(x)g(y)$ for invertible linear maps and source unit $e$, then $h(x)=f(e)g(x)=f(x)g(e)$. The matrices $f(e),g(e)$ are invertible, and $h(y)=f(y)g(e)=f(e)g(y)$ gives $f(xy)=f(x)f(e)^{-1}f(y)$. Thus $\psi(x)=f(x)f(e)^{-1}$ is a unital algebra isomorphism. This is impossible: $A_0$ is commutative and $\operatorname{Mat}_n(K)$ is not for $n\ge2$, over any field or extension. Therefore $T_n$ is not exactly realizable.

Nonclosedness of cyclic tensor-network state sets is known in broader forms; see [Ye and Lim, Tensor network ranks](https://arxiv.org/abs/1801.02662). No minimality claim is made.
