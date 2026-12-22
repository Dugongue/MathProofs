# Product multiplicities in abelian extensions and subgroups with finite abelianization

We prove an exact convex criterion for prescribed lower bounds on the number of factorizations. It accommodates any number of factors, arbitrary rank, nonsplit extensions and noncentral actions. We then localize the unique product problem to minimal subgroups in a class containing the virtually nilpotent groups. The two results apply together because the center of a normal nilpotent subgroup of finite index has finite conjugacy orbits.

## 1. From vertices to every product

Let $A$ be a torsion-free abelian normal subgroup of $G$ such that each of its elements has finite conjugacy orbit. Write $Q=G/A$, choose a section $s$, and use additive notation in $A$. Fix $m\ge2$, nonempty finite supports $S_i\subset Q$, and positive integer demands $k_c$ for $c\in S_1\cdots S_m$.

**Theorem 1.** The following conditions are equivalent.

1. There are finite subsets $B_i\subset G$ projecting onto exactly $S_i$ such that every element of $B_1\cdots B_m$ above $c$ has at least $k_c$ ordered representations.
2. For each $x\in S_i$ one can choose a nonempty polytope $P_{i,x}$ with vertices in $A\subset A\otimes_{\mathbb Z}\mathbb R$ satisfying the following rule. For a tuple $t=(x_1,\ldots,x_m)$ of product $c$, form
   $$
   P_t=\gamma_t+\sum_i T_{t,i}P_{i,x_i},
   $$
   where $s(x_1)\cdots s(x_m)=s(c)\gamma_t$ and $T_{t,i}$ is conjugation $a\mapsto u^{-1}au$ by the suffix $u=s(x_{i+1})\cdots s(x_m)$. Every vertex of $H_c=\operatorname{conv}\bigcup_{t: \prod x_i=c}P_t$ belongs to at least $k_c$ **distinct tuples' polytopes**, counting tuples even when their polytopes coincide.

All geometry below takes place in finite-dimensional subspaces. A change of section simply translates each fiber's coordinates.

**Proof.** Given the sets, take convex hulls of their fibers in right coordinates $s(x)a$. Multiplication gives exactly the affine sum above. A vertex of $H_c$ occurs among the actual products. Within each tuple containing it there is precisely one representation of that vertex, since an exposing functional must have singleton maximizing faces in all the invertibly transformed summands. This proves necessity.

Conversely, start with the vertices of each $P_{i,x}$ as finite fibers. Let $W_c$ be the resulting finite set of product coordinates above $c$. Its convex hull is $H_c$. Every vertex has at least $k_c$ representations already, by the same face argument.

Let $D$ consist of all nonzero differences within each $W_c$, together with their full conjugacy orbits. This set is finite. Enlarge **every** starting fiber by Minkowski addition of
$$
Z_N=\left\{\sum_{d\in D} n_d d : n_d\in\mathbb Z,\ |n_d|\le N\right\}.
$$
This set is invariant under every suffix action. Thus for any base representation of $w\in W_c$, all displacements $\sum_d t_d d$ with integer $|t_d|\le mN$ are possible. Indeed, split each coefficient into $m$ integers in $[-N,N]$ and undo each suffix action separately. For fixed displacement and a fixed splitting, distinct base quotient tuples remain distinct after enlargement.

Put $k=\max_c k_c$. We may take $N$ arbitrarily large. For each sign pattern $\sigma_d\in\{1,-1\}$ for which no functional is strictly positive on all $\sigma_d d$, fix a relation
$$
\sum_d r_d\sigma_d d=0,\qquad r_d\in\mathbb Z_{\ge0},\quad \sum_d r_d>0.
$$
Indeed, the convex hull contains zero by strict separation, and a minimal convex representation of zero uses affinely independent vectors, hence rational coefficients in a rational basis. Take $N>k$ larger than every coefficient of these finitely many relations.

Consider any enlarged product with coordinate $w+\sum t_d d$ as above. If $|t_d|\le mN-(k-1)$ for some $d$, it has at least $k$ representations. To see this, choose the last $m-2$ coefficients in $[-N,N]$ so the first two must sum to a number in $[-2N+k-1,2N-k+1]$. This is possible by addition of integer intervals. There are at least $k$ splittings between the first two slots. Holding all other choices fixed, these yield different first factors since $d$ has infinite order.

Otherwise each $t_d$ lies within less than $k-1$ of a signed endpoint. The case $k=1$ is immediate. Set $\sigma_d=\operatorname{sign}(t_d)$. If a relation as above exists, subtract $r_d\sigma_d$ from each $t_d$ repeatedly, preserving the displacement, until one coefficient enters the preceding interior range. This occurs in finitely many steps and none can jump across that range since each step is smaller than $N$. Otherwise choose a functional positive on every $\sigma_d d$. It has a unique maximum $v$ on $W_c$, since every nonzero difference occurs in $D$. If $v\ne w$, then $d=v-w$ has $\sigma_d=1$, so we may replace $w$ by $v$ and reduce $t_d$ by one. If $v=w$ no adjustment is needed. Now use the $k_c$ distinct base tuples at $v$ with this same displacement. This also handles empty $D$, when every $W_c$ is a singleton. ∎

**Cyclic endpoints.** For $m=2$, $k_c=2$, $A=\mathbb Z$, write the two intervals as $[-P'_x,P_x]$ and $[-V'_y,V_y]$. The right endpoint and the negative left endpoint of their transformed sum are
$$
\gamma_{xy}+V_y+\begin{cases}P_x&\chi(y)=1\\P'_x&\chi(y)=-1,\end{cases}
\qquad
-\gamma_{xy}+V'_y+\begin{cases}P'_x&\chi(y)=1\\P_x&\chi(y)=-1,\end{cases}
$$
where $\gamma_{xy}$ denotes the cocycle of the pair and $\chi$ the sign action. Both maxima must tie in each class. Even arbitrary integer endpoint data are allowed, since adding a common large constant to all four arrays makes the intervals nonempty without changing ties. This recovers the full cyclic criterion for failure of unique products.

**Amplification.** If a group fails unique products, it has two finite sets whose products all have multiplicity at least two. Concatenating $r$ such pairs gives multiplicity at least $2^r$ in $2r$ slots. Theorem 1 additionally characterizes what is possible with a fixed number of slots and fixed images, where concatenation need not respect the constraints.

## 2. Minimal subgroups in arbitrary Hirsch length

Call a nontrivial finitely generated group primitive here if its abelianization is finite. Let $G$ be torsion-free and locally virtually polycyclic, meaning that each finitely generated subgroup is virtually polycyclic. For a finitely generated $H\le G$, let $N\triangleleft H$ be any finite-index subgroup and $F=H/N$. Write $V=\operatorname{Hom}(N,\mathbb Q)$ with the conjugation action. Call $(H,N)$ a core if

* $H$ is primitive and contains no primitive subgroup of smaller Hirsch length,
* $V^F=0$ and $V^K\ne0$ for every proper $K<F$.

**Theorem 2.** Every failure of local indicability in $G$ contains a core. More precisely, in any primitive subgroup $H_0$, one can obtain such a pair with $N=H\cap N_0$ for **any** prescribed normal finite-index $N_0\triangleleft H_0$. For a subgroup-closed class of these groups, unique products are equivalent to local indicability throughout the class exactly when every core group in the class fails unique products.

**Proof.** A failure of local indicability supplies a nontrivial finitely generated subgroup with no epimorphism to $\mathbb Z$, hence a primitive subgroup. In $H_0$ choose a primitive $H$ minimizing first Hirsch length and then the size of its image in $H_0/N_0$. For $N=H\cap N_0$, restriction identifies $\operatorname{Hom}(H,\mathbb Q)$ with $V^F$. Indeed, it is injective by finite index. For an invariant $f$, take coset representatives $s_x$ and extend by
$$
h\longmapsto |F|^{-1}\sum_{x\in F}f(s_{\bar h x}^{-1}h s_x).
$$
Multiplication and reindexing show additivity, and invariance gives restriction $f$. The same formula applies to the preimage of any $K<F$. That preimage has the same Hirsch length and smaller image, so cannot be primitive. It is infinite and finitely generated, hence has a nonzero rational character. This proves both fixed-space assertions.

For completeness, local indicability implies unique products directly. Translate finite sets on the left and right respectively so both contain the identity. Unless both are singletons, the subgroup generated by their union admits an epimorphism onto $\mathbb Z$. At least one set has nonconstant image. Restrict both to their maximal fibers and use induction on the sum of cardinalities. A unique representation there stays unique globally by maximality. Conversely, a group containing a core that fails unique products inherits that failure. A core with unique products itself violates the proposed equivalence. ∎

For virtually nilpotent groups choose $N_0$ nilpotent by intersecting finitely many conjugates. Then $A=Z(N)$ is normal in $H$, has finite conjugacy orbits, and is nontrivial. Thus Theorem 1 gives a necessary and sufficient geometric test on these cores for the class-wide equivalence. For Bieberbach groups take $N_0$ to be the translation lattice. Its intersection with $H$ is a lattice on its real span, and the finite quotient acts there. If the action has a kernel, replace $N$ by the preimage of that kernel. The new subgroup is abelian since it is central-by-finite and torsion-free (Schur's theorem), and restriction identifies the two rational character spaces equivariantly. The fixed-space condition descends to the faithful quotient. This gives precisely the minimal fixed-point-free holonomy reduction, since finite representations and their duals have equal fixed dimensions by averaging. The equivalence with diffuseness here uses the known equivalence of diffuseness and local indicability for amenable groups (Kionke–Raimbault, *On geometric aspects of diffuse groups*, §2). Every group under consideration is amenable by closure under directed unions.

**A consequence beyond dimension three.** Suppose $G$ is torsion-free locally virtually nilpotent and every primitive subgroup contains a primitive subgroup of Hirsch length at most three. Then unique products, diffuseness, left-orderability and local indicability coincide in $G$. The additional input is the previously established Hirsch-length-three theorem for finitely generated torsion-free virtually nilpotent groups, specifically its assertion that primitive groups in those lengths fail unique products. Indeed, a failure of local indicability now contains such a witness. Local indicability implies left-orderability by Burns–Hale, and a left order gives unique products by taking the largest second factor and then the largest product using that factor. This corollary uses the low-dimensional theorem as an input and does not reprove its individual examples. Its scope includes groups of unbounded Hirsch length, for example any direct product of a torsion-free virtually nilpotent group of Hirsch length at most three with an arbitrary torsion-free abelian group. Every primitive subgroup projects trivially to the abelian factor.