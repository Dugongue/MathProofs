# Fixed loci and invariant differentials of automorphisms

## 1. Three decision problems

Fixed loci are taken geometrically. Connectivity and irreducibility refer to their underlying spaces. Write $b_0$ for the number of connected components.

**Theorem A.** For every computably enumerable set $I\subseteq\mathbb N$ there is a smooth projective family $X\to E$ over an elliptic curve over $\mathbb Q$ with a point $P\in E(\mathbb Q)$ of infinite order and geometrically integral fibres. At every parameter $z$ over every characteristic-zero field, the following are equivalent.

1. $z=[n]P$ for some $n\in I$.
2. The fibre $X_z$ has a nonidentity automorphism with connected fixed locus.
3. The fibre has a nonidentity automorphism with irreducible fixed locus.

All dominant endomorphisms are automorphisms. Every automorphism has fixed points. The geometric automorphism groups are free abelian of finite rank, and on the integer sequence $z=[n]P$ they are mutually isomorphic as abstract groups. The fibres are all birational and their complex manifolds are diffeomorphic. For a complete $I$ both existence tests are computably enumerable complete on that sequence.

**Theorem B.** On one fixed smooth projective variety $X/\mathbb Q$ the set
$$
 \{ b_0(\operatorname{Fix}(\sigma)):\sigma\in\operatorname{Aut}(X_{\mathbb C})\}
$$
can have computably enumerable complete membership problem. Again the automorphism group is free abelian of finite rank and every automorphism is defined over $\mathbb Q$. For any computably enumerable $I$ one can realize its membership on the subsequence $p_n^8$ where $p_n$ is the $n$th odd prime starting with $p_0=3$.

**Theorem C.** Consider the rank
$$
 \operatorname{rank}(\sigma^*-1\mid H^0(X,\Omega^1_X))
$$
on complex varieties. For the explicit class of blowups in §2 with integer data, asking whether some nonidentity automorphism has rank at most one is decidable. For **each fixed bound at least two** the corresponding problem is Turing equivalent to Hilbert's tenth problem over $\mathbb Q$. The latter equivalence gives no unconditional undecidability claim over $\mathbb Q$.

The main point is that integrality of a matrix inverse is a connectedness test, while a bound on the rank of the same matrix tests homogeneous equations over the rationals.

## 2. Prescribing linear equations on automorphisms

We adapt [*Arbitrary incidence under dominant morphisms*, §2](https://github.com/Dugongue/MathProofs/blob/08e2e078b73bbf49aa8031c24e472a9dbd68fe8c/ManinGanzMorphismDiagrams/Dominant.md), building on [Poonen's work on moving points into subvarieties](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf).

Let $E$ be $y^2=x^3-x+1$ with $P=(1,1)$. Its nonintegral $j=-6912/23$ gives geometric endomorphism ring $\mathbb Z$, and $[4]P=(3,-5)$ violates Nagell–Lutz. Fix $q\ge3$ and
$$
 A=E_a^q\times E_b^q\times E_c .
$$
We want all dominant endomorphisms on a blowup of $A$ to be lifts of shears
$$
 M_L(a,b,c)=(a+Lb,b,c),\qquad L\in\operatorname{Mat}_q(\mathbb Z)
$$
subject to a finite list of conditions
$$
 \lambda L\beta=0\quad\text{in }E ,
 \tag{1}
$$
where $\lambda$ is a primitive integral row and $\beta\in E^q$. Integer data mean $\beta=vP$ for an integer column $v$, giving precisely $\lambda Lv=0$ over $\mathbb Z$. We also allow $\beta$ to vary algebraically with the parameter in Theorem A.

Use disjoint smooth centres of three kinds.

* In $b=0$ take point centres in coordinates $(a,c)$ given by the following integer vectors evaluated at $P$. For $d=q+1$ choose distinct positive weights $w_0,\ldots,w_d$ summing to $s$. Use $0,s e_1,\ldots,s e_d$ and $\sum_{i=1}^d w_i e_i$.
* For each $k=1,\ldots,q$ take $k+1$ translates of the entire $a$-space over $b=e_kP$.
* For each equation (1) take the subvariety $\lambda a=0$, $b=\beta$.

Give **each** centre in the last two groups a separate constant $c$ at a positive multiple of $P$ different from the point-centre levels. A primitive row has connected kernel, so the last group has dimension $q-1$. The blowup is smooth and projective. In families all centres are smooth over the parameter space and disjoint, so this is a smooth projective family with geometrically integral fibres, as is also seen in local relative coordinates.

Given a dominant endomorphism of the blowup, the induced dominant rational map on $A$ extends by [Weil's extension theorem, Milne Theorem 3.2](https://www.jmilne.org/math/CourseNotes/AV.pdf#page=23). It is an affine isogeny by rigidity, hence finite étale. Each connected component of the inverse image of a centre must equal a centre. Indeed after blowing up the source its inverse image has to be Cartier, by pullback of the target exceptional divisor under the given dominant endomorphism. A component generically outside the centres violates this by codimension. A component strictly contained in a centre also violates it since its preimage lies over a proper subset of that centre in its exceptional divisor and has codimension at least two. The inverse components for each target centre are disjoint. Counting preimages of the point centres forces degree one. Thus the map permutes the centres and its unique lift is the given endomorphism.

On the point configuration the map acts by an integral affine map on the vectors since $P$ has infinite order and the translation is the image of zero. It fixes the unique interior point of the simplex and its distinct barycentric coordinates force every vertex fixed. Thus it fixes $(a,c)$ pointwise when $b=0$, leaving an integral isomorphism $B$ on $b$ and a possible change $c\mapsto c+\ell b$. The counts $k+1$ in the second group force $Be_k=e_k$. The finite set of levels there cannot be invariant under a nonzero shift by a multiple of $P$, forcing $\ell=0$. Only $M_L$ remains. The individual levels distinguish the last centres and their preservation is exactly (1). Conversely all such shears lift. Composition adds the matrices and every lift is defined over the parameter's field of definition.

## 3. Reading a matrix on the fixed locus

The fixed locus downstairs is
$$
 E^q_a\times\ker(L:E_b^q\to E^q)\times E_c .
$$
The fixed locus upstairs maps properly onto it with connected fibres. Over a fixed point in a centre the action on the projectivized normal space is induced by a unipotent linear map, so the fixed directions form a nonempty projective space. Elsewhere there is just one preimage. A proper surjection with connected fibres induces a bijection on connected components here, since a separation upstairs would give disjoint closed images covering a connected component downstairs. If the nonzero Smith invariants of $L$ are $d_1,\ldots,d_r$, we obtain
$$
 b_0(\operatorname{Fix}(\sigma_L))=(d_1\cdots d_r)^2 .
 \tag{2}
$$
Indeed multiplication by $d_i$ on $E$ has $d_i^2$ geometric kernel points. In full rank this number is $\det(L)^2$.

When $L$ is unimodular and all the $\beta$ are nonzero, the reduced fixed locus is irreducible. Downstairs it is the slice $b=0$ meeting only the point centres. At each such point the fixed tangent directions are exactly the directions tangent to the slice, since $L$ is invertible. The reduced fixed locus upstairs is therefore precisely the strict transform of this slice.

## 4. Enforcing a homogeneous determinant

Let $y=(y_1,\ldots,y_m)$ be integer variables, with $m\ge1$, and $t$ an additional integer. For an integral polynomial $F(y)$ of degree at most $d$ let $F^h(y,t)$ be its homogenization to degree $d$. We construct an allowed matrix $L=L(y,t)$ with parameters freely ranging over $\mathbb Z^{m+1}$, such that
$$
 \det L=t^{q-d}F^h(y,t),\qquad q-d\ge5.
 \tag{3}
$$
In addition, if $t=0$ and $y\ne0$, (2) is divisible by four.

First represent $F(y)$ by a square determinant with affine linear entries. Use a distinguished unknown $z_1$. For each monomial $c y_{i_1}\cdots y_{i_l}$ of degree $l\ge1$ form a private chain $z^{(0)}=z_1$ and equations $z^{(j)}-y_{i_j} z^{(j-1)}=0$ for $1\le j<l$. In the first row use the form
$$
 F(0)z_1+\sum c y_{i_l}z^{(l-1)} .
$$
All other rows are the chain equations. Their auxiliary block is unit triangular, so elimination gives determinant $F$. Pad by an identity block to size $s\ge d+5$ and replace constant parts by their multiples of $t$. The resulting homogeneous linear matrix has determinant $t^{s-d}F^h$ by substitution for $t\ne0$ and polynomial identity.

Append two separate diagonal blocks of size $m+1$
$$
 \begin{pmatrix}t&y\\0&tI_m\end{pmatrix},
 \qquad
 \begin{pmatrix}t&2y\\0&tI_m\end{pmatrix}
$$
with $y$ a row. When $t=0$ and $y\ne0$, the second block has one nonzero Smith invariant $2\gcd(y_1,\ldots,y_m)$. Since the kernel splits over the blocks, its number of components contributes a factor divisible by four.

Here are explicit constraints realizing the whole matrix. Make off-block entries zero by testing individual cells with (1). Leave the first row $(t,y)$ of the first appended block free. A cell $L_{ij}$ in a different block can be set equal to any integral linear form in this row. If $r$ is the index of the free row and $v$ is the coefficient column supported in the free block, use
$$
 (e_i^t-e_r^t)L(e_j+v)=0.
$$
The two cross terms vanish. This sets every entry of the main block and of the second appended block. Finally use the leading entry of the second appended block as a copy of $t$ to set the remaining diagonal entries of the first appended block by the same comparison. Set all other required zeros individually. All test columns are nonzero, so all corresponding $\beta$ are nonzero. This realizes exactly the desired free parameters.

## 5. Proofs of Theorems A and B

For Theorem A choose integral polynomials $Q_i(y)$ of degree at most two with the set of possible first coordinates of common integer zeros equal to $I$. Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), four squares for nonnegativity and separate variables for elementary operations. Apply §4 to
$$
 F(y)=1+\sum_i Q_i(y)^2,\qquad d=4.
$$
Add a single equation (1) using the free row and the column of elliptic points with entries $(-z,P,0,\ldots,0)$ in the free block and zero elsewhere. Thus
$$
 [y_1]P=[t]z .
$$
This column is always nonzero. At $z=[n]P$ the one extra equation is $y_1=nt$, giving a free abelian automorphism group of constant rank $m$.

For $t=0$ each nonidentity candidate has disconnected fixed locus by §4. For $t\ne0$ we have $F^h(y,t)=t^4F(y/t)>0$. Thus (2) and (3) force $t=\pm1$ and $F(y/t)=1$ for connectedness. Then $y/t$ is an integer solution, so $z=[y_1/t]P$ has the prescribed form. Conversely an integer solution at $n$ with $t=1$ gives a unimodular matrix at $z=[n]P$, with irreducible fixed locus by §3. The family consists of blowups of the same $A$ along smooth disjoint relative centres. Birationality and the diffeomorphism statement follow from the construction and Ehresmann's theorem. This proves Theorem A.

For Theorem B choose a system $Q_i(w,u)$ with possible integer values of $u$ exactly $(p_n-1)/2$ for $n\in I$, again by the Diophantine representation theorem. Take $y=(w,u,h)$ and put
$$
 S=(h(h-1))^2+(u(1-h))^2+\sum_i (h Q_i(w,u))^2 ,
 \qquad
 F(y)=\big((1+2u)^2+S\big)^2+S .
$$
Use §4 with $d$ an even upper bound for its degree and without a parameter constraint. If $S>0$, the positive integer $F$ lies strictly between consecutive squares, since $S<2((1+2u)^2+S)+1$. When $S=0$, either $u=h=0$ or $h=1$ and $u$ belongs to the prescribed set.

To obtain $p_n^8$ components, $t=0$ is impossible by §4 and the identity case. Otherwise $F(y/t)>0$, so $|\det L|=p_n^4$. As $q-d\ge5$, divisibility forces $|t|=1$. Now $F(y/t)=p_n^4$, forcing $S(y/t)=0$ and the prescribed positive value of the normalized input since $1+2u$ there must be $p_n$ or $-p_n$ and the permitted $u$ are nonnegative. Conversely every prescribed input realizes the desired count with $t=h=1$. All counts are computably enumerable from (2). This proves Theorem B.

## 6. The rank threshold

Work in the class of §2 with the defining integer data as input. The blowdown identifies the holomorphic one-forms with those on $A$, since forms on the complement of codimension at least two in smooth $A$ extend across it. The rank in Theorem C is therefore $\operatorname{rank}_{\mathbb Q}L$. Equivalently it is the codimension in $A$ of the image of the fixed locus under blowdown. The fixed locus itself can have larger dimension along exceptional divisors.

A rank bound and nonzeroness are rational polynomial conditions on $L$, using minors and inversion of a nonzero entry with a finite choice of that entry. Rational solutions can be scaled to integral ones by homogeneity of all linear constraints, without changing rank. This gives the reduction to Hilbert's tenth problem over $\mathbb Q$. For rank one write $L=ab^t$ with both vectors nonzero. Each equation $\lambda Lv=0$ forces either $\lambda a=0$ or $b^t v=0$. Enumerate these finitely many choices and test the two rational nullspaces by linear algebra. This proves decidability for bound one.

For the converse, deciding rational points on projective varieties suffices for the rational Diophantine problem by [Poonen, Theorems 1.1 and 1.3 and Remark 1.2(c)](https://ems.press/content/serial-article-files/31670#page=2). We may take homogeneous quadratics. Indeed pass to a Veronese embedding of degree at least the largest equation degree, multiplying each original equation by all monomials needed to reach that degree. These products impose linear equations in the new coordinates and have exactly the required common projective zeros there on the Veronese variety. The Veronese equations are generated by quadratic exchanges of factors between pairs of monomials. To see this, two products with the same exponent vector can be transformed into one another by swapping variables between factors, filling the desired factors in order. Grouping polynomial terms by their image monomial then generates the entire kernel. Linear equations can be squared.

Write each resulting homogeneous quadratic equation as a linear constraint on the entries of a symmetric matrix $D$ substituting $D_{ij}$ for $x_i x_j$. Nonzero rational rank-one matrices in this linear space correspond to solutions in projective space. Indeed any symmetric rational rank-one matrix is $cxx^t$ with $c\in\mathbb Q^\times$ and $x$ rational and nonzero, by proportionality of the rows and columns. A solution gives $xx^t$.

Fix a bound $k\ge2$. Take a rational basis with integral entries for this linear space, by clearing denominators of a rational basis, and write $D(y)$ for the corresponding injective linear parametrization. If the space is zero return a blowup forcing $L=0$. Otherwise make $L$ block diagonal with first block $D(y)$ and $k-1$ further square blocks, each consisting of the free row $y$ followed by zeros. Pad by zeros if necessary. As in §4 one free row supplies all the entries of the other blocks by conditions of the form (1), using individual zero tests and cross-block comparisons. Thus precisely these $L$ occur for integral $y$. For $y\ne0$ their rank is
$$
 (k-1)+\operatorname{rank}D(y).
$$
Rank at most $k$ is therefore equivalent to the required projective rational point, again clearing denominators. This proves Theorem C.

The two thresholds use different information in (2). Rank is unchanged by clearing denominators. Connectedness can be lost under exactly that operation, and the construction in §4 makes it enforce an integer normalization.
