# Universal exact fibres along a single rank-one direction

Let $R$ be a commutative ring with identity and $X$ a finitely presented affine $R$-scheme. Write $U\to V$ for tensor restriction by local linear maps. Use powers with like factors grouped. The following construction links exact solution schemes to asymptotic tensor costs and exhibits a precise loss of information.

## Theorem

There are three-factor tensors $S$ and $T(t)=T+tZ$ over $R[t]$, with $S,T,Z$ defined over $R$, and a positive integer $r$, with these properties.

1. The source has a displayed decomposition of length $r$. The third flattenings of both $S$ and $T(t)$ are split injections of rank $r$ in the direction from the dual of the third mode into the first two modes. The direction $Z$ is a single simple tensor, each of whose three factors has a unit coordinate.
2. The scheme of unrestricted local maps taking $S$ to $T$ is naturally
$$
 X\times\mathbb A^d\times\mathbb G_m^e\times\prod_\nu\mathrm{GL}_{n_\nu}.
$$
The third map is automatically invertible. The factors and formats depend only on the presentation shape. The construction takes polynomial size from an arithmetic circuit description.
3. Over $R[t,t^{-1}]$ one has $S\to T(t)$ using maps
$$
 A,\qquad B_{-1}t^{-1}+B_0+B_1t,\qquad C_{-1}t^{-1}+C_0 .
$$
For **every** $n\ge1$, already over $R$,
$$
 \bigoplus_{j=0}^n S^{\otimes n}\ \longrightarrow\ T^{\otimes n}. \tag{1}
$$
4. Over any nonzero local $R$-algebra $K$, for every $n\ge1$,
$$
 X(K)\ne\varnothing
 \quad\Longleftrightarrow\quad
 S_K^{\otimes n}\to T_K^{\otimes n}
 \quad\Longleftrightarrow\quad
 \operatorname{rank}_K(T_K^{\otimes n})=r^n .
$$
In particular this holds over all fields under $R$. The one-copy target rank is $r+1$ if $X(K)$ is empty. Over a field, both tensors have border rank and asymptotic rank exactly $r$ in either case.

The rank and power assertions admit a direct proof using just the central block and a diagonal source. The full scheme identification uses the labelled blocks of [the tensor restriction construction](../GeometricConstraintSolvers/Arithmetic.md). For background on tensor universality see [Shitov](https://arxiv.org/abs/1611.01559). The passage from degeneration to asymptotic bounds is classical. Here the short Laurent maps give the explicit factor $n+1$ over arbitrary rings.

## 1. A quadratic family

By introducing circuit gates with their defining equations, present $X$ by quadratic equations $F_h(z)=0$, allowing lower degrees. Gate variables are determined by substitution, including over rings with nilpotents. Add coordinates $a,b$ and take the family
$$
 F_h(z)-tabF_h(0)=0,\qquad a-tab=0,\qquad b-ab=0. \tag{2}
$$
Its fibre at zero is exactly $X$ as a scheme, since the last two equations give $a=b=0$ there. At invertible $t$ there is always the section
$$
 z=0,\qquad a=1,\qquad b=t^{-1}.                  \tag{3}
$$
These two auxiliary coordinates will occupy the two sides of one index, so all the parameter dependence occurs at a single matrix entry. On the open where $a$ is invertible, (2) gives $tb=1$, then $a=1$. In particular the displayed section has no finite limit at zero.

Use an index $u$ for one, one ordinary index per $z$ coordinate, and a further index $s$ for the pair $a,b$. Duplicate each index once. Write $I$ for this set of indices, with the partners denoted by primes. Form bilinear expressions $B_h(x,y)=\sum_{ij}b_{hij}(t)x_i y_j$ as follows.

* Impose $x_i y_u=x_u y_i$ at original ordinary indices and $x_i y_j=x_j y_i$ for every $i,j$ other than $s,s'$. Impose $(x_i-x_{i'})y_u=x_u(y_i-y_{i'})=0$ for every original index including $u,s$. The two values $x_s,y_s$ may differ.
* Translate (2) using $x_s y_u,x_u y_s,x_s y_s$ for $a,b,ab$, using $x_i y_j$ for ordinary quadratics and the index $u$ for missing factors.
* For all ordered pairs in $I^2$ include $x_i y_j-x_{i'}y_{j'}=0$.

Thus on $x_u=y_u=1$ the chart is the family (2). Only the coefficients $b_{hss}$ depend on $t$. One of these has linear coefficient $-1$. For every fixed $i$ the equations $B_h(e_i,y)=0$ force $y=0$, and the same holds with the two sides interchanged, by the last set of equations. This holds over every test algebra.

## 2. Tensor lists and the solution scheme

Use a disjoint index $0$ and one slack index per equation, in a set $J$. Write $E_{ij}=e_i\otimes f_j$. Define a matrix submodule by the conditions
$$
 M_{u0}=M_{0u}=M_{00},\qquad M_{h0}=M_{0h}=0,\qquad
 M_{hh}=-\sum_{i,j\in I} b_{hij}(t)M_{ij}\quad(h\in J).
$$
The free entries yield a split basis. Equivalently take the following basis.
$$
 D=E_{00}+E_{u0}+E_{0u},\quad E_{i0},E_{0i}\quad(i\in I\setminus\{u\}),
$$
together with all units in $(I\cup J)^2$ touching $J$ except the slack diagonals, and
$$
 P_{ij}(t)=p_i\otimes\Big(f_j-\sum_{h\in J}b_{hij}(t)f_h\Big),
 \qquad p_i=e_i+\sum_{h\in J}e_h,\quad i,j\in I .
$$
Indeed the $I^2$ entries determine the coefficients of the $P_{ij}$ first. The remaining free entries give all other coefficients. Only $P_{ss}$ changes with $t$, and its variation is a fixed simple tensor times $t$ with a unit coordinate in each factor. In the tensor of lists the third factor of the variation is the basis vector labelling this slice.

For the full fibre assertion use the common source factors, auxiliary blocks, private blocks and groups of Sections 2–4 of [the product theorem](../GeometricConstraintSolvers/Arithmetic.md), unchanged for this list of bilinear equations. Denote the resulting target slice space by $\mathcal H(t)$. In particular all added target slices are constant coordinate products or fixed labels paired with private coordinates. The source keeps the left label and a fresh right vector in every left group and the reverse in every right group. The special source slice corresponding to $D$ has two private factors. Write $r$ for the resulting number of slices. The basis construction gives split flattenings and the $r$ displayed source slices are simple.

Here are the precise hypotheses needed to use that proof. The labels $e_i,e_h,p_i$ and $f_j$, their assigned groups and the slack diagonal presentation are unchanged. The coordinate-label test in Section 4 there uses just $B_h(e_i,y)=0$ for all $h$ implying $y=0$, and its transpose, both verified above. The $p_i$ test uses the displayed coefficients in $P_{ij}$ for arbitrary $b_{hij}$. The forcing and separation of the labels use the private block sizes and the split basis, independent of the form of the other equations. The special product normalized to have $00$ entry one has no auxiliary components and reads off the chart $x_u=y_u=1$. Thus the proof gives the claimed product of the fibre of (2) with the standard affine, unit and general linear factors. No step requires the equality $x_s=y_s$. In particular specialization at zero gives assertion 2 for maps with invertible third mode. For arbitrary maps the flattening of the target factors through the square third-mode map or its transpose. Since the flattening has a left inverse, the determinant of that square map is a unit, proving the unrestricted statement.

For just the rank and spectral assertions one can omit all auxiliary and private target blocks and take the source to be the diagonal tensor of size the number of central slices. Use that smaller number as $r$. The source then supplies a separate pair of private basis vectors for every displayed slice. All arguments below apply directly to this smaller version, without a claim about the scheme of all maps for that version.

## 3. A short degeneration

Use the normalized chart point $x,y$ from (3), including the duplicates. Every $x_i$ is constant and each $y_j$ is constant or $t^{-1}$. Replace the special target slice $D$ temporarily by the simple tensor
$$
 M=(e_0+\sum_i x_i e_i)\otimes(f_0+\sum_j y_j f_j).
$$
The resulting list is obtained from $S$ by two maps. They include the common source factors as their designated coordinate spaces, and take the private vectors to the factors displayed for the products. In particular $A$ is constant, because the only parameter-dependent product other than $M$ is $P_{ss}$, whose variation is in its right factor. The exponents of $B$ lie in $[-1,1]$.

The special slice satisfies
$$
\begin{aligned}
 M-D={}&\sum_{i\ne u}(x_iE_{i0}+y_i E_{0i})
  +\sum_{ij}x_i y_jP_{ij}(t)\\
 &-\sum_{h,j}y_j\Big(\sum_i x_i\Big)E_{hj}
  +\sum_{i,h}x_i\Big(\sum_j b_{hij}(t)y_j\Big)E_{ih}.
\end{aligned}                                                    \tag{4}
$$
Indices $i,j$ run over $I$ and $h$ over $J$. Expand and use $B_h(x,y)=0$ to cancel the entire slack square. Every coefficient on the right is supported in exponents $[-1,0]$, since the only coefficient involving positive degree is at $i=j=s$ and $y_s=t^{-1}$. A shear of the slice list subtracting (4) from $M$ recovers $D$, giving the stated $C$ with determinant one. This proves the Laurent assertion. Multiplying $B,C$ by $t$ gives polynomial maps with output $t^2T+t^3Z$.

Raise the Laurent identity to the $n$th power and extract the constant term. The result is
$$
 T^{\otimes n}=\sum_{j=0}^n
 \left(A^{\otimes n}\otimes[t^j]B(t)^{\otimes n}
             \otimes[t^{-j}]C(t)^{\otimes n}\right)S^{\otimes n}.
$$
Indeed $T(t)$ has no negative powers and $C(t)^{\otimes n}$ is supported in $[-n,0]$. Each summand uses one copy of $S^{\otimes n}$. Concatenating the local maps on disjoint blocks proves (1). This needs no interpolation points or field extension, and works in positive characteristic and over finite rings.


## 4. Exact powers detect points

Fix a nonzero local $R$-algebra $K$. Given a point of $X(K)$, use (2) with $a=b=t=0$ and the same normalized product and shear as in (4). This gives $S_K\to T_K$, hence restriction at every power. The source decomposition gives an upper rank bound $r^n$, and the target flattening gives the matching lower bound after reduction to the residue field.

Conversely suppose $T_K^{\otimes n}$ has a length-$r^n$ decomposition. Its split flattening factors through the square list of third factors of the decomposition, so that square matrix is invertible. The rank-one matrices in the first two grouped modes therefore span the slice space $\mathcal H(0)^{\otimes n}$. Since this space contains $D^{\otimes n}$, their entries at the all-zero row and column generate the unit ideal. By locality some such matrix has unit entry there. Set every row and column index except those of the first copy equal to zero. This selects a simple matrix in $\mathcal H(0)$ still having unit $00$ entry. Restrict to the central block and divide by that entry.

A simple matrix with $M_{00}=1$ has $M_{ij}=M_{i0}M_{0j}$. The central equations imply $x_u=y_u=1$ and $B_h(x,y)=0$ upon setting $x_i=M_{i0}$ and $y_j=M_{0j}$. This gives a point of $X(K)$. Locality matters in the unit-entry step.

Since $D=(e_0+e_u)\otimes f_0+e_0\otimes f_u$, the one-copy rank is at most $r+1$. Over a field the split flattening and the polynomial degeneration give border rank $r$, using geometric border rank over an algebraic closure or the polynomial degeneration definition. The same statements at power $n$ give border rank $r^n$. From (1) the ordinary ranks lie between $r^n$ and $(n+1)r^n$, so their $n$th roots tend to $r$.

## 5. Consequences for spectral tests

Let $F$ be any normalized nonnegative spectral point over a field, additive on direct sums, multiplicative on tensor products and monotone for restriction. Then
$$
 F(T)^n\le(n+1)F(S)^n,\qquad F(T)\le F(S).
$$
This is unconditional for every such invariant. It also applies after grouping modes into any partition with at least two occupied sites, since grouping preserves the restrictions and the diagonal blocks in (1) up to inclusion and projection. In the smaller construction $F(S)=r$ on the ungrouped modes. The simultaneous inequalities hold even for $X$ defined by $1=0$, where exact conversion fails at every power over every field.

Theorem 1.1 of the OpenAI preprint [Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) proposes compatible costs equal to a positive multiple of the logarithm of a spectral point on each nontrivial finite set of sites. **Conditional on this price theorem**, all the resulting inequalities $H(T;x)\le H(S;x)$ hold for the same placement $x$ on both sides, simultaneously for every placement. When all modes coincide at a single site, the nonzero tensors there have zero price by the stated homogeneity. No arithmetic conjecture is used to construct the tensors or prove (1).

This is an obstruction to using all such price comparisons as a sufficient test for exact feasibility. They remain valid necessary tests. The degeneration gives explicit control of the extra resource needed across powers, while the actual fibre keeps all the scheme information in the original problem.

## 6. A test family

For $X$ given by $z^2=2$, the one-copy rank over $\mathbb F_3$ is $r+1$ and over $\mathbb F_7$ it is $r$. Every positive power has rank strictly above $r^n$ in the first field and exactly $r^n$ in the second. Over $\mathbb F_2$ there is a point, while over $\mathbb Z/4\mathbb Z$ there is none. Both finite fields and rings with nontrivial nilpotents are covered by the coefficient argument. [ExactPowersChecks.py](ExactPowersChecks.py) checks the chart and the Laurent identity for explicit examples. The finite calculations supplement the proof.
