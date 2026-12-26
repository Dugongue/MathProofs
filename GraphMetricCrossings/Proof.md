# Every finite rational metric in the edit geometry of strongly regular Cayley graphs

For simple graphs on $N$ vertices define $\Delta(G,H)$ as the minimum, over all bijections between their vertex sets, of the number of unordered pairs on which adjacency differs, divided by $N^2$. An **alignment** is such a bijection, and it is optimal if it attains the minimum.

**Theorem 1.** Let $(X,d)$ be a finite rational metric space. There is a constant $\lambda>0$ such that for every sufficiently large $D$ there are graphs $G_x$ on the same group $\mathbb F_2^{2D}$ satisfying

$$
\Delta(G_x,G_y)=\lambda d(x,y).
$$

They are connected, vertex-transitive Cayley graphs with the same automorphism group on these labeled vertices. They are strongly regular with parameters

$$
\left(4^D,\;2^{2D-1}-2^{D-1},\;2^{2D-2}-2^{D-1},\;2^{2D-2}-2^{D-1}\right).
$$

In particular they are cospectral. Every finite real metric embeds with distortion at most $1+\varepsilon$ for any $\varepsilon>0$, allowing a common scale.

**Theorem 2.** Suppose the metric is shortest-path distance on a finite connected simple graph $F$ with positive rational edge lengths. In the construction for this presentation, the optimal alignments from $G_x$ to $G_y$ modulo the common automorphism group are in bijection with the shortest paths from $x$ to $y$ in $F$. Moreover the graphs admit simultaneous labelings that are optimal on **every** pair if and only if $F$ contains a spanning tree preserving all its distances.

For example the three vertices of a triangle with unit edges give three mutually equidistant graphs. Each pair has a unique optimal alignment modulo automorphisms. No labeling realizes all three optimal distances together.

The passage from path distances to a binary quotient uses parity on edge sets. For related embeddings into abelian Cayley graphs see [Rigobert and Laurent](https://arxiv.org/abs/2607.07920). The points of our metric space are themselves graphs, with distances minimized over arbitrary permutations of their vertices. The graph family uses the classical relation between binary functions and Cayley graph spectra studied by [Bernasconi and Codenotti](https://doi.org/10.1109/12.755000). We give the full argument.

## 1. A rigid neighborhood of a quadratic graph

Let $V$ be a binary vector space of dimension $D$ and let $W=V^*\oplus V$. Write $N=|W|$, $q(u,a)=u(a)$ and

$$
B(x,y)=q(x+y)+q(x)+q(y).
$$

This is a nondegenerate bilinear form. For $M: V\to\mathbb F_2$ with $M(0)=0$ put $f_M(u,a)=q(u,a)+M(a)$. Let $G(M)$ join $x,y\in W$ if $f_M(x+y)=1$. Write $G_0=G(0)$. All translations preserve these graphs.

Summing the signs $(-1)^{f_M}$ over $u$ gives zero unless $a=0$, hence the total is $2^D$. For any nonzero shift $(v,b)$ the difference of the two exponents at $(u,a)$ and $(u+v,a+b)$ is balanced. If $b\ne0$ use the nonzero linear term $u(b)$, and if $b=0$ use $v(a)$. Thus every two distinct rows of the adjacency matrix differ in $N/2$ entries. The degree is $(N-2^D)/2$, and the number of common neighbors of distinct vertices is the degree minus $N/4$, as claimed. It is positive for $D\ge2$. The square of the adjacency matrix is a linear combination of the identity and the all-ones matrix with common coefficients. The degree and zero trace then determine the spectrum.

**Rigidity lemma.** Put $\eta=10^{-5}$. If $M,M'$ each have support of density at most $\eta$, every optimal alignment between $G(M)$ and $G(M')$ has the form

$$
x\longmapsto Tx+t,\qquad T\in\mathrm{GL}(W),\qquad q(Tx)=q(x).
$$

**Proof.** Each adjacency row differs from its row in $G_0$ in at most $\eta N$ entries. The identity incurs at most $2\eta N^2$ ordered errors. Thus an optimal permutation $\pi$ incurs at most $4\eta N^2$ ordered errors as a self-map of $G_0$. Say $x$ is good if

$$
q(x+y)=q(\pi x+\pi y)
$$

fails for at most $N/100$ values of $y$. At most $0.004N$ vertices are not good.

For each $z$ choose good $x,x+z$ and put $Tz=\pi x+\pi(x+z)$. This is independent of the choice. Indeed adding the two good-row equations gives

$$
B(z,y)=B(Tz,\pi y)+c_x
$$

for at least $0.98N$ values of $y$, where the constant can depend on $x,z$. Two different candidate vectors would yield a nonzero linear form constant on more than half the values of $\pi y$. To see additivity, choose $x,x+z,x+z+w$ all good and use the three pairs. Also $Tz\ne0$ for $z\ne0$. On the good set $\pi$ agrees with $\tau(x)=Tx+t$ for some $t$, by taking differences with one fixed good point.

For uniform independent $x,y$, the probability that $q(T(x+y))\ne q(x+y)$ is at most $4\eta+0.008$. A nonzero multilinear polynomial over $\mathbb F_2$ of degree at most two is nonzero on at least one quarter of its inputs. Fix all variables outside a monomial of highest degree. Its coefficient remains one, so at least one assignment of the remaining variables succeeds. Reducing squared binary variables to first powers gives the same statement for all quadratic functions. Consequently $\tau$ is an automorphism of $G_0$.

Finally let $S$ be the set where $\pi$ differs from $\tau$. For each $x\in S$, the images $\pi x$ and $\tau x$ have neighborhoods differing in $N/2$ positions in $G_0$. Outside $S$ the maps agree. Thus at least $(1/2-2\eta)N-|S|$ edges from $x$ to the complement of $S$ are misclassified by $\pi$ in the original comparison, while at most $2\eta N$ are misclassified by $\tau$. Inside $S$ at most $\binom{|S|}{2}$ errors could favor $\pi$. Since $|S|\le0.004N$, replacing $\pi$ by $\tau$ strictly improves the comparison unless $S$ is empty. $\square$

## 2. Marking the allowed translations

Let $C$ be a fixed finite-dimensional binary vector space. Take

$$
V=\mathbb F_2^r\oplus C,\qquad a=(s,c),\qquad b(s)=s_1.
$$

We will take $r$ arbitrarily large with $C$ fixed. On $W$ use the following labels, ignoring $u$:

$$
L(u,s,c)=
\begin{cases}
(0,s,c)&b(s)=0,\\
(1,s)&b(s)=1 .
\end{cases}
$$

Let $p=2^{-20}$. For all sufficiently large $r$ there is a bit on each label, zero at the label of the origin, giving a function $K(a)$ such that

* its support has density at most $2p$,
* for every invertible linear $T$ of $W$ not preserving $L$ pointwise, $K(a(x))$ and $K(a(Tx))$ disagree on at least a $p/8$ fraction of $W$, where $a(x)$ is the $V$ coordinate.

**Proof.** Such a $T$ changes at least a quarter of all labels, measured by sampling the input uniformly. If its $s$ coordinate differs as a linear map, then it differs on at least half the inputs. Otherwise the change of $c$ on the subspace $b(s)=0$ is a nonzero linear map, which is nonzero on at least half of that subspace.

Assign independent Bernoulli bits of mean $p$ to all labels except the prescribed zero. At unequal labels the chance of different bits is at least $p$, so the expected disagreement is at least $p/4$. The expected support density is at most $p$. Write $\mu_\ell$ for the mass of label $\ell$. Changing its bit alters either statistic by at most $2\mu_\ell$, since $T$ preserves the uniform measure. The sum of squares of these bounds is at most $4\cdot 2^{-r}$.

For clarity, revealing the independent bits one at a time gives a martingale of conditional expectations with increments bounded in absolute value by $2\mu_\ell$. A mean-zero variable bounded by $h$ in absolute value has exponential moment at parameter $t$ at most $\cosh(th)\le\exp(t^2h^2/2)$ by convexity. Iterating conditionally and optimizing the exponential Markov bound gives one-sided deviation probability at most $\exp(-z^2 2^r/8)$ at deviation $z$. Taking $z=p/8$ suffices even after a union bound over at most $2^{4D^2}$ maps, since $D=r+\dim C$. $\square$

Let $\mathcal A$ consist of the affine maps $x\mapsto Tx+t$ whose linear part preserves $q$ and $L$. Preserving $L$ means $L(Tx)=L(x)$ for every $x$. In particular $s$ stays fixed, and the change of $c$ is a linear map vanishing on $b(s)=0$. Hence

$$
a(Tx)=(s,c+b(s)h)
$$

for a single $h\in C$. The map $\psi\colon \mathcal A\to C$ sending each alignment to this $h$ is a surjective homomorphism. Indeed the shear $P(s,c)=(s,c+b(s)h)$ lifts to $T(u,a)=(u\circ P^{-1},Pa)$ preserving $q$. Translations do not affect differences between vertices.

## 3. Exact weighted quotient distance

Take $m\ge1$, a binary subspace $C\subseteq\mathbb F_2^m$ and positive integer weights $w_1,\ldots,w_m$. Write $\|z\|_w=\sum_{i \,\mid\, z_i=1}w_i$ and choose a power of two $W_0\ge\sum_iw_i$. Use the preceding construction with this $C$. Put $\kappa=2^{-30}$ and $\lambda=\kappa/(2W_0)$.

For each $i$ reserve a disjoint set $S_i$ of $\kappa 2^r w_i/W_0$ values of $s$ with $b(s)=1$. These are integer sizes for large $r$ and their sum is at most $\kappa 2^r$. For $z\in\mathbb F_2^m$ use

$$
M_z(s,c)=
\begin{cases}
K(s,c)+z_i+c_i & s\in S_i,\\
K(s,c) & s\notin\bigcup_i S_i.
\end{cases}
$$

Write $H_z=G(M_z)$. All supports have density at most $2p+\kappa<\eta$ and the origin retains value zero. The rigidity lemma applies. For an affine map whose linear part preserves $q$, the fraction of **ordered** errors equals the probability that $M_z(a(x))$ and $M_{z'}(a(Tx))$ differ on uniform $x\in W$, since the difference of two uniform independent vertices is uniform. If $T$ does not preserve $L$, this fraction is at least $p/8-2\kappa>\kappa$, whereas the identity costs at most $\kappa$.

All optimal alignments therefore belong to $\mathcal A$. For an element of $\mathcal A$ with image $h$ under $\psi$, the label bits cancel and the discrepancy on $S_i$ is exactly $z_i+z'_i+h_i$ over the binary field. Dividing the ordered error fraction by two gives the normalized cost of this alignment. Thus

$$
\Delta(H_z,H_{z'})=\lambda\min_{h\in C}\|z+z'+h\|_w.
$$

Moreover the optimal permutations are precisely the inverse images under $\psi$ of the minimizers. Taking $z=z'$ shows that every automorphism group equals $\ker\psi$. In particular different choices of $h$ correspond to different alignment classes even after automorphisms at both ends.

## 4. Shortest paths and simultaneous labeling

Scale all lengths in $F$ by one positive integer to make them integral. Assume there are at least two vertices, since for one vertex the unmodified graph suffices. Index coordinates by the $m$ edges and use their scaled lengths as weights. Let $\partial$ send an edge to the sum of its two endpoint vectors over the binary field and put $C=\ker\partial$. Fix a root $o$ and for each vertex $x$ let $z_x$ be the edge set of a path from $o$ to $x$, with $z_o=0$.

The words $z_x+z_y+h$ as $h$ ranges over $C$ are precisely the edge sets with odd boundary $x,y$, meaning empty boundary when $x=y$. For $x\ne y$ the two odd vertices are in a single component by the parity of the degree sum in each component. Such a set therefore contains a path between them. By positivity, the minimum-weight sets are exactly shortest paths. For $x=y$ only the empty set minimizes. Section 3 now gives the required distances and identification of optimal alignment classes for $G_x=H_{z_x}$, absorbing the length scaling into the constant. Taking $F$ complete with the prescribed metric lengths proves Theorem 1. For a real metric round each positive distance $d$ up to $\lceil Md\rceil/M$. This preserves the triangle inequality and increases every positive distance by a factor at most $1+\varepsilon$ once $M$ is large.

For simultaneous labelings let $\pi_x$ take a common labeled set to the vertices of $G_x$, using $\pi_o=\mathrm{id}$ after a common relabeling. Pairwise optimality requires each $\pi_x$ to belong to $\mathcal A$. The relative alignment from $x$ to $y$ then has image $\psi(\pi_x)+\psi(\pi_y)$. Hence simultaneous optimality is equivalent to the existence of shortest root paths

$$
P_x=z_x+\psi(\pi_x)
$$

whose pairwise symmetric differences are shortest paths between the endpoints. Conversely one can lift any such family by surjectivity of $\psi$.

If $v$ lies on $P_x$, equality of distances through $v$ gives

$$
\|P_x\|_w=\|P_v\|_w+\|P_v+P_x\|_w.
$$

Positivity forces $P_v\subseteq P_x$, so $P_v$ is the prefix ending at $v$. Orient the paths outward from the root. Each nonroot vertex has one predecessor, and the distance to the root strictly decreases on following predecessors. Thus the paths form a spanning tree. Their symmetric differences are its paths, which preserve all distances by assumption. Conversely the root paths of any distance-preserving spanning tree meet the requirement. This proves Theorem 2. $\square$
