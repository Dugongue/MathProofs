# Two copies in dimension two

Consider operator norm distance to $\{T\otimes I_2:T\in M_2(\mathbb C)\}$ on $\mathbb C^2\otimes\mathbb C^2$. The answer $T$ may depend on a tested input subspace. The least test dimension for which the supremum of these restricted distances recovers the full distance on every target is **three**.

The dual witnesses belong to the nuclear unit ball with zero partial trace over the second factor. Testing dimension $k$ keeps precisely the witnesses of rank at most $k$, by extending by zero on the orthogonal complement. By equality of support functions and compact convex hulls, the threshold is the maximum rank of an extreme witness. At rank $r$ write a nuclear unit witness as $UHV^*$ for isometries $U,V$ and positive definite $H$ of trace one. Its extremality is equivalent to
$$
 \{Z=Z^*: \operatorname{Tr}_2(UZV^*)=0\}=\mathbb R H .
$$
Indeed a second kernel direction can be adjusted to be traceless and used to perturb $H$ in both directions. Conversely a midpoint decomposition must attain real pairing one with $UV^*$ on both summands, which forces positive semidefinite middle factors with the same outer isometries. Counting real dimensions yields $r^2-1\le8$, hence $r\le3$.

## A change of metric on the Toeplitz matrices

Let $R_1,R_2: \mathbb C^3\to\mathbb C^2$ extract the first two and the last two coordinates respectively. The equation
$$
 R_1 X R_1^*=R_2 X R_2^*
$$
says precisely that $X$ is Toeplitz. For positive definite $2\times2$ matrices $P_0,Q_0$, set
$$
 P=\sum_{j=1}^2R_j^*P_0R_j,\qquad Q=\sum_{j=1}^2R_j^*Q_0R_j .
$$
Let $G>0$ solve $GPG=Q$, uniquely given by $P^{-1/2}(P^{1/2}QP^{1/2})^{1/2}P^{-1/2}$. Put
$$
 M=G^{1/2}PG^{1/2}=G^{-1/2}QG^{-1/2}
$$
and use the components
$$
 U_j=P_0^{1/2}R_j G^{1/2} M^{-1/2},\qquad
 V_j=(-1)^{j-1}Q_0^{1/2}R_j G^{-1/2} M^{-1/2}.
$$
These define isometries. Writing $X=G^{1/2}M^{-1/2} Z M^{-1/2}G^{-1/2}$, the zero partial trace condition on $UZV^*$ is the Toeplitz equation on $X$. The condition $Z=Z^*$ becomes $XG=GX^*$. Thus if the only Toeplitz solutions are real scalars, the Hermitian kernel is the line through $M$, as required.

## The perturbation

Let $\epsilon$ be small and real. Set
$$
 p=(21-25\mathrm i)/4,\qquad q=21+2p,\qquad
 P_0=\begin{pmatrix}5&\epsilon p\\\epsilon\bar p&3\end{pmatrix},
 \quad Q_0=\begin{pmatrix}5&\epsilon q\\\epsilon\bar q&27\end{pmatrix}.
$$
Both are positive definite for sufficiently small $\epsilon$. Then $G(0)=\operatorname{diag}(1,2,3)$. The solution is smooth near zero by the implicit function theorem, since the derivative of $GPG$ in $G$ at zero multiplies each entry by the sum of two positive diagonal entries of $G(0)P(0)$.

Write $u=1$, $v=\mathrm i$. To first order the diagonal is unchanged, $G_{13}=O(\epsilon^2)$, and $G_{12}=\epsilon u+O(\epsilon^2)$, $G_{23}=\epsilon v+O(\epsilon^2)$, since
$$
 21u+2p=25v+6p=q .
$$
The $(1,3)$ entry of $GPG=Q$ at second order gives $G_{13}=\epsilon^2 w+O(\epsilon^3)$ with
$$
 14w+8uv+p(v+3u)=0,\qquad w=-11/7+11\mathrm i/28 .
$$

Suppose there are nonscalar Toeplitz solutions for arbitrarily small nonzero $\epsilon$. Subtract the real part of the diagonal and normalize in Frobenius norm. Pass to a convergent subsequence of the resulting matrices
$$
 X=\begin{pmatrix}
 \mathrm i a & b & c\\
 d & \mathrm i a & b\\
 e & d & \mathrm i a
 \end{pmatrix},\qquad a\in\mathbb R.
$$
At the limit, $XG=GX^*$ gives $a,b,d\to0$ and $\bar e-3c\to0$, so $c\to c_0\ne0$.

The $(1,2)$ and $(2,3)$ equations give
$$
 2b+\epsilon c_0\bar v=\bar d+o(\epsilon),\qquad
 3b=2\bar d+3\epsilon c_0\bar u+o(\epsilon).
$$
Hence
$$
 b=-\epsilon(2\bar v+3\bar u)c_0+o(\epsilon),\qquad
 \bar d=-\epsilon(3\bar v+6\bar u)c_0+o(\epsilon).
$$

Each diagonal entry of $XG$ must be real. To second order these three equations are
$$
 0=j a +\epsilon^2\operatorname{Im}(c_0\overline{D_j})+o(\epsilon^2),
 \qquad j=1,2,3,
$$
where
$$
 D_1=w-2uv-3u^2,\qquad D_2=6u^2-2v^2,\qquad
 D_3=-3w+3v^2+6uv .
$$
Indeed the off-diagonal contributions to the three diagonal entries are $bG_{21}+cG_{31}$, $dG_{12}+bG_{32}$ and $eG_{13}+dG_{23}$. The diagonal corrections in $G$ contribute $o(\epsilon^2)$ because $a\to0$.

Eliminate $a$, divide by $\epsilon^2$ and take limits. Thus $c_0$ must be a real multiple of each of
$$
 D_2-2D_1=(240+45\mathrm i)/14,\qquad
 D_3-3D_1=(216+135\mathrm i)/14 .
$$
These numbers are linearly independent over the reals, contradicting $c_0\ne0$. Consequently all sufficiently small nonzero $\epsilon$ give the desired scalar kernel. Choosing $H=M/\operatorname{tr}M$ produces an extreme witness of rank three. $\square$
