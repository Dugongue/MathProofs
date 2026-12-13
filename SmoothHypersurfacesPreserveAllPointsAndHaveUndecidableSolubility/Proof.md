# Smooth hypersurfaces preserving all points

Throughout, $F$ is a finitely generated field of characteristic zero, $K$ is its number field of constants, and $h$ denotes absolute logarithmic projective height.

**Theorem 1.** Fix $F$, integers $q,a\ge1$ and $n>2q$. Let $W\subseteq\mathbb P^q$ be cut out set-theoretically by homogeneous equations over $\mathbb Q$ of degrees at most $a$. Embed $\mathbb P^q$ as a coordinate subspace of $\mathbb P^n$. For every sufficiently large degree $d$, depending only on $F,q,a,n$, there is a smooth degree-$d$ hypersurface $H/\mathbb Q$ in $\mathbb P^n$ containing the support of $W$, with
$$
H(F)=W(F).
$$
In fact every geometric curve in $H$ up to any preassigned geometric genus lies in $W$ if the degree threshold is also allowed to depend on that genus. Equality of point sets holds simultaneously over every subfield of $F$. For each fixed choice of parameters and sufficiently large fixed $d$ there exists a computable construction from the equations of $W$.

**Theorem 2.** For every such $F$ there are a fixed $n$ and $d_0$ such that for every fixed $d\ge d_0$, point existence on smooth degree-$d$ hypersurfaces in $\mathbb P^n$ given by one rational form is computably enumerable complete over $F$. The same many-one reduction works simultaneously over every intermediate field between $\mathbb Q$ and $F$. The hypersurfaces are geometrically integral and can be required to have ample canonical bundle. Both dimensions and degrees are fixed before the instance is supplied.

The existence of algorithms here is nonuniform in the fixed parameters. We will use finitely many integer bounds whose values we do not compute.

**Inputs.** The arithmetic height input for Theorem 1 is [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B and the positivity of (1.2)](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). Theorem 2 also uses [Jaswal–Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1) and [Poonen, Theorem 1.3](https://arxiv.org/abs/0712.1782). We take the cited preprint results as inputs, including their stated arithmetic dependencies.

For context, [Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*](https://hexagonmath.org/2612.00619v1) realizes arbitrary schemes by parameter spaces of lines. Here the points in question are points **on the hypersurface itself**. We give the full argument, including the geometric confinement construction. The arithmetic step must remove even isolated unwanted points.

## 1. A many-term height bound

For each fixed $s\ge2$ there is a constant $c_s$ depending also on $K$ such that if $z_i\in K^\times$ sum to zero with no nonempty proper zero subsum, then
$$
h([z_1:\ldots:z_s])\le c_s(1+R(z)).
\tag{1}
$$
Here $R(z)$ sums $\log\#\kappa(v)/[K : \mathbb Q]$ over finite places where the $z_i$ do not all have the same valuation. For $s=2$ this is immediate. We explain the exceptional locus for $s\ge3$, as an inequality valid only away from an unspecified proper closed set would not suffice.

Let $X$ be the hyperplane $\sum z_i=0$ and $D$ its coordinate boundary. It is a log general type pair since $X\simeq\mathbb P^{s-2}$ and the $s$ hyperplanes are in general position. Every positive-dimensional integral subvariety $Y\subset X_{\mathbb C}$ meeting the torus and not contained in a proper subsum hyperplane is of log general type relative to $D$, as follows.

Normalize $z_s=1$. On the smooth torus part of $Y$, consider the map sending a point to its tangent plane translated to the identity of the torus. This logarithmic Gauss map is generically finite onto its image. Otherwise through a general point there is a curve on which the translated plane $V$ is constant. On the smooth projective model of this curve some coordinate has a zero or pole. The nonzero integral vector of orders at that place lies in $V$, since any linear functional vanishing on $V$ gives a linear combination of the $d z_i/z_i$ vanishing along the curve, whose residue is therefore zero. The incidence that a given integral vector lies in the translated plane is closed on the domain of the map. There are countably many vectors, so by uncountability some fixed nonzero vector $u$ belongs to the translated tangent plane generically.

The derivation $\delta(z_i)=u_i z_i$, with $u_s=0$, therefore preserves the ideal of $Y$ in the Laurent coordinate ring, by differentiation on the dense smooth locus. Applying its powers to $\sum z_i$ and inverting the Vandermonde matrix on the distinct weights shows that the sum of coordinates in each weight class vanishes on $Y$. At least two weights occur, a contradiction.

On a smooth projective resolution of $Y$ with reduced inverse image of $D$ a simple normal crossings divisor, each $dz_i/z_i$ has only logarithmic poles on this boundary. Their top wedges are sections of the log canonical bundle and their ratios give the Plücker coordinates of the Gauss map. Generic finiteness therefore makes this bundle big. This proves the assertion.

Thus every point with no vanishing proper subsum lies in the geometric open of the cited Theorem B. Apply that theorem with base field $K$, degree bound one, the hyperplane height, and some fixed positive slope below the threshold in (1.2). The discriminant is fixed. In locally primitive coordinates, contact with $D$ is exactly a difference of valuations among the coordinates. This gives (1).

## 2. Linear forms and equations

In $\mathbb P^n$ add the normal linear coordinates of $\mathbb P^q$ to the given equations of $W$, then multiply each equation by all monomials needed to reach degree $a$. Let $V$ be the span of the resulting forms, $r=\dim V$, $r_0=\binom{n+a}a$, and $m=r_0+5n+2$. The base locus of $V$ is the support of $W$.

Choose fixed rational linear forms $L_1,\ldots,L_m$ with any $n+1$ independent and with the following property. For any forest of $2n-1$ edges on the index set, there is no projective line on which all used forms restrict nontrivially and the restrictions at the ends of each edge are proportional. Indeed for a fixed line, each used form restricts freely to a binary linear form. Rooting each tree, every nonroot restricts to a nonzero multiple of its parent, costing one dimension. Lines vary in dimension $2n-2$. The closure of this incidence in the parameter space of forms is therefore proper after projection. There are only finitely many forests, proving the choice possible over $\mathbb Q$. Scale the $L_i$ to integral coefficients.

Write $D=d-a>0$, and consider
$$
G=\sum_{i=1}^m F_i L_i^D,\qquad F_i\in V.
\tag{2}
$$
For general choices every $r$ of the $F_i$ span $V$ and $H=V(G)$ is smooth. Away from $W$ the linear system has no base points, so Bertini applies. At every point of $W$ some $L_i$ is nonzero, and the first derivatives of that summand can vary in at least $n-q$ independent normal directions, since $V$ contains the normal linear coordinates times all degree-$(a-1)$ monomials. As $n-q>q$, incidence dimension excludes singular points along $W$. These are nonempty open conditions.

Suppose now that the spanning condition holds. At a point $P$ outside $W$, over any extension, at most $r-1$ values $F_i(P)$ and at most $n$ values $L_i(P)$ vanish. If $G(P)=0$ then more than $4n$ nonzero terms remain. Partition them into minimal vanishing subsums. Connect the vertices of each block by a tree. As each block has size at least two, there are at least $2n-1$ edges. Retain exactly $2n-1$ to get a forest $\mathcal E$.

For each retained edge put $t_{ij}=L_i(P)/L_j(P)$. The rows
$$
L_i-t_{ij}L_j
$$
have rank exactly $n$. They kill $P$, and if the kernel contained a projective line through $P$, all used forms would restrict nontrivially to this line, contrary to the forest property. Hence $P$ is given by maximal minors of any $n$ independent rows. In particular for number-field points
$$
h(P)\le\sum_{\text{selected }n\text{ edges}} h(t_{ij})+O(1),
\tag{3}
$$
by the local determinant bound and the product formula. The additive constant depends only on the fixed forms. For points over a complex curve's function field the analogous inequality for pole degrees holds with no additive constant, by clearing the denominators row by row as sections of the corresponding line bundles.

## 3. A height estimate uniform in the coefficients

Take $F_i$ with integer coefficients bounded in absolute value by $U\ge2$. Let $P\in H(K)\setminus W(K)$, and use the partition of Section 2. Write $z_i=F_i(P)L_i(P)^D$ in each block, evaluating on a common coordinate vector representing $P$. We have
$$
R(z)\le m\big((a+1)h(P)+\log U+O(1)\big).
\tag{4}
$$
Indeed choose primitive coordinates locally at each finite place. A difference of valuations requires at least one nonzero evaluated $F_i$ or $L_i$ in the block to have positive valuation there. For a degree-$a$ integral form $Q$ with $Q(P)\ne0$, if $p$ is one global representative, the local order is
$$
v(Q(p))-a\min_j v(p_j).
$$
Summing and using the product formula gives an upper bound $a h(P)+\log U+\log\binom{n+a}a$. For fixed linear forms the analogous bound is $h(P)+O(1)$. This proves (4), independently of the exponent $D$.

Choosing an integer $c\ge1$ larger than all constants in (1) for $s\le m$, we get on each retained edge
$$
\begin{aligned}
D h(t_{ij})
&\le h(z_i/z_j)+h(F_j(P)/F_i(P))\\
&\le c(1+R(z))+a h(P)+\log U+O(1).
\end{aligned}
$$
Together with (3) this yields
$$
(D-A) h(P)\le B\log U+C_0+D C_1
\tag{5}
$$
with fixed positive integers $A,B,C_0,C_1$ independent of $W,U,D$. Only the bounds on the degrees, the fixed $L_i$, and $K$ enter. In particular one may take $A=n(cm(a+1)+a)$ and $B=n(cm+1)$.

## 4. Removing every remaining point

For a fixed number field $K$ the number of points of $\mathbb P^n(K)$ with height $\le T$ is at most $C_2\exp(C_3 T)$ for $T\ge0$ and suitable fixed positive integers $C_2,C_3$. To see this, normalize one coordinate to one. Each other coordinate has height at most $T$ and degree at most $[K : \mathbb Q]$. Its primitive integral minimal polynomial has coefficients bounded by $2^{[K : \mathbb Q]}\exp([K : \mathbb Q] T)$ by the Mahler measure formula. Counting the polynomials and their roots proves the bound and gives a finite enumeration.

Choose $D$ large enough that $D>A$ and $C_3B/(D-A)<1$. For the present $W$, choose an integral basis of forms spanning $V$ over $\mathbb Q$ and use independent parameters for the coefficients of the $F_i$ in this basis. For parameter vectors on the grid $\{1,\ldots,R\}^{mr}$ the coefficients of all forms are bounded by $U=C_W R$ with an explicit integer $C_W\ge2$. By (5) every unwanted $K$-point for any tuple satisfying the spanning condition belongs to a common list of size
$$
O_{W,D}\!\left(R^{C_3B/(D-A)}\right)=o(R).
$$
One can enlarge the height cutoff by a fixed constant for rounding. For each listed point outside $W$ the equation $G(P)=0$ is a nontrivial linear condition on the parameters, as the linear system has no base point there. Such a condition removes at most $R^{mr-1}$ grid vectors, even for a point defined over $K$. Thus all listed points together remove $o(R^{mr})$ vectors. Failure of the open conditions in Section 2 costs at most $O_{W,D}(R^{mr-1})$ more, by the elementary polynomial zero count on a grid applied to a nonzero polynomial vanishing on the bad locus. A good tuple exists for large $R$.

This is also a computability assertion for fixed data. Hardwire the fixed integer upper bounds in (5), a presentation of $K$ and the fixed $L_i$. Search increasing grids, checking the spanning minors, geometric smoothness by elimination and the finite exclusion list by algebraic arithmetic. The list may use all points obtained from the coefficient bound on minimal polynomials for a cutoff rounded **up** within two units, with no exact logarithm comparisons. Its size still satisfies the same exponential bound after taking $C_3$ to be the exponent from that polynomial count. The search terminates by the grid argument. It gives $H(K)=W(K)$. This uses existence of finitely many integer constants, without a claimed computation of the geometric threshold in the cited Theorem B.

## 5. Geometric confinement

We supply the extra argument needed when the field has positive transcendence degree. Let a smooth connected projective complex curve of genus $g$ map nonconstantly to $H$ with image outside $W$ at the generic point. Write $e>0$ for the degree of the pullback of $\mathcal O(1)$ and use the generic point in Section 2. For this argument choose edges by **minimal linear dependences over the constants** among the surviving sections $F_i L_i^D$. Each surviving term belongs to such a dependence, since the sum relation expresses it in the span of the others and one can take a minimal spanning subset. Join two vertices if they occur in a common minimal dependence. The graph has no isolated vertices, so a spanning forest has at least half as many edges as vertices. Retain $2n-1$ edges as before. The rank and minor arguments apply unchanged.

For a dependence of size $s$ remove the common zero divisor of its sections, obtaining sections without common zero of a bundle of degree $b$. Any $s-1$ of them are a basis of the same linear series. Let $N_i$ count distinct zeros of its $i$th section. We claim
$$
b\le(s-2)\sum_i N_i+(s-1)(s-2)(g-1).
$$
The Wronskian of any such basis is a nonzero section of degree $(s-1)b+(s-1)(s-2)(g-1)$, independent of the omitted section up to scalar. Indeed the determinant of derivatives of orders $0$ through $s-2$ transforms by the $(s-1)$st power of the frame change and the $\binom{s-1}2$th power of the differential coordinate change by triangularity. Nonvanishing follows by taking a basis of distinct initial orders in a local coordinate and using the Vandermonde determinant of falling factorials. At each point omit a section not vanishing there. The remaining columns of orders $v$ contribute at least $\max(0,v-s+2)$ apiece to the order of the determinant. Summation gives the inequality.

Here $N_i\le(a+1)e$. The ratio of two sections in a dependence has pole degree at most $b$, and the ratio of two nonzero degree-$a$ forms has pole degree at most $ae$. Consequently on every retained edge
$$
D\deg(t_{ij})\le (m^2(a+1)+a)e+m^2\max(g-1,0).
$$
The minor expression for the map gives $e\le\sum\deg(t_{ij})$ over $n$ selected edges. Thus
$$
(D-n(m^2(a+1)+a))e\le nm^2\max(g-1,0).
$$
For every fixed genus bound and large enough $D$ this is impossible. The proof needs only the spanning and linear-form conditions already imposed.

Finally take a smooth projective geometrically integral $K$-model of $F$ if $F\ne K$. Fix a projective embedding and let $g$ be the genus of a general complete intersection curve section, or that of the model in dimension one. A point of $H(F)$ outside $W(F)$ gives a rational map from the model to $H$ whose generic image is outside $W$. A constant map gives a $K$-point, already excluded. A nonconstant map restricts, after embedding $K$ into $\mathbb C$, to a nonconstant map on a general section curve with image not contained in $W$. Indeed the curve meets the open of definition outside the inverse image of $W$. For nonconstancy use two distinct values of a nonconstant coordinate ratio on that open. A general section curve meets the closures of two corresponding fibre divisors by positivity of degree and misses their boundaries of codimension at least two. Bertini ensures a smooth integral curve, and properness extends its map to the entire curve. This contradicts confinement for the fixed $g$. This proves Theorem 1.

## 6. Undecidability with fixed ambient dimension and degree

Choose a smooth geometrically integral projective $K$-model $M$ of $F$ as above, taking $M=\operatorname{Spec}K$ in transcendence degree zero. A closed point gives a number field $L/K$ with $M(L)\ne\varnothing$.

Let $S\subset\mathbb N$ be a computably enumerable complete set. By the Davis–Putnam–Robinson–Matiyasevich theorem and the Diophantine definition of $\mathbb Z$ in $L$ from [Jaswal–Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1), take a fixed affine scheme $V/L$ with a coordinate $t$ such that for $j\in\mathbb N$
$$
V_j(L)\ne\varnothing \quad\Longleftrightarrow\quad j\in S.
$$
Indeed impose that definition on every integer witness in a fixed integer polynomial representation. Embed $V$ in a projective closure inside $\mathbb P^1\times\mathbb P^b$, retaining the coordinate map to $\mathbb P^1$. Apply [Poonen, Theorem 1.3](https://arxiv.org/abs/0712.1782) to this closure and its open $V$ to obtain a projective scheme $Y$ mapping to the closure with image of its $L$-points exactly $V(L)$. In particular $Y_j(L)\ne\varnothing$ exactly for $j\in S$.

Descend the parameter family to $\mathbb Q$ as
$$
W=\mathbb P^1_{\mathbb Q}\times_{\operatorname{Res}_{L/\mathbb Q}\mathbb P^1_L}
\operatorname{Res}_{L/\mathbb Q}Y
$$
using the diagonal map. This is projective since after a Galois splitting extension the Weil restriction is the product of the conjugates and the exterior product of conjugate ample bundles descends. If $j\in S$, then $W_j$ has a $\mathbb Q$-point. Conversely a point of $W_j(F)$ gives a point of $Y_j$ over $F\otimes_{\mathbb Q}L$, hence over its quotient $F\otimes_K L=L(M_L)$, a field by geometric integrality. Lang–Nishimura gives an $L$-point of $Y_j$ because $Y_j$ is proper and $M_L$ has a smooth $L$-point. Equivalently restrict the rational map to a smooth curve through that point meeting its domain and extend by properness. In dimension zero the implication is immediate.

Embed the fixed $W$ by a graph in $\mathbb P^1\times\mathbb P^q$ for some $q\ge1$. Substitution of $[j:1]$ into a fixed finite set of bihomogeneous defining equations gives equations for $W_j$ of bounded degree $a$, allowing equations of degree zero. Apply Theorem 1 to these equations. The resulting smooth hypersurface $H_j$ satisfies
$$
j\in S\ \Longrightarrow\ H_j(\mathbb Q)\ne\varnothing,\qquad
j\notin S\ \Longrightarrow\ H_j(F)=\varnothing.
$$
The map from $j$ to a defining form is computable for the fixed data. The same reduction therefore works for every intermediate field. Each intermediate field is finitely generated over $\mathbb Q$. Indeed, choose a transcendence basis of it and extend to one for $F$. Degrees of finite algebraic subextensions over the first rational function field are unchanged on adjoining the extra transcendentals and bounded by the finite degree of $F$ over the full rational function field. Hence a computable field presentation exists and point existence is computably enumerable by enumeration. Finally $n\ge3$ ensures smooth hypersurfaces are geometrically integral by projective intersection, and $d>n+1$ gives ample canonical bundle by adjunction. This proves Theorem 2.
