# Integer presentations of companion sets over varying number fields

## The result

For a variety $X$ over a number field $k$, write $\mathcal S_k(X)$ for the pointed set of isomorphism classes of $k$-varieties isomorphic to $X$ over every completion of $k$. We study the whole system of maps between these sets under finite field extensions. The construction uses one marked surface result from a recent preprint. We specify that input separately.

**Theorem 1.** Let $a_1,\ldots,a_s$ be columns generating $\mathbb Z^r$, with $r\ge1$. Give each column a label $d_i\in\mathbb Q^\times$, allowing the label $1$. Assume that for every place $v$ of $\mathbb Q$ the columns with $d_i\in\mathbb Q_v^{\times2}$ generate $\mathbb Z^r$. Put
$$
L(F)=\sum_{i: \ d_i\in F^{\times2}}\mathbb Z a_i
\quad(F/\mathbb Q\ \text{any field extension}).
$$
There exists a smooth projective family of geometrically integral varieties over $\mathbb G_m^r$ over $\mathbb Q$. Write $X_b$ for its fibre over $(2^{b_1},\ldots,2^{b_r})$, $b\in\mathbb Z^r$. Then

1. $X_b\simeq_F X_c$ if and only if $b-c\in L(F)$.
2. For every number field $K$, the map $b\mapsto [X_b]_K$ induces a bijection of pointed sets
$$
\mathbb Z^r/L(K)\ \longrightarrow\ \mathcal S_K(X_0).
$$
These bijections identify base change with the quotient maps.
3. The fibres have dimension $4s+12$. They admit projective embeddings with a common Hilbert polynomial, contain a common dense open up to isomorphism over $\mathbb Q$, and are pairwise piecewise isomorphic over $\mathbb Q$.

In particular the companion sets in this construction receive compatible abelian group structures from the presentation. No group law on general companion sets is assumed.

### Surface input and relation to earlier work

We use the following marked K3 surface datum over $\mathbb Q$. A smooth projective K3 surface $S$ contains $D\simeq\mathbb P^1$ with coordinate $t$. Every member of
$$
A=\operatorname{Aut}_{\overline{\mathbb Q}}(S,D,0,\infty)
$$
is defined over $\mathbb Q$, with both marked points fixed individually. Write $\lambda:A\to\overline{\mathbb Q}^{\,*}$ for the multiplier on $D$. We need
$$
\lambda(A)=\{\pm 2^n:n\in\mathbb Z\},\qquad
j^2=1,\qquad \lambda(j)=-1,\qquad
C_A(j)=\langle j\rangle.
$$
Fix $h\in A$ of multiplier $2$. This is precisely the part of [D. Ganz, *Infinitely many companions of a smooth projective sixfold*, equation (7.1) and Proposition 7.3](https://hexagonmath.org/pdf/2612.01546v1) needed below. That manuscript is a preprint. We invoke its surface computation, including its geometric Picard rank calculation, as an external result. All assertions here hold for any surface datum with the displayed properties.

The sixfold construction uses three factors and a product equation. Our modification separates the individual factors geometrically and uses a system of monomial equations. This permits arbitrary integer relations, including nonsaturated groups of relations after base change. The motivating finiteness questions appear in [B. Mazur, *On the passage from local to global in number theory*, §5](https://arxiv.org/abs/math/9307231).

## Recovering labels geometrically

Use $m=2s+6$ factors. Let
$$
B: \mathbb Z^m\longrightarrow\mathbb Z^{r+3}
$$
have two copies of each $(a_i,0)$, followed by two copies of each of the last three standard basis columns. The additional columns have label $1$, and both copies of each original column have its label. Denote the resulting labels by $e_\ell$. Write $p_B: \mathbb G_m^m\to\mathbb G_m^{r+3}$ for the homomorphism with exponent matrix $B$. This map has a monomial section by surjectivity on cocharacters. Its kernel $T$ is a split torus. For $u\in\mathbb G_m^r$ put
$$
Z_u=\overline{p_B^{-1}(u,1,1,1)}\ \subset D^m\subset P=S^m .
$$
Thus $Z_u$ is geometrically integral of dimension $m-r-3\ge4$. Its projections to the coordinates are surjective, by inverse rescaling of the two copies of any column.

Choose a tree on the $m$ coordinates with three paths of lengths $1,2,m-4$ meeting at their common initial vertex. It has no nonidentity automorphism. For each edge $\{i,j\}$, mark the surface $D_i\times D_j$ with all other coordinates $0$. Also mark $\boldsymbol\infty=(\infty,\ldots,\infty)$. Each surface misses $Z_u$, since at least one of the three extra pairs is identically $(0,0)$ there, while the closed equation $xy=1$ in $(\mathbb P^1)^2$ excludes $(0,0)$ and $(\infty,\infty)$. The same equations exclude $\boldsymbol\infty$.

Blow up the origin, then the strict transforms of the coordinate axes corresponding to vertices of degree at least two, then the strict transforms of the marked surfaces. Blow up $\boldsymbol\infty$ as well. The axes are disjoint after the first step. Two marked surfaces sharing an axis have disjoint strict transforms after blowing up that axis, since their normal directions along it are distinct, including over the origin. Surfaces sharing no axis already separate at the first step. Equivalently these assertions follow in coordinate charts for the smooth product pair using $D_i$ as one coordinate direction at $0$.

We also blow up a sequence of smooth centres over $Z_u$, ending with its smooth strict transform. Here are details that matter when the exponent entries are large. For $u=1$ use [E. Bierstone and P. Milman, *Desingularization of toric and binomial varieties*, Theorem 1.1](https://arxiv.org/abs/math/0411340) for the toric embedding $Z_1\subset D^m$. Retain the smooth invariant **intersections** $C_j$ of the resolution centres with the successive transforms of $Z_1$, stopping once the transform is smooth. These give a sequence of intrinsic blowups of $Z_1$. Perform just these blowups with centres $C_j$ in the successive ambient varieties above $P$. This works because the strict transform of an integral closed subvariety containing a proper blowup centre is its intrinsic blowup there, by the Rees algebra description. Thus the transforms are the required ones at every step, and all centres lie over $Z_1$. Empty steps are omitted. The sequence on $Z_1$ is $T$-equivariant.

Translate the intrinsic sequence by a monomial section of $p_B$ evaluated at $(u,1,1,1)$. It is independent of the section by $T$-invariance. The translations are required only on $D^m$ and the intrinsic transforms. They need not extend to $P$. Over the parameter torus these intrinsic centres and transforms form product families by translation. Their closed immersions into successive ambient blowups follow from the same Rees construction, or inductively by taking the intrinsic blowup in the family. All ambient blowups have centres smooth over the base, so the resulting family $W_u$ is smooth and projective and its construction commutes with taking fibres. All centres have codimension at least two in the ambient fibres.

**Lemma 2.** Over any algebraically closed field of characteristic zero containing $\mathbb Q$, the isomorphisms $W_u\to W_v$ are precisely the unique lifts of
$$
(g_1,\ldots,g_m)\in A^m,\qquad
p_B\bigl((\lambda(g_\ell))_\ell\bigr)=(v/u,1,1,1).
$$

**Proof.** First, a birational self-map of $P$ is a permutation followed by factor automorphisms. Indeed regular two-forms pull back under a birational map of smooth proper varieties, by regularity at codimension one and extension on a smooth variety. The space of two-forms on $P$ is spanned by the factor symplectic forms $\omega_i$. The nonzero forms whose exterior square vanishes are exactly their individual lines, since the products $\omega_i\wedge\omega_j$ for $i<j$ are linearly independent. The induced linear isomorphism permutes these lines. The kernel of each form at a general point is the tangent space to the fibre of the corresponding projection. Consequently each component of the map is constant along a general fibre of one projection, by separability in characteristic zero. It factors rationally through that projection, as is also seen by restriction to a general constant section. The inverse gives inverse component maps, and birational maps of smooth projective K3 surfaces are regular by minimality.

Apply this to the birational map induced by an isomorphism of the blowups. Both morphisms back to $P$, after composing one with the resulting automorphism of $P$, agree on a dense open, hence everywhere. The locus downstairs with positive-dimensional fibre is exactly the union of $Z_u$, the edge surfaces and the isolated point. Indeed a blowup in codimension at least two has positive-dimensional fibres over its centre and later blowups are surjective. The final transform of $Z_u$ maps onto $Z_u$. Similarly the transforms of the edge surfaces map onto the surfaces. Thus dimension and incidence recover these three kinds of components.

Projection of the largest component recovers $D$ in every factor. The coordinates varying on each surface recover the tree, so the permutation is trivial. Every coordinate is absent from some edge, hence its zero is fixed. The isolated point fixes all infinities. The factor maps therefore lie in $A$. This group remains unchanged after algebraically closed extension, since the automorphism scheme of a K3 surface is locally of finite type with zero tangent space, using $H^0(S,T_S)=0$. The condition on the multipliers follows on the dense torus of $Z_u$. Conversely such a tuple preserves the boundary construction and translates the intrinsic sequence to that over $v$, by $T$-equivariance. It lifts uniquely. $\square$


## Descent and exhaustiveness

Write $\chi_\ell$ for the quadratic character of $e_\ell$, with values in $\mathbb F_2$. The tuple
$$
J(\sigma)=(j^{\chi_\ell(\sigma)})_\ell
$$
acts on every $W_u$ by Lemma 2, since equal columns are paired with equal signs. Twist the family by this finite Galois action to obtain the asserted family over $\mathbb Q$. Projective descent applies, for example by tensoring the translates of a relatively ample line bundle to obtain a linearized relatively ample bundle. A sufficiently high relative power gives projective embeddings with common Hilbert polynomial by flatness and connectedness of the base. A fixed projective space suffices since the base is affine and the direct image of the chosen power is finitely generated.

All geometric factor maps in Lemma 2 are rational. Thus for $u=2^b,v=2^c$ a tuple descends over $F$ exactly when its entries commute with the corresponding $j$'s for nontrivial restricted characters. On these coordinates only $\langle j\rangle$ is available. Its multipliers have exponent zero. On the other coordinates arbitrary powers of $h$ are available. Taking exponents in Lemma 2 proves the first assertion, including sufficiency by using only powers of $h$. The local hypothesis implies that all the $X_b$ are companions over every number field, since a local square stays a square over any extension of the local field.

For exhaustion put $G=\ker(p_B\circ\lambda^m:A^m\to(\mathbb Q^*)^{r+3})$. This is $\operatorname{Aut}(W_1)$ geometrically, with trivial Galois action. Let $Y$ be any companion of $X_0$ over $K$. It is geometrically isomorphic to $W_1$. In fact an isomorphism over an algebraic closure of a completion spreads to a finitely generated algebra over $\bar K$ and specializes at a closed point. With a geometric identification, its descent is a continuous homomorphism $\rho: \Gamma_K\to G$ with finite image, up to $G$-conjugacy. On every decomposition group it is conjugate to $J$ by an element of $G$. Here we used again that the geometric automorphisms do not change over algebraically closed extensions.

Pass to the finite Galois quotient through which both maps factor. By Chebotarev every element is conjugate into the image of a decomposition group. Hence for each element its $\rho$-image is conjugate in $G$ to its $J$-image. In coordinate $\ell$, the map $\rho_\ell$ is therefore trivial on $\ker\chi_\ell$. If the character is nontrivial the one remaining value is conjugate to $j$ in $A$. Choosing the conjugators independently gives $p\in A^m$ with $\rho=p^{-1}Jp$.

Multiplying $p$ on the left by coordinate powers of $j$ does not change $\rho$ and makes all multipliers positive. The last six characters are trivial, so we can replace those six entries of $p$ by identities. Now
$$
p_B(\lambda^m(p))=(2^b,1,1,1)
$$
for some $b\in\mathbb Z^r$. By Lemma 2, $p:W_1\to W_{2^b}$ is an isomorphism, and $p\rho=Jp$ gives its descent $Y\simeq_K X_b$. This proves exhaustion. The description by the same fibres for every $K$ proves compatibility with base change.

To check piecewise isomorphism, first note that all blowup centres lie above $D^m$. The open outside its inverse image is common to all twists with these fixed labels. The translations between the $Z_u$ also act on $D^m$, preserve the boundary markers and commute there with $J$. Thus after twisting they identify the successive strict transforms of $D^m$ along with their centres. At each stage write $M$ for the ambient variety, $D'$ for this smooth strict transform and $C\subset D'$ for the next smooth centre. The part outside the new strict transform is the disjoint union of $M\setminus D'$ and
$$
\mathbb P(N_{C/M})\setminus\mathbb P(N_{C/D'}),
$$
using lines in the normal bundles. The latter is a Zariski locally trivial family over $C$ whose fibre depends only on the two ranks, by local splitting of the subbundle. The two sides can therefore be stratified over the same pieces of the identified centres. Induction, together with the isomorphism on the final strict transforms, proves the last assertion of Theorem 1. $\square$

## Simultaneous realizations

There is a useful way to enforce the local hypothesis without changing chosen tests. The square classes $13,17,221$ have at least one square at every completion. Away from $2,13,17,\infty$ this follows from the order two quotient of the local unit group by its squares. At $2$ use $17$, at $13$ use $17\equiv 4$, at $17$ use $13\equiv 8^2$, and at the real place use positivity. Attach these three labels to three copies of each standard basis column. This makes all the local lattices full and leaves the lattice unchanged over fields where all three labels remain nonsquares.

**Corollary 3.** Let $H$ be any finitely generated abelian group, and $H_1,\ldots,H_n$ any finite list of subgroups. There is a single smooth projective $X/\mathbb Q$ and independent positive square classes $p_1,\ldots,p_n$ such that on the entire Boolean diagram
$$
K_I=\mathbb Q(\sqrt{p_i}:i\in I),\qquad I\subseteq\{1,\ldots,n\},
$$
the companion functor with its base change maps identifies with
$$
I\longmapsto H/\sum_{i\in I}H_i .
$$

**Proof.** Take a finite presentation of $H$ with $r\ge1$ generators, assigning label $1$ to its relation columns. Give lifts of generators of $H_i$ label $p_i$, using distinct primes other than $13,17$. Add the preceding local columns. The square classes killed by passage to $K_I$ are precisely the span of its defining square classes by elementary multiquadratic Galois theory. Apply Theorem 1. $\square$

The subgroups in this result need not be direct summands. For instance $H=\mathbb Z$ with $H_i=m_i\mathbb Z$ gives precisely the cyclic reductions modulo the varying greatest common divisors, starting with $\mathbb Z$ at the empty subset.

**Corollary 4.** For every increasing Boolean function $f$ on $n$ bits there are two everywhere locally isomorphic smooth projective varieties $X,Y$ over $\mathbb Q$ such that $X_{K_I}\simeq Y_{K_I}$ exactly when $f(I)=1$, simultaneously for all $I$. A monotone formula for a nonconstant $f$ with $q$ variable occurrences suffices in dimension $16q+12$ or less.

**Proof.** Build a two-terminal graph by giving each occurrence an edge labelled by its variable. Use series composition for conjunction, parallel composition for disjunction, starting each operation with disjoint graphs. Inductively the edges whose labels lie in $I$ connect the terminals exactly when $f(I)=1$. For the graph on $V$ use the rank $|V|-1$ group of integral vertex vectors of sum zero. Each edge contributes the difference of its endpoints, labelled by the corresponding prime. Test the difference of the terminal vertices. Path summation puts this vector in the active lattice when connected. Conversely the sum of coordinates on the component of the first terminal annihilates the active lattice and takes value $1$ on the test vector when disconnected. Add the local columns and use the fibres of indices zero and the test vector. There are at most $q+3q$ columns before duplication since $|V|-1\le q$. Constants use identical fibres or the rank one construction with just the three local labels. $\square$

**Corollary 5.** For any $b,c$, the smallest degree of a number field making the two fibres isomorphic is
$$
2^{\min\{\dim_{\mathbb F_2}\langle[d_i]:i\in J\rangle :
             b-c\in\sum_{i\in J}\mathbb Z a_i\}} .
$$
Moreover this minimum divides the degree of every such number field.

**Proof.** Adjoining square roots of the labels in any admissible $J$ works and costs exactly the indicated power of two. Every successful field contains the multiquadratic field generated by all its active labels. Their indices form an admissible set. $\square$

