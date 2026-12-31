# Normalizing classical frames by one differential

Let $\mathbf G$ be a simply connected simple algebraic group over $\overline{\mathbb F}_p$ of classical rank $r\ge6$. Write $L=\mathbf G^F$ for its finite group of Lie type and $S=L/Z(L)$. Use the split and ordinary twisted classical models, taking type $C$ for type $B$ in characteristic two. The field parameter of the model is $q=p^f$. The input representation field $k$ can be a different finite field of characteristic $p$.

A frame here is the tuple on the prescribed generators of $L$ of a nontrivial semisimple representation
$$
 \theta:L\longrightarrow\mathrm{GL}_n(k)
$$
with central kernel. We use the frame model, field conventions and verified digit polynomials of [Power-of-two witnesses for graph and tensor isomorphism, Sections 6, 13 and 14](https://hexagonmath.org/pdf/2612.11552v1#page=33), abbreviated below to PW. In particular an automorphism of $S$ has a unique lift to $L$. Frames of a specified embedded component are acted on by precomposition. No change of basis on the target of the frame is allowed.

**Theorem.** For these models there is a group $B\le\operatorname{Aut}(S)$ containing $\operatorname{Inn}(S)$ and a polynomial-time computation with one successful transcript per valid frame, returning a frame $N(\theta)$ in the same $B$-orbit. Two frames for the same model give identical outputs exactly when in the same $B$-orbit. Consequently testing $\theta=N(\theta)$ with the successful transcript leaves exactly one frame per such orbit, with one accepting transcript. The running time is polynomial in the explicit model and frame sizes, including the field bit lengths. The rank need not be bounded above.

The group $B$ is the image of the natural linear similitudes, including both orthogonal components. The proof obtains a basis in the natural space up to scalar. This basis varies contravariantly with the precomposition. The final correction takes place in the natural finite field.

## 1. Models and actions

Use the usual natural representation $\nu$ of the split simply connected group, passing through the natural orthogonal representation of the spin group in types $B,D$. Write $K$ for the field of the finite natural matrices and $a$ for their size.

| Model | $a$ | $K$ | Allowed natural maps $\mathcal B$ |
|---|---:|---|---|
| $A_r$ | $r+1$ | $\mathbb F_q$ | All invertible maps |
| $\,{}^2 A_r$ | $r+1$ | $\mathbb F_{q^2}$ | Similitudes of a nondegenerate Hermitian form |
| $C_r$ | $2r$ | $\mathbb F_q$ | Similitudes of a nondegenerate alternating form |
| $B_r$, $p$ odd | $2r+1$ | $\mathbb F_q$ | Similitudes of the natural quadratic form |
| $D_r,{}^2D_r$ | $2r$ | $\mathbb F_q$ | Similitudes of the split or minus quadratic form |

Similitudes multiply the form by a nonzero scalar, in $\mathbb F_q$ also for the Hermitian case. For quadratic forms use the polynomial itself, including in characteristic two.

We recall how to use these coordinates with [PW, Section 13](https://hexagonmath.org/pdf/2612.11552v1#page=34) and the [classical Chevalley models in Steinberg's lectures](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=52). Use hyperbolic pairs in the split symplectic and even orthogonal models and one extra anisotropic coordinate in odd orthogonal type. In type $A$ take adjacent elementary root matrices. The unitary graph automorphism is inverse transpose conjugated by an antidiagonal matrix with alternating signs. After a scalar adjustment its defining matrix is Hermitian, since the transpose is itself or its negative and a nonzero trace-zero scalar is available in the quadratic extension. For the minus form in type $D$, the pinned exchange of the two end nodes is induced by swapping the last hyperbolic pair, with compatible simple root signs. This exchanges the roots $\epsilon_{r-1}-\epsilon_r$ and $\epsilon_{r-1}+\epsilon_r$ and fixes the other simple root maps. Descend by the swap followed by $q$-power Frobenius. The last plane in a fixed basis consists of pairs $(z,z^q)$ and its form is $z^{q+1}$, anisotropic over $\mathbb F_q$. The other pairs are unchanged. These bases are obtained by linear equations. The split root data can use the quadratic extension even though the finite natural matrices in this last case are over $K=\mathbb F_q$.

For $g\in\mathcal B$ conjugation on natural matrices lifts to an algebraic automorphism $\alpha_g$ of $\mathbf G$ commuting with $F$. In type $A$ conjugation acts on $\mathrm{SL}$ itself, and compatibility in the unitary case is exactly the similitude identity modulo scalars. In the symplectic case conjugation preserves the symplectic group. In the orthogonal cases divide by a scalar over the closure to obtain an isometry. An isometry acts on the Clifford algebra and its spin group, inducing the required conjugation. The two scalar choices differ at most by sign, with sign acting trivially on the even Clifford algebra. Over the closure these algebraic automorphisms are inner, possibly followed in even orthogonal type by the end-node exchange. Indeed in odd orthogonal dimension a sign interchanges determinant components without affecting conjugation, and in even dimension the hyperbolic swap represents the other component of the orthogonal group, also in characteristic two. In linear type multiply a natural conjugator by a scalar to arrange determinant one over the closure. They commute with the finite structure map since on natural matrices they do so in the descended coordinates and the spin covering has central finite kernel. Indeed the discrepancy of two lifts is a morphism from a connected reduced group to this finite kernel and is trivial at the identity. These arguments give the composition law as well. They do not require surjectivity of a spin covering on finite points.

Let $B$ be the image of these automorphisms on $S$. It contains the inner group by taking $g=\nu(x)$ for $x\in L$. Projective natural matrices are faithful on $S$. In fact on the algebraic group the inverse image of the scalars is central by the same connectedness argument applied to commutators, and the center acts by scalars. For $L$ the center is the intersection with the algebraic center by PW, Section 13.1. In characteristic two the finite odd orthogonal group is modeled by the symplectic group. The odd quadratic space has a one-dimensional polar radical with nonzero quadratic value. Isometries fix its normalized vector and act symplectically on the quotient. Each symplectic map lifts uniquely by adding a radical component to its action on a complement. The discrepancy of the quadratic forms there has zero polar form, hence is a square of a linear functional over the perfect field. We use the symplectic pinning from the start in this case.

## 2. The derivative under a change of frame

Let $C$ be the common field of PW, Section 14, containing $k$ and the model root field. It contains the coordinate fields just described. For all frames of one model and format choose the same degree bounds and field models. All identifications are fixed with the conventions of [PW, Section 6.2](https://hexagonmath.org/pdf/2612.11552v1#page=16). Use $[p^i]$ to denote coefficient Frobenius, including on matrices and on equations of maps in the split pinning.

By [PW, Proposition 14.1 and its proof](https://hexagonmath.org/pdf/2612.11552v1#page=37), a verified frame has unique rational digit actions $\theta_i$ in the given matrix coordinates, with commuting images, over the closure. Their restrictions along the Frobenius diagonal give $\theta$. Each absolute simple constituent has $p$-restricted highest weight in each digit. The supplied root polynomials give
$$
 D_i=d\theta_i\colon \mathfrak g=\operatorname{Lie}(\mathbf G)\longrightarrow M_n(C).
$$
Take linear coefficients on root spaces and use brackets of opposite roots on simple coroots. At least one $D_i$ is nonzero. Otherwise all digits would have zero differential on every highest line for the torus, forcing every restricted simple-coroot coordinate to be zero. This contradicts nontriviality. Use the least nonzero digit $i$.

For $\theta'=\theta\circ\alpha_g|_L$ one has
$$
 \theta'_i=\theta_i\circ\alpha_g^{[p^i]},\qquad
 D'_i=D_i\circ d(\alpha_g^{[p^i]}).                       \tag{1}
$$
Indeed the proposed digit actions still commute and their restrictions give the required finite action because for ordinary split Frobenius $\mathrm{Fr}_p$ one has
$$
 \mathrm{Fr}_p^i\circ\alpha_g
  =\alpha_g^{[p^i]}\circ\mathrm{Fr}_p^i .
$$
Precomposition by the indicated algebraic automorphism changes highest weights at most by a diagram permutation, preserving the permitted range in these ordinary models. The same absolute simple summands remain simple for the product action, and the finite image is unchanged. The uniqueness argument in PW, Section 14.2, therefore identifies the proposed extension with the verified one in the original coordinates. This uses uniqueness of rational digit actions. No interpolation of a high-degree polynomial from finite root parameters is involved.

The selected digit is unchanged. Put $D=D_i$, $\nu_i=\nu^{[p^i]}$, $g_i=g^{[p^i]}$. Write $Q_i$ for the corresponding twisted form, when there is a form. Differentiating the natural intertwining identity gives
$$
 d\nu_i\big(d(\alpha_g^{[p^i]})(X)\big)=g_i\,d\nu_i(X)\,g_i^{-1}.       \tag{2}
$$
All Lie spaces and linear equations below are taken over $C$. When using torus weights we extend scalars to the algebraic closure.

## 3. Recovering a projective basis

We construct an invertible matrix $P(\theta)$ over $K$, determined up to scalar, satisfying
$$
 P(\theta\circ\alpha_g)\ \sim\ g_i^{-1} P(\theta),                  \tag{3}
$$
where $\sim$ denotes equality up to a common nonzero scalar. All echelon bases below are taken in the actual ordered matrix coordinates. We fix a literal representative of every projective matrix by normalizing its first nonzero entry.

### The possible kernels

The kernel of $D$ is stable under the algebraic adjoint action. Its torus decomposition consists of a toral part and whole root spaces, since the algebraic root characters are distinct even when their differentials coincide. Killed roots occur in whole Weyl orbits. Killing every root kills also the simple coroots by brackets and hence the entire Lie algebra. For simply laced types this excludes killing any root. The only two-length systems here are $B$ and $C$. A killed long root forces a killed short root by bracketing with a short root whose sum with it is short. The coefficient is a unit $\pm1$ by the root string formula. A killed short root forces a killed long root by bracketing two short roots of long sum, with coefficient $\pm2$, unless $p=2$. In type $B$ the examples are $\epsilon_1+\epsilon_2,-\epsilon_2$ and $\epsilon_1,\epsilon_2$. In type $C$ take $2\epsilon_1,-\epsilon_1+\epsilon_2$ and $\epsilon_1+\epsilon_2,\epsilon_1-\epsilon_2$. Thus either the kernel is toral and central, or we are in characteristic two in type $C$ with exactly the short roots killed. Centrality in the former case follows by bracketing a toral kernel element with each root vector. This argument uses no simplicity assertion for the Lie algebra in bad characteristic.

### Central kernel

Choose the ordered echelon basis of $\operatorname{im}D$ and lift its vectors to $X_j\in\mathfrak g$ by linear equations. For every ordered pair form
$$
 A_{jh}=d\nu_i([X_j,X_h]).
$$
These matrices do not depend on the lifts by centrality. Their list transforms under precomposition by simultaneous conjugation $A_{jh}\mapsto g_i^{-1} A_{jh}g_i$ by (1)–(2).

We check that they generate the entire $M_a(C)$ as a unital associative algebra. Their span is the natural differential image of $[\mathfrak g,\mathfrak g]$, since the lifts together with the kernel span $\mathfrak g$. We may check generation in split coordinates over the closure by linear rank.

* In type $A$ every off-diagonal unit is a bracket using an intermediate index, and their products include the diagonal units.
* In types $C,D$ every root $\pm\epsilon_u\pm\epsilon_v$ for distinct positive indices is a sum of two such roots using a third index with opposite intermediate signs. The bracket coefficient is $\pm1$. The same argument works for the long roots in $B$. Index the natural hyperbolic basis by signed indices. For $|u|\ne|v|$ these root matrices have the form $c E_{uv}+c' E_{-v,-u}$ with both coefficients nonzero. Multiplying the matrices for $(u,w)$ and $(w,v)$ with three distinct absolute indices yields a nonzero multiple of $E_{uv}$. These units multiply to all matrix units on the paired coordinates, including opposite pairs and the diagonal. This works even when $p=2$ in $C,D$.
* In odd orthogonal type the short roots also lie in the derived algebra by the long-short bracket above. Their natural matrices join the extra coordinate to the paired coordinates with nonzero entries in both directions, as follows by differentiating preservation of the quadratic form with the extra nonzero square term. The paired matrix units isolate these entries by left or right multiplication. Their products give the remaining diagonal unit.

Here the spin differential is used only on root matrices. The standard root parametrizations on the orthogonal group lift through the central isogeny by the corresponding root parametrizations on the spin group. Thus the displayed root matrices remain available even when the differential is not an isomorphism on toral directions. Equivalently one may reduce the integral root formulas in [PW, Section 13.2](https://hexagonmath.org/pdf/2612.11552v1#page=34) before taking these products.

Expand all $A_{jh}$ in a fixed $K$-basis of $C$ and retain **all** coefficient matrices over $K$, in order. These still transform by the same simultaneous conjugation, since $g_i$ is over $K$. They generate $M_a(K)$, for their algebra after extension to $C$ contains the original generators. Section 4 gives (3) for any such list.

### Type $C$ in characteristic two with the short roots killed

Here $\nu_i$ identifies the Lie algebra with $\mathfrak{sp}_{2r}$ for the standard symplectic matrix $J$. If $X$ is in this algebra then $JX$ is symmetric. The linear map
$$
 \Psi(X)=J^{-1}\operatorname{diag}(JX)
$$
onto $C^{2r}$ has kernel $[\mathfrak g,\mathfrak g]$. In this formula $\operatorname{diag}$ returns the column of diagonal entries. Indeed the bracket has zero such diagonal by symmetry in characteristic two. All short roots are brackets as above, and brackets of opposite long roots give the individual toral coordinates. These short and toral directions constitute precisely the symmetric matrices with zero diagonal after multiplication by $J$. No nonzero combination of the long root vectors is in $\ker D$, by the torus decomposition. Thus $\ker D\subseteq[\mathfrak g,\mathfrak g]$.

Take a canonical basis of $\operatorname{im}D/D([\mathfrak g,\mathfrak g])$ by echelon reduction in the matrix space and lift it to $\mathfrak g$. Applying $\Psi$ gives a basis of $C^{2r}$ independent of the lifts. For a similitude $h$ with multiplier $\mu$ one has
$$
 \Psi(hXh^{-1})=\mu^{-1}h^{[2]}\Psi(X).
$$
Indeed $J hXh^{-1}=\mu h^{-{\mathsf T}}JX h^{-1}$ and the off-diagonal terms cancel on taking the diagonal. Apply the symplectic similitude identity once more, noting that $J$ has prime-field entries.

Consequently the columns just obtained transform together by $(g_i^{-1})^{[2]}$ times a common scalar in $K^\times$. Expand the columns in the fixed $K$-basis of $C$ and take the first $2r$ independent coefficient columns in order. They span over $K$ because the original columns span over $C$. The chosen indices are invariant. Apply inverse squaring entrywise to the resulting square matrix over $K$ to get (3).

## 4. A basis up to scalar from a list of matrices

Suppose $A_1,\ldots,A_s$ generate $M_a(K)$ and the input list changes to $h^{-1} A_j h$. Build an ordered basis of words, beginning with one and appending independent right multiples by the generators in fixed order until stable. All independence decisions and structure constants are unchanged under simultaneous conjugacy. Record the coordinates of the $A_j$ as well. On the **abstract multiplication table** just obtained construct a specified isomorphism to $M_a(K)$, with one successful transcript. Let $T_j$ denote the images of the recorded generators. Solve
$$
 A_j P=P T_j\quad(1\le j\le s).
$$
This space is one-dimensional and every nonzero member is invertible. Indeed any two simple modules of a full matrix algebra are isomorphic, and the commutant of all matrix units is scalar. The $T_j$ have not changed, so the normalized solution changes projectively to $h^{-1}P$, as required.

For completeness we give the splitting procedure on abstract tables. For the relation between finite-algebra algorithms and polynomial factoring see [Rónyai, Sections 4–5](https://doi.org/10.1016/S0747-7171(08)80017-X). We can factor a polynomial unambiguously by guessing the sorted monic irreducible factors with multiplicities, checking the product and using the finite-field irreducibility test. For degree $m$ over a field of order $Q$, require divisibility into $X^{Q^m}-X$ and coprimality with $X^{Q^{m/\ell}}-X$ for primes $\ell\mid m$. This follows by the subfield criterion and is checked by modular powers. The leading coefficient is treated separately. Throughout, use the first eligible factor, vector or pivot whenever a choice is needed.

On an algebra known to be $M_a(K)$, the objective is a rank-one idempotent. Return one if $a=1$. Otherwise take a nonscalar element and form its minimal polynomial by linear dependence. If reducible, evaluating a proper nonconstant factor and its complementary factor gives nonzero elements of zero product. If irreducible, this gives a subfield $T$ of degree $d>1$ dividing $a$. For $d<a$ form its centralizer by linear equations. It is $M_{a/d}(T)$ by viewing the natural space as a $T$-space. Recurse in this centralizer to obtain a nontrivial idempotent, hence a zero divisor in the original algebra.

For $d=a$ put $Q=|K|$ and find by linear equations a nonzero $b$ satisfying $bx=x^Q b$ for all $x\in T$. In the natural module, one-dimensional over $T$, such elements are exactly the scalar multiples over $T$ of the $Q$-power map. Thus $b$ is invertible and $b^a=c\in K^\times$. Find $u\in T^\times$ of norm $c^{-1}$ by the procedure in the next paragraph. Now $w=ub$ satisfies $w^a=1$. Its powers of degrees zero through $a-1$ are independent over $T$ as maps on $T$, since the powers of Frobenius are independent by the polynomial root bound. Thus $w-1$ and $1+w+\cdots+w^{a-1}$ are nonzero and have product zero.

To solve $\operatorname{N}_{T/K}(u)=z$ in degree $a$, decompose $z$ into its primary parts at primes $\ell\mid a$ and a remaining part of order coprime to $a$, by powering with Chinese remainder exponents for $Q-1$. Only primes up to $a$ are needed. On the remaining part take an $a$-th root in $K$ by exponent inversion. For a nontrivial $\ell$-part set $h=(Q^a-1)/(Q-1)$ and $e=v_\ell(h)$. Raise that part to an inverse of $h/\ell^e$ modulo the $\ell$-part of $Q-1$. Then take $\ell$-th roots in $T$ successively $e$ times by the sorted factorization test. Every intermediate root works. The starting order divides $\ell^{v_\ell(Q-1)}$, each step adds at most one to its order exponent, and $v_\ell(Q^a-1)=v_\ell(Q-1)+e$. Cyclicity proves existence at every step. The resulting $h$-th power is the desired primary part. Multiply the answers. This works also for the quadratic norm below.

Given a nonzero zero divisor $x$, solve $xyx=x$ linearly, possible by a partial inverse in the natural module. Then $xy$ is a nontrivial idempotent. Choose between it and its complement the smaller rank, using the dimensions of the corresponding left ideals and a fixed tie rule. Recurse on its corner to obtain an idempotent of rank one in the original algebra. Left multiplication on the resulting minimal left ideal, in its echelon basis, is the required isomorphism. The two possible recursive calls at a stage each have matrix size at most $a/2$, and the product of matrix size with absolute field degree never increases. Using flattened field coordinates, the entire computation has polynomial size. All choices depend only on the abstract table.

## 5. Correction of the form and output

If the model is split type $A$, put $U=P$. Otherwise pull $Q_i$ back by $P$ and normalize the resulting form modulo nonzero scalar. For bilinear or quadratic forms divide its matrix entries or polynomial coefficients by the first nonzero coordinate. For Hermitian forms divide by the first nonzero vector value in the fixed test list below. This value lies in the fixed field. By (3) the normalized form $H$ is identical for all precompositions in $B$. We now compute, only from $H$ and $Q_i$, a specified invertible matrix $C_H$ over $K$ with
$$
 C_H^* H\ \text{a nonzero scalar multiple of }Q_i ,
$$
where the star denotes pullback. We detail the algorithms to ensure no hidden ambiguity from choices of isometries.

* For alternating forms, find the first pair with nonzero pairing in an ordered basis, scale to pairing one and pass to the orthogonal complement.
* For Hermitian forms, test basis vectors and $e_j+c e_l$ for distinct indices and $c$ in a fixed basis of the quadratic field over the fixed field. Some value is nonzero by trace nondegeneracy. Use the same rule in each successive orthogonal complement. Scale a chosen vector to norm one by the quadratic norm computation of Section 4. This gives the claimed list for normalization as well.
* In odd characteristic diagonalize the quadratic form by successive nonsingular vectors and orthogonal complements. Basis vectors and their pairwise sums suffice by polarization. Obtain a nonsquare $\delta$ of $K$ by starting at $-1$ and taking a specified square root while one exists. Its order doubles at each successful step. Scale each diagonal value to $1$ or $\delta$ by square roots. A pair of $\delta$ entries can be changed to two ones, since $x^2+y^2=\delta$ gives a matrix with orthogonal columns $(x,y),(-y,x)$ of squared length $\delta$. If $-1$ is a square, solve by setting $x+\sqrt{-1}\,y=\delta$ and $x-\sqrt{-1}\,y=1$. Otherwise solve a quadratic norm in $K[\sqrt{-1}]$. Thus dimension and determinant square class give matching normal forms. Try the two scalars $1,\delta$ on $Q_i$ in order. One works since $H$ is a pullback up to scalar.
* For even orthogonal dimension in characteristic two decompose the polar form into symplectic pairs. On each pair the quadratic polynomial is $a_0x^2+xy+b_0y^2$. If $a_0=0$ a shear makes it $xy$. Otherwise inverse scaling of the coordinates makes it $x^2+xy+a_0 b_0 y^2$. Shearing $x$ by $t y$ changes the last coefficient by $t^2+t$. By solving over the prime field reduce that coefficient to zero or a fixed element of absolute trace one. The image of $t^2+t$ is exactly the trace-zero space by its kernel size and trace nondegeneracy. In the first case factor $x(x+y)$ to obtain a hyperbolic plane. In the other case the plane is anisotropic. Two identical anisotropic planes give two hyperbolic planes. Their diagonal is a totally singular plane, and one can choose a basis of it and dual partners for the polar pairing. Make each partner singular by adding a multiple of its paired basis vector, then kill their mutual pairing by adding the other basis vector to one partner. All these choices are linear or prescribed by the quadratic values. The two remaining possibilities are distinct. The sum of $(-1)^{\operatorname{Tr}(Q(v))}$ on a plane is $|K|$ on the hyperbolic plane and $-|K|$ on the anisotropic plane, by summing over $x$ first and using $\operatorname{Tr}(x^2)=\operatorname{Tr}(x)$. The sum multiplies on orthogonal sums. Hence the reduced forms match, as every scalar is a square.

All complementary bases, solutions of linear systems, and reductions use fixed pivot orders and the root choices of Section 4. Matching the resulting bases gives $C_H$. Set $U=P C_H$. This is a similitude for $Q_i$ and $U(\theta\circ\alpha_g)\sim g_i^{-1}U(\theta)$. Apply the inverse of $p^i$-power Frobenius on $K$ entrywise to obtain $u(\theta)\in\mathcal B$. In particular
$$
 u(\theta\circ\alpha_g)\sim g^{-1}u(\theta).
$$
Every scalar natural map induces the identity automorphism. It follows that
$$
 N(\theta)=\theta\circ\alpha_{u(\theta)}|_L
$$
is constant on each indicated orbit and belongs to that orbit, proving the two assertions on equality and selection.

For evaluation of the final tuple, guess the coordinates of the automorphism in [PW, Sections 13.4–13.5](https://hexagonmath.org/pdf/2612.11552v1#page=35), using the prescribed outer list and the unique chart for an inner element modulo center. Check on each fixed generator that the corresponding image word on projective natural matrices agrees with conjugation by $u(\theta)$. The natural matrices of these words are computed by the root formulas in the compatible fields of PW. Projective equality is checked by proportionality. Projective faithfulness and generation make the automorphism coordinates unique, and existence follows from Section 1. The lifted automorphism on $L$ is then unique, so PW, Section 14, evaluates its image words in the frame with a single successful transcript. In particular, no arbitrary preimage of an orthogonal matrix under a spin covering is guessed.

The linear systems, word bases and coefficient expansions here are polynomial in $n,r$ and the field description lengths. The Frobenius twists are applied to entries in finite fields. Apart from the stated PW verifications, every auxiliary choice uses an ordered linear calculation or the unique polynomial factorizations above. With prescribed encodings and padding this gives precisely one computation per valid frame. $\square$
