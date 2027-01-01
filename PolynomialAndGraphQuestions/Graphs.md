# Orbit harmonics of colored involution matrices

This gives the graded module requested in [Liu, Ma, Rhoades and Zhu, *Involution matrix loci and orbit harmonics*, Problem 6.3](https://arxiv.org/pdf/2409.06175#page=32), for all $n,r$. It also gives a class calculation for their Problem 6.4, covering all involution classes for odd $r$ and the involution classes with at most one kind of fixed point for even $r$.

Let $\mu_r$ be the group of complex $r$-th roots of unity and $G=\mu_r^n\rtimes S_n$ the monomial matrix group. It acts by conjugation on

$$
\mathcal M_n^r=\{A\in G:A^2=I\}.
$$

Functions transform by $(g f)(A)=f(g^{-1}Ag)$. For a finite locus $\mathcal Z$, its orbit harmonics $R(\mathcal Z)$ are the associated graded of functions on $\mathcal Z$ filtered by total polynomial degree in the entries. Indeed interpolation gives all functions, and the kernel on passing to the graded algebra consists of leading homogeneous parts of vanishing polynomials.

## 1. The graded module

We describe direct sums of explicit modules with their action, so no conversion to the irreducible character basis of the wreath product is needed. A shift by $c$ places degree $j$ in degree $j+c$.

A decoration consists of the following disjoint data on $[n]$.

* Take any partial matching with a nonzero residue $k\in\mathbb Z/r$ on each oriented edge $ij$, with reversal $ji$ carrying $-k$. The label is specified once per edge. Its cost is $\min(k,r-k)$ for the representative $1\le k<r$.
* For even $r$ mark any subset of the vertices off this matching, at cost one per mark. For odd $r$ there are no such marks.

Let $L$ be the remaining set of vertices and $N=|L|$. For each decoration take one copy of the residual module below on $L$, shifted by the total cost. **The direct sum of these copies is $R(\mathcal M_n^r)$ as a graded $G$-module.** Permutations transport the decorations and relabel the residual modules. A diagonal element $(z_i)$ acts on the copy by the scalar

$$
\prod_{ij}(z_j/z_i)^k
$$

over the decorated edges, independently of their chosen orientations.

For the residual module sum over $0\le d\le\lfloor N/2\rfloor$. For each even partition $\mu\vdash 2d$ (all row lengths even) and $\lambda\vdash N$ with $\lambda/\mu$ a horizontal strip, include one Specht module $S^\lambda$ on $L$. Each pair contributes separately. For $N=0$ the module is the trivial line in degree zero. Place the summand for $(\lambda,\mu)$ as follows.

* For $r=1$ use degree $d$, as in [Theorem 3.5 of the cited paper](https://arxiv.org/pdf/2409.06175#page=9).
* For even $r$ use degree $2d$.
* For odd $r>1$, define $b_i\in\{0,1\}$ by $b_i\equiv\lambda_i\bmod 2$ and put

$$
a_i=\frac{\mu_i-\lambda_{i+1}-b_{i+1}}2,\qquad
c_i=\frac{\lambda_i-\mu_i-b_i}2.
$$

All sequences are extended by zeros. These integers are nonnegative by interlacing $\lambda_i\ge\mu_i\ge\lambda_{i+1}$ and evenness of $\mu$. Use degree

$$
2d-\tau,\qquad
\tau=a_1+2\sum_{i\ge2} a_i+\sum_{i\ge2} b_i.
\tag{1}
$$

Equivalently one takes representatives of the decoration orbits, uses the stated action of their stabilizers, and induces to $G$. All the Specht modules are understood in their natural models on labeled sets.

## 2. Decomposing the function filtration

An involution has disjoint transpositions carrying entries $\xi,\xi^{-1}$ at opposite positions, with $\xi\in\mu_r$ independent for each pair. At a fixed point its diagonal value is one for odd $r$, and an independent sign for even $r$. For a decorated edge $ij$ take the function which is zero off the event that $ij$ occurs, and otherwise equals $A_{ij}^k$. This is realized at the stated cost by a power of one of the two opposite entries. For a marked fixed point take $A_{ii}$. Denote the product by $f$.

Multiplying $f$ by functions of the uncolored matching on $L$ gives the summand associated to that decoration, with values taken as zero where the prescribed pairs and fixed points do not occur. This gives a direct sum on functions. Indeed, over each fixed underlying matching on $[n]$, the compatible decorations give exactly the distinct characters of the independent edge phases and fixed-point signs. They form a basis on that fiber. Every matching on $L$ occurs as a completion, proving injectivity for each summand as well. The transformation of $f$ gives exactly the stated action.

For an ordinary matching write $E_{ij}$ for the edge indicator, $F_i$ for the fixed-point indicator, and $E_M=\prod_{ij\in M}E_{ij}$. In the residual filtration $E_{ij}$ costs one for $r=1$ and two otherwise. Indeed $A_{ij}A_{ji}$ realizes the indicator, and when $r>1$ a nonempty monomial on that pair with trivial phase character needs at least two factors. The indicator $F_i$ costs one for odd $r$ and two for even $r$, realized by $A_{ii}$ or $A_{ii}^2$ respectively. Here costs specify generators of the filtration, allowing linear combinations to give cheaper expressions.

These rules with the decoration shift give the exact filtration. A nonzero monomial on the locus prescribes mutually disjoint pairs and fixed points. Reduce the two exponents on each pair to their difference modulo $r$, and at a signed fixed point take parity. A nontrivial residue needs at least its stated cost, and the remaining trivial-character requirements cost at least the indicator costs. This places the monomial in a single shifted summand within the given budget. Conversely each product of the indicated functions is realized by a monomial within its budget.

The functions $E_M$ over all partial matchings form a basis by triangularity under inclusion. For $r=1$ and for even $r$, the identity $F_i=1-\sum_{j\ne i}E_{ij}$ eliminates fixed-point tests at no extra cost. Thus the basis is filtered by $|M|$ or $2|M|$, respectively. The permutation module on $d$-edge matchings has the stated decomposition by the [even-partition identity (2.18)](https://arxiv.org/pdf/2409.06175#page=6) and Pieri’s rule, since the unused labels form a trivial representation.

## 3. The cheaper fixed-point tests for odd $r>1$

Write $V_d$ for the span of $E_M$ with exactly $d$ edges. If $M$ has $d-t$ edges and $U$ is a set of $t$ unused labels, let $T(M,U)$ be the sum of the $E_{M'}$ obtained by adding one edge from each member of $U$ to a distinct label outside $U$ and the endpoints of $M$. Let $W_{d,t}$ be the span of these sums. Then

$$
V_d=W_{d,0}\supseteq W_{d,1}\supseteq\cdots\supseteq W_{d,d}\supseteq W_{d,d+1}=0.
$$

For nesting, fix one member of $U$ and sum over its partner, absorbing that pair into $M$.

The filtration splits along the spaces $V_d$, and the contribution in degree $2d-t$ from $V_d$ is $W_{d,t}/W_{d,t+1}$. To prove this, replace fixed-point tests by occupied-vertex tests $1-F_i$ of cost one. On disjoint data one has

$$
E_M\prod_{i\in U}(1-F_i)
=\sum_{P} T(M\cup P,U\setminus V(P)),
\tag{2}
$$

where $P$ runs over partial matchings inside $U$ and $V(P)$ is its endpoint set. Indeed the edges covering $U$ in any completion determine exactly the internal pairs and the partners outside. All terms have the same budget $2|M|+|U|$. Overlaps or repeated tests can be eliminated using the indicator identities. Conversely isolating the empty $P$ term by induction on $|U|$ gives every $T(M,U)$ within that budget. This proves the claimed filtration by nesting.

## 4. A translation of a symmetric matrix

Let $H=\mathbb C^N$ and consider the polynomial representation

$$
\mathcal P_{d,f}=\operatorname{Sym}^d(\operatorname{Sym}^2 H)\otimes\operatorname{Sym}^f H,\qquad f=N-2d.
$$

Write its generators as a symmetric matrix $X=(X_{ij})$ and a vector $y=(y_i)$, transforming by $X\mapsto g^t X g$, $y\mapsto g^t y$ in substitutions on generators. In weight $(1,\ldots,1)$ the monomial basis consists of a matching of $d$ pairs in the $X$ variables with the unused labels contributing $y_i$. This identifies the weight space with $V_d$ under permutation matrices. By Schur–Weyl duality, the same weight space of a Schur module of shape $\lambda\vdash N$ is $S^\lambda$. Indeed in the tensor power this weight space is the regular bimodule under label and position permutations.

Introduce another vector $v$ transforming as $y$. Apply the equivariant substitution

$$
X\longmapsto X+vy^t+yv^t,\qquad y\longmapsto y
\tag{3}
$$

and take the component of degree $t$ in $v$. In multilinear weight, its matrix has rows indexed by the remaining matching $M$ and the set $U$ of $v$-labels. Its row indexed by $(M,U)$ is precisely $T(M,U)$, since exactly one endpoint of each replaced edge acquires a $v$. Thus $W_{d,t}$ is the row space. With the matching monomials orthonormal this is isomorphic as a permutation-group module to the quotient by the kernel of that map.

The kernel is exactly the polynomials whose translation (3) has $v$-degree less than $t$. In fact if the term of degree $t$ vanishes identically, substitute $X+s(vy^t+yv^t)$ for $X$ in that identity. The $t$-th derivative along the translation vanishes at all $s$, forcing degree below $t$ in characteristic zero. This also holds for $t=0$ with zero kernel. We now find the translation degrees on highest weight spaces.

## 5. Highest weight vectors and their degrees

For $i=1,\ldots,N$ use leading principal blocks $X_i$, initial subvectors $y_{[i]}$, and the polynomials

$$
\Delta_i=\det X_i,\qquad
\Gamma_i=-\det\begin{pmatrix}X_i&y_{[i]}\\y_{[i]}^t&0\end{pmatrix},
\qquad
P_i=\det\,[X_{[i],[i-1]}\mid y_{[i]}].
$$

In particular $P_1=y_1$. If $\omega_i$ denotes the column of height $i$ and $\omega_0=0$, their respective highest weights are $2\omega_i,2\omega_i,\omega_i+\omega_{i-1}$. This follows directly by upper triangular substitution, which acts on the initial row and column blocks by triangular matrices. Their bidegrees in $(X,y)$ are $(i,0),(i-1,2),(i-1,1)$.

For each pair $(\lambda,\mu)$ in §1 form the product

$$
H_{\lambda,\mu}=\prod_i \Delta_i^{a_i}\Gamma_i^{c_i}P_i^{b_i}.
\tag{4}
$$

It has highest weight $\lambda$ since $2a_i+2c_i+b_i+b_{i+1}=\lambda_i-\lambda_{i+1}$. Its $y$-degree is $\sum_i(2c_i+b_i)=N-2d$, giving $X$-degree $d$. The number of these products for fixed $\lambda,d$ equals the multiplicity by the even-partition identity and Pieri’s rule applied to $\mathcal P_{d,f}$.

Under (3) the $\Gamma_i$ are invariant by adding multiples of the bordering row and column. The $\Delta_i$ have translation degree at most two by the rank-two change, and $\Delta_1$ at most one. The $P_i$ have degree at most one since the added multiples of the last column disappear, leaving a rank-one change. The first $P_1$ is fixed.

To check the degrees and independence at once, specialize the original $X=I$ and $y=e_1$ after making the substitution. The top terms of $\Delta_1$ and $\Delta_i$ for $i\ge2$ are respectively

$$
2v_1,\qquad -\sum_{j=2}^i v_j^2 .
$$

Each $\Gamma_i$ specializes to one, and $P_i$ for $i\ge2$ has top term $\pm v_i$ by expanding in its last column. Also $P_1=1$. Thus (4) has translation degree exactly $\tau$ in (1). At fixed $\lambda$ the $b_i$ are fixed. After removing their common nonzero factor, the specialized leading terms are distinct monomials up to scalar in the algebraically independent polynomials

$$
v_1,\ \sum_{j=2}^2 v_j^2,\ \sum_{j=2}^3 v_j^2,\ \ldots,\ \sum_{j=2}^N v_j^2,
$$

omitting the sums if $N=1$. Independence follows by successive differences, and the $a_i$ recover $\mu$. No cancellation among leading terms of equal degree is possible.

Consequently the products (4) are a basis of the highest weight space, adapted to the filtration by translation degree. Complete reducibility and §4 show that $W_{d,t}$ has one copy of $S^\lambda$ per pair with $\tau\ge t$. Taking successive quotients in §3 proves (1), finishing the full-locus assertion.

## 6. Conjugacy classes with uniform fixed points

For $r\ge2$ fix the number $p$ of transpositions and prescribe that every fixed entry has the same specified allowed sign. This is a single conjugacy class, since diagonal conjugation can change the phase on each transposition independently. For odd $r$ only the positive sign is available. We include the case with no fixed points.

Use the same decorated edges as before, with at most $p$ of them, and **no** marked singletons. If there are $u$ decorated edges, retain just $d=p-u$ in the residual module on $N=n-2u$ labels. For every pair $(\lambda,\mu)$ in that residual sum use degree

$$
N-\lambda_1
\tag{5}
$$

before adding the decoration shift. For $N=0$ use degree zero. The original action and the same direct-sum rule apply. For $r=1$ the class problem is already treated in [Liu, Ma, Rhoades and Zhu, Theorem 5.21](https://arxiv.org/pdf/2409.06175#page=30).

Indeed the character decomposition on phase fibers is unchanged. In the residual matching of prescribed size $d$, an edge indicator costs two, and a fixed-point test costs one since the fixed sign is known. The space of functions on this slice has as basis the point indicators indexed by the $d$-edge matchings. To find its filtration in the model of §4, use instead the substitution

$$
X\longmapsto X+vv^t,\qquad y\longmapsto y+v.
\tag{6}
$$

On a multilinear monomial, the unreplaced edges and unreplaced singletons specify the tests, and all other labels give $v$-factors. Therefore the row space of the components of $v$-degree at least $N-j$ is exactly the functions of cost at most $j$. A row records all completions of its specified tests with entry one. Its cost is the number of labels retained. Again the corresponding quotient is by the kernel, here consisting of polynomials with substituted degree less than $N-j$.

Each factor of (4) under (6) has degree at most two in $v$, except $P_1$, of degree one. This follows by the rank-one change for $\Delta_i$. For $P_i$, choosing an updated column from $X$ precludes choosing an updated last column since these are proportional. For $\Gamma_i$ work first at invertible $X_i$, using the pairing $\langle w,z\rangle=w^t X_i^{-1} z$ on the initial $i$ coordinates. With $A=\langle y,y\rangle$, $B=\langle y,v\rangle$ and $C=\langle v,v\rangle$, the substituted polynomial is

$$
\det(X_i)\big[(1+C)(A+2B+C)-(B+C)^2\big]
=\det(X_i)\big[A+2B+C+AC-B^2\big]
$$

by the rank-one determinant and inverse formulas. This proves the degree bound on a dense open set, hence identically.

At $X=I,y=e_1$ let $R_i=\sum_{j=1}^i v_j^2$. The degree-two terms of $\Delta_i,\Gamma_i$ in (6) are respectively $R_i$ and $2R_i-v_1^2$. Indeed the adjugate of $I+v_{[i]}v_{[i]}^t$ is $(1+R_i)I-v_{[i]}v_{[i]}^t$. The top term of $P_i$ is $\pm v_1v_i$ for $i\ge2$, and that of $P_1$ is $v_1$. Thus the top degree in (4) is

$$
2\sum_i(a_i+c_i+b_i)-b_1=\lambda_1.
$$

For fixed $\lambda$ the $b_i$ and $a_i+c_i$ are fixed. Dividing all leading terms by a common nonzero rational function leaves, up to scalars,

$$
\prod_{i=2}^N \left(\frac{R_i}{2R_i-v_1^2}\right)^{a_i}.
$$

The ratios are algebraically independent over $\mathbb C(v_1)$, since the $R_i$ for $i\ge2$ are so and each change is invertible fractional linear over that field. The exponents determine $a_1$ as well since $\sum_i a_i$ is fixed by $d,\lambda$. This proves independence in the top degree, so every copy for shape $\lambda$ first occurs in cost $N-\lambda_1$, as claimed.

For classes with both fixed signs and for general non-involution classes, see the [finite necklace formula](Necklaces.md).
