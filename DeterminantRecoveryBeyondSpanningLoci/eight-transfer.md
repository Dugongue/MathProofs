# Determinant recovery from long Frobenius orbits with vanishing contraction determinants

Let $k=\mathbb F_3$ and let $T$ be a trilinear form on three ordered spaces of positive dimensions. In each mode consider the geometric projective locus
$$
\mathcal L_r=\{[x]\mid\operatorname{rank} T(x,-,-)\le r\}.
$$
The slots here are reordered as appropriate. The thresholds may differ by mode.

**Theorem.** Fix degree and orbit budgets $D,b$, with $r+1\le D$. Suppose the chart test below succeeds in every mode of the source and target, and in each source mode at most $b$ Frobenius orbits of locus points together span the mode over the algebraic closure. Then the full determinant coset of rational transporters, including emptiness, is deterministically recoverable in polynomial time **without an isomorphism oracle**. No bound is imposed on individual orbit lengths. The selected points need not be independent, and there may be other points in the loci.

In particular the geometric locus may have no points over any extension of degree less than a linear fraction of the dimension. We give a family with seven orbits per mode, absolute simplicity in every pair, and all three contraction determinants identically zero.

## Recovering closed points

In each coordinate chart set the corresponding coordinate to one. Use the dehomogenized $(r+1)$-minors as equations $f$. In polynomials of degree at most $D$ take the span of all monomial multiples of the equations of degree at most $D$. Close this span iteratively under multiplication by each variable on the subspace of relations of degree strictly below $D$. This stays in the equation ideal and takes polynomial time for fixed $D$. Require that this closed span together with the polynomials of degree below $D$ fills the whole space. This is a sufficient test in the supplied charts. No choice-independent success assertion is needed.

Recover the exact affine coordinate algebra as follows. On polynomials of degree below $D$ let $M_i$ be multiplication by variable $i$ followed by reduction of degree-$D$ monomials using the test. Divide the vector space by the smallest subspace stable under the $M_i$ containing the images of all commutators and of all $f(M)$, using any fixed ordering of monomials. The result maps onto the coordinate algebra since these reductions hold there and reduce degrees. Conversely the quotient operators commute and satisfy the equations, and one is a cyclic vector because monomials of degree below $D$ need no reduction on one. This gives an inverse map. In particular the argument also handles nonreduced schemes.

In a finite commutative ternary algebra the kernel of a sufficiently high iterated cubing is exactly the nilradical. Iterate to stability. On the reduced algebra the fixed space of cubing is one copy of $k$ in each field factor. Split by idempotents using the eigenspaces of multiplication by a basis of this fixed space. Each field factor gives one closed point, with coordinates the images of the variables, hence a Frobenius orbit of length its degree. Keep only those points with the chosen chart coordinate the first nonzero one, eliminating duplication. The total of all orbit lengths is polynomially bounded for fixed $D$.

## Galois descent with redundant spanning sets

Enumerate choices of at most $b$ source orbits per mode and of target orbits of the same respective lengths, including a cyclic offset on each orbit. The lcm $e$ of the selected lengths across all modes is at most their product, hence polynomial for fixed $b$. Use a common field $K=\mathbb F_{3^e}$. Constructions of irreducibles in fixed characteristic are deterministic polynomial time by [Shoup, *New Algorithms for Finding Irreducible Polynomials over Finite Fields*](https://www.shoup.net/papers/detirred.pdf). To embed a degree-$d$ factor into $K$ for $d\mid e$, split its tensor product with $K$ by the same cubing-fixed-space procedure. Each component is a copy of $K$, with identification supplied by the embedded second factor. Equivalently all components encode the different embeddings. Choose normalized representatives by making the first nonzero coordinate one. Then cubing carries each representative exactly to its successor.

In one mode write the proposed matches as $v_j\mapsto t_j w_j$ with $t_j\in K^\times$. Require the source vectors to span and select a basis among them. Reject unless the corresponding target vectors are independent. For every additional vector write the coordinates in these bases as $a_i,b_i$. The required equations are
$$
a_i t_i=b_i t_j
$$
for basis indices $i$. Also impose $t_{\operatorname{succ}(j)}=t_j^3$. These conditions are necessary and sufficient for the prescribed images to define an invertible map commuting with Frobenius, hence defined over $k$.

In each mode let $V,W$ be the matrices of the selected source and target bases in the original frames. To request determinant $\epsilon$ impose
$$
(\det W/\det V)\prod_{i\text{ in basis}}t_i=\epsilon.
$$
For every triple of basis indices across modes impose
$$
t_i t_j t_l\,T'(w_i,w_j,w_l)=T(v_i,v_j,v_l),
$$
with indices from different modes distinct. Zero patterns must agree in every equation. All remaining equations are monomial equations in $K^\times$. For their integer exponent matrix use Smith normal form with unimodular row and column transformations. Row operations transform right sides multiplicatively and column operations reparametrize the variables bijectively. A zero row requires right side one. For positive diagonal $s$, right side $c$ must satisfy $c^{m/\gcd(m,s)}=1$ where $m=3^e-1$, by cyclicity. All bit lengths are polynomial using polynomial-time integer normal form algorithms, and only multiplicative operations and powering in the field are needed.

Trying the eight determinant triples gives exactly the requested set. A genuine transporter takes each selected orbit to one of the enumerated choices. Conversely the equations give rational maps satisfying the tensor identity on bases. The remaining geometric points impose no additional conditions.

## Seven long orbits and three identically singular pencils

Let $p>7$ be prime and $n=7p$. Over the algebraic closure with subscripts modulo $n$ take
$$
T=\sum_i x_i y_i z_i-\sum_i x_i y_{i+1} z_{i+3}.
$$
Descend each space by the semilinear Frobenius shifting coordinate vectors by seven and cubing scalars. Explicitly the rational vectors satisfy $x_{i+7}=x_i^3$, giving seven copies of $\mathbb F_{3^p}$. Their scalar extension is the displayed space by the separable embedding decomposition. The form is rational because the simultaneous shift preserves both sums.

In any mode the matrix with labels $t_i$ has entry $t_i$ at $(i,i)$ and $-t_i$ at $(i+a,i+b)$, where $a,b$ are differences of the two remaining offsets from the label offset in $\{0,1,3\}$. Both, their difference and their sum are units modulo $n$. The support before specialization is a single bipartite cycle since $b-a$ generates the indices. Its two perfect matchings cancel in the determinant, as $n$ is odd. Every proper submatrix has at most one perfect matching.

For $i\ne j$ the two edges labeled $i$ together with some edge labeled $j$ form a matching. The diagonal edge of $j$ fails only if $j-i\in\{a,b\}$, and its other edge fails only if $j-i\in\{-a,-b\}$. These sets are disjoint. Thus cubic minors give all $t_i^2t_j$ up to sign, and diagonal edges give all squarefree cubic monomials. Every cubic minor vanishes on the axes. Hence the span of the minors is precisely the mixed cubics. The projective rank-two locus consists of the coordinate axes, in seven orbits of length $p$. There are no nonzero rank-one contractions even geometrically by the two-edge matching for any nonzero label.

The chart certificate holds at degree three **in any rational frame**. Over the splitting field a chart sets some linear form $\lambda(t)$ to one. Every off-diagonal product $t_i t_j$ is then represented by the mixed cubic $\lambda t_i t_j$. If the coefficient $\lambda_i$ is nonzero, $t_i^3$ reduces to $t_i^2/\lambda_i$ modulo mixed cubics by multiplying $t_i^2$ by $\lambda$. If it is zero, $t_i^3$ need not itself be mixed, but $t_i^2=\lambda t_i^2$ is mixed on this chart. Closure under multiplication therefore gives $t_i^3=0$ in this case. The closure commutes with scalar extension by exactness of linear algebra. This proves the test for all charts.

## Absolute simplicity without a nonsingular matrix

Over the algebraic closure take a nonzero proper column subspace $P$, let $Y$ span its images under the tuple, and put $Q=Y^\perp$ in the dual row coordinates. Denote the coordinate functionals restricted to $P,Q$ by $u_i,v_i$ respectively. The vanishing of every pairing gives
$$
u_i\otimes v_i=u_{i+b}\otimes v_{i+a}.
$$
Let $I,J$ be the supports of these two lists and $h=|I\cap J|$. For each index in the intersection the two displayed factors on each side are nonzero, so $u_i$ and $u_{i+b}$ are proportional, as are $v_i$ and $v_{i+a}$. If $0<h<n$, the $h$ edges on each list form a forest since each full shift is a single cycle. Therefore
$$
\dim P+\dim Q\le |I|+|J|-2h\le n-h<n.
$$
When $h=n$ the two dimensions are at most one each. When $h=0$, equality with $n$ would require complementary supports. The displayed equations then force $I+(a-b)\subseteq I$, impossible for a nonempty proper support since $a-b$ generates the indices. Thus $\dim Y>\dim P$ in all cases. This proof works for every ordered pair and uses no invertibility assumption. Accordingly even absolute simplicity together with identically vanishing contraction determinants permits direct determinant recovery on this family.
