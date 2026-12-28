# Linear size over every field for exact étale stabilizers

Let $A$ be a finite étale group scheme of order $a$ over a field $K$. In *Exact finite étale stabilizers in three consecutive dimensions*, the finite-field construction has an extra logarithmic factor. We remove it uniformly.

**Theorem.** There is a concise absolutely indecomposable three-tensor of format $(n-1,n,n+1)$ with $n$ even and $n=O(a)$ with an absolute implied constant. Its full ordinary scheme stabilizer is $\mathbf G_m^2\times A$ and its special-linear scheme stabilizer is $A$. For $a\ge 2^{20}$ one may take $n=2a+4$ over every field.

The previous theorem handles infinite fields and the bounded range of orders. We give the large finite-field construction. The idea is to use a few observations to bound the number of possible permutations before choosing a second set of labels.

## Equivariant labels

Let $K=\mathbf F_q$, $H=A(\bar K)$ and let $\phi$ act by Frobenius. For a random equivariant label $f$ choose the starting value on each length-$j$ orbit independently and uniformly in $\mathbf F_{q^j}$, and propagate by $f(\phi x)=f(x)^q$.

A system of equalities between distinct arguments touching $u$ distinct elements has probability at most $q^{-u/2}$. Close the equality graph under $\phi$. On the resulting invariant vertex set of size $v$ there are $q^v$ assignments. The assignments constant on each connected component number $q^c$, since the components themselves form a permutation set of size $c$. Each component has at least two vertices, so $c\le v/2$. The same estimate holds if $f(1)=0$ is prescribed, because the component containing the identity, when present, is fixed and both counts lose a factor $q$. It also holds for labels restricted to any invariant subset with no other prescriptions.

Set $L=\log_2 a$ and $r=\lceil8L\rceil$, and choose a subset $R$ of $r$ elements. Take $\alpha$ randomly with $\alpha(1)=0$. For each distinct $x,y$, equality of the vectors $(\alpha(x^{-1}z))_{z\in R}$ and $(\alpha(y^{-1}z))_{z\in R}$ touches at least $r$ arguments. Thus with failure probability at most $a^{-2}$ the vectors distinguish all $x$. The permutation group preserving all directed labels $\alpha(x^{-1}y)$ then has size at most $a^r$, since a permutation fixing $R$ pointwise must be trivial.

Simultaneously require at least $a/32$ nonzero labels outside each proper subgroup $C$. Forcing zero on $v$ positions outside the identity costs at most $2^{-v}$ by orbit closure. Failure for fixed $C$ requires zeros outside $C$ except on a set covered by $\lfloor a/32\rfloor$ positions, since $|C|\le a/2$. Thus the failure probability is at most
$$
\binom a{\lfloor a/32\rfloor}2^{-15a/32}\le 2^{-a/4},
$$
using $\binom ah\le(ea/h)^h$. There are at most $a^{\lceil L\rceil}$ subgroups by padded generating lists, since each new generator at least doubles the subgroup size. The sum of the two failure bounds is less than one for $L\ge20$.

Fix such an $\alpha$. Take $\beta(1)=0$ and $\beta(s)=1$ on the other zeros of $\alpha$. On the invariant subset where $\alpha$ is nonzero choose $\beta$ independently by the same orbit rule. For an $\alpha$-preserving permutation $\sigma$ define
$$
C_\sigma=\{s\in H\mid \sigma(xs)=\sigma(x)s\ \text{for all }x\}.
$$
This is a subgroup and is proper unless $\sigma$ is a left translation. For each $s$ outside it with nonzero $\alpha(s)$ choose $x$ witnessing failure. Preserving the second label requires
$$
\beta(s)=\beta(\sigma(x)^{-1}\sigma(xs)).
$$
These are distinct arguments in the random domain by preservation of the first label. The system touches at least $a/32$ arguments, giving probability at most $2^{-a/64}$. The union bound works since $a^r2^{-a/64}<1$ for $L\ge20$ (compare $(8L+1)L$ with $2^L/64$). Thus the common permutation group is exactly the translations.

## From the two labels to the scheme

Index a matrix $C$ by two copies $L_x,R_x$ of $H$ and vertices $b,c,d,e$. Set
$$
C_{R_y,L_x}=\alpha(x^{-1}y),\qquad C_{L_x,R_y}=\beta(x^{-1}y).
$$
Use unit entries in both directions between $b$ and all $L_x$, between $c$ and all $R_x$, and along $c,d,e$. All remaining entries are zero. In the undirected support the two classes form the complete bipartite graph minus the identity matching. The leaf and its path fix $e,d,c$. After deleting $d,e$ the connected bipartite core has parts $L\cup\{c\}$ and $R\cup\{b\}$, with $b$ the unique opposite nonneighbor of $c$. Thus both classes are preserved and the missing matching imposes a common permutation. Each column has a designated unit entry mapped to a unit entry by all support permutations. Each has at most $a+1$ nonzeros, less than $(n-1)/2$. The columns $d,L_1$ have disjoint supports outside that pair, each of size at least two with another $L$ unused.

For completeness use the coordinate classes $v_i$ modulo the constant vector, a second basis $e_i$, and third-mode slices
$$
v_i\otimes e_i,\qquad M=\sum_i w_i\otimes e_i,\qquad w_i=\sum_j C_{ji}v_j .
$$
The separated columns stay independent modulo the two corresponding simplex vectors by the unused coordinate. Thus combinations involving $M$ with nonzero coefficient have rank at least two. The only rank-one lines are the individual first slices. The slices are independent and all supports full.

Any stabilizing first two factors therefore have the form $\lambda\bar P_\pi$ and $e_i\mapsto u_i e_{\pi i}$ by the unique simplex dependence. Acting on $M$ modulo the first slices gives, for a common nonzero $z$,
$$
\lambda u_i C_{ji}=z C_{\pi j,\pi i}+c_i\quad (j\ne i).
$$
A common zero exists by the column bound and kills $c_i$. Hence the directed support and its undirected union are preserved. The designated unit entries force $\lambda u_i=z$, and preservation of both labels forces translation. The third factor is then $z^{-1}(P_\pi\oplus1)$.

Infinitesimally $Xv_i\otimes e_i+v_i\otimes Ye_i$ has zero $M$ coefficient. In a separated column $h\ne i$, $w_h$ is independent modulo $v_i,v_h$ by its two neighbors and an unused coordinate. Hence $Y$ is diagonal and $X$ preserves every simplex line and is scalar. Applying the resulting action to $M$ forces $Y$ scalar too because each $w_i$ is independent of $v_i$. The tangent dimension two equals the scalar torus dimension, proving smoothness and the scheme description over the algebraic closure. Frobenius acts on both copies by $\phi$ and on translations by the prescribed action, so vector-space descent gives the asserted group over $K$. The permutations are even. The scalar determinant equations have trivial scheme kernel by pairwise coprimality of $n-1,n,n+1$. A proper direct sum would supply a nonscalar connected rescaling torus, which is impossible.

The size conclusion is existential. The two-label choice uses no assumption about the existence of an ordinary graphical regular representation of $H$.
