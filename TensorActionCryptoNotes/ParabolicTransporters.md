# Affine fibers of parabolic tensor transporters

Let $K$ be a field. In the first tensor factor $V_1=V_{1,1}\oplus\cdots\oplus V_{1,s}$ fix a block decomposition. Let $P$ be its block upper triangular invertible group, $L$ the block diagonal subgroup, and $J$ the vector space of strictly upper block triangular endomorphisms. Then $J^s=0$ and $U=I+J$ is the kernel of the map $P\to L$ taking diagonal blocks. Each $g_1\in P$ has a unique expression $g_1=\ell(I+N)$ with $\ell\in L$ and $N\in J$. Indeed its diagonal part is $\ell$, and $\ell^{-1}g_1-I\in J$. Nilpotence makes $I+N$ invertible.

**Theorem.** Fix a tensor $T$, an element $\ell\in L$, and invertible maps $g_2,g_3$ in the other tensor factors. The possible outputs
$$
(\ell(I+N)\otimes g_2\otimes g_3)T,\qquad N\in J,
$$
form an affine space. The fiber over any target $T'$ is empty or a translate of the kernel of an explicitly specified linear map. Over $\mathbb F_q$, a nonempty fiber contains exactly $q^{\dim J-r}$ witnesses where $r$ is the rank of that map.

**Proof.** Put $T_0=(\ell\otimes g_2\otimes g_3)T$ and
$$
M(N)=(\ell N\otimes g_2\otimes g_3)T.
$$
The output is $T_0+M(N)$ and $M$ is linear on $J$. The image is $T_0+M(J)$. If $N_0$ solves $M(N)=T'-T_0$, then the full fiber is $N_0+\ker M$. Rank-nullity gives its dimension and finite-field size. Using the upper-block matrix units as a basis for $J$, Gaussian elimination decides existence, produces a witness and gives a basis of the difference space. $\square$

In the two-block case with block sizes $a,b$, $\dim J=ab$ and $J^2=0$. For equal block sizes $n$, there are $n^2$ radical coordinates. Once the diagonal blocks and other factor maps are specified, all possibilities for those coordinates are given by the linear system. If the fiber is a singleton the radical is determined, while a larger fiber gives observationally equivalent representatives for this tensor pair. The same one-mode theorem applies to flags with more than two blocks, where the radical can be noncommutative.

## Scope of the fixed-factor hypothesis

In two varying modes, products of unknown entries can occur. Over any field let $u(x)$ fix $e_1$ and send $e_2$ to $e_2+xe_1$. The orbit of $e_2\otimes e_2$ under independent $u(x),u(y)$ has three varying coefficients $(x,y,xy)$. That set contains $(0,0,0)$, $(1,0,0)$ and $(0,1,0)$. An affine space containing the origin would contain their sum $(1,1,0)$, which is absent. This shows why the one-factor hypothesis matters, including over $\mathbb F_2$.

The theorem determines the conditional radical fiber. Full parabolic transporter search also involves finding diagonal blocks and other unfixed maps. The conditional calculation is an algebraic statement about the action, independent of any worst-case equivalence for deciding its orbits or any average-case hardness assumption. [Li, Li, Qiao, Tao and Wang, average-case complexity of TI-complete problems](https://arxiv.org/abs/2604.00591)
