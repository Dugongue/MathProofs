# A seven-term six-qubit border state with alternating bonds three and two

**Theorem.** Over every field $K$, the following binary six-qubit tensor belongs to the algebraic border of periodic matrix-product states on a six-cycle with successive bonds $(3,2,3,2,3,2)$, but has no exact realization with these bonds, even after extending $K$:
$$
 T_{0,0,0}=1,\qquad T_{0,j,\pi(j)}=T_{j,0,\pi(j)}=1\quad(j=1,2,3),
$$
with all other coefficients zero. Here each displayed index is a two-qubit word in $\{0,1,2,3\}$, and $\pi$ swaps the two bits: $\pi(0)=0$, $\pi(1)=2$, $\pi(2)=1$, $\pi(3)=3$. The three pairs of qubits are consecutive around the cycle; the bond inside each pair is $3$, and each bond between pairs is $2$. The algebraic border is the Zariski closure of the parameter-map image over an algebraic closure. The degeneration is defined over $K[t]$; over $\mathbb R$ or $\mathbb C$ it is also an ordinary coefficientwise limit.

**Degeneration and orientations.** Let $A_0=K1\oplus V$, where $\dim V=3$ and $V^2=0$, with basis $e_0=1,e_1,e_2,e_3$. Its multiplication tensor has seven unit entries $C_{000}=1$ and $C_{0jj}=C_{j0j}=1$ for $j=1,2,3$. Set $\Phi_t(e_0)=I$, $\Phi_t(e_1)=tE_{00}$, $\Phi_t(e_2)=tE_{01}$, $\Phi_t(e_3)=tE_{10}$ in $\operatorname{Mat}_2(K)$ for $t\ne0$. In the ordered matrix-unit basis $(E_{00},E_{01},E_{10},E_{11})$, its matrix is
$$
 P_t=\begin{pmatrix}1&t&0&0\\0&0&t&0\\0&0&0&t\\1&0&0&0\end{pmatrix},\qquad\det P_t=-t^3.
$$
Pulling matrix multiplication back through $\Phi_t$ gives structure constants $C_t$. Products involving $e_0$ remain the unit laws; products of two other basis vectors have coefficients divisible by $t$ in the $V$ directions and by $t^2$ in the unit direction. Hence $C_t\in K[t]^{4\times4\times4}$ and $C_0=C$.

The triangle graph tensor with bond $2$ has nonzero entries at physical indices $((a,b),(b,c),(c,a))$, $a,b,c\in\{0,1\}$. Its third index is transposed relative to the output matrix unit $(a,c)$ of multiplication. The three local maps realizing the bit-swapped tensor $T_t$ therefore are
$$
 L_1(i;a,b)=L_2(i;a,b)=(P_t)_{(a,b),i},\qquad
 L_3(k;c,a)=(P_t^{-1})_{\pi^{-1}(k),(a,c)}.
$$
Here the third physical index $k$ is bit-swapped; this is exactly the tensor displayed in the theorem in the limit. Direct contraction gives the polynomial family $T_t(i,j,k)=C_t(i,j,\pi^{-1}(k))$, so $T_0=T$.

**Three-bond factorization.** Split each physical index into its high and low bits. For a local map $L$ with external bonds $a,b\in\{0,1\}$ and physical bits $h,l\in\{0,1\}$, form the $4\times4$ matrix with row $(a,h)$ and column $(l,b)$. For $L_1,L_2$ the matrix is
$$
 M_{12}=\begin{pmatrix}
 1&0&t&0\\0&t&0&0\\0&1&0&0\\0&0&t&0
 \end{pmatrix},
$$
whose last row is $t$ times its third row, so its rank is at most $3$. For $L_3$ the matrix is
$$
 M_3=\begin{pmatrix}
 0&0&0&0\\t^{-1}&0&0&t^{-1}\\0&1&t^{-1}&0\\0&-t^{-1}&0&0
 \end{pmatrix},
$$
whose first row is zero, so its rank is at most $3$. These formulas are valid in every characteristic. Rank factorizations over $K(t)$ split each triangle vertex into two qubit vertices with internal bond $3$. At each $t\ne0$ the six-qubit tensor $T_t$ therefore has an exact realization with cyclic bond sequence $(3,2,3,2,3,2)$. Since $T_t$ is polynomial and tends to $T$, the latter lies in the algebraic border.

**Exact exclusion.** Suppose $T$ had an exact six-cycle realization with those bonds. Contract each adjacent two-qubit pair into one triangle vertex, and undo the third pair's physical bit swap. This would realize the multiplication tensor $C$ of $A_0$ on a triangle with bond $2$. All three flattenings of $C$ have rank $4$: multiplication by the unit recovers each input, and products span the output. Thus each local map $K^2\otimes K^2\to K^4$ in the purported triangle realization must be invertible. Consequently $A_0$ is isotopic to $\operatorname{Mat}_2(K)$.

For completeness, a unital associative algebra isotopic to $\operatorname{Mat}_2(K)$ is isomorphic to it. If $h(xy)=f(x)g(y)$ with invertible linear maps and source unit $e$, then $h(x)=f(e)g(x)=f(x)g(e)$. Both $f(e)$ and $g(e)$ are invertible matrices, and $\psi(x)=f(x)f(e)^{-1}$ satisfies $\psi(e)=I$ and $\psi(xy)=\psi(x)\psi(y)$. But $A_0$ is commutative while $\operatorname{Mat}_2(K)$ is not, over any field. This contradiction excludes the exact cycle realization even over an algebraic closure.

Nonclosedness of cyclic tensor-network state sets has prior examples; see [Ye and Lim, Tensor network ranks](https://arxiv.org/abs/1801.02662). No claim of minimal support, cycle length, or bond size is made.
