# A repeated irreducible factor in one tensor mode

**Research draft.** Fix $k=\mathbb F_q$ and an integer $m\ge2$. Let $n=md$, $E=\mathbb F_{q^d}$. The label spaces of two ordinary pencils $T,B:k^n\to M_n(k)$ have supplied $E$-vector space structures of dimension $m$. List every invertible triple
$$
                    P T(x)=B(fx)Q
$$
with $f$ linear between these two $E$-spaces and $P,Q$ over $k$. A semisimple label operator with irreducible minimal polynomial of degree $d$ and characteristic polynomial its $m$th power gives exactly this constraint once the corresponding target operator is specified.

**Theorem.** There is a deterministic polynomial-time source test. Upon acceptance there is a deterministic polynomial-time listing algorithm exact against every target. A uniform source passes simultaneously for every presentation and every supplied field structure except with probability $q^{-\Omega_{q,m}(n^2)}$. This does not estimate the chance of finding an intrinsic operator with the given structure. The field is given explicitly, and the time excludes obtaining the constraint.

The proof uses two consecutive conjugate blocks for $m\ge3$ and four for $m=2$. At a genuine solution the differential of one block sees no variation in the unknown $E$-linear map because of Frobenius. The resulting infinitesimal changes of the other two matrices have small rank after subtracting a common scalar. The second block then rules out variation of the label map altogether.

## 1. Source conditions

Over $E$ take a basis $v_1,\ldots,v_m$ of the first block of simultaneous eigenvectors for field multiplication. Its $d$ conjugate blocks
$$
                 (v_j^{q^i})_{1\le j\le m},\qquad 0\le i<d
$$
form a basis of the extended label space. Indeed extending scalars splits the field action into its distinct embeddings, each occurring $m$ times, by invertibility of the Moore matrix of conjugates of a field basis. One can find the blocks by linear equations for multiplication by basis elements. Use corresponding target vectors $w_j$. A label map is specified by $H\in\mathrm{GL}_m(E)$ between the first blocks and its entrywise conjugates $H^{q^i}$ between the other blocks. Conversely the resulting map commutes with Frobenius and descends to $k$.

Handle bounded dimensions by exhaustive search. Put $T_{ij}=T(v_j^{q^i})$ and $B_{ij}=B(w_j^{q^i})$. Use the following properties to prove success of a test specified later.

For $m\ge3$ the properties are as follows. For $m=2$ replace six by $2K$, three by $K=40$, and the block $i=1$ in property 2 by the three blocks $i=1,2,3$ together.

1. Every nonzero combination over $E$ of the $T_{0j}$ has rank greater than six.
2. Any pair $R,S$ over $E$ satisfying $R T_{1j}=T_{1j}S$ for all $j$ has both $R-\lambda I$ and $S-\lambda I$ of rank at most three for some common $\lambda\in E$.
3. The endomorphisms of the full ground pencil, satisfying $R T(x)=T(x)S$ for all $x$, are exactly equal scalar pairs.

For a fixed conjugate basis the $T_{0j}$ are independent uniform matrices over $E$. Indeed for each entry its $n$ ground coordinates are mapped $k$-linearly to $m$ elements of $E$. Vanishing forces vanishing on the entire conjugate basis, proving injectivity between equal dimensions. The same law holds for the block with $i=1$.

Put $Q_0=q^d$. There are at most $Q_0^{mn}$ choices for the first block basis in ground coordinates. For each choice failure of property 1 costs at most $4Q_0^{m-(n-6)^2}$ by counting kernel spaces, with six again replaced by $2K$ for $m=2$. Property 3 fails with probability $q^{-\Omega(n^2)}$ by direct counting. Let $a$ be the larger defect from $n$ of a largest geometric eigenspace of the two matrices. Triangularizing one factor and solving column by column shows $R M=M S$ costs at least $na$ equations on $M$. There are at most $q^{2+4na}$ pairs at defect $a$, since a geometric eigenvalue of defect less than $n/2$ is rational and the difference from a scalar factors through dimension $a$. At larger defect the count is trivial. The $n$ independent slices pay for this bound when $a>0$. Unequal scalar pairs require the zero pencil. This property is invariant under presentation changes.

## 2. A small-rank endomorphism lemma for $m\ge3$

Let $M_j=T_{1j}$. Except with probability $q^{-\Omega_m(n^2)}$, simultaneously over the block choices, there are no two $s$-spaces $U,W$ over $E$ with $M_j U\subseteq W$ for every $j$ and $4\le s\le n-4$. Indeed summing also over the block choices costs at most
$$
              16 Q_0^{mn}\sum_{s=4}^{n-4}Q_0^{-(m-2)s(n-s)} .
$$
Each term comes from $ms(n-s)$ independent conditions and the two Gaussian counts. The least surplus over the choices is at least $(3m-8)n-O_m(1)$.

For an intertwining pair $R,S$ and polynomial $h$ over $E$ put $c=\operatorname{rank}h(R)$ and $a=\operatorname{rank}h(S)$. If $a\ge c$, the maps send the $a$-space $\operatorname{im}h(S)$ into the $c$-space $\operatorname{im}h(R)$. Every intermediate common dimension is possible by restriction and enlargement. If $a<c$, use $\ker h(S)$ and $\ker h(R)$ instead. Thus either both ranks are at most three or both are at least $n-3$.

By primary decomposition each irreducible factor defines a projection on the corresponding primary summands of both matrices by a common polynomial. One factor must have both summands of dimension at least $n-3$. Otherwise adding projections until reaching dimension four on one side would give rank between four and six. This factor is unique for large $n$. If it is linear, say $z-\lambda$, take successive powers of $R-\lambda I,S-\lambda I$. If the first ranks were at least $n-3$, each subsequent step could drop rank by at most three, yet eventually the ranks are at most three. This contradicts the rank gap. The first ranks are therefore both at most three.

We exclude a dominant factor of degree $e>1$ separately. Its two primary summands have dimensions $h_1,h_2\ge n-3$ and admit compatible embeddings of $\mathbb F_{Q_0^e}$ such that the restrictions of all $M_j$ are linear for this extension. Indeed take a sufficiently large $Q_0$-power of the matrices with the exponent of the Frobenius a multiple of $e$. This kills the nilpotent parts and fixes the roots of the factor. The primary projections ensure that the maps carry the large summands into one another.

There are $Q_0^{O(n)}$ choices of the two decompositions into large summands and their complements and at most $Q_0^{h_i^2-h_i^2/e+O(1)}$ choices of field action on each large summand. The latter follows by picking bases over the extension, with centralizer $\mathrm{GL}_{h_i/e}(Q_0^e)$. For each map the corresponding block has only $h_1h_2/e$ free coordinates over $E$ by extension-linearity. Thus even after the $Q_0^{mn}$ block choices, summing over $h_1,h_2,e$ has cost at most
$$
             Q_0^{-(m-2)n^2/2+O_m(n)} .
$$
This proves the simultaneous statement for property 2.

## 3. Counting and finding simple roots

We give an elementary tool both for counting exceptional pencils in the next section and for the eventual search. For polynomials over $E$ of degree at most $D$ in $l$ variables, at most $(D+1)^l$ common $E$-zeros have Jacobian of rank $l$. For a square system with fixed $l$, all such zeros can be found deterministically in time polynomial in $D$ and $d$ for fixed $q$.

For the bound, one may first take $l$ linear combinations over an infinite extension so that every full-rank $E$-zero remains nonsingular. The finitely many determinant nonvanishing conditions on the combining matrix hold simultaneously since their product is a nonzero polynomial. For a square system $F_1,\ldots,F_l$ over a field $L$, deform the equations to
$$
                    F_i(X)+t X_i^{D+1}=0 .
$$
Modulo these equations over $L(t)$ the monomials with all exponents at most $D$ form a basis. Indeed the replacement $X_i^{D+1}\mapsto-t^{-1}F_i$ lowers degree. Distinct applicable replacements on one monomial can both be made in either order on the original factors, reaching the same polynomial. Induction on degree gives a unique reduced form, vanishing on every monomial multiple of each equation. This proves both spanning and independence.

Each simple $L$-root lifts to a solution over $L[[t]]$ by solving with its invertible Jacobian one coefficient at a time. Distinct lifts give distinct evaluations of the quotient after extension to $L((t))$. Evaluation onto the corresponding product of fields is surjective by polynomial interpolation at finitely many distinct points. Its dimension proves the bound.

For the algorithm take $L=E$. Compute the coordinate multiplication matrices by the same reductions. Starting from a basis monomial times one variable, the total degree is at most $lD+1$. Memoizing reductions on all monomials up to that degree costs polynomial time for fixed $l$, and the degrees in $t^{-1}$ are at most $lD+1$. For each characteristic polynomial multiply by a power of $t$ making its least coefficient valuation zero. The specialization at $t=0$ is a nonzero univariate polynomial. By Cayley–Hamilton every lifted solution annihilates the corresponding characteristic polynomial in that coordinate, so its original coordinate is a root of the specialization.

Recover each set of $E$-roots by taking a gcd with $X^{Q_0}-X$ via modular powering. In the resulting split square-free quotient the fixed subspace of prime Frobenius is computed by linear algebra over the prime field. Its elements are all prime-field-valued functions on the root set. A basis thus separates the roots, and gcds with each basis polynomial minus each prime-field constant split all factors. Check the Cartesian product of these coordinate lists, whose size remains polynomial since $l$ is fixed.

## 4. Two-dimensional label blocks

For $m=2$ put $F(X)=X^{[q]}$ for entrywise Frobenius, also acting on subspaces. Write $M_j=T_{1j}$ for $j=1,2$. We first exclude a common inclusion of $s$-spaces $U\to W$ for all four matrices $M_j,F(M_j)$ whenever
$$
                          K<s<n-K .
$$
Here $K=40$ and the exceptional probability remains $q^{-\Omega(n^2)}$ after all $Q_0^{2n}$ block choices.

Indeed assume $s\le n/2$, using transposes and annihilators otherwise. Let $\delta=\dim(U+FU)-s$. For each $M_j$ the two conditions send $U$ into $W$ and $F^{-1}U$ into $F^{-1}W$. They cost at least $(s+\delta)(n-s)$ independent equations, by taking a basis of the first domain and extending by $\delta$ vectors from the second. If $\delta\ge s/4$, the two Gaussian counts leave a surplus at least $s(n-s)/2$ before the block choices. If $\delta<s/4$, count $U$ in one of at most $2^n$ coordinate charts as the graph of an $(n-s)\times s$ matrix $Y$. The difference $FY-Y$ has rank $\delta$, so there are at most
$$
                       2^n Q_0^{n\delta} q^{s(n-s)}
$$
choices of $U$, using a rank factorization and the at most $q$ preimages in each entry. Counting $W$ as before, the surplus in exponents to base $Q_0$ is at least
$$
            s(n-s)-n\delta-s(n-s)/d-O(1)
              \ \ge\ (1/2-1/d)s(n-s)-O(1).
$$
Both surpluses exceed $2n+\Omega(n)$ for large $n$. Polynomially many dimensions and values of $\delta$ do not affect the estimate.

Let $J$ be the algebra of endomorphism pairs of these four matrices. The rank-gap argument of Section 2 applies with $K$ in place of three, and also to $FJ$, the endomorphism algebra of blocks 2 and 3. In either algebra the pairs whose ranks are both at most $K$ form an ideal. Their sums have ranks at most $2K$ and the rank gap forces these ranks back below or equal to $K$. Every other pair has both ranks at least $n-K$, and so do all its positive powers, since one step drops rank by at most $K$. Some positive power is idempotent by finiteness. Its complement has both ranks at most $K$, so that power is the identity modulo the ideal. The quotient is therefore a finite division ring, hence a field by Wedderburn's little theorem.

Consider any endomorphism pair of all three blocks 1, 2, 3. It lies in $J\cap FJ$. By Section 2 there is a unique dominant primary factor. In the linear case the same power argument proves property 2. In the nonlinear case take the semisimple parts on the dominant summands and zero on their complements, by the common polynomial operations of Section 2. Denote the resulting pair by $C=(R,S)$. Its dominant polynomial $\phi$ is irreducible over $E$ of degree $2\le e\le n$, and
$$
                           (z\phi(z))(C)=0 .
$$
The pair $C$ is still in $J\cap FJ$ and $FC$ is in $FJ$. In the field quotient of $FJ$, their images are nonzero roots of $\phi$ and $F\phi$, respectively, where $F\phi$ denotes coefficientwise Frobenius. They generate the same degree-$e$ extension of $E$ in that field. Thus for some polynomial $f$ over $E$ of degree at most $e$ with $f(0)=0$,
$$
                   \operatorname{rank}(FR-f(R))\le K,\qquad
                   \operatorname{rank}(FS-f(S))\le K .
$$
Indeed represent the second image as a polynomial in the first modulo $\phi$ and adjust at zero. On the roots of $g(z)=z\phi(z)$ this $f$ takes pairwise distinct values. It takes the conjugates of the first image to the conjugates of the second, each of degree $e$, and maps zero to zero.

For fixed $\phi,f$ and a fixed matrix $Z$ of rank at most $K$, consider
$$
                           g(X)=0,\qquad FX-f(X)=Z
$$
in $n^2$ scalar variables. Every solution has full Jacobian rank. To see this, diagonalize the solution over an algebraic closure since $g$ is separable. The derivative of a polynomial in the matrix, at an entry joining eigenvalues $a,b$, multiplies the tangent entry by its divided difference, or by the ordinary derivative for $a=b$. This follows by differentiating each power. For equal eigenvalues $g'(a)\ne0$. For distinct eigenvalues the divided difference of $f$ is nonzero, while entrywise Frobenius has zero derivative in every basis. These two equations therefore kill every tangent entry.

Section 3 bounds the number of such matrices by $(\max(n+1,q)+1)^{n^2}$. Counting both $R,S$, then the two rank-$K$ errors by factorization, and all $\phi,f$, gives at most
$$
                Q_0^{O(Kn+n^2\log(n)/d)}=Q_0^{o(n^2)}
$$
possible pairs. For each fixed pair, the independent uniform $M_1,M_2$ must intertwine the degree-$e$ field actions on the large summands. As in Section 2 this costs at least $2(n-K)^2(1-1/e)$ conditions. Even summing over block choices the exceptional probability is $Q_0^{-\Omega(n^2)}$. Together with the earlier inclusion bound this proves property 2 for $m=2$.

## 5. The polynomial-time source test

Use $b=1$ for $m\ge3$ and $b=3$ for $m=2$. Define a matrix $\mathcal M_{T,B}(H)$ by the linear map on pairs $(P,Q)$ of $n\times n$ matrices over $E$ whose components are
$$
         P T_{ij}-\sum_{u=1}^m H_{uj}^{q^i} B_{iu}Q ,
                \qquad 0\le i\le b,\quad 1\le j\le m .
$$
The entries of the matrix are polynomials of degree at most $q^b$ in $l=m^2$ variables. Put $A=\mathcal M_{T,T}(I)$, $r=\operatorname{rank} A$. Test property 3 directly by linear algebra. Also require
$$
       D\mathcal M_{T,T}(I)[\Delta] (I,I)\in\operatorname{im} A
                        \quad\Longrightarrow\quad \Delta=0 .
$$
This too is a test by linear equations. Properties 1 and 2 imply it. Indeed all derivative components with $i>0$ vanish. A pair $(R,S)$ realizing that image must then intertwine the blocks $1$ through $b$, so after subtracting a common scalar it has ranks at most three or at most $K$, respectively. The first-block components $R T_{0j}-T_{0j} S$ have ranks at most six or $2K$. These equal the combinations $-\sum_u\Delta_{uj}T_{0u}$, which forces $\Delta=0$.

Now suppose $H_0$ is the matrix of a genuine label transporter, with ground pair $(P_0,Q_0')$ invertible. Substituting $P=P_0 R,Q=Q_0'S$ and multiplying outputs by $P_0^{-1}$ on the left identifies $\mathcal M_{T,B}(H_0)$ with $A$. In particular its rank is $r$. Under this identification the derivative at $H_0$ applied to $(P_0,Q_0')$ becomes the derivative at the source identity applied to $(I,I)$ with direction $H_0^{-1}\Delta$. This follows from
$$
               P_0^{-1} B_{0u}Q_0'=\sum_j(H_0^{-1})_{ju}T_{0j}
$$
and vanishing of the higher-block derivatives. Hence acceptance forces
$$
 D\mathcal M_{T,B}(H_0)[\Delta]\ker\mathcal M_{T,B}(H_0)
         \ \subseteq\ \operatorname{im}\mathcal M_{T,B}(H_0)
                  \quad\Longrightarrow\quad \Delta=0 .
$$
The linear parts of the order-$(r+1)$ minors therefore span the full cotangent space. Indeed constant row and column operations taking the value at $H_0$ to a rank-$r$ diagonal block with zeros elsewhere transform minors by linear combinations. In those coordinates the inclusion says exactly that the variation of the lower right block vanishes. Its entries occur as differentials of the minors bordering the identity block.

## 6. Polynomially many charts and exact verification

Write $a,c$ for the row and column counts of $\mathcal M_{T,B}(H)$. We construct polynomially many constant invertible changes of coordinates such that at any rank-$r$ value one chart has nonzero leading $r$-minor. Choose $a$ distinct elements $x_i$ and $c$ distinct elements $y_j$ of $E$, indexing from zero. Multiply on the left by the matrix with entries $x_i^u t^i$ in row $u$, column $i$, and on the right by the transpose of the analogous matrix using $y_j$. Use $r(a+c)+1$ distinct nonzero values of $t$. There are enough field elements for all large dimensions.

For a fixed rank-$r$ value the leading minor is a polynomial in $t$ of degree at most $r(a+c)$. In its Cauchy–Binet expansion every term from a nonzero $r$-minor has coefficient equal up to sign to that minor times two nonzero Vandermonde determinants. Its exponent is the sum of the selected row and column indices. The independent rows greedily chosen in increasing order minimize this sum on the row side uniquely, since the $i$th such index is at most the $i$th index of any row basis. The analogous column basis is also unique. Their intersection minor is nonzero because restriction to any row basis preserves all column relations. Hence the least-degree term cannot cancel. This proves the chart claim.

In any chart whose leading block is invertible at $H_0$, use the $(a-r)(c-r)$ minors bordering that block. Their differentials suffice by the argument in Section 5, since clearing the off-diagonal blocks at $H_0$ by constant operations and normalizing the leading block changes each bordered minor only by a common nonzero factor. These polynomials have degree at most $(r+1)q^b$ and can be computed densely by grid interpolation, with polynomial cost for fixed $q,m$. Try every choice of $l$ bordered minors and find their simple $E$-roots by Section 3. Every genuine $H_0$ is among the candidates in at least one chart, since some $l$ of these differentials are independent there.

Deduplicate, discard singular label matrices, and reconstruct the ground map $f$ for each remaining candidate using the conjugate blocks. Solve the entire ground system for $P,Q$. If it has any invertible solution then composition with its inverse identifies the solution space with the full ground endomorphism space, which has dimension one by the source test. Thus retain exactly lines spanned by an invertible pair, listing all $q-1$ nonzero multiples. This proves exactness and the polynomial bound. The tests are sufficient for correctness on every accepted input, independently of the probability estimates. The estimates guarantee acceptance in every presentation because changes in ground label coordinates are covered by the block choices, and invertible changes in the other two modes preserve the rank and intertwining properties.
