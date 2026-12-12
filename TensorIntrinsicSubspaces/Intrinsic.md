# Intrinsic endomorphisms of balanced three-tensors in characteristic two

**Research draft.** Put $k=\mathbb F_q$ with $q$ even. Use the direct tensor action on $T\in X\otimes Y\otimes Z$, where each mode has dimension $n$. The formulation for trilinear forms follows by dualizing. Write $\delta=\det(f)\det(g)\det(h)$ for a triple of basis changes.

**Theorem 1.** There are two matrices $N_X,H_X$ computable in $2^n\operatorname{poly}(n,\log q)$ bit operations and polynomial space. Under $T\mapsto(f\otimes g\otimes h)T$ these transform by conjugation by $f$ and multiplication by $\delta^4,\delta^9$, respectively. If $4b\le n$ and $13b<q$, for a uniform tensor
$$
 \Pr\big[\operatorname{rank}[N_X,H_X]\ge b\big]\ \ge
 \prod_{r=1}^n(1-(13b/q)^r).
 \tag{1}
$$
Here $[N_X,H_X]=N_XH_X-H_XN_X$. For every fixed even $q\ge16$ this gives a positive lower bound independent of $n$ for noncommutation. The operators can be built on any mode.

## 1. A relative invariant and its derivative

In characteristic two put
$$
 D(T)=\sum_{\sigma,\tau\in S_n}\prod_i T_{i,\sigma(i),\tau(i)},\qquad
 U_{ijk}=\frac{\partial D}{\partial T_{ijk}}.
$$
The form $D$ is alternating multilinear in the slices of each mode. Indeed when two slices agree, swapping their assignments in the other modes pairs terms without fixed points. Thus $D$ transforms by $\delta$ and its gradient $U$ by $\delta(f^{-t}\otimes g^{-t}\otimes h^{-t})$. In particular
$$
 \sum_{j,k} T_{l j k}U_{i j k}=D(T)\mathbf 1_{l=i}.
 \tag{2}
$$
This is expansion in the slice at $i$ with that slice replaced by the one at $l$.

For first-mode slices $T_i$, the sum of $\det(\sum_{i\in S}T_i)$ over $S\subseteq [n]$ equals $D$. Indeed terms missing any slice occur an even number of times, and determinant signs disappear. Each derivative is a smaller copy of the same expression on deleting one coordinate in every mode. Streaming the subsets gives the asserted time and space.

## 2. Two contractions

Use a black copy of $T$ and a white copy of $U$ at each index in an additive group. Join each black vertex $s$ to white vertices $s,s+a,s+b'$ along its $X,Y,Z$ legs respectively. Omit the $X$ edge at zero. Contract every joined pair and use the open black index $l$ and open white index $i$ as matrix row and column.

For $N_X$ use $\mathbb F_2^2$ with $a=(1,0),b'=(0,1)$, the cube graph.

Define $N_Y$ by switching $X,Y$ in the cube construction and put
$$
 (H_X)_{li}=\sum_{a,b,c}T_{l a c}(N_Y^2)_{b a}U_{i b c}.
$$
This transforms by conjugation by $f$ and multiplication by $\delta^9$. Define $H_Y,H_Z$ by cyclically relabeling the entire formula, including the definition of the internal cube. Use $N_X,N_Y,N_Z$ with the corresponding relabelings. Reversing the order of the two modes other than the open one gives the same cube, by swapping the two coordinates of $\mathbb F_2^2$.

All closed legs cancel the dual actions, giving the claimed laws. Each graph has bounded size, so contraction takes polynomial time. The respective ordinary polynomial degrees are $4n$ and $9n$.

## 3. Formal perturbations

Write $T=I+tP$, where $I$ is one on equal triples and zero elsewhere, $t$ is formal, and $P$ is supported on ordered triples of distinct indices. Write $U^{(s)}$ for the coefficient of $t^s$ in $U$. Then
$$
 U^{(0)}=I,\qquad U^{(1)}=0,\qquad
 U^{(2)}_{ijk}=P_{jki}P_{kij}.
$$
Indeed, after choosing the diagonal entries of a complementary matching, a single remaining triple would use at most two labels. Two remaining triples can be off the diagonals with distinct entries only when the three deleted labels are distinct, and then the two displayed assignments are forced. Also $D=1+d t^3+O(t^4)$. Set
$$
 M_{li}=\sum_{j,k} P_{l j k}P_{j k i}P_{k i j}.
$$
By (2), $U^{(3)}_{i l l}=d\mathbf 1_{i=l}+M_{li}$. In the following expansions any connected component of identity vertices forces the same label on all its incident legs.

**Cube.** We have
$$
 N_X=1_X+t^3 C_X+O(t^4),\qquad
 (C_X)_{li}=\begin{cases}M_{li}&l\ne i,\\ 0&l=i.\end{cases}
 \tag{3}
$$
Here $1_X$ denotes the identity matrix. To verify this, first take all white vertices to be identities and use one, two or three black $P$ vertices. Among the remaining identity black vertices, if one is different from zero, its three white neighbors have equal labels. Every nonzero black $P$ vertex then sees at least two equal labels. If the only black $P$ is zero, its two white neighbors have equal labels since a nonzero black vertex is adjacent to both. In the remaining case only black zero is an identity, and the black vertex opposite zero sees both its neighbors. Thus every such term vanishes.

One white $U^{(2)}$ and one black $P$ also give zero. Deleting one white and one black vertex from the full cube leaves a six-cycle, possibly with an extra edge, so even with the open edge the remaining graph is connected. Each exceptional vertex has at least two incident legs going to that connected part if it is away from zero. For an exceptional vertex at zero that loses another incident edge to the other exceptional vertex, use instead the vertex away from zero. When both are at zero the omitted edge is their common edge and both have two neighbors remaining. The same repeated-label obstruction excludes a lone $U^{(2)}$. For a lone $U^{(3)}$ all other vertices are connected. Off diagonal only white zero can contribute, with value $U^{(3)}_{i l l}$. On the diagonal all four contributions agree and cancel.

In (3) let $P$ now have independent indeterminates on all triples of distinct labels. Define $S_X=N_X-1_X$ and $J_X=H_X-D\,1_X$. By (2) and characteristic two
$$
 S_X=t^3 C_X+O(t^4),\qquad
 J_X=t^6\operatorname{diag}\big((C_Y^2)_{ii}\big)+O(t^7).
$$
Indeed $N_Y^2-1_Y=(N_Y-1_Y)^2$ and for the leading term the outer $T,U$ are identities. Every off-diagonal entry of $C_X$ is a nonzero polynomial and the displayed diagonal entries are pairwise distinct polynomials. To see both facts for the cube in any given mode, choose four distinct labels $a,b,u,v$. Take as support all cyclic rotations of $(a,u,v)$ and $(b,u,v)$, with entries one in the chosen mode order. In (3) the resulting matrix $C$ has just two nonzero entries, $C_{ab}=C_{ba}=1$. The diagonal of $C^2$ therefore separates $a$ from $u$. Relabeling gives every required pairwise distinction.

**Noncommutation.** In particular, for any two distinct labels $a,b$, the coefficient of $t^9$ in the $(a,b)$ entry of $[N_X,H_X]$ is
$$
 (C_X)_{ab}\left((C_Y^2)_{bb}-(C_Y^2)_{aa}\right).
$$
It is nonzero as a polynomial since both factors are nonzero. This applies even in dimension four.

For $4b\le n$, now using $b$ as a positive integer, take the direct sum of $b$ copies of the four-dimensional formal perturbation and pad by single-coordinate identity tensors. Over the formal Laurent series field with rational functions in $P$ as coefficients, every summand has nonzero $D$. On a direct sum $D$ multiplies, and $U$ is block diagonal with each block multiplied by the product of the other $D$ values. Indeed the remaining label counts in every block must agree in all three modes for a matching to exist. The cube graph with its open edge is connected. Thus the matrices are block diagonal and scaled on each block by the fourth and ninth powers of this product, the latter by the displayed contraction defining $H_X$. A $b$-rowed minor of the commutator is consequently a nonzero polynomial.

## 4. Uniform tensors over fixed finite fields

**Lemma.** Let $F$ be a nonzero polynomial in $n$ columns from a finite-dimensional space $V$, transforming by the $d$th power of the determinant under mixing the columns. The transformation law is required as a polynomial identity, including over extension fields. If $0<d<q$, for independent uniform columns
$$
 \Pr[F\ne0]\ \ge\ \prod_{r=1}^n(1-(d/q)^r).
$$

Expose columns in order. Whenever the remaining polynomial on $r$ columns is nonzero, it still transforms by the same character of $\mathrm{GL}_r$ and is homogeneous of degree $d$ separately in each column. There are $r$ witness columns $v_1,\ldots,v_r$ over $k$ giving a nonzero value, by interpolation since the degree in each scalar coordinate is less than $q$. They are independent by the determinant law, which extends to singular mixing matrices by polynomial identity.

In each coset of their span write the next column as $x+\sum_i t_i v_i$ with $x$ fixed. To make the remaining polynomial identically zero requires zero upon filling the remaining slots by all $v_j$ except $v_i$, for each $i$. These $r$ equations have respective leading homogeneous parts nonzero multiples of $t_i^d$ by the mixing law. Modulo the equations every monomial reduces by decreasing total degree to a combination of monomials with all exponents below $d$. The quotient thus has dimension at most $d^r$, bounding the number of distinct common rational zeros by interpolation. In each coset the failure probability is at most $(d/q)^r$. Multiplication of the conditional bounds proves the lemma.

Apply this to the nonzero minor just constructed, using columns given by the slices in mode $Y$. The conjugating matrix in mode $X$ is then the identity, so the determinant weight is $13b$. This proves (1). The infinite product is positive because the geometric series converges.

## 5. Full generation on a dense open set

**Theorem 2.** For even $q$ and $n\ge4$ there is a deterministic, invariant source test and comparison procedure costing $2^n\operatorname{poly}(n,\log q)$ bit operations. When the source is accepted, the procedure decides isomorphism to every target, returns one witness when it exists and describes the full transporter by two free nonzero scalars. For $q>9n^2$ the decline probability on a uniform source is at most $1/(q-1)+27n^2/(q-9n^2)$. A separate enumeration of the transporter adds the cost of printing the witnesses. The probability estimate only gives a useful guarantee when $q$ is sufficiently large compared with $n$.

Over the rational function field in $P$, the leading terms of the words
$$
 J_X^i,\qquad J_X^i S_X J_X^j\qquad (0\le i,j<n)
$$
span the full matrix algebra. Indeed the powers of the leading diagonal recover the diagonal matrix units by interpolation, and sandwiching $C_X$ between two different units recovers each off-diagonal matrix unit up to a nonzero factor. Selecting a basis of these leading matrices shows independence of the corresponding actual words over Laurent series, by dividing each word by its leading power of $t$ before reduction. The span of the words is unchanged on replacing $J_X,S_X$ by $H_X,N_X$ since the differences are scalar. Consequently the list $H_X^i,H_X^iN_XH_X^j$ has a nonzero $n^2$-rowed determinant in its vectorized columns.

In particular $N_X,H_X$ generate the full matrix algebra at the generic point. For the stronger test requiring that this word list span in all three modes, sum the column degrees in the entire list for one mode:
$$
 9n\binom n2+9n^3(n-1)+4n^3\ \le\ 9n^4.
$$
A union bound on three nonzero determinants and $D$ by the polynomial zero bound gives decline probability at most $(27n^4+n)/q$.

For the sharper probability estimate accept when $D\ne0$ and each mode has only scalar matrices in the common centralizer of its pair. These conditions are invariant. For mode $X$ the linear map
$$
 A\longmapsto ([A,N_X],[A,H_X])
$$
has a nonzero minor of size $n^2-1$ by generic generation. Each row has determinant weight four or nine under slice mixing in mode $Y$. The minor is therefore a relative invariant of weight at most $9n^2$. By the lemma, its vanishing probability for $q>9n^2$ is at most
$$
 \sum_{r\ge1}(9n^2/q)^r=\frac{9n^2}{q-9n^2}.
$$
Apply the same argument in the other modes and use weight one for $D$. The union bound gives the stated decline estimate.

For an accepted source replace the matrices by $N_X/D^4,H_X/D^9$, and likewise in the other modes. The normalized pairs transform by ordinary conjugation. Reject a declining target. In each mode solve the linear intertwining equations for the two normalized matrices. If any invertible intertwiner exists, its inverse identifies the solution space with the source centralizer, which consists of scalars. Reject unless each solution space is a line spanned by an invertible map. Choose one such map in each mode and test whether the image of the source tensor is a nonzero scalar multiple of the target. If so, absorb the scalar in one map. All witnesses now arise by multiplying the three maps by scalars with product one.

In particular the open-set argument and the fixed-field assertion (1) concern different tests. Noncommutation alone does not imply full generation.

## 6. Extension to odd characteristic

Let $k=\mathbb F_q$ have odd characteristic $p$, and put $w=p-1$. The same conclusions hold with the following replacements.

- The operator construction costs $p^n\operatorname{poly}(n,\log q)$ bit operations and polynomial space.
- The weights of $N_X,H_X$ are $4w,5w$. For $4b\le n$ and $q>13wb$, (1) holds with $13b$ replaced by $13wb$. In fact $9wb$ suffices in odd characteristic.
- The comparison in Theorem 2 takes $p^n\operatorname{poly}(n,\log q)$ bit operations and its decline probability for $q>9wn^2$ is at most $w/(q-w)+27wn^2/(q-9wn^2)$. In particular $p^n\le q^{n/3}$ for extension degree at least three.

Use the homogeneous polynomial and normalized gradient
$$
 D(T)=[x_1^w\cdots x_n^w]\det\Big(\sum_i x_iT_i\Big)^w,\qquad
 U_{ijk}=w^{-1}\frac{\partial D}{\partial T_{ijk}}.
$$
The transformation law of $D$ is multiplication by $\delta^w$. In the two matrix modes this follows directly from determinants. In the label mode, the ideal $(x_1^p,\ldots,x_n^p)$ is preserved by linear substitutions. On the one-dimensional top degree of the quotient the multiplier is the determinant to power $w$, as one sees on diagonal, permutation and elementary shear matrices. Thus $U$ transforms by the dual action times $\delta^w$, and differentiating the relative law under elementary row changes, including diagonal scaling, gives (2) with no extra factor.

For extraction, sum the displayed determinant power over $x\in\mathbb F_p^n$ and multiply by $(-1)^n$. Only monomials of positive exponents divisible by $w$ in every variable contribute, and the degree forces each exponent to equal $w$. This coefficient identity holds formally in the tensor entries, so the derivatives can also be evaluated by differentiating the summands with cofactors. This gives the claimed cost.

Use the same cube contraction for $N_X$, and define $N_Y,N_Z$ by cyclic permutation. Now set
$$
 (H_X)_{li}=\sum_{a,b,c} T_{l a c}(N_Y)_{b a}U_{i b c}.
$$
For $H_Y$ use $N_Z$ on the $Z$ leg and contract the $X$ leg directly. For $H_Z$ use $N_X$ on the $X$ leg and contract the $Y$ leg directly. All closed actions cancel as before.

Here are the details of the perturbation with $T=I+tP$ as in §3. In the product of $w$ determinant factors, a contributing term uses each label $w$ times in each mode. This follows from the coefficient extraction in the first mode and from the permutations in the other two. Consequently the exceptional entries replacing diagonal ones have identical multisets of labels across the three modes, including the marked entry for a derivative. In particular $D=1+d t^3+O(t^4)$, $U^{(0)}=I$ and $U^{(1)}=0$. The constant gradient follows by varying one diagonal entry, giving $w$ before normalization. One or two exceptional entries cannot contain a triple of distinct labels.

For $U^{(2)}$ the two $P$ entries and the marked entry must use three distinct labels in each mode. The ordered triples of the two $P$ entries are permutations of those labels differing at every position, so they are cyclic rotations of one another. With marked entry $(i,j,k)$ the unmarked entries are therefore $(j,k,i),(k,i,j)$. The three corresponding row-to-column assignments form a three-cycle. As every other assignment is diagonal, all three occur in the same determinant factor, with positive sign. There are $w$ choices of factor, cancelled by normalization. This proves $U^{(2)}_{ijk}=P_{j k i}P_{k i j}$. Now (2) gives
$$
 U^{(3)}_{i l l}=d\mathbf 1_{i=l}-M_{li}.
$$
The cube's repeated-label exclusions in §3 are unchanged. On the diagonal all four equal contributions must now be retained. Hence
$$
 N_X=1_X+t^3C_X+O(t^4),\qquad
 (C_X)_{li}=\begin{cases}-M_{li}& l\ne i,\\4(d-M_{ii})& l=i.\end{cases}
$$
The same formula holds with the modes cyclically relabeled. In particular, writing $M^Y$ for the cyclically relabeled expression, one gets
$$
 H_X-D\,1_X=t^3\operatorname{diag}\big(4(d-M^Y_{ii})\big)+O(t^4).
$$
The off-diagonal coefficients of $C_X$ are nonzero polynomials by the same four-label example as in §3. To separate any two diagonal entries of the last display, take $P$ supported on the three cyclic rotations of one ordered triple of distinct labels containing the first index but excluding the second. With unit entries, $M^Y_{ii}$ is one on those three labels and zero elsewhere, and $4\ne0$.

The commutator now has a nonzero coefficient in order six. For block sums the coefficient extraction factors since the slice matrix is block diagonal in disjoint variables. The gradient has no off-block entries by the same label count per block, and each diagonal block of the gradient is scaled by the product of the other $D$ values. Thus the direct sum argument applies with powers four and five. The minor in §4 has weight $9wb$. The leading-word argument of §5 uses order three for both shifted matrices, yielding generic full generation as before. Finally the commutant minors have weights at most $9wn^2$ and $D$ has weight $w$. Normalize the two matrices by $D^4,D^5$ respectively in the comparison procedure. The estimates and the verification of witnesses now follow as in §5.
