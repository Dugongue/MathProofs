# Simultaneous restrictions of trilinear forms

How large must a list of trilinear forms be to contain every smaller list by restriction? A common choice of all three subspaces must work for every entry. Over a finite field we obtain the exact dimension for subspaces presented as graphs of linear maps. We also determine the least dimension in a diagonal model for prescribing how joint ranks differ on every sublist.

The starting point is the quantifier in [Yuya Uezato, *An Undecidable Automata Problem Easier than the Halting Problem*, §2.2 and Lemmas 4 and 10](https://hexagonmath.org/2612.07767v1). One factor must realize the entire observed profile. Here a factor is a restriction along three injections. Reading all coefficients gives exact copies. Reading only invariants gives a coarser profile. The finite results below use no undecidability statement.

## 1. Exact common restrictions

Let $K=\mathbb F_q$, $V=K^d$, and $W=K^m$, with $d,s\ge 1$. A host consists of $s$ named trilinear forms on three copies of $V\oplus W$, or equivalently one trilinear map $H$ with values in $K^s$. We require that for each trilinear map $T:V^3\to K^s$ there exist linear maps $A,B,C:V\to W$ satisfying

$$
 T(x,y,z)=H((x,Ax),(y,By),(z,Cz)).
$$

The three maps are independent of the output coordinate. We call this a graph restriction. The fixed projections back to $V$ specify the bases in which we read the result.

**Theorem 1.** The minimum common extra dimension is

$$
 m=\left\lceil sd^2/3\right\rceil .
$$

The dependence of the restricted tensor on $(A,B,C)$ can be linear and onto. Consequently every target then has exactly $q^{3dm-sd^3}$ triples of witnesses. When $3\mid sd$ the construction has integer coefficients and gives a bijection over every commutative ring.

**Proof.** There are $q^{3dm}$ choices of maps and $q^{sd^3}$ targets. This proves necessity without assuming that the dependence on the maps is linear.

For sufficiency we use only terms of $H$ containing exactly one argument in $W$. The first such term is specified by $m$ arbitrary arrays of format $d\times d\times s$, one per auxiliary coordinate in the first mode. The other two terms work cyclically. In particular, writing coefficients as $t_{ijk}$ for one output, a coordinate of $Ax$ can supply arbitrary coefficients indexed by $i$ times a fixed matrix indexed by $(j,k)$. The analogous statements hold for $By$ and $Cz$.

### An integral construction

For three outputs dedicate one to each mode. For the first output store each pair $(j,k)$ in its own auxiliary coordinate in the first mode and read that coordinate against $y_j z_k$. Use the cyclic rule for the other two outputs. This realizes three arbitrary outputs bijectively with $d^2$ auxiliary coordinates per mode.

Suppose instead that $3\mid d$. It suffices to treat one output. First take $d=3$ and indices $0,1,2$. Regard each cell $(j,k)$ as a vector in the index $i$. Allocate three auxiliary coordinates to each mode. The first mode puts an arbitrary vector into each diagonal cell $(j,j)$ and vanishes off the diagonal. The other modes contribute

$$
 B_k b_j+C_j c_k,\qquad
 (B_0,B_1,B_2)=(I,S,I),\qquad (C_0,C_1,C_2)=(I,I,T_0),
$$

where $b_j$ and $c_k$ are the columns of $B$ and $C$. With matrix units indexed from zero take

$$
 S=E_{01}+E_{12},\qquad T_0=-E_{01}+E_{20}.
$$

For the homogeneous equations off the diagonal, the five cells $(1,0),(2,0),(1,2),(0,2),(0,1)$ successively give

$$
 b_1=v,\quad c_0=-v,\quad b_2=T_0v,\quad
 c_2=-v,\quad b_0=v,\quad c_1=-Sv .
$$

The last cell $(2,1)$ gives $(ST_0-T_0S)v=0$. This matrix is $E_{02}+E_{10}-E_{21}$, a signed permutation. For arbitrary prescribed entries the same elimination adds known terms and leaves an invertible final equation. The first mode now supplies the diagonal residuals uniquely.

Partition each index set into triples. For the first mode allocate three coordinates to each pair of blocks in the second and third modes. Their values on the first-mode basis vectors are independent in each first-mode block. Do the same cyclically, using the displayed matrices in the local indices. Thus the preceding equations act independently on every block cube. Each mode uses $3(d/3)^2=d^2/3$ coordinates. Use disjoint coordinate sets for successive outputs. This finishes all cases with $3\mid sd$.

### The remaining finite fields and dimensions

For $d=1$ distribute the named outputs evenly among the three modes. For $d=2$, after groups of three outputs, one output uses the allocation $(2,1,1)$. The first mode handles the two diagonal cells as above. For off-diagonal cells use $e_0 b_j+e_1 c_k$ with scalar $b_j,c_k$. Each scalar occurs once off the diagonal. For two outputs add the cyclic allocation $(1,2,1)$. Padding unused coordinates suffices.

Assume $d\ge4$ and $3\nmid sd$. We prove existence by counting. Choose all $3m$ arrays independently and uniformly. If the linear map of restrictions fails to be onto, some nonzero dual tensor $D$ annihilates its image. Write $a,b,c$ for the ranks of the three flattenings of $D$ that separate one input index from the two others and the output index. For fixed $D$ the probability of annihilation is

$$
 q^{-m(a+b+c)} .
$$

Indeed each first-mode array must be orthogonal to the $a$-dimensional span of first-mode slices, and the other arrays obey independent conditions of dimensions $b,c$.

The number of such $D$ is at most

$$
 64 q^{sabc+a(d-a)+b(d-b)+c(d-c)} .
$$

Choose the three supporting subspaces of dimensions $a,b,c$ and then the tensor in their product with the output dual. The subspaces exist by taking the column spaces of the three flattenings. Each Gaussian coefficient is less than $4q^{a(d-a)}$ with the corresponding index, by the product formula and $\prod_{j\ge1}(1-2^{-j})\ge(1/2)(3/4)(1-1/4)>1/4$. For $(d,d,d)$ the factor $64$ can be replaced by one.

Put $u=(a+b+c)/3$ and $\delta=3m-sd^2\in\{1,2\}$. By the arithmetic-geometric mean inequality and the sum of squares inequality the saving in the exponent is at least

$$
 F(u)=u\big((d-u)(s(d+u)-3)+\delta\big).
$$

The full-rank triple contributes at most $q^{-d}$. For every other triple, $1\le u\le d-1/3$. If $d\ge5$, the lower bound $u((d-u)(d+u-3)+1)$ is concave on this interval. Its endpoint values $(d-1)(d-2)+1$ and $(d-1/3)(2d/3-1/9)$ are both at least $3d-2$. The sum of the failure bounds is strictly less than

$$
 2^{-d}+64(d^3-1)2^{-(3d-2)}\le1 .
$$

The last expression equals one at five and decreases thereafter. Strictness follows from the subspace bounds.

For $d=4$ use $u((4-u)(4+u-3)+2)$ on the nonfull triples. This is valid since $s=1$ gives $\delta=2$, and for $s\ge2$ the extra term $(4-u)(4+u)$ exceeds one. For $a+b+c=3,4$ the integral savings are at least $8,11$ respectively. For sums from $5$ through $11$ the same concavity argument on $[5/3,11/3]$ gives integral saving at least $14$. Thus the total probability is at most

$$
 2^{-4}+64(2^{-8}+3\cdot 2^{-11}+59\cdot 2^{-14})<1.
$$

This establishes surjectivity. The equal witness counts follow by taking the kernel dimension. $\square$

## 2. Orbit profiles, smaller sizes and free embeddings

Let $G=\mathrm{GL}(V)^3$ act by simultaneous changes of bases in the three modes, fixing all output names. For the linear host of Theorem 1 the number of graph restrictions lying in the orbit of $T$ is exactly

$$
 q^{3dm-sd^3}\frac{|G|}{|\operatorname{Stab}_G(T)|}.
$$

This follows by summing the equal fiber sizes. In particular an orbit and its stabilizer influence the multiplicity even when every orbit occurs. The count refers to the graph chart with its specified projections.

If arbitrary injections are allowed and the common host dimension is $N$, meeting every orbit suffices to realize every tensor exactly by precomposing the injections. Fewer than $q^{3dN}$ triples of injections are available. Thus the unrestricted optimum satisfies

$$
 sd^2/3<N\le sd^2/3+d+1.
$$

In particular the leading constant is sharp as $d$ grows. An exact unrestricted optimum does not follow. A single such host realizes all smaller formats by extending the desired forms by zero to format $d$ and then restricting further. By contrast, exact universality for the host's own dimensions is impossible in positive dimensions. Injections would be invertible, so zero and a nonzero target could never both occur.

## 3. Prescribing the first sublists that disagree

Let $P$ be a set of $s$ names. A binary diagonal list of dimension $n$ has one subset $A_i\subseteq P$ per diagonal position. Over any field its forms are

$$
 D_p(x,y,z)=\sum_{i\mid p\in A_i} x_i y_i z_i .
$$

For $S\subseteq P$ let $R(S)$ be the rank of the map $x\mapsto(D_p(x,-,-))_{p\in S}$. It counts positions with $A_i\cap S\ne\varnothing$, since different active positions have independent diagonal supports.

**Theorem 2.** For every integer function $f$ on subsets of $P$ satisfying $f(\varnothing)=0$, two binary diagonal lists of equal dimension can realize $R^+(S)-R^-(S)=f(S)$ simultaneously for every $S$. The minimum common dimension within this model is

$$
 n_{\min}=\tfrac12\sum_{A\subseteq P}|\Delta_A|,
 \qquad
 \Delta_A=-\sum_{B\subseteq A}(-1)^{|A|-|B|} f(P\setminus B).
$$

Dimension zero is allowed for the identically zero function. The lists restricted to $S$ are simultaneously isomorphic exactly when $f(U)=0$ for all $U\subseteq S$.

**Proof.** If $n_A^\pm$ count the two multiplicities of support $A$, complementing the rank test gives

$$
 -f(P\setminus B)=\sum_{A\subseteq B}(n_A^+-n_A^-).
$$

Möbius inversion forces the differences to be $\Delta_A$. Their sum is zero. Taking their positive and negative parts gives two lists of the stated dimension, and any other solution adds equal multiplicities to both. This proves optimality.

Simultaneous isomorphism preserves the ranks for every sublist. Conversely apply the same inversion on $S$ to the projected supports $A_i\cap S$. If all differences vanish, the projected multiplicities coincide. One permutation of positions applied in each mode identifies the two restricted lists. $\square$

Consequently **every upward closed family of nonempty sublists** occurs as the set of failures of simultaneous isomorphism. Take $f$ to be one at its minimal members and zero elsewhere. In particular, for $f$ supported only at $P$ with value one, all $|\Delta_A|=1$, and the minimum dimension for this rank table is $2^{s-1}$. Every proper sublist admits a common basis change, yet no basis change works for the whole list. If a common full-rank reference is desired, append the same form $\sum_i x_i y_i z_i$ on both sides. All witnessing permutations preserve it, and every nonempty tuple containing it has trivial common radical in each mode.

Over finite fields the two complete lists are restrictions of the **same** host of Theorem 1, taking $d=n>0$ and including the extra output when the reference is used. Thus even inside a host with uniform multiplicity for exact copies, independent sublist comparisons can have arbitrary minimal obstructions. The optimality assertion of Theorem 2 concerns the specified diagonal rank table. It places no lower bound on unrestricted decision reductions or on general tensor formats.
