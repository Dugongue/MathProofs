# Spectral points need not determine the value of their Mycielskian

**Result.** The inclusion $AS\subseteq C_{\rm Myc}$ in [Csonka and Simonyi, Section 5, question 5](https://arxiv.org/pdf/2312.09224#page=27) is false. There is one spectral point $f$ and there are arbitrarily large pairs of vertex-transitive graphs $G,K_m$ with

$$
f(G)=f(K_m)=m,\qquad f(M(G))<f(M(K_m)).
$$

In fact the logarithmic gain on $K_m$ exceeds the gain on $G$ by an unbounded factor. The same pairs fail the Hedetniemi equality for this same $f$, with an unbounded multiplicative gap.

Here graphs are finite, simple, and in the distinguishability convention. A spectral point is homomorphism monotone, normalized at $K_1$, additive on complete joins and multiplicative on OR products $\vee$ (adjacency in at least one coordinate). In $M(X)$ the base is a copy of $X$. There is an independent layer of twins, each adjacent to the base neighbors of its original, and one apex adjacent precisely to the twins.

This separates a property of two classical bounds from the axioms of the asymptotic spectrum. It leaves open here the strict increase of Shannon OR-capacity for arbitrary graphs, the alternating odd-cycle Sperner question, and the specific fractional Haemers formula proposed by [Csonka](https://arxiv.org/abs/2507.09811).

## Interpolation

Write $a(X)=\vartheta(\overline X)$ and $b(X)=\chi_f(X)$. Use natural logarithms. For a probability distribution $P$ on the vertices let

$$
E_C(P)=\min_{x\in C}\sum_i P_i\log(1/x_i).
$$

Zero probabilities are omitted. Let $A(X,P)$ be this entropy for the theta body of $X$, and $B(X,P)$ that for its stable set polytope. The latter is the convex hull of independent set indicators. In the former, coordinates are squared overlaps with a common unit handle of unit vectors orthogonal on edges of $X$. This representation also allows decreasing coordinates by adding private orthogonal directions to the vectors.

By [Vrana, Theorems 1.1 and 1.2 and the discussion following (9)](https://arxiv.org/pdf/1903.01857#page=3), these are the log probabilistic refinements of $a,b$ after passing to complements. In particular they are concave in $P$, and their maxima are $\log a,\log b$. The formula

$$
\log f(X)=\max_P\tfrac12\big(A(X,P)+B(X,P)\big)
$$

defines a spectral point, with $f(\varnothing)=0$. Indeed the axioms for the log refinements are affine inequalities and identities, so the half sum satisfies them. Consequently $f(X)\le \sqrt{a(X)b(X)}$, with equality for vertex-transitive $X$ since averaging a maximizing distribution over automorphisms gives the uniform distribution for both refinements. The common distribution requirement matters on $M(X)$. For context, interpolation for categorical product bounds is used in [arXiv:2610.41977, Lemma 2.1](https://arxiv.org/pdf/2610.41977#page=6).

## A common upper estimate

Suppose $G$ is vertex-transitive, $a=a(G)\ge4$, $b=b(G)\ge a$, and we have unit vectors $e_i$ orthogonal on edges with a common unit handle $h$ satisfying $\langle h,e_i\rangle=1/\sqrt a$. We exhibit such vectors directly for the examples below. Put $x=2/(a\sqrt b)$ and $d=3x/b$. In the theta body of $M(G)$ use the given base vectors and handle, and twins $\sqrt{1-x}\,e_i+\sqrt{x}\,u$ for a fresh unit direction $u$. Use the normalized vector proportional to $\sqrt{ax}\,h-\sqrt{1-x}\,u$ for the apex, orthogonal to all twins. The squared overlaps on base, twin and apex are

$$
1/a,\qquad (1-x)/a,\qquad ax/(1+(a-1)x).
$$

For the stable set polytope use all twins with probability $d$, a uniform translate of a maximum base independent set with the apex with probability $x$, and a uniform translate of that set with its own twins otherwise. Here a uniform translate is its image under a uniform random automorphism. Each base vertex belongs to the translate with probability $1/b$ by vertex transitivity and the usual fractional coloring formula (count memberships for one bound and average translates for the other). This gives

$$
(1-d)/b,\qquad (1-d-x)/b+d,\qquad x.
$$

The coordinatewise products are at least $(1-d)/(ab)$. For the twins use $(1-x)(1-d+2x)\ge1-d$, and for the apex use $ax\le1$ and $a^2bx^2=4$. Evaluating both entropies at these feasible points gives

$$
\log(f(M(G))/\sqrt{ab})\le -\tfrac12\log(1-d)\le d=6/(ab^{3/2}). \tag{1}
$$

## A lower bound when a clique attains theta

Suppose $G$ is vertex-transitive with $a=a(G)=\omega(G)\ge2$ and $b=b(G)\ge a$. Set

$$
q=1/(128ab^{3/2}),\qquad p=(1-q)/(8b).
$$

Let $P$ put masses $1-p-q,p,q$ on the base, twins and apex of $M(G)$, uniformly inside each part. We will prove

$$
\log(f(M(G))/\sqrt{ab})\ge q. \tag{2}
$$

**Stable set entropy.** Write $N=|V(G)|$ and $\alpha=N/b$ for the independence number, using vertex transitivity (average translates of a maximum independent set for the fractional coloring). Give every base vertex weight $(1-1/(8b))/\alpha$, every twin weight $1/(8N)$, and the apex weight $1/(8b)$. An independent set has total weight at most one. To see this, let $S$ be its base vertices and $D$ the union of their open neighborhoods in $G$. A random translate $I$ of a maximum independent set has $\mathbb E|I\cap(S\cup D)|=|S\cup D|/b$. Replacing that intersection by $S$ cannot increase the size, so $|D|\ge(b-1)|S|$. Without the apex, at most $N-|D|$ twins are allowed, proving the bound. With the apex no twins are allowed and $|S|\le\alpha$ suffices.

For any stable set point $y$ and the indicated weights $w$, Jensen gives $\sum P_i\log(w_i y_i/P_i)\le0$. Substituting the weights gives

$$
B(M(G),P)\ge (1-q)\log(b/(1-q))+q\log(1/(8bq))
\ge\log b+q\log(1/(8b^2q)). \tag{3}
$$

**Theta entropy.** We may first restrict the same part masses to a clique of size $a$ and its twins and apex. Indeed the original $P$ is the average of these distributions under automorphisms. Concavity and restriction of feasible vectors give a lower bound by the corresponding entropy for $M(K_a)$.

Take any representation with unit handle $h$, orthonormal base $e_i$, twins $w_i$ and apex $z$. We can assume positive squared overlaps. We may also suppose the absolute handle overlaps are constant on each orbit under simultaneous permutations of the $a$ labels. To achieve this, change vertex signs to make the overlaps nonnegative, then take the orthogonal direct sum of all permuted representations with each vector and handle divided by $\sqrt{a!}$. The overlaps on each orbit become arithmetic means of the original absolute overlaps, so Jensen shows the cost can only decrease. All edge orthogonalities persist.

Let $u$ be the norm of the component of $h$ perpendicular to the base span, $v_i$ the corresponding norm for $w_i$, and $v^2=a^{-1}\sum_i v_i^2$. Write $b_0,c_0$ for the mean squared overlaps on base and twins, and $t=|\langle z,h\rangle|^2$. Then

$$
ab_0=1-u^2,\quad ac_0\le 1-v^2/2+3au^2,\quad t\le 2av^2+2u^2.
$$

Indeed each $|\langle h,e_i\rangle|\le1/\sqrt a$. The base projection of $w_i$ lies along $e_i$, so

$$
|\langle h,w_i\rangle|^2\le (\sqrt{1-v_i^2}/\sqrt a+uv_i)^2
\le (1-v_i^2/2)/a+3u^2
$$

by $2uv_i/\sqrt a\le v_i^2/(2a)+2u^2$. Also $z\perp w_i$ gives $|\langle z,e_i\rangle|\le v_i$ by projecting $e_i$ off $w_i$. Therefore $|\langle z,h\rangle|\le\sqrt a\,v+u$.

Using $\log x\le x-1$ on the first two terms and $\log x\le \epsilon x+\log(1/\epsilon)$ with $\epsilon=p/(8a^2q)$ on the last gives

$$
\begin{aligned}
&(1-p-q)\log(ab_0)+p\log(ac_0)+q\log(at)\\
&\le \big(-(1-p-q)+3ap+p/(4a)\big)u^2
-pv^2/4 +q\log(8a^2q/p).
\end{aligned}
$$

The coefficient of $u^2$ is negative since $ap\le1/8$, $p\le1/16$ and $q<1/16$. Taking the minimum entropy yields

$$
A(M(G),P)\ge\log a-q\log(8a^2q/p). \tag{4}
$$

Combining (3) and (4), the log gain is at least

$$
\tfrac q2\log\!\left(\frac{p}{64a^2b^2q^2}\right)
=\tfrac q2\log(32(1-q))>q,
$$

proving (2).

## A concrete family

Use the complement $S$ of the Schläfli graph, specified explicitly here. Labels are $A_i,B_i$ for $1\le i\le6$ and $C_T$ for two-subsets of these six indices. Edges are $A_i B_j$ for $i\ne j$, edges from either $A_i$ or $B_i$ to $C_T$ for $i\in T$, and $C_T C_U$ for disjoint pairs. Its degree is 10, and adjacent and nonadjacent distinct pairs have respectively 1 and 5 common neighbors. The accompanying exact check verifies these counts and transitivity by explicit permutations.

Writing $L$ for its adjacency matrix gives $L^2=5I-4L+5J$. The matrix $(3I-3L+J)/4$ has diagonal 1, entries $-1/2$ on edges and $1/4$ on distinct nonedges. It is positive semidefinite of rank six. Indeed it vanishes on constants, and the nonconstant eigenvalues of $L$ are among $1,-5$ with the latter of multiplicity six by the trace. An independent set gives a positive definite principal submatrix, hence has size at most six, attained by the $A_i$. Thus $b(S)=27/6$. To the unit Gram vectors of this matrix adjoin a fresh common handle direction with coefficient $1/\sqrt3$, scaling the old vectors by $\sqrt{2/3}$. Edges are now orthogonal and every squared overlap with that handle is $1/3$. Hence $a(S)\le3$, and the triangle $A_1,B_2,C_{\{1,2\}}$ gives equality.

For integer $k\ge40$ take $G$ to be the $2k$-fold OR power of $K_2\vee S$. This is vertex-transitive and by multiplicativity

$$
a=6^{2k},\qquad b=9^{2k},\qquad m=\sqrt{ab}=54^k.
$$

Tensoring the displayed representation of $S$ with the standard orthonormal representation of $K_2$ (uniform unit handle), then taking tensor powers, gives the hypothesis of (1). Indeed a single edge coordinate suffices for orthogonality and the overlaps multiply. Apply (2) to $K_m$, with both parameters there equal to $m$. The ratio of its lower bound to the upper bound in (1) on $G$ is
$ab^{3/2}/(768m^{5/2})=(b/a)^{1/4}/768=(3/2)^{k/2}/768>1$, tending to infinity. This proves the asserted separation. Positivity of the clique gain also follows from [Csonka and Simonyi, Corollary 4](https://arxiv.org/pdf/2312.09224#page=6), since every spectral point bounds OR-capacity.

Finally the categorical product $G\times K_m$, where adjacency is required in both coordinates, projects homomorphically to each factor. Therefore $f(G\times K_m)\le\sqrt{am}$, and $m/f(G\times K_m)\ge(b/a)^{1/4}$. This last consequence uses only interpolation and projections. The Mycielski separation required the simultaneous entropy estimates.

## Verification scope

Run `python -B Check.py`. The check covers the finite seed and the numerical inequalities at the start of the family using exact arithmetic. The proof for all powers uses the displayed formulas. No computation over the vertices of those powers or numerical semidefinite optimization is required.
