# Prescribing coincidence spectra of automorphisms on one abelian variety

## 1. Main theorem

Let $E/\mathbb Q$ be $y^2=x^3-x+1$, and let $A=E^N$. For two morphisms $f,g:A\to A$, say they avoid each other if $f(x)\ne g(x)$ at **every geometric point**. The graphs are then disjoint. Write $\operatorname{Coin}(f,g)$ for the scheme of coincidences.

**Theorem A.** For any computably enumerable $W\subseteq\mathbb N$, with zero allowed, there are a fixed $N$, a finite list $\mathcal B$ of automorphisms of $A$, and three further automorphisms $B,T,D$, all given by integral matrices of determinant $\pm1$, such that the following hold over every characteristic-zero field.

1. There exists a morphism $f:A\to A$ avoiding all of
$$
\mathcal B\ \cup\ \{T^nBT^{-n}\}
$$
if and only if $n\in W$. The one varying test is a conjugate of a fixed automorphism by a power of a fixed unipotent automorphism.
2. Every morphism avoiding $\mathcal B$ is itself an automorphism. Its linear part $M$ has $(M-I)^2=0$. Thus the first question has the same answer for arbitrary morphisms, dominant morphisms, finite étale morphisms, and automorphisms.
3. As $f$ ranges over the morphisms avoiding just the **fixed** list $\mathcal B$, all $\operatorname{Coin}(f,D)$ are finite étale, and the set of geometric cardinalities is exactly
$$
\{4^{N-2}(n+1)^2:n\in W\}.
$$

Thus even the possible numbers of transverse coincidences with one fixed automorphism can have a computably enumerable complete membership problem under finitely many fixed avoidance conditions. Replacing every $f$ by $D^{-1}f$ and every test by its composition on the left with $D^{-1}$ turns this into a fixed point count. Choosing one complete $W$ gives one fixed ambient abelian variety for the undecidability statements. All results apply also to holomorphic maps of the projective complex manifold, by GAGA.

There is a second application in §5. A computable family of smooth projective varieties birational to $A\times A$, each with a projective surjection to $A$, has a computably enumerable complete problem of existence of a regular section. All the projections admit rational sections.

The dominance result includes a constraint on the graph. Existence of a dominant map between two abstract smooth projective varieties of equal dimension without any graph condition is a separate problem. In the example of Theorem A the identity is always a dominant self-map.

**Background.** The determinant governing a single coincidence problem is classical in Nielsen theory, see [Staecker, §5](https://arxiv.org/abs/1008.2154) and [Koschorke on torus bundles](https://arxiv.org/abs/1002.1852). [Poonen](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf) proved undecidability for moving a fixed point by an automorphism into a varying subvariety on a fixed blowup of an elliptic power. Our constraints compare whole graphs on the abelian variety itself. The key is that the determinant tests against unimodular matrices can enforce individual scalar entries and arbitrary arithmetic gates, while the resulting simultaneous solutions are themselves unimodular.

## 2. From avoidance to determinants

The elliptic curve has geometric endomorphism ring $\mathbb Z$ by its nonintegral $j$-invariant $-6912/23$. The point $P=(1,1)$ has infinite order, since $[4]P=(3,-5)$ violates the Nagell–Lutz divisibility condition. Every morphism $f:A\to A$ is $x\mapsto Mx+c$ with $M$ integral and $c\in A(k)$, by rigidity of morphisms of abelian varieties after subtracting the value at the origin. These facts hold over any characteristic-zero field by descent to a finitely generated subfield and embedding in $\mathbb C$. See [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf).

For an integral test matrix $G$ the coincidence equation is $(M-G)x=-c$. If $\det(M-G)\ne0$ then $M-G$ is an isogeny, finite étale of degree $\det(M-G)^2$ by Smith normal form and the degree of elliptic multiplication. Every translation therefore gives exactly this many geometric coincidences, all transverse. If the determinant vanishes, the image is a proper abelian subvariety. For any finite list of singular differences a single rational $c$ avoids all the negative images, since the set of tuples of multiples of $P$ is Zariski dense, by density in each factor. We have proved the equivalence
$$
\text{some translation of }M\text{ avoids all tests }
\quad\Longleftrightarrow\quad
\det(M-G)=0\ \text{for every test }G.
\tag{1}
$$

## 3. A system of unimodular tests

Choose a splitting $\mathbb Z^N=\mathbb Z^p\oplus\mathbb Z^q$ with $p,q\ge2$. In this section a test $G$ asks for the vanishing in (1).

**Forcing a block.** A finite list of unimodular tests forces row $i$ of $M$ to be the standard row $e_i^t$. Let $G$ have prescribed row $i$ equal to $e_i^t$ and other rows $\epsilon_j v_j$ for independent signs $\epsilon_j$. Take $v_j=e_j^t$ initially. Also use each list obtained by replacing one $v_j$ by $e_j^t+e_i^t$. All matrices are unimodular. If the row is prescribed, all tests pass. Conversely the determinant is multilinear in the signs, so vanishing for every sign choice forces its full-product coefficient to be zero. Up to sign this is the determinant with row $i$ equal to $M_i-e_i^t$ and remaining rows $v_j$. With the original list it forces the $i$th entry of this row difference to vanish. Each replacement then forces the corresponding $j$th entry to vanish. Transposition gives the same assertion for a column.

Prescribe the last $q$ rows and the first $p$ columns. The matrices left are precisely
$$
M(X)=
\begin{pmatrix}I_p&X\\0&I_q\end{pmatrix}
\qquad (X\in\mathbb Z^{p\times q}).
\tag{2}
$$
Already these tests force all the claimed invertibility properties.

**Testing a minor.** Choose $k=1$ or $2$ and let $C,J$ be integral $k\times k$ matrices with $\det J\ne0$ and $\det(I_k-JC)=\pm1$. Put $G$ equal to $-I$ on the coordinates outside the first $k$ in each block, and on those selected coordinates take
$$
G_{\rm sel}=
\begin{pmatrix}I_k&C\\J&I_k\end{pmatrix}.
$$
The Schur complement gives unimodularity. For $X_{11}$ the upper left $k\times k$ submatrix,
$$
|\det(M(X)-G)|=2^{N-2k}|\det J|\,|\det(X_{11}-C)|.
\tag{3}
$$
Indeed the unselected first-block columns and unselected second-block rows each have just their diagonal entry $2$. Expanding along them leaves the two off-diagonal blocks $X_{11}-C,-J$. Conjugating the test by a block diagonal unimodular matrix allows the same formula with $X_{11}$ taken from $U X V$ for arbitrary unimodular $U,V$, since conjugating $M(X)$ by $\operatorname{diag}(U,V^{-1})$ gives $M(UXV)$.

For $k=1$ take $(C,J)=(0,1)$ or $(1,2)$. This tests an entry, in any integral bases, for equality to zero or one. For $k=2$ take
$$
C=\begin{pmatrix}0&0\\-1&0\end{pmatrix},
\qquad J=I_2 .
$$
This tests $xy=z$ on a selected submatrix $\left(\begin{smallmatrix}x&z\\0&y\end{smallmatrix}\right)$.

## 4. Encoding the input and reading it back

Represent $W$ over the integers by a fixed circuit of additions, multiplications, constants zero and one, and equalities, using [Davis–Putnam–Robinson–Matiyasevich](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) and four squares for nonnegativity. One variable $u$ is the input, and there is a further output $v=u+1$. Constrain $u$ to be nonnegative in the circuit. Introduce distinct output variables for each gate and duplicate an input by an equality whenever required so that all variables at a multiplication gate have distinct indices. Subtraction is expressible by an addition with rearranged sides.

Assign one diagonal cell of $X$ to each variable, using $q$ columns for these cells and $p=q+1$ rows. Add unused variables if necessary. Force every other cell to be zero except for a one in the last row of the input column. All tests so far are available by (3).

Linear equations of the form $x+y=z$ or $x=y$ on the diagonal are imposed by testing a scalar $a^t X b=0$, where $a$ has the coefficients of the equation with last entry zero and $b$ is the all-ones vector. Use distinct indices by duplication. Both vectors are primitive and therefore extend to integral bases, so this is a test of type (3). Constants use the individual cells. For $xy=z$ use rows $e_x^t+e_z^t,e_y^t$ and columns $e_x,e_y+e_z$, denoting indices by their variables. Each pair extends to a basis by elementary operations. The resulting two-by-two block is exactly the one used above.

Call the resulting fixed list $\mathcal B$. Its simultaneous linear solutions (2) encode precisely the integer witnesses of the circuit with free input. For the varying test let $B$ be the zero test on the input cell $(i,i)$, without any basis mixing beyond permutations. Put
$$
T=\operatorname{diag}(I_p+e_i e_p^t,I_q).
$$
Then $T^{-n}M(X)T^n=M((I_p-ne_i e_p^t)X)$. Its input cell equals $u-n$. Thus $T^n B T^{-n}$ tests exactly $u=n$.

Finally let $D$ be the zero test on the diagonal output cell for $v$. Its determinant difference in (3) has absolute value $2^{N-2}(u+1)$, always positive on the solutions. Taking the square gives the desired number of coincidences. Formula (1) supplies one common translation for the fixed avoidance tests and also for the additional varying test when imposed. All coincidences with $D$ remain transverse independently of the choice of translation. This proves Theorem A.

The reduction to membership among the counts is $n\mapsto 4^{N-2}(n+1)^2$. For the other direction one first checks whether an input integer has that form and then asks about membership in $W$. Thus the exact computably enumerable degree can also be prescribed.

## 5. Smooth projective section and lifting problems

The avoidance condition can be absorbed into the geometry of a projective morphism. We use only ordinary blowups followed by resolution in characteristic zero.

**Lemma.** Let $S$ be a smooth integral projective variety and let $Z_1,\ldots,Z_l$ be proper closed subvarieties. There is a smooth integral projective modification $\rho:Y\to S$, isomorphic off their union, with the following property. If $g:A\to S$ has a lift through $\rho$, then for every $i$ either $g(A)\subseteq Z_i$ or $g^{-1}Z_i$ is an effective Cartier divisor, possibly empty.

**Proof.** Take the reduced closure of the common open complement in the fibre product over $S$ of the blowups of the $Z_i$. This is projective over $S$ and maps to each individual blowup. Resolve the closure by projective blowups, leaving the smooth open complement unchanged. In each individual blowup the inverse image of its centre is Cartier. On the integral domain of a lifting map its pullback is either the entire domain or Cartier, as asserted. See [the Stacks Project on blowups](https://stacks.math.columbia.edu/tag/01OF) and [Bierstone–Milman on constructive resolution](https://arxiv.org/abs/alg-geom/9709028). All steps can be carried out over $\mathbb Q$ and are effective for equations over $\mathbb Q$ by ideal operations and constructive resolution. For the closure one may equivalently take the graph closure of the rational map to the product of the blowups, by saturation. $\square$

**Theorem B.** There is a computable family of smooth geometrically integral projective varieties $Y_n$ with projective surjections $p_n:Y_n\to A$, all birational over $A$ to the trivial family $A\times A\to A$, such that the set of $n$ admitting a regular section is exactly $W$. All have rational sections. On every regular section the second projection after blowdown is an automorphism of $A$.

**Proof.** Apply the lemma on $A\times A$ to the graphs of the tests in Theorem A(1), and use first projection after $\rho$ as $p_n$. These are birational modifications of geometrically integral varieties, constructed over $\mathbb Q$. A regular section gives a map to $A\times A$ of the form $(x,f(x))$. If any difference $M-G$ were nonsingular, the inverse image of the corresponding graph would be a nonempty finite scheme. As $N>1$ this is neither Cartier nor the whole space. Thus all determinants vanish, which is exactly the numerical test in §4. Conversely for $n\in W$ choose the translation from (1). The entire graph lies in the open set where $\rho$ is an isomorphism, giving a regular section. The block test forces invertibility even for sections whose graphs after blowdown meet a centre. A constant second coordinate gives a rational section since the test maps are automorphisms and only finitely many points need to be discarded. $\square$

**Theorem C.** There is also a single fixed projective surjection $p:Y\to A^3$ from a smooth geometrically integral projective variety such that the embeddings
$$
b_n(x)=(x,[n]x,[n^2]x)
$$
admit regular lifts precisely for $n\in W$. Every such lift is a closed immersion. Each embedding admits a rational lift.

**Proof.** Since $(T-I)^2=0$ there are fixed integral matrices $B_1,B_2$ satisfying $T^nBT^{-n}=B+nB_1+n^2B_2$. On $A^3\times A$ with coordinates $(x,z,w,y)$ apply the lemma to the graphs over $A^3$ of all $y=Gx$ for $G\in\mathcal B$, and of
$$
y=Bx+B_1z+B_2w.
$$
Take $p$ to be projection to $A^3$ after the modification. Substitution of $b_n$ gives exactly the previous coincidence problems. The proof of Theorem B applies verbatim to necessity, sufficiency and rational lifting. A lift is a section over the closed subscheme $b_n(A)$, hence a closed immersion by separatedness. $\square$

These lifting statements require no exceptional-divisor avoidance promise on the requested map. The proof uses only the impossibility of a nonempty finite inverse image of a centre on a lifted graph of dimension greater than one. The projections are projective with smooth total spaces. We do not require that the projections themselves be smooth.
