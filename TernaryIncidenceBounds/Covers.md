# A fixed tower of finite groups for the 81-edge inequality

One explicit sequence of triples of permutations suffices for the unrestricted physical optimum. Each triple acts regularly through a finite group. The inverse visibilities increase to the unrestricted inverse visibility. Their exact tests involve one real group-algebra element and four subgroup restrictions. The approximation below has a quantitative guarantee for every fixed input size.

We use the [incidence theorem](../TernaryPhaseOptimum/Incidence.md), Sections 1, 2 and 4. Write $V=(\mathbb Z/3)^3$ and let $\mathcal L$ be its coordinate lines. Write $C_r$ for the maximum of
$$
\sum_{v\sim L}\|\sqrt{\rho_v} X_{vL}\sqrt{\sigma_L}\|_1
$$
for incidence-supported block contractions $X$, positive point and line blocks of total trace one on each side, all blocks of size $r$. Write $\chi$ for the infimum generalized visibility of three ternary measurements over finite dimensions. The incidence theorem gives
$$
\chi^{-1/2}=\sup_r C_r,\qquad C_r=\max_U\gamma(U),
$$
where $U$ consists of unitary edge labels of size $r$ and $\gamma(U)$ is the minimum of $\max_v\|A_v\|$ subject to $A_v^*B_L=U_{vL}$ on edges and $\|B_L\|\le1$. The maps take the label space into a common Hilbert space. The generalized visibility of the associated projective family is $\gamma(U)^{-2}$.

## The tower

Let $\Gamma=C_3*C_3*C_3$ with generators $x_1,x_2,x_3$. For $n\ge3$ take
$$
Q_n=\Gamma\Big/\bigcap_{\pi: \Gamma\to S_n}\ker\pi .
$$
The intersection runs over homomorphisms. This is a finite group, with natural surjections $Q_{n+1}\to Q_n$ and $q:Q_n\to V$ taking $x_i$ to $e_i$. Indeed representations by permutations on fewer letters can be padded by fixed points, and the three coordinate maps into $C_3$ each act on three letters.

Use the same letters for the images of the generators. Put
$$
K=\ker q,\qquad D_i=q^{-1}(\langle e_i\rangle).
$$
Write $E_S$ for discarding the coefficients outside a subgroup $S$. Positivity in each group algebra means positivity as a matrix in its left regular representation. Define
$$
t_n=\min\{t: \ h\in\mathbb R[Q_n],\quad h\ge0,\quad E_K h\le t\,1,\quad
 E_{D_i}h\ge 1+x_i+x_i^2\quad(1\le i\le3)\}. \tag{1}
$$

**Theorem.** $t_n$ is the inverse visibility of the three spectral measurements of the left translations by $x_i$ on $\ell^2(Q_n)$. It satisfies
$$
t_n\uparrow\chi^{-1}.
$$
More precisely, for $0<\delta\le1$ and $r\ge1$, put
$$
B=(1+32\sqrt r/\delta)^{2r}.
$$
For every integer $m\ge128rB/\delta^2$,
$$
 C_r\le\sqrt{t_{27m}}+\sqrt3\,\delta. \tag{2}
$$
Consequently the sharp inequality with the [phase comparison value](../TernaryPhaseOptimum/Root.md) $\sqrt{1+s_*}$ is equivalent to feasibility of (1) at $t=1+s_*$ for every $n$. Any strict violation already occurs for a finite regular action in this fixed tower.

## Proof of the group-algebra test

Let $\lambda$ denote left translation. Label the spectral projections of $\lambda(x_i)$ by the eigenvalues $\omega^{-a}$ where $\omega=\exp(2\pi\mathrm i/3)$. The zero projection in the outcome numbering is $(I+\lambda(x_i)+\lambda(x_i)^2)/3$. The diagonals acting on the basis at $g$ by $\omega^{u\cdot q(g)}$, for $u\in V$, translate the outcomes by $u$. The point spaces are the fibers over $V$ and have dimension $|K|$.

Averaging the parent over these translations as in the incidence theorem shows that inverse visibility is the least $t$ admitting a positive matrix $H$ with
* compression to each point fiber at most $tI$,
* compression to each entire line fiber in direction $i$ at least the restriction of $I+\lambda(x_i)+\lambda(x_i)^2$.

Indeed the averaged parent is given by the diagonal conjugates of a seed divided by 27. Normalization fixes the seed's point diagonal blocks to $I$, and taking a marginal keeps its line blocks divided by three. Rescale by inverse visibility to obtain $H$. For the converse pad its point diagonal blocks up to $tI$ and divide by $t$.

Right translations permute these constraints, since they translate $V$ and commute with the three left translations. Averaging gives $H=\lambda(h)$ since a matrix commuting with all right translations is determined by its column at the identity through right translation. Entrywise conjugation and averaging allow real coefficients. The fiber through the identity of each type is precisely $K$ or $D_i$. Compression of $\lambda(h)$ to $\ell^2(S)$ gives the left regular matrix of $E_S h$, and the other fibers are right translates. This proves (1) in both directions. The minimum exists by the bound on the diagonal and positivity, with $3\,1$ feasible at $t=3$.

For any unitary representation $\pi$ of a finite group $Q$, the isometry
$$
\xi\longmapsto |Q|^{-1/2}\sum_{g\in Q} e_g\otimes\pi(g^{-1})\xi
$$
intertwines $\pi$ with a multiple of left translation. Spectral measurements in $\pi$ therefore have visibility at least that in the regular representation, by tensoring a parent with an identity and compressing. Apply this to the quotient maps of the tower to get monotonicity. Also $t_n\le\chi^{-1}$.

## Simultaneous approximation by permutations

Finite-image approximation for free groups has a classical representation-theoretic formulation in the work of [Lubotzky and Shalom, *Finite representations in the unitary dual and Ramanujan groups*](https://doi.org/10.1090/conm/347/06272). We give the bounded-size compression argument needed here directly. The approximations in this step impose no relations on the original edge labels. Order three enters through incidence in the next step.

For any collection of unitaries $U$ on $\mathbb C^r$, there is one contraction $J: \mathbb C^r\to\mathbb C^m$ and a permutation matrix $P_U$ for each unitary such that
$$
 \|U-J^*P_U J\|\le\delta. \tag{3}
$$
Use normalized rotation-invariant measure on the complex unit sphere and set $a=\delta/(8\sqrt r)$. Partition the sphere into at most $B$ measurable cells of diameter at most $a$. Indeed a maximal $a/2$-separated set covers by balls of radius $a/2$, and the disjoint open balls of radius $a/4$ about its points lie in the ball of radius $1+a/4$ in real dimension $2r$. Resolve ties by a fixed ordering.

Using nonatomicity cut each cell into pieces of measure $1/m$ plus a remainder of measure less than $1/m$. Pool the remainders and divide them into at most $B$ further pieces of measure $1/m$, called bad pieces. Let the resulting $m$ pieces be $F_j$ with mean vectors $z_j$. Set
$$
 (J\xi)_j=\sqrt{r/m}\,z_j^*\xi .
$$
The map $\xi\mapsto\sqrt r\,z^*\xi$ into square-integrable functions of $z$ is isometric by rotational invariance and the trace. Averaging it on the pieces gives $J$ in normalized indicator coordinates. Thus $J$ is contractive and the squared norm of the discarded part gives
$$
 \|I-J^*J\|\le r(a^2+4B/m),
$$
since distances to means are bounded by $a$ on good pieces and by two otherwise.

For fixed $U$, the bipartite relation $U F_j\cap F_k\ne\varnothing$ admits a perfect matching by Hall's theorem. Indeed any collection of images has the same measure as its source collection, so meets at least as many pieces. Let $P_U e_j=e_{p(j)}$ be the matching permutation. Then $\|U z_j-z_{p(j)}\|\le 2a$ when both pieces are good, by taking an intersection point. For at most $2B$ exceptional indices use the bound two. Hence
$$
 \|JU-P_U J\|\le\sqrt{4ra^2+8rB/m}.
$$
Adding the preceding bound on $\|I-J^*J\|$ gives (3), since the sum is at most $3\delta^2/64+\delta/\sqrt8\le\delta$.

## From edges to the regular action

For arbitrary edge matrices the same definition of $\gamma$ gives a triangle inequality. To combine two factorizations of positive costs $c_j$, stack the $B$ maps with weights $\sqrt{c_j/(c_1+c_2)}$ and the $A$ maps with reciprocal weights. Zero labels can simply be omitted. Also
$$
 \gamma((J^*P_{vL}J)_{vL})\le\gamma(P),\qquad
 \gamma(E)\le\sqrt3\max_{v\sim L}\|E_{vL}\|.
$$
The first follows by precomposing both maps with $J$. For the second let $B_L$ be the inclusion into the $L$ component of a direct sum and take $A_v$ with components $E_{vL}^*$ on the three incident lines and zero elsewhere. Applying (3) gives
$$
 \gamma(U)\le\gamma(P)+\sqrt3\,\delta.
$$

The incidence measurements for permutation labels $P_{vL}$ have Fourier generators $Y_i=\sum_a\omega^{-a}P_{i,a}$, where $P_{i,a}$ now denotes the outcome projection. On the fiber at $v$ the generator advances to $v+e_i$ by
$$
 P_{v+e_i,L}P_{vL}^*,\qquad L\parallel i,\quad v\in L.
$$
Indeed summing the three Fourier phases retains exactly this block. These are permutations on $27m$ letters whose cubes are the identity by telescoping. The resulting representation of $\Gamma$ factors through $Q_{27m}$ by definition. The regular action comparison above gives $\gamma(P)^2\le t_{27m}$. This proves (2). Letting $\delta$ tend to zero for each fixed $r$ and then taking the supremum proves the theorem.

## Two structural consequences

**Large girth.** The regular examples can be required to have arbitrarily large incidence girth. Use points $g\in Q_n$ and lines the triples $\{g,x_i g,x_i^2 g\}$ of each direction. This is a connected cover of the coordinate incidence graph. A simple incidence cycle of length $2\ell$ would give a nonempty reduced word of $\ell$ syllables in the free product acting trivially in $Q_n$, since consecutive lines have different directions. Such a word survives whenever $n\ge 2\ell+1$. To see this, read the syllables in action order, taking a path on $\ell+1$ distinct letters. Complete each step with one extra distinct letter into a three-cycle oriented so the indicated power of its generator performs that step. For any one generator the assigned cycles are disjoint because successive syllables have different generators. Their products define an action in $S_{2\ell+1}$ in which the word moves the starting letter. This proves the girth assertion.

**Compatible certificates.** At any common feasible $t$ one may choose all $h_n$ compatibly under group-algebra quotient maps. The maps preserve positivity by the regular action comparison, and commute with the subgroup restrictions since the subgroups are full preimages under the quotient maps. Thus any certificate at a higher level pushes down to all lower levels. Compactness at each level and a diagonal subsequence give compatible certificates.

The theorem isolates an exact sequence of finite tests. Estimate (2) depends on the input size. It supplies neither a uniform truncation bound nor a proof that all the tests pass at the phase comparison value.
