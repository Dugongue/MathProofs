# Small tensors for abelian Galois modules

Let $K$ be an infinite field, $E/K$ finite Galois of group $G$, and $A$ a finite commutative étale group scheme split by $E$. Write $M=A(E)$, suppose $mM=0$ with $m\ge2$, and let $r$ be the least number of abelian generators of $M$. Put $s=\max(1,\lceil\log_2 |G|\rceil)$.

**Theorem.** There is a concise absolutely indecomposable tensor of dimensions $(n-1,n,n+1)$ for even
$$
n=O\big(1+m^2 |G|s\, r^2\log(2m)\big)
$$
with stabilizer schemes $A$ for independent special-linear changes and $\mathbf G_m^2\times A$ for ordinary changes. This holds also when the characteristic divides $m$. For fixed splitting extension and exponent the side bound is quadratic in the generator number even when the group order is exponential in that number.

We first realize translations of a kernel of linear equations by a small structure with colored ordered pairs. Its Galois action is part of the construction. We then use a simplex quotient to remove scalar symmetries.

## 1. Equations with a free action on their names

The trivial group can be treated by two fixed vertices of distinct colors in Section 3. Assume $r>0$. Write $M$ additively as a direct sum of $r$ cyclic groups of orders $d_i\mid m$. Identify the summands with the subgroups of $\mathbf Z/m$ killed by $d_i$. Each homomorphism from one such cyclic subgroup into $\mathbf Z/m$ is restriction of multiplication by an integer, since the image of $m/d_i$ must be a multiple of $m/d_i$. Thus each action map on $M$ is represented on the embedded subgroup by an $r$ by $r$ matrix modulo $m$.

Choose at most $s$ generators of $G$ by successive subgroup enlargement. For each $g\in G$ use a vector $x_g$ of $r$ variables modulo $m$, constrained by $d_i x_{g,i}=0$. For every generator $h$ impose
$$
x_{gh}=h^{-1}x_g
$$
using the chosen matrices. The solutions are exactly $x_g=g^{-1}x_1$, since the directed right Cayley graph is connected by directed paths in a finite group. Left translation on the names sends a solution to the solution corresponding to the same left action on $x_1$. In particular the Galois module of solutions is $M$.

Expand each scalar equation by repeated doubling and addition, using fresh names for intermediate sums and identical recipes on each $G$-orbit. Use addition constraints $x+y=z$, equalities and pins to zero. Each auxiliary value is uniquely determined on any solution. The number of variables and constraints is $O(|G|s r^2\log(2m))$. Their names carry a $G$-action preserving ordered lists of arguments.

## 2. Enforcing exactly the kernel

For each variable introduce a separate color class consisting of the $m$ residues with their directed successor relation. For each constraint give a new color to the set of satisfying ordered tuples of residues, using at most $m^2$ elements. Connect each tuple to the residue at each argument position with a directed incidence labeled by the position. If a variable occurs twice, record all applicable position labels on each ordered pair. All these data, including the vertex colors of both endpoints and the equality indicator, define a coloring of the ordered pairs of the resulting set $\Omega$. The group $G$ acts on names and leaves residues and position numbers unchanged, so it acts on the colors as well.

A color-preserving permutation acts on each variable class by a translation because it commutes with successor. The tuple images are forced coordinate by coordinate. Translating a homogeneous constraint preserves its relation exactly when the translation vector satisfies it, by evaluating on the zero tuple and using additivity. Conversely all such translations give unique automorphisms. Consequently the automorphism group is canonically $M$ and the action by conjugation of the Galois permutations is the prescribed one. This step uses no division in $K$.

## 3. A tensor with the exact stabilizer

Let $N=|\Omega|\ge2$. Embed the finite $G$-set of colors equivariantly into $E^\times$. For each orbit choose a primitive element in the fixed field of one stabilizer. Its conjugates give the orbit, and a translation by an element of the infinite base field avoids zero and the previously used finite set. Write $w(x,y)$ for the resulting labels. Over $E$ take a weighted undirected graph on classes $L_x,R_y$ for $x,y\in\Omega$ and four extra vertices $b,c,d,e$. Every cross edge has weight $w(x,y)$. Add unit edges from $b$ to all $L$, from $c$ to all $R$, and along $c,d,e$. Set $n=2N+4$.

The leaf and its path fix $e,d,c$. After removing $d,e$ the connected core is complete bipartite minus the edge $bc$, so $b$ is fixed as the only opposite nonneighbor of $c$. Both classes are preserved. Each vertex has a unit edge necessarily mapped to a unit edge by support permutations. Once weights are preserved, the equality indicator forces the same permutation on both copies and the remaining colors impose precisely $M$. These permutations are even.

For completeness we verify the tensor step of *Exact finite étale stabilizers in three consecutive dimensions*. Let $C$ be the weighted adjacency matrix, $v_i$ the coordinate images in the quotient by the constant vector, and $e_i$ a basis of the second space. Use the $n+1$ slices
$$
D_i=v_i\otimes e_i,\qquad B=\sum_i w_i\otimes e_i,\qquad w_i=\sum_j C_{ji}v_j .
$$
The columns at $d$ and any one $L_x$ have disjoint neighborhoods away from that pair and an unused coordinate at another $L$. Hence their two $w_i$ remain independent modulo the corresponding simplex vectors. Any combination with nonzero $B$ coefficient has rank at least two. The $D_i$ give precisely the rank-one lines and the slices are independent. All supports are full.

A geometric preserving pair thus consists of $\alpha\bar P_\pi$ on the simplex by its unique dependence and $e_i\mapsto\beta_i e_{\pi i}$ on the second mode. Modulo the first slices the last slice transforms by a scalar $z\ne0$. In column $i$ this means
$$
\alpha\beta_i C_{ji}=z C_{\pi j,\pi i}+c_i \qquad(j\ne i).
$$
The maximum degree $N+1$ is less than $(n-1)/2$, so a common zero kills $c_i$. Support preservation now gives the designated unit edges and forces $\alpha\beta_i=z$. Weight preservation follows. The third matrix is forced to be $z^{-1}(P_\pi\oplus1)$.

For infinitesimal matrices $X,Y$ the variation of $D_i$ has zero $B$ coefficient. In a separated column $h\ne i$ the variation is a multiple of $v_i$, whereas $w_h$ is independent modulo $v_i,v_h$ by its two or more neighbors and an unused coordinate. Thus $Y$ is diagonal and $X$ preserves every simplex line, hence is scalar. Each $w_i$ is independent of $v_i$, so varying $B$ forces $Y$ scalar too. The remaining variation is determined by slice independence. Tangent dimension two equals the dimension of the contained scalar torus, proving smoothness. This proves the ordinary stabilizer scheme description.

The Galois action on names acts semilinearly on the spaces and fixes the tensor, so vector-space descent gives the claimed tensor over $K$. Its action on the translation subgroup is the original module action. The special equations on the scalar factors are $\alpha^{n-1}=\beta^n=(\alpha\beta)^{n+1}=1$. The exponents are pairwise coprime, so the scalar kernel is trivial over every test algebra. A proper direct sum would give a nonscalar connected rescaling torus by rescaling one summand reciprocally in two modes. This contradicts the ordinary stabilizer description. The vertex count proves the size estimate.

## 4. Consequence for rational comparisons

For every extension $F/K$ the rational special-linear classes in the split geometric orbit are classified by $H^1(F,A)$, and the same holds for ordinary equivalence. The transporter cocycle gives the kernel of the map from stabilizer cohomology to ambient cohomology. The latter is trivial by Hilbert 90 and the split determinant sequence. The split scalar torus contributes nothing. Forgetting determinant constraints therefore acts as the identity on classes. For any equivalent pair of rational forms the special transporter has exactly $|A(F)|$ points, since twisting the stabilizer by the commutative group acts trivially on it. This last equality concerns special transporters only.

For descent background see J.-P. Serre, *Galois Cohomology*. The distinction between solutions and unique internal lifts is also used in *Signed transport, minimal cut groups and restricted observations*.
