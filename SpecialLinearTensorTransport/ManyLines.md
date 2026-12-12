# Many socle lines over three elements

Let $k=\mathbb F_3$. For a local algebra write $t$ for the dimension of its socle, the annihilator of its radical. Let $R$ be the ordinary rank of its multiplication tensor over $k$.

**Theorem.** For every fixed $\epsilon>0$, the unrestricted special-linear TI to ordinary TI reduction question over $k$ is equivalent to the same question on the following restricted pairs, both for polynomial-time Turing and polynomial-time many-one reductions.

* The inputs are concise $N$-cubes of geometric border rank $N$, with $N$ even. They are multiplication tensors of commutative associative local unital algebras with residue $k$ and radical $J$ satisfying $J^6=0$.
* Both inputs have
$$
              t\le \log_3 N+4,\qquad
              R\le 2N-1+N^\epsilon .
$$
* Two modes admit invertible contractions. The third has maximum contraction rank at least $N-N^\epsilon$, with the same maximum over $k$ and the algebraic closure.

In fact for any one character $\chi$ of the original determinant triple the constructed pair has comparison determinants exactly
$$
           \{(\gamma,\gamma,\gamma): \gamma=\chi(\det f,\det g,\det h)
                         \text{ on an original comparison}\}.
           \tag{1}
$$
Thus the exponential dependence on the socle dimension in [CubicPads](CubicPads.md) reflects a real obstruction to forcing an odd automorphism. For example, start with the same input on both sides and the trivial character. The resulting algebra has only determinant-one automorphisms despite having both deficits at most $N^\epsilon$. Taking $\epsilon$ arbitrarily small precludes replacing $3^t$ there even by $b^t$ for a fixed $1\le b<3$ with the same polynomial dependence on deficits.

The method combines the character construction of [Smooth](Smooth.md), the dual modules of [TwoSocle](TwoSocle.md), and a different use of coordinate products from [LowProduct](LowProduct.md). Both the code and the product now use the same parity-check matrix. The output has only logarithmic dimension. The key is to make the individual affine lines intrinsic after restricting the diagonal forms to that code. For background see [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5), [symmetric decompositions and rank-metric codes](https://arxiv.org/abs/2605.12295), and [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) for shared-index tensor operations. The argument uses exact finite-field ranks and explicit smoothing. It leaves the unrestricted reduction open.

## 1. A dense affine set marked by hyperplane counts

Fix a sufficiently large odd integer $d$, let $D=3^d$, $a=d+1$, and put $W=k^a$. For $z\in k^d$ write $q_z=(1,z)^t\in W$, using column notation. We construct a subset $S\subset k^d$ of even size $M$ between $0.85D$ and $0.95D$. For each $1\le i\le d$ both hyperplanes
$$
                            z_i=0,\qquad z_i=1
$$
will have intersection counts with $S$ differing by more than $2a$ from the count of every other affine hyperplane and from zero.

Here is a deterministic construction polynomial in $D$. Start with independent inclusion probabilities
$$
  p_z=\frac9{10}+\frac{1}{100d^2}\sum_{i=1}^d f_i(z_i),
  \qquad
  \big(f_i(0),f_i(1),f_i(2)\big)=(i,d+i,-d-2i).
$$
These probabilities lie between $0.87$ and $0.93$. The expected size is $0.9D$. On a hyperplane whose equation uses at least two coordinates all single coordinates are uniform, so the expected count is $0.9D/3$. On $z_i=c$ the shift from this value is $D f_i(c)/(300d^2)$. The shifts for the designated hyperplanes are positive and mutually separated by at least $D/(300d^2)$, and all other shifts are nonpositive.

Sum the fourth powers of the deviations of the size and all hyperplane counts from their stated expectations. Its expectation is $O(D^3)$. Indeed each count is a sum of at most $D$ independent indicators, and in the centered fourth moment only terms with indices repeated at least twice contribute. There are $O(D)$ hyperplanes. Fix one inclusion bit at a time without increasing the conditional expectation of this sum. It is computable in polynomial time by expanding the fourth powers with the rational probabilities above. Each final deviation is $O(D^{3/4})$. Change one bit if required for parity. This proves the claimed separation for large $d$.

## 2. Setting two moments by signs

Choose $z_*\notin S$. Assign signs $\sigma_z\in k^\times$ so that the matrix $C$ with columns $c_z=\sigma_z q_z$ satisfies
$$
     h=\sum_{z\in S}c_z=q_{z_*},\qquad
     \sum_{z\in S}\sigma_z q_z q_z^t
           =q_{z_*}q_{z_*}^t+
                   \begin{pmatrix}0&0\\0&I_d\end{pmatrix}.
                   \tag{2}
$$
The second matrix is nonsingular by elementary elimination.

Start with all positive signs. Flipping a fresh sign adds $q_z$ to the first sum since $-2=1$. To correct it by a vector with first coordinate $2,0,1$, respectively, use two, three, or four distinct points with the required sum of their affine coordinates. For two points of any prescribed sum, the two dense sets $S$ and its reflection in that sum overlap in at least $0.7D$ points. Excluding the unique possible coincidence and finitely many used points still gives a pair. For longer lists choose the initial points and then solve for the last two.

The first row and column of the second sum are now correct. For any nonzero $v\in k^d$ choose a fresh complete line $z,z+v,z-v$ inside $S$ and flip those three signs. This preserves the first sum and adds just $2vv^t$ to the lower block of the second. Such lines exist throughout any $O(d^2)$ choices by the union bound on three translates of the excluded set. The matrices $vv^t$ on coordinate vectors and sums of two coordinate vectors span all symmetric matrices. Use at most two lines per required coefficient. This proves (2) in deterministic polynomial time.

## 3. Rigidity on the kernel

Set
$$
                 H=\ker C\subset k^M,\qquad
                 \mu(x,y)=C(x\star y),\qquad x,y\in H,
$$
where $\star$ is coordinatewise multiplication. The matrix $C$ has full row rank by (2). We show that the only invertible pairs satisfying
$$
                         \mu(gx,gy)=L\mu(x,y)
                         \tag{3}
$$
are $g=\pm1_H,\ L=1_W$.

First, for any nonzero $\lambda\in W^*$, the rank of $\lambda\mu$ lies between $w-2a$ and $w$, where $w$ is the number of nonzero values $\lambda(c_z)$. Indeed this is a diagonal form restricted on both arguments to a space of codimension $a$. We have $w\ge M-D/3$, so the products span $W$ and every nonzero scalar combination has rank at least $D/2$ for large $d$. Write $\lambda_0,\lambda_1,\ldots,\lambda_d$ for the coordinate functionals on $W$, with $\lambda_0(q_z)=1$. The form $\lambda_0\mu$ is nonsingular. Its diagonal ambient matrix $E=\operatorname{diag}(\sigma_z)$ is its own inverse, and $CE^{-1}C^t$ is the nonsingular second moment in (2). Thus $H\cap E^{-1}\operatorname{im} C^t=0$.

The rank separations in Section 1 fix each of the dual projective points
$$
            [\lambda_i],\quad [\lambda_i-\lambda_0]\quad (1\le i\le d)
$$
under $L^*$, by (3). The point $[\lambda_0]$ is the unique one with $w=M$, and its rank is separated as well since every affine hyperplane meets $S$ in at least $(1/3-0.15)D$ points. Hence $L=\rho I$ for a common scalar $\rho$.

**Kernels.** For every nonzero $\lambda$ with $\lambda(h)\ne0$,
$$
       \ker(\lambda\mu)
            =\{x\in H:x_z=0\text{ whenever }\lambda(c_z)\ne0\}.
            \tag{4}
$$
We already know this for $[\lambda_0]$. Otherwise the columns in $\ker\lambda$ span that hyperplane. Indeed there are more than $D/9$ of them and every smaller affine flat in it contains at most $D/9$ points. A vector in the left side satisfies
$$
                   \lambda(c_z)x_z=\nu(c_z)\quad(z\in S)
$$
for some $\nu\in W^*$ by the ordinary annihilator of $\ker C$. On the zero set this forces $\nu$ to vanish, so $\nu=b\lambda$. All off-hyperplane coordinates are then $b$. Applying $\lambda$ to $Cx=0$ yields $b\lambda(h)=0$, as required. The reverse inclusion is immediate.

Take any affine line $F$ with all three points in $S$. The two-dimensional span $U_F$ of its columns does not contain $h$, by the missing point in (2). The functionals vanishing on $U_F$ and nonzero on $h$ span the annihilator of $U_F$ by subtracting one fixed such functional from its translates by those killing $h$. Intersecting (4) over these functionals therefore gives the vectors in $H$ supported on $F$. This is the line generated by $e_F$ whose three coordinates there are $\sigma_z$ and whose other coordinates vanish, since the three $q_z$ sum to zero and have rank two. By (3) this line is fixed individually by $g$.

**Spanning and signs.** The vectors $e_F$ span $H$. In fact after undoing the coordinate signs, any function $f:S\to k$ annihilating the ordinary line indicators sums to zero on every triple with sum zero in $k^d$. This holds also for a repeated point because then all three coincide. For each $v\in k^d$ the difference $f(x+v)-f(x)$ is independent of the allowed $x$. Given two choices $x,x'$, find $y$ with
$$
             y,\ y+v,\ -x-y-v,\ -x'-y-v\ \in S
$$
by the union bound, since less than a quarter of the points are missing. Comparing the triples using $x+v,y$ and $x,y+v$ and their common third point equates this difference to the one at $y$. The same works for $x'$. Every difference exists and these values are additive, by using $x,x+v,x+v+w\in S$ for each pair $v,w$. Thus they are linear over $\mathbb F_3$, and $f$ is affine on $S$. This gives exactly the annihilator of the unsigned code. Restoring signs proves spanning.

If two distinct full lines meet at $z$ then $\mu(e_F,e_{F'})=c_z\ne0$. Thus their eigenvalues under $g$ have product $\rho$. There are at least three full lines through each point of $S$ for large $d$, by choosing $y,-z-y\in S$. A triangle of lines through a point forces equal eigenvalues and $\rho=1$ since nonzero scalars square to one. The intersection graph of full lines is connected. For $z,z'\in S$ choose $y$ such that $y,-z-y,-z'-y$ are in $S$, avoiding $z,z'$ and the line through them when they are distinct. The two resulting full lines meet at $y$. Therefore all eigenvalues are equal, completing the proof of (3).

## 4. Cost and smoothing of the added algebra

Use the algebra
$$
                P=k\oplus H\oplus W,\qquad
                xy=\mu(x,y)\quad(x,y\in H)
$$
with all other radical products zero. This has radical dimension $M$ and socle $W$ because $\lambda_0\mu$ is nonsingular. Both $a$ and $M$ are even, so $\dim H$ is even. The actions on $H,W$ in (3) have combined determinant one.

Given the common scalar product $bc$ of two residue coordinates, the remaining product for $(b,x,w)$ and $(c,y,w')$ costs at most $2M+a$ scalar multiplications. Spend $M$ on $x_z y_z$, giving $\mu(x,y)$ by linear operations. On $M-a$ positions forming coordinates on $H$ also take $(b+x_z)(c+y_z)$ to obtain $by+cx$. Use $2a$ more for $bw'+cw$.

For a split smoothing use a parameter $r$ and $1+M$ coordinate positions consisting of a distinguished zero and the positions of $S$. Take the constant column one, the columns $r x$ on a basis of $H$, and $r^2 s(w)$ on a basis of $W$, where $s$ is any linear section of $C$. All nonconstant columns vanish at the distinguished zero. These columns are a basis over $k(r)$ by the direct sum decomposition. The coordinate product of two degree-one columns has the required $W$ coefficient by applying $C$, and its degree-one coefficients are divisible by $r$. All other radical products have coefficients tending to zero by the displayed powers. This specializes the split algebra to $P$, preserving the specified residue map.

## 5. A small hard algebra

For the desired character use the pair $A,A'$ of [Smooth, Sections 1–3](Smooth.md) of even dimension $n$ with unital comparison determinant set the required character values, split smoothings and fifth power of the radical zero. Their moving bases have a distinguished zero position at which all radical columns vanish. To keep the initial socle small put
$$
              B=A\oplus M_0,\qquad M_0=A^*\oplus A^*,
$$
with $M_0$ square-zero and the dual regular actions. This version of [TwoSocle](TwoSocle.md) suffices without an extra polynomial variable. It is local of dimension $3n$, radical sixth power zero and socle dimension two. Indeed the action on $M_0$ is faithful, and in each dual the annihilator of the original radical is the dual residue line.

For a scalar product pairing on $B$ the restriction of the functional to $M_0$ is evaluation at some $(u,v)\in A^2$. The cross block is $x\mapsto(xu,xv)$ and the dual-dual block vanishes. The maximum rank is $2n$ and is attained precisely when this cross block is injective. In fact a pair of nonunits is killed by a common nonzero socle element, whereas either entry a unit gives injectivity. If the cross rank is $j$, the transpose kernel in $M_0$ already has dimension $2n-j$, and for $j=n$ this is the whole radical of the pairing. This argument is unchanged over the algebraic closure.

The sum of the radicals of all maximum-rank pairings is exactly $M_0$, using $(1,0)$ and $(0,1)$. Thus $A=B/M_0$ is intrinsic. Every isomorphism of $A$ to $A'$ lifts using its inverse transpose on both duals, with resulting determinant the inverse of the original, hence the same over $k$. An automorphism trivial on $A$ acts $A$-linearly on $M_0$. On its dual $A^2$ the determinant is the $n$th power of the determinant of the residual two-by-two matrix, by the radical filtration. This is one, proving the required determinant assertion on $B$.

For smoothability with a marked residue map, apply the same square-zero extension to the split family of $A$ with the transposed actions and compose the residue map with projection to $A$. The structure constants specialize by polynomial operations. Over the generic split fiber this is a product of $n$ algebras with basis $1,x,y$ and zero radical products. Each smooths to a split three-point algebra by taking $x^2=ux$, $y^2=uy$, $xy=0$ for a varying scalar $u$. The distinguished projection $x,y\mapsto0$ is preserved. Thus $B$ with its indicated residue map is in the closure of split algebras with a distinguished coordinate.

## 6. Joining the radicals and separating all maps

Use the same padding at both ends and form the fiber product
$$
                 D_B=B\times_k P=k\oplus J_B\oplus H\oplus W
$$
over the residue maps. The two radicals annihilate one another. This has dimension $N=3n+M$, socle dimension $t=a+2$, radical sixth power zero and a smoothing by split products. For the last assertion glue the distinguished points of the two split families. In fixed residue-adapted bases taking the direct sum of radical products and adjoining the identity is polynomial in their constants, so also sends the closures of the two families into the closure of the split products of size $N$. The geometric border rank is therefore at most $N$ and equals $N$ by the identity and concision. Both argument modes have invertible contractions.

Write $J$ for the total radical. Its product into $J^2=J_B^2\oplus W$ is a direct sum of the product on $J_B$ and $\mu$, with the $W$ input killed. Require $3n<D/2$. The subspace of $(J^2)^*$ giving pairings of rank at most $3n$ on $J$ is exactly the annihilator of $W$, by the rank bound of Section 3. Hence $W$ is intrinsic. The common radical of those pairings is
$$
                  U=\operatorname{Soc}(B)\oplus H\oplus W .
$$
Its annihilator **in $J$** is $V_0=J_B\oplus W$, by the zero radical of $\mu$. Thus $(k1\oplus V_0)/W$ intrinsically recovers $B$. Products on $U$ induce exactly $\mu$ on $U/(U\cap V_0)=J/V_0$ with values in $W$. In particular any isomorphism induces the pair (3) on $J/V_0,W$. The filtration by $W\subset V_0\subset J$ shows that its determinant equals the determinant on $B$ since the other two factors multiply to one. The indicated direct-sum basis orders at both ends have the same filtration reordering signs. Every comparison of the small algebras extends by the identity on the added radical.

As $N$ is even, unit multiplication has determinant one by the radical filtration. The formula $(u\phi,v\phi,uv\phi)$ for three-map multiplication comparisons with unital isomorphism $\phi$ and two target units follows by inserting the identities, as in [Smooth, Section 4](Smooth.md). This proves (1).

## 7. Both gaps at once

The maximum rank of the third contraction is exactly
$$
                         2n+M-a=N-(n+a).
$$
Indeed on $J_B$ any scalar product pairing has rank at most $2n-2$. If its defining functional kills $J_B$ this is immediate. Otherwise choose the largest $i\ge1$ for which the functional is nonzero on $J_B^i$ and take an element there of nonzero value. In the pairing on $B$ this element is orthogonal to $J_B$ and pairs nontrivially with the unit. Splitting off these two directions shows that passing to the radical ideal loses two in rank. On the total radical $J$ add at most $M-a$ for $H$, then at most two for adjoining the unit. Equality follows by using a maximum-rank functional on $B$ and $\lambda_0$ on $W$, with zero on $H$. The restriction to $B\oplus H$ already has the asserted rank. The proof works over either field.

Use schoolbook multiplication on $B$ including the residue product. By Section 4 the ordinary tensor rank over $k$ satisfies
$$
                R\le (3n)^2+2M+a=2N-1+(3n-1)^2+a .
$$
Choose $d$ odd with $3^d\ge C_\epsilon (n+2)^{3/\epsilon+2}$ for a sufficiently large constant $C_\epsilon$. Taking the first such odd $d$ costs polynomial size for fixed $\epsilon$. The density estimates give $3n<D/2$ and $N^\epsilon\ge\max\{(3n-1)^2+a,n+a\}$ with the constant large enough. Also $t=d+3\le \log_3 N+4$ because $N\ge0.85\cdot3^d$.

Finally the original determinant set is empty or a coset in $\{\pm1\}^3$. The identity belongs to it if and only if every character attains one, by linear separation over the two-element field, with the trivial character testing nonemptiness. Apply (1) to each character. For a many-one reduction to ordinary TI, combine the constantly many ordinary tests from the hypothesized restricted reduction as a conjunction on disjoint named spaces by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). The Turing direction follows directly, and both reverse implications are restrictions. This proves the theorem.
