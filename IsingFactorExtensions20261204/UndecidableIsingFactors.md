# Undecidable factor-of-IID existence on a fixed regular tree

Fix the infinite 12-regular tree. There are a fixed finite alphabet, fixed commuting strictly positive rational doubly stochastic matrices indexed by that alphabet, and a fixed affine rule that assigns signed rational Ising edge parameters to the tree. The only input is a rational initial probability vector for the matrix products. Deciding whether the resulting free zero-field Ising law is an equivariant factor of IID vertex labels is co-recursively-enumerable complete. The same undecidability holds with six fixed positive doubly stochastic matrices of size 7, with no commuting requirement. In both versions the tree and its local rules for computing parameters are fixed, and all finite cylinder probabilities are rational and computable from the input.

The comparison is exact at the threshold. For any fixed rational $\delta>0$ one can arrange that the absolute value of each nonzero parameter differs from $1/3$ by less than $\delta$. The supremum of the excess above $1/3$ is computable with a uniform explicit error bound, even though testing whether that supremum is zero is undecidable.

## From one matrix word to one regular component

The edge parameter $\theta_e$ is the correlation across an edge, equal to $\tanh\beta_e$ for an interaction energy $\beta_e$. For a fixed environment $\theta$, factor-of-IID means a Borel map of independent uniform vertex labels to spins with the free law that commutes, almost surely for each automorphism, with every automorphism preserving the edge parameters. The positive construction below is equivariant on every input.

Let $B$ be the bi-infinite path on $\mathbb Z$ with five undirected loops at each vertex, where a loop has two oriented incidences. Construct its universal cover $T$ as the tree of finite nonbacktracking oriented walks starting at level 0. Appending an incidence or removing the last incidence gives its edges. Each walk has 12 incident tree edges. The level of its endpoint gives a map from $T$ to $\mathbb Z$. Edges projecting to loops are horizontal. The rest are vertical. Deleting the vertical edges partitions $T$ into infinite 10-regular trees, each lying at a single level. This description gives an explicit computable presentation of the ordinary infinite 12-regular tree. A cylinder on a finite vertex set can be evaluated by summing over the missing spin assignments on its finite connecting subtree.

Fix a computable enumeration of all words on the chosen alphabet at the integer levels, for example by length and then lexicographic order, followed by a fixed bijection from $\mathbb N$ to $\mathbb Z$. For each level $n$ choose a magnitude $h_n\in(0,1)$, and let the horizontal edge parameter there be $(-1)^n h_n$. Give every vertical edge parameter zero. For these environments,
$$
 \text{the free law is a factor of IID}
 \quad\Longleftrightarrow\quad
 h_n\le 1/3\text{ for every }n. \tag{1}
$$

To prove sufficiency, the spin law is a product of its free laws on the horizontal components. Indeed on any finite connected subtree $D$ a specified spin pattern $\sigma$ has probability
$$
 \frac12\prod_{e=uv\in E(D)}\frac{1+\theta_e\sigma_u\sigma_v}{2}.
$$
Deleting the vertical edges inserts a factor $1/2$ per deleted edge, giving exactly the product of the free components' cylinder probabilities. The portion of each horizontal component in $D$ is connected when nonempty, since it is an intersection of subtrees. Sample independently in each component with the signed 10-regular-tree sampler for $|\theta|\le1/3$. For each distinct parameter in the countable environment, choose one everywhere-equivariant homogeneous sampler, and transport it by any isomorphism from a reference 10-regular tree. The choice of isomorphism disappears by equivariance. Every automorphism preserving the parameters preserves the horizontal decomposition, since horizontal parameters are nonzero. It can only exchange components with the same parameter, so the product sampler is equivariant for the required group.

For completeness, the signed sampler in this argument follows from the ferromagnetic observation-recovery theorem. At magnitude $h\le1/3$ its Brownian-input map $F$ recovers the planted spin $\sigma$ from innovations $W=X-\int m\,dt$, with $X_v(u)=u\sigma_v+B_v(u)$ and $m$ the posterior mean. The joint experiment is invariant under changing the signs of $\sigma$ and all Brownian paths. The posterior mean transforms with the same sign by conditional expectation. This implies $(\sigma,W)\overset d=(-\sigma,-W)$, hence $F(-W)=-F(W)$ almost surely. At radius $R$, take the conditional mean of $F_v$ given the Brownian labels in the ball about $v$. Average a Borel version over rooted ball automorphisms and then take its odd part. These operations preserve the conditional mean almost surely and give a common pointwise-invariant odd ball rule at every vertex. On a negative component, multiply the input at $u$ by $(-1)^{\operatorname{dist}(u,v)}$ in the rule for $v$. Taking the sign of the limit superior gives a pointwise-equivariant sampler. To check its law, use any bipartition signs $b_v$ in the proof. The ball rule is $b_v$ times the original ball rule on the paths $b_uW_u$. These paths have the original product law, and the conditional means converge almost surely at all vertices. Thus the sampled spins are the positive Ising spins multiplied by $b_v$, which changes the sign of every edge parameter. [Ferromagnetic observation recovery, Propositions 4.1 and 8.6](https://github.com/openai/math/tree/main/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026)

For necessity, fix a horizontal component $C$. Every vertex of $T$ has a unique nearest point in $C$. The fibers of this nearest-point map at the vertices of $C$ are isomorphic rooted level-decorated trees. One may see this by matching the two vertical incidences at each root and recursively matching unused oriented incidences projecting to the same base incidences. The only edges between distinct fibers are the corresponding edges of $C$. Consequently every automorphism of $C$ lifts to a parameter-preserving automorphism of $T$ by using fixed identifications of all fibers with a reference rooted fiber and applying the identity on their fiber coordinates. Pack the independent labels of each fiber into one label at its root using its fixed identification. The packed labels are IID, and a product of countably many uniform labels can be generated from one uniform label. Thus restriction of any global factor to $C$ is an ordinary full-automorphism factor of IID on the 10-regular tree. At distance $r$ the absolute spin correlation is $h_n^r$. The factor-of-IID correlation theorem bounds it by $(1+4r/5)3^{-r}$. This forces $h_n\le1/3$ and proves (1), including necessity against factors allowed to see all labels outside $C$. [Backhausz, Szegedy and Virág, *Ramanujan graphings and correlation decay in local algorithms*](https://arxiv.org/abs/1305.6784)

## Fixed commuting matrices

Let $P(t,x_1,\ldots,x_k)$ be a fixed integer polynomial such that an index $t\in\mathbb N$ is in a fixed halting-complete set exactly when $P(t,x)=0$ for some $x\in\mathbb N^k$. Such a polynomial exists by the Davis–Putnam–Robinson–Matiyasevich theorem. Put $Q_t(x)=1-P(t,x)^2$. Since its values on $\mathbb N^k$ are integers, $Q_t(x)>0$ holds exactly at the required zeros. [Matiyasevich, *Diophantine representation of enumerable predicates*](https://doi.org/10.1070/IM1971v005n01ABEH001004)

Choose $D$ bounding the degree of $Q_t$ in each variable uniformly in $t$. Let $V=\mathbb Q^N$ have coordinates indexed by $\alpha\in\{0,\ldots,D\}^k$, where $N=(D+1)^k$. Let $v(x)_\alpha=x^\alpha$. Use the convention $0^0=1$, so $v(0)$ is the basis vector of the zero multi-index. The binomial formula defines a fixed linear map $U_i$ with $U_i v(x)=v(x+e_i)$. Explicitly,
$$
 (U_i y)_\alpha=\sum_{j=0}^{\alpha_i}\binom{\alpha_i}{j}
                    y_{\alpha+ (j-\alpha_i)e_i}.
$$
The maps commute, because each acts only on the index in coordinate $i$.

Set $m=N+1$ and let $H$ be the zero-sum hyperplane in $\mathbb Q^m$. Choose a rational isomorphism $I:V\to H$ with $I v(0)=e_1-\mathbf1/m$. One explicit choice uses $e_j-e_m$ for the remaining basis vectors, with $2\le j\le N$. Let $R\colon\mathbb Q^m\to V$ be its inverse on $H$ and zero on $\mathbf1$. Then $RI=1_V$, $Re_1=v(0)$, and $IR=1_{\mathbb Q^m}-J$, with $J=\mathbf1\mathbf1^\mathsf T/m$. Choose a fixed positive rational $\eta$ sufficiently small that every entry of
$$
 M_i=J+\eta I U_i R
$$
is positive. This is effective since the matrices are rational and finite in number. Their row and column sums are one, since $R\mathbf1=0$ and $\mathbf1^\mathsf T I=0$. Products of $J$ with the perturbation in either order vanish, and $RI=1_V$. Thus the $M_i$ commute, and for a word $w$ whose letter counts are $x$,
$$
 M_w= J+\eta^{|w|} I U_1^{x_1}\cdots U_k^{x_k}R .
$$
This includes the empty word by $J+IR=1_{\mathbb Q^m}$.

Write $q_t$ for the coefficient row of $Q_t$, so $q_t v(x)=Q_t(x)$. Choose
$$
 \pi_t=\mathbf1^\mathsf T/m+a_t q_tR,\qquad
 a_t=\frac1{2m(1+\|q_tR\|_\infty)}.
$$
This is a positive rational probability row, computable from $t$. Applying the product formula gives
$$
 \pi_t M_w e_1=1/m+a_t\eta^{|w|}Q_t(x). \tag{2}
$$
Both the matrices and the coordinate $e_1$ are fixed independently of the halting input.

For any rational probability row $\pi$ in this fixed dimension, let the level with word $w$ have magnitude
$$
 h_w=1/3+\epsilon(\pi M_w e_1-1/m),
 \qquad 0<\epsilon<\min(\delta,1/3),
$$
with fixed rational $\epsilon$. These are valid magnitudes in $(0,1)$ because the products are stochastic. By (1) and (2), the Ising law for $\pi_t$ is a factor of IID precisely when $t$ does not halt. For general input $\pi$, enumerate the words and perform rational comparisons to detect any magnitude strictly above $1/3$. This semidecides non-factorability, proving co-recursively-enumerable completeness.

The part of the probability simplex admitting a factor is the compact convex set
$$
 K=\bigcap_w\{\pi:\ \pi M_w e_1\le 1/m\}.
$$
The normalized excess $L(\pi)=\sup_w(\pi M_w e_1-1/m)$ is nonnegative. To see this and compute it to arbitrary precision, choose a fixed rational $0<\gamma<1$ such that $M_i\ge\gamma J$ entrywise for all $i$. Each $M_i=\gamma J+(1-\gamma)B_i$ for a doubly stochastic matrix $B_i$. For a zero-sum row, multiplication by $M_i$ contracts its $\ell^1$ norm by at least the factor $1-\gamma$, since the $J$ part vanishes and stochastic multiplication is an $\ell^1$ contraction. Thus
$$
 |\pi M_w e_1-1/m|\le 2(1-\gamma)^{|w|}.
$$
A maximum over 0 and the excesses of all words of length below a chosen cutoff approximates $L$ with this explicit tail error. Nevertheless $L=0$ is undecidable on rational inputs. The same bound shows that all the nonzero horizontal coupling magnitudes approach $1/3$ as the word lengths grow, uniformly in the starting distribution.

## Seven-coordinate version and prior work

Rote's published Theorem 1(b) gives six fixed positive doubly stochastic rational matrices of size 7 and one accepting state, with undecidable strict-cutpoint emptiness at $1/7$ as only the rational initial distribution varies. Use those matrices with the preceding level construction and replace $1/m$ by $1/7$. This gives a low-dimensional undecidability theorem separately from the commuting construction. [Rote, *Probabilistic Finite Automaton Emptiness Is Undecidable for a Fixed Automaton*, Theorem 1(b)](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/html/LIPIcs.MFCS.2025.86/LIPIcs.MFCS.2025.86.html)

Bell already established undecidability of strict-cutpoint emptiness for commutative probabilistic automata. The finite matrix construction above keeps the commuting bulk fixed and places the program input in the initial probability vector. The tree result reads out the strict matrix inequality through the signed critical Ising law. Targeted searches found the matrix-product and homogeneous spin inputs separately. Priority for their tree-sampling combination remains unverified. [Bell, *Polynomially ambiguous probabilistic automata on restricted languages*](https://arxiv.org/abs/1902.09407)

## Undecidability with every edge parameter bounded away from zero

There is also one fixed connected graph of maximum degree 14 on which the same decision problem is co-recursively-enumerable complete and every edge parameter is nonzero, with all magnitudes in any prescribed neighborhood of $1/3$. The graph has only finitely many vertex orbits before the edge parameters are assigned. Use the same fixed $T_{12}$ and replace each vertical edge by two internally disjoint three-edge paths. On one path all three parameters are $1/3$. On the other path the parameters are $1/3,-1/3,1/3$. Keep every horizontal parameter. The original vertices have degree 14 and the new vertices have degree 2, so parameter-preserving automorphisms preserve the two-terminal cells and the old horizontal edges.

For a path of edge parameters $t_1,t_2,t_3$, the transfer probability from spin $x$ to spin $y$, summed over the internal spins, is $(1+t_1t_2t_3xy)/2$. This follows twice from
$$
 \sum_{z=\pm1}\frac{1+a xz}{2}\frac{1+b zy}{2}=\frac{1+abxy}{2}.
$$
The two paths' transfer probabilities multiply when their endpoints are fixed. Their products of edge parameters are $1/27$ and $-1/27$, so the product of the transfer probabilities is independent of the endpoint spins. Hence summing over the cells reduces the free law on the original vertices exactly to the environment with zero vertical parameters. On a finite union of cells and original edges whose underlying skeleton is a tree, the usual zero-field weight is proportional to the product of the edge factors, and this calculation gives the exact marginal. These marginals are consistent on increasing finite trees of cells because integrating a leaf cell and its leaf terminal gives a constant independent of the remaining endpoint. They give the free limit on the augmented graph. For any finite observation set, enclose it in a finite connected union of complete cells and old edges. Each connected exterior piece in a larger finite volume can attach to this union at only one terminal because the skeleton is a tree. Its integrated weight is independent of that terminal spin by simultaneous spin reversal. Thus the same finite marginal is obtained along an arbitrary free exhaustion. Conditional on terminal spins, the path interiors are independent with the corresponding finite conditional law.

For sufficiency first make the terminal factor in (1). Then independently refill all cells conditional on the terminal spins using an independent label stream at the terminal vertices. Independent cell uniforms can be allocated by comparing continuous priorities at the terminals, using the smaller-priority terminal's channel indexed by the other terminal's rank among its cell neighbors. Conditional on priorities, distinct cells use disjoint channels. Orient each cell for the finite draw by the same terminal comparison, and distinguish the two paths by the sign of the middle edge. This gives an equivariant rule. If terminal priorities tie or the chosen owner has tied priorities among its cell neighbors, use the spin $+1$ at every internal vertex of that cell. This respects reversal and affects only a null event. Thus the output is a factor of IID.

For necessity fix an original horizontal component. The augmented graph decomposes over its vertices into isomorphic rooted weighted fibers, joined to one another only by the horizontal edges of that component. To see this, first use the tree fiber decomposition in (1), then replace each vertical edge inside each fiber by the same signed cell. The rooted isomorphisms extend because the assigned signs are invariant under reversing the terminals. Pack input noise on each fiber into an independent root label as before. Any factor on the augmented graph would give a factor on the horizontal 10-regular component, and its marginal is the homogeneous free law at the specified signed parameter. Therefore (1) still holds. The commuting and seven-coordinate reductions apply unchanged. Choosing the original $\epsilon<\min(\delta,1/12)$ places all parameters in magnitude above $1/4$ and within $\delta$ of $1/3$.

## Bilinear systems and equality of the represented laws

The same construction gives an explicit reduction for every fixed integral bilinear map $B\colon\mathbb Z^p\times\mathbb Z^q\to\mathbb Z^r$ in the coefficient-only language of Manin's Conjecture 7.2. An input is a finite system of equations $\sum_{i,j}a_{\ell ij}B(u_i,v_j)=b_\ell$, with unknown integral vectors $u_i,v_j$. Replace each unknown scalar coordinate by a difference of two nonnegative integer variables. Write the resulting scalar residuals, one for each equation and output coordinate, as $g_j(x)$. The polynomial $Q(x)=1-\sum_j g_j(x)^2$ has integer coefficients, has degree at most two in each variable, and is strictly positive at a nonnegative integer tuple exactly when every residual vanishes. Use $D=2$ in the translation matrices and use the coefficient row of $Q$ in the formula for $\pi$. Equation (2) then says that the free law is a factor of IID exactly when the original bilinear system has no integral solution. For fixed dimensions and fixed counts of vector unknowns the matrices are independent of the input coefficients, right-hand sides and number of equations. For variable counts the tree remains fixed and the matrices are obtained effectively from the counts. This reduction requires only the equations themselves. [Manin, *Rational homotopy type and computability*, Section 7](https://arxiv.org/html/2007.10632v3#S7)

There is an exact decision procedure for equality of the resulting laws on the fixed labeled tree for two rational initial rows $\pi,\pi'$ of the same compiler. The law gives the edge parameter as the mean of the product of the two endpoint spins, and all edge parameters together determine its finite cylinder probabilities. Hence equality is equivalent to $(\pi-\pi')M_we_1=0$ for every word $w$. Compute the rational linear span starting with $e_1$ and close it under multiplication by each $M_i$. Repeatedly adjoining a vector outside the current span terminates after at most $m-1$ additions. The final span is exactly the span of the word vectors, so a finite rational basis test decides equality. The same procedure applies on the graph with frustrated cells since its internal parameters are fixed and the horizontal two-spin moments still recover the input parameters.
