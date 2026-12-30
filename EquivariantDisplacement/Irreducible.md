# Displacement of an irreducible equivariant pencil

Use the notation of [Theorem 1](Size.md). Write $V=V_1\otimes V_2\otimes V_3$, with $V_s=\mathbb C^n$. An admissible pencil is a $G$-equivariant linear map $T\mapsto F(T):U\to W$ of positive square size, invertible at some $T_0$.

**Theorem 2.** Let $U,W$ be irreducible of dimension $M$. Let $w$ be the maximum of the differences between the first and last highest-weight entries of the three factors of $U$. For any endomorphisms $A$ of $W$ and $B$ of $U$ with disjoint spectra,
$$
 r=\max_T\operatorname{rank}(AF(T)-F(T)B)
 \ \ge\ \frac{M}{36\pi^2 n^{10}(2w+1)^4}.
$$
For $n\ge9$ this lower bound is at least $\sqrt{M}/(36\cdot16^4\pi^2 n^{10})$. The same estimates apply to any invertible Stein displacement by the [change of operators](README.md).

We first convert a small rank into approximate commutation of a projection with the compact group action. Irreducibility then gives a quantitative contradiction. We retain a stronger conclusion for use with direct sums.

## 1. A graph with equal partial traces

For now we only need that every eigenspace of $B$ has dimension at most $r$. This holds under the hypotheses of Theorem 2. On the $\lambda$-eigenspace the displacement at $T_0$ agrees with $(A-\lambda I)F(T_0)$, which is injective.

Assume $r<M/2$, as otherwise the bound is immediate. Give the spaces invariant Hermitian metrics for the compact forms. Let $\Gamma_B\subset U\otimes\mathbb C^2$ be the graph of $B$, with coordinates $(u,Bu)$. There is a $g\in\mathrm{SL}_2(\mathbb C)$ such that the orthogonal projection $X$ onto $(I\otimes g)\Gamma_B$ satisfies
$$
 \operatorname{Tr}_U X=(M/2)I_2.
$$
Partial traces are unnormalized.

To see this, take an isometry $J$ onto the graph and minimize
$$
 \log\det\big(J^*(I\otimes H)J\big)
$$
over positive definite Hermitian $2\times2$ matrices $H$ of determinant one. Write their eigenvalues as $t,t^{-1}$ with $t\ge1$. For every line $L$ in $\mathbb C^2$, projection of the graph onto $U\otimes L$ has rank at least $M-r$, since it amounts to applying a nonzero linear combination of $I$ and $B$. By compactness of the lines, the $(M-r)$-th largest eigenvalue of the compression of $I\otimes\operatorname{proj}_L$ to the graph is bounded below by some $\epsilon>0$. Using the expanding line for $M-r$ eigenvalues and the lower bound $t^{-1}$ for the rest gives a determinant at least $\epsilon^{M-r}t^{M-2r}$. A minimum exists.

Write the minimizer as $g^*g$ with $\det g=1$. Differentiating at zero along $g^*\exp(sK)g$ for each traceless Hermitian $K$ gives
$$
 0=\operatorname{Tr}((I\otimes K)X).
$$
Indeed, with $D=(I\otimes g)J$, the derivative uses $X=D(D^*D)^{-1}D^*$. The trace of $X$ is $M$, proving the assertion.

Let $Y$ project onto $(I\otimes g)\Gamma_A$ in $W\otimes\mathbb C^2$, with the same $g$. Suppress identity maps on the two-dimensional factor. For every $T$,
$$
 \operatorname{rank}((I-Y)F(T)X)\le r.
$$
Before applying $g$, the map from the source graph to the quotient by the target graph is represented by $F(T)B-AF(T)$. Simultaneously applying $g$ leaves its rank unchanged.

## 2. Normalization and the error estimate

Write $U=\bigotimes_s U_s$ and $W=\bigotimes_s W_s$. Lift the $U_s$ to polynomial $\mathrm{GL}_n$-modules with last highest-weight entry zero. By the one-box Pieri rule, after a determinant twist on each $W_s$, the equivariant map
$$
 L:V\otimes U\longrightarrow W,\qquad L(T\otimes u)=F(T)u
$$
is, up to scalar and reordering factors, a tensor product of multiplicity-one projections $L_s:V_s\otimes U_s\to W_s$. Two distinct additions cannot give the same $\mathrm{SL}_n$ type since they have the same total weight. Scale $L$ so each $L_s$ can be taken coisometric. This leaves all the ranks unchanged.

Put $P_s=L_s^*L_s$, $P=L^*L$ and $t_s=\dim W_s/\dim U_s$. Schur's lemma and traces give
$$
 P=\bigotimes_s P_s,\qquad
 \operatorname{Tr}_{V_s}P_s=t_s I_{U_s},\qquad \prod_s t_s=1.
$$
For an orthonormal basis $(e_i)$ of $V$, put $F_i=F(e_i)$. Thus $\sum F_i^*F_i=I_U$, $\sum F_iF_i^*=I_W$ and $\|F_i\|_{\rm op}\le1$. In Hilbert–Schmidt norm,
$$
 \|L(I_V\otimes X)-YL\|_{\rm HS}^2
 =2\sum_i\|(I-Y)F_i X\|_{\rm HS}^2\le 2n^3 r .
$$
The equality follows by expansion, since the two diagonal trace terms are $\operatorname{Tr}X=\operatorname{Tr}Y=M$. Each summand on the right uses an operator of rank at most $r$ and norm at most one.

Right multiplication by $I-P$ annihilates $YL$, while $L$ is isometric on the range of $P$. The two off-diagonal blocks of the self-adjoint $I_V\otimes X$ are adjoints. Hence
$$
 \|[P,I_V\otimes X]\|_{\rm HS}^2\le4n^3r .
$$
Partial trace over the two spaces $V_j$ with $j\ne s$ costs at most $n^2$ in squared Hilbert–Schmidt norm and leaves the commutator with $P_s$ multiplied by $\prod_{j\ne s}t_j=1/t_s$. Thus
$$
 \|[P_s,I_{V_s}\otimes X]\|_{\rm HS}^2\le4t_s^2 n^5 r ,
$$
where $P_s$ acts trivially on the remaining factors of $U$ and on $\mathbb C^2$.

## 3. Recovering the infinitesimal action

Fix $s$ and temporarily write $P=P_s$, $t=t_s$. Let $\rho$ denote the derived $\mathfrak{gl}_n$ action on $U_s$. In blocks indexed by the defining factor $V_s$, set
$$
 C_{ij}=\rho(E_{ji}).
$$
The operator $C$ commutes with the simultaneous group action, since the matrix units $E_{ij}$ and $E_{ji}$ form dual bases for the trace pairing. The range of $P$ occurs with multiplicity one, so $CP=cP$ for some scalar $c$. Invariance of $P$ also implies
$$
 [\rho(E_{ab}),P_{ij}]=\delta_{bj}P_{ia}-\delta_{ia}P_{bj}.
$$
Summing over $k$ gives
$$
 \sum_k[\rho(E_{ki}),P_{kj}]=\delta_{ij}tI-nP_{ij}.
$$
Subtract this from the $(i,j)$ block of $CP=cP$ to obtain
$$
 \sum_k P_{kj}\rho(E_{ki})=(c+n)P_{ij}-\delta_{ij}tI.
$$
For $\Gamma$ denoting transposition of the defining indices only, the left side is the $(j,i)$ block of $P^\Gamma C^\Gamma$. Therefore
$$
 P^\Gamma D=tI,\qquad D=(c+n)I-C^\Gamma.
$$
In particular $P^\Gamma$ is invertible even when $P$ has a kernel. With $Z=I_{V_s}\otimes X$, the inverse commutator identity yields
$$
 [C^\Gamma,Z]=t^{-1}D[P^\Gamma,Z]D .
$$

Each $\rho(E_{ij})$ has operator norm at most $w$. Indeed, the highest-weight module embeds isometrically into the tensor product of the exterior powers given by its columns, by taking the highest-weight summand and normalizing. There are at most $w$ columns, and the derivative of a matrix unit on one exterior power has norm at most one in its standard wedge basis. Thus $\|C\|_{\rm op},\|C^\Gamma\|_{\rm op},|c|\le nw$ and $\|D\|_{\rm op}\le n(2w+1)$.

Partial transposition preserves the Hilbert–Schmidt norm and commutes with taking the commutator with $Z$. Section 2 now gives
$$
 \sum_{i,j}\|[\rho(E_{ij}),X]\|_{\rm HS}^2
 =\|[C^\Gamma,Z]\|_{\rm HS}^2
 \le 4n^9(2w+1)^4 r .
$$
The factor $t$ has canceled. In this formula $\rho(E_{ij})$ acts in the selected factor of the full space $U$.

## 4. Averaging and the width bound

Every $g_s\in\mathrm U(n)$ has a skew-Hermitian logarithm $H$ with $\|H\|_{\rm HS}^2\le\pi^2 n$. Write $\pi_s$ for its group representation on the selected factor. Integrating the commutator along the unitary path and applying Cauchy–Schwarz gives
$$
 \|[\pi_s(g_s),X]\|_{\rm HS}^2
 \le \|[\rho(H),X]\|_{\rm HS}^2
 \le 4\pi^2 n^{10}(2w+1)^4 r.
$$
For the product of all three group elements the bound increases by at most a factor of nine, by the product rule and triangle inequality. The Haar average of the conjugates of $X$ over $\mathrm U(n)^3$ is $I_U\otimes(\operatorname{Tr}_U X)/M=I/2$, by irreducibility and Section 1. The average squared commutator is consequently
$$
 2\operatorname{Tr}X-2\operatorname{Tr}(X\cdot I/2)=M .
$$
This proves the first inequality of Theorem 2.

For the second, express the logarithm of the Weyl dimension formula as a sum of logarithms of positive affine functions of the Dynkin labels. It is concave on the simplex of nonnegative labels with sum $w$, so its minimum is attained at a vertex. For a single label $w$ at position $i$, at least one pair of indices of every distance $j=1,\ldots,n-1$ straddles that position. The dimension of a factor of width $w$ is therefore at least
$$
 \prod_{j=1}^{n-1}(1+w/j).
$$
For $n\ge9$ this gives $M\ge(1+w/8)^8$, so $(2w+1)^4\le16^4\sqrt M$.

## 5. A direct summand suffices

**Corollary.** Suppose a pencil is a block direct sum $F_0\oplus F_1$, in fixed domain and codomain decompositions. If $F_0$ is an admissible irreducible pencil of size $m$ and width $w_0$, then every invertible Sylvester or Stein displacement of the full pencil has maximum rank at least
$$
 m/(36\pi^2 n^{10}(2w_0+1)^4).
$$
The displacement operators may mix the two blocks.

First observe a consequence of Sections 1–4 for an arbitrary pair $A',B'$ on the small block. If its maximum displacement rank $r'$ is strictly below this bound, then $A'$ and $B'$ have a common eigenvalue. Indeed, if the largest eigenspace of $B'$ has dimension $d<m/2$, the same proof works using $d$ in place of $r$ **only in the coercivity argument** of Section 1. The determinant there grows at least as a positive constant times $t^{m-2d}$, and all rank estimates still use $r'$. This contradicts the bound. Hence some eigenspace has dimension at least $m/2>r'$. Evaluating at an invertible specialization of $F_0$ shows that its eigenvalue belongs to $A'$ as well.

Now consider a Sylvester pair $A,B$ with disjoint spectra on the full spaces. For every $z$ outside both spectra,
$$
 (A-zI)^{-1}F(T)-F(T)(B-zI)^{-1}
 =-(A-zI)^{-1}(AF(T)-F(T)B)(B-zI)^{-1}.
$$
Taking the first diagonal block therefore gives the same rank upper bound for $F_0$ with the two compressed resolvents. If the corollary failed, these compressions would have a common eigenvalue for every such $z$.

Their monic characteristic polynomials in a variable $x$ have coefficients rational in $z$. The resultant vanishes identically, so they have a monic common divisor of positive degree over $\mathbb C(z)$. At every finite $z_0$ at least one compressed resolvent is regular, by disjointness of spectra. Its eigenvalues are bounded nearby. Thus the coefficients of the common divisor, as elementary symmetric functions of a submultiset of those eigenvalues away from exceptional points, have no pole at $z_0$. At infinity both compressions are $-z^{-1}I+O(z^{-2})$. Every nonleading coefficient of the common divisor therefore tends to zero. A rational function with no finite poles and limit zero is zero, so the divisor is a power of $x$. This contradicts invertibility of both compressions for large $|z|$. The Stein case follows by the change of operators.

This argument requires an actual block direct sum. Decomposing $U$ and $W$ separately into simple representations need not put the pencil in that form.
