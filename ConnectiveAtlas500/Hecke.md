# Finite colorings for Kazhdan–Lusztig coefficients

Let $u\le v$ in a Coxeter system. We give an explicit finite set $M(u,v)$ of weighted colorings with a nonnegative integer statistic $s$ satisfying
$$
 P_{u,v}(q)=\sum_{a\in M(u,v)}q^{s(a)}.
$$
The definition uses a reduced expression, its binary subexpressions, and finite tests on arrays. It uses no smaller Kazhdan–Lusztig polynomials and no recursively selected sets. The proof uses the Soergel character theorem of Elias and Williamson.

**Scope.** The criterion is global. Membership involves a maximum over finite labelings and exclusions of other colorings. The counted objects all contribute positively, though the local balance tests encode algebraic cancellation. This addresses the explicit nonrecursion condition at [ProofAtlas rank 399](https://www.proofatlas.ai/open-problems/) in the edition of 13 December 2026. [Brenti, Problem 1.10](https://www.samuelfhopkins.com/OPAC/files/proceedings/brenti.pdf), asks for an explicit combinatorial interpretation and discusses the limitation of recursion. Whether global tests encoding linear dependence are satisfactory as a combinatorial interpretation in that broader sense is a separate question. No claim of locality, efficiency or priority is intended.

A related construction appears in Joseph M. Shunia, [*Nested masks for Kazhdan–Lusztig polynomials*](https://hexagonmath.org/pdf/2612.01387v1), 11 December 2026. Both arguments use an endomorphism to isolate the top summand. Here a bounded grid and the Fitting decomposition act on support subquotients. We present this as a variant.

## 1. Finite colors and the tests they support

Choose a reduced word $s_1\cdots s_n$ for $v$, and restrict to the finite set of distinct letters $J$ in it. The subword property puts $u$ in this parabolic subgroup. The Hecke algebra of the subgroup embeds by its standard basis and respects the bar involution and Bruhat order, so uniqueness of the canonical basis gives the same polynomial there. For $n=0$ take one object of weight zero.

Let $m$ be a common multiple of $2$ and all $2m_{st}$ with finite Coxeter entry on $J$. The basic colors are residues modulo $m$. A label is a finite multiset of colors. Add labels by disjoint union and multiply them by forming all pairs and adding their colors modulo $m$. Translation by $m/2$ negates a label. The empty label is zero and one copy of residue zero is the unit.

Two labels are equivalent when their following counts agree for each residue $b$. For each occurrence of $a$, and each divisor $d$ of $m$ such that $a\equiv b\bmod d$, add $d$ times the Möbius value $\mu(m/d)$. Equality of these signed counts can also be tested by moving the negative contributions to the opposite side. Use this equivalence entrywise on arrays. Matrix products are the corresponding sums of products over intermediate indices. Powers of exponent $h$ use all length-$h$ paths on the index set.

Here and below fix total orders for the finite input, index and color sets and use lexicographic order for arrays. Within any finite bound on label size choose the first representative of each equivalence class present.

For a matrix $C$ of labels with $b$ columns, let $H$ be the maximum of one and all label sizes in the displayed expansion before simplification. Define $\mathcal Z(C)$ to be the list of all column colorings $c$ of length $b$ with each label of size at most
$$
 b!\,H^b
$$
such that $Cc$ is zero. A list of columns is called independent if for its matrix $C$, $\mathcal Z(C)$ contains no nonzero coloring. For a list $L$ write $\rho(L)$ for the maximum size of an independent sublist. In particular $\rho(\varnothing)=0$. To test whether a column $w$ lies in the span of $L$, use equality of $\rho(L)$ and $\rho(L,w)$. These are simultaneous finite definitions.

**Color lemma.** Under $a\mapsto\zeta^a$ for a primitive $m$th root of unity $\zeta$, labels represent elements of $\mathbb Z[\zeta]$. Equivalence is exactly equality there. In fact
$$
 \sum_{\substack{0\le j<m\\\gcd(j,m)=1}}\zeta^{j(a-b)}
 =\sum_{d\mid\gcd(m,a-b)}d\mu(m/d)
$$
by inclusion-exclusion. Thus equivalent labels have identical primitive Fourier components by invertibility of the full Fourier matrix. Conversely equality at $\zeta$ implies equality at all primitive roots by conjugacy.

Moreover $\mathcal Z(C)$ spans the kernel over $\mathbb C$. For a matrix of rank $r<b$, fix $r$ independent columns and $r$ rows witnessing their independence. For each other column the cofactor relation against those columns on the selected rows holds on every row, by the column rank. Its distinguished coefficient is a nonzero minor, and each coefficient has a representative with at most $r!H^r$ colors by determinant expansion. These relations span the kernel, including the rank-zero case with the empty minor one. If $r=b$ the kernel is zero. In particular $\rho$ agrees with ordinary column rank. Determinants here prove the size bound and are unnecessary in the definition of membership.

## 2. Arrays from a reduced word

Use the matrix $C_{st}=-2\cos(\pi/m_{st})$ with diagonal $2$ and value $-2$ at infinite entries. A finite off-diagonal entry is the negative of the sum of colors $m/(2m_{st})$ and $-m/(2m_{st})$. Append the first shortest list of standard coordinate columns giving full row rank. Write $\alpha_s$ for row $s$ of the enlarged matrix, $e_s$ for the standard column vector of its input space corresponding to the original index $s$, and $h$ for the enlarged column count. Put
$$
 S_s=I-e_s\alpha_s .
$$
These are exactly the simple reflection matrices in a minimal realization with both the roots and the coroots independent, as in [Elias–Williamson, Section 3.1](https://arxiv.org/pdf/1212.0791). Minimality follows since each appended column raises the rank by at most one. The realization over the reals uses $\zeta=\exp(2\pi i/m)$.

For each binary word $\epsilon\in\{0,1\}^n$ let $w_\epsilon=s_1^{\epsilon_1}\cdots s_n^{\epsilon_n}$. Take variable columns $X_0,\ldots,X_n$ of height $h$. For $0\le k\le n+1$ let $E_k$ index all monomials of ordinary total degree $k$ in these variables. Define a matrix $D_k$ with columns indexed by $E_k$ and rows indexed by pairs of a binary word $\epsilon$ and a monomial of degree $k$ in $X_0$. Its entries are the expansion coefficients of the substitutions
$$
 X_i=S_{s_i}^{\epsilon_i}\cdots S_{s_1}^{\epsilon_1}X_0
 \qquad (1\le i\le n).
$$
Thus a coefficient can be defined by all choices of one summand for each factor of a monomial leading to the designated output monomial.

For a subset $A$ of the endpoints write $D_k[A]$ for the rows with $w_\epsilon\in A$. Set
$$
 Z_k(A)=\mathcal Z(D_k[\text{endpoints outside }A]).
$$
Use $Z_{-1}(A)=\varnothing$. Endpoints and comparisons can be read from the word by the reflection matrices and the subword property. Write $L_{k,i}$ and $R_{k,i}$ for the zero-one matrices multiplying a monomial in $E_k$ by the $i$th coordinate of $X_0$ and $X_n$ respectively, for $k\le n$.

## 3. The objects

Form a finite homogeneous system with unknown square arrays $A_k$ on the columns of $D_k$ and $B_k$ on its rows. Its equations are
$$
 D_k A_k=B_k D_k,\qquad D_k[\{v\}]A_k=0
 \quad(0\le k\le n+1)
$$
and
$$
 D_{k+1}(A_{k+1}T-T A_k)=0
 \quad(0\le k\le n,\quad T=L_{k,i}\text{ or }R_{k,i},\quad 1\le i\le h).
$$
Let $\mathcal A$ be the list of solutions prescribed by $\mathcal Z$ of the coefficient matrix of this system, with all unknown entries treated as separate coordinates.

For each $j=0,\ldots,\lfloor(n-\ell(u))/2\rfloor$ put $k=\ell(u)+j$, $N=\#E_k$ and form the lists
$$
 W=Z_k(\{w:w\ge u\}),\qquad
 S=Z_k(\{w:w>u\})\ \cup\
 \bigcup_{i=1}^h L_{k-1,i} Z_{k-1}(\{w:w\ge u\}),
$$
omitting the second term for $k=0$. A matrix applied to a list means the list of images.

Take every labeling of $\mathcal A$ by integers $0,\ldots,N^2$, denoted by $t=(t_a)_{a\in\mathcal A}$. Write
$$
 A(t)=\sum_{a\in\mathcal A}t_a A_k(a),\qquad
 U(t)=S\ \cup\ A(t)^N W.
$$
Choose the first labeling $t_*$ attaining the largest $\rho(U(t))$. All lists and bounds here are fixed from the given word. The objects of weight $j$ are the pairs $(j,c)$ where $c$ is a coloring in $W$ satisfying
$$
 c\ \text{is outside the span of}\quad
 U(t_*)\ \cup\ \{c'\in W:c'<c\}.
 \tag{1}
$$
The order compares the full list of colorings, including those which fail (1). Thus the condition never calls itself. Set $s(j,c)=j$. Take the union over the indicated weights to define $M(u,v)$.

## 4. Meaning of the arrays

We verify the construction over $\mathbb C$, using scalar extension of the stated real realization. Let $R$ be the polynomial ring on one variable column with linear forms now of graded degree two. Take the Bott–Samelson bimodule
$$
 \mathcal B=(R\otimes_{R^{s_1}}R\otimes_{R^{s_2}}\cdots
                  \otimes_{R^{s_n}}R)(n),
$$
where $(n)$ lowers degrees by $n$. Thus the ordinary degree-$k$ component has graded degree $2k-n$.

The ring inside the shift is the coordinate ring of the sequence of points $X_i$ with consecutive evaluations agreeing on each corresponding invariant ring. It is free over the first ring with basis
$$
 \prod_{i=1}^n\alpha_{s_i}(X_i)^{\delta_i},\qquad
 \delta_i\in\{0,1\}.
$$
Indeed for a reflection the invariant polynomials are generated by fixed linear coordinates and the square of the negated coordinate, so each new factor is free with basis $1,\alpha_{s_i}$. Over the fraction field of the first ring, the two choices at each step are distinct, since the generic point avoids the finitely many transformed reflecting hyperplanes. The algebra there splits into one copy of the field for each binary word. Freeness gives injectivity into the full array of evaluations. Consequently the degree-$k$ component is the formal column space on $E_k$ modulo $\ker D_k$.

For an endpoint set $A$, the submodule $\Gamma_A$ consists of elements supported on the union of graphs $(wz,z)$ for $w\in A$. On a path with endpoint $w$, the last coordinate is $w^{-1}X_0$, so the right action is twisted by $w$. A nonzero projection to that path has the full graph as support, since its entry is a nonzero polynomial. Conversely the embedding into the path evaluations shows that vanishing on all paths outside $A$ suffices. Distinct endpoint graphs are distinct by faithfulness. Thus $Z_k(A)$ spans the full preimage of the degree component of $\Gamma_A\mathcal B$.

Let $R_+$ denote the positive-degree ideal. For a direct summand $B$ of $\mathcal B$ use the additive functor
$$
 F_k(B)=
 \left(\frac{\Gamma_{\ge u}B}
 {\Gamma_{>u}B+R_+\Gamma_{\ge u}B}\right)_{2k-n}.
$$
The preceding description and generation of $R_+$ by linear forms identify $F_k(\mathcal B)$ with $\langle W\rangle/\langle S\rangle$. In particular $\langle S\rangle$ contains $\ker D_k$.

**Endomorphism test.** Let $I$ be the space of degree-zero bimodule endomorphisms of $\mathcal B$ acting as zero on the path with endpoint $v$ after passage to the fraction field. This path is unique, since the word is reduced, and equivariance preserves the endpoint spaces. The solutions of the array system induce precisely $I$.

Indeed $D_k A_k=B_k D_k$ means that $A_k$ preserves the kernel, since any induced map on the image of $D_k$ extends to its row coordinate space. The other equations impose vanishing on the top path and compatibility with the two endpoint actions. Every element of $I$ admits such lifts. Conversely the displayed left-module basis has ordinary degrees at most $n$. Assigning its images from the truncated data gives a unique left-linear homogeneous extension. On each degree through $n+1$ the result agrees with the given maps, by the left multiplication equations. Right multiplication by one coordinate on a basis vector only uses degrees through $n+1$. Hence all right multiplication equations hold on the extension. Top vanishing on those same generators is sufficient. By the color lemma the endomorphisms induced by $\mathcal A$ span $I$.

## 5. Extracting the top summand

Write $B_v$ for the distinguished indecomposable summand of $\mathcal B$. We use the classification in [Elias–Williamson, Section 3.5](https://arxiv.org/pdf/1212.0791) and their Theorems 1.1 and 3.6. The real indecomposable $B_v$ remains indecomposable upon complexification since its degree-zero endomorphism algebra is one-dimensional and formation of those endomorphisms commutes with scalar extension. The latter follows from finite generation and finite-dimensional graded pieces, or from the linear systems above. The same holds for all lower indecomposables. The unique top path belongs to $B_v$ since summands from shorter words have no such endpoint. Consequently exactly one copy of $B_v$ carries that path.

For $a\in I$ take the decomposition of $\mathcal B$ into the direct summands where $a$ is nilpotent and where it is invertible. This exists because the algebra of degree-zero endomorphisms is finite-dimensional. Factor the minimal polynomial into a power of the variable and a factor prime to it and use the resulting polynomial idempotents. The nilpotent summand carries the top path, so by uniqueness of indecomposable decompositions it contains a copy of $B_v$. All that is needed from $F_k$ is additivity on direct sums. Since $\dim F_k(\mathcal B)\le N$, it follows that
$$
 \dim\ker(F_k(a)^N)\ge\dim F_k(B_v).
$$
Choosing $a$ to be projection onto the complement of $B_v$ realizes equality.

For complex parameters $t$, the rank of the columns of $U(t)$ equals
$$
 \dim\langle S\rangle+\operatorname{rank} F_k(a(t))^N
$$
where $a(t)$ is the induced endomorphism. A minor witnessing maximal rank is a nonzero polynomial of degree at most $N^2$, since it has size at most $N$ and entries of degree at most $N$. By univariate interpolation in each variable, it is nonzero somewhere on the specified integer grid. If the maximum is zero every labeling works. Thus the selected finite labeling attains the minimum kernel dimension above. By (1), the counted columns are exactly the successive increases in span upon adjoining the ordered list $W$ to $U(t_*)$. Their number is therefore $\dim F_k(B_v)$.

## 6. Grading and conclusion

Write $z$ for the Hecke parameter. In [Elias–Williamson, Remark 3.2 and Section 3.5](https://arxiv.org/pdf/1212.0791), the coefficient at $H_u$ in the character of $B_v$ is
$$
 z^{n-\ell(u)}P_{u,v}(z^{-2}).
$$
The $\Delta$-filtration identifies $\Gamma_{\ge u}B_v/\Gamma_{>u}B_v$ with the sum of shifts of $\Delta_u=R_u(-\ell(u))$ prescribed by this coefficient. Here $R_u$ has the ordinary left action and right action twisted by $u$. A contribution $q^j$ in $P_{u,v}$ therefore gives one generator in graded degree
$$
 \ell(u)-(n-\ell(u)-2j)=2(\ell(u)+j)-n.
$$
Passing to the quotient by $R_+$ reads off just those generators. The usual degree bound on $P_{u,v}$ places all of them in the specified range, including $u=v$. This proves the formula and independence of the counts from the auxiliary orders and reduced expression.

For the geometric and character results used in the proof see B. Elias and G. Williamson, [*The Hodge theory of Soergel bimodules*](https://arxiv.org/abs/1212.0791), especially Theorem 1.1 and Sections 3.1–3.5. The positive expression for the answer rests on that theorem. It gives no elementary replacement for its proof.
