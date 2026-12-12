# Tensor isomorphism at every width and an explicit family of matrix spaces

**Research draft.** Let $X,Y$ have dimension $n$ and let $Z$ have dimension $c$ over $k=\mathbb F_q$. We study trilinear forms on the three distinguished spaces with independent invertible linear changes of variables. Set $N=n^2$.

**Theorem.** There is a deterministic source test and comparison algorithm with bit cost
$$
                          2^{O(n+c)}q^{O(1)}
$$
in standard finite-field coordinates. On acceptance it decides isomorphism against every target and returns a witness whenever one exists. The accepted class is invariant under basis changes. For a uniform source its density tends to one whenever $n,q\to\infty$, **uniformly over all positive widths $c$**. The time is $q^{o(\max(n,c))}$ in this regime.

For uniform $c$-dimensional spaces of $n$ by $n$ matrices under left-right equivalence the cost improves to
$$
                          2^{O(n+\min(c,N-c))}q^{O(1)}
                          \qquad(0\le c\le N).
$$
This is valid for adversarial bases. If $\min(c,N-c)\to\infty$, the same density and cost bounds allow **explicit listing of every equivalence**, by the listing version below. For tensors this also gives every isomorphism on the accepted class in that width range. Near $c=N$ output size can preclude such a listing bound without a restriction on the width. The full matrix space admits all pairs of invertible matrices.

We make no total mean-time claim on comparison after a decline. The time bounds are exponential for fixed fields. The proof strengthens [the bounded-width construction](../CubicAlternatingAndRectangular/WidthFrontier.md), abbreviated below as the frame construction. An explicit small matrix space supplies high-rank contractions. We refine the rank accounting when many marked vectors have overlapping spans. Near half the full matrix dimension we instead work directly with equations for the two basis changes.

## 1. Explicit small matrix spaces

Fix $s=8$ and $p=sd$ with $d\ge10$. We construct $pq$ spaces $T$ of dimension $s$ in $k^p\otimes k^p$ with the following properties.

* Both supports are full and each nonzero matrix has rank at least $p-5$, even geometrically.
* If $(G\otimes I+I\otimes H)T\subseteq T$ then both endomorphisms are scalar.
* Under $\mathrm{GL}_p\times\mathrm{GL}_p$, each stabilizer modulo the two independent scalar matrices has size at most $p$. The selected spaces are pairwise inequivalent even over an algebraic closure.

Use cyclic indices modulo $p$. If $q\ge p$, take $p$ distinct evaluation points $\alpha_i$ in $k$. Otherwise take the $p$ conjugates of an element of degree $p$ in $E=\mathbb F_{q^p}$. In the latter case use the $p$ embeddings to identify the scalar extension of the ground space $E$ with $p$ coordinate lines. The evaluation map on the basis of powers is invertible by the Vandermonde determinant. Ground Frobenius cyclically permutes the coordinate lines, so an array in these coordinates descends when its coefficients transform by the same cyclic rule. Use this basis on both sides.

Let $D$ be the space of diagonal matrices with entries $f(\alpha_i)$ for $\deg f\le5$. Take also the matrices
$$
                U=\sum_i E_{i,i+1},\qquad
                V_\beta=\sum_i(E_{i,i-1}+\beta_i E_{i,i-2}),
$$
where $E_{ij}$ is a coordinate matrix. Every $\beta_i$ is nonzero. For ground evaluation points choose the entries in $k^\times$ independently. For conjugate points choose them as the successive conjugates of one element of $E^\times$. Thus $T_\beta=D+\langle U,V_\beta\rangle$ is defined over $k$, with a ground basis from the six monomials and the two extra matrices. We verify the properties over an algebraic closure, allowing arbitrary nonzero $\beta_i$ there.

**Rank and the diagonal space.** The identity lies in $D$. Nonzero diagonal elements have at most five zero entries. A combination involving $U$ with nonzero coefficient has kernel dimension at most three, by solving each row successively for coordinate $i+1$ from coordinates $i-2,i-1,i$. One involving only $V_\beta$ in addition to the diagonal has kernel dimension at most two by solving backwards for coordinate $i-2$. Cyclic consistency only restricts the starting values further. The span of elements of rank at most $p-4$ is exactly $D$. Indeed the six Lagrange interpolation polynomials at the first six evaluation points each vanish at five of the points. Hence equivalence must preserve $D$.

**Infinitesimal symmetry.** Write the action as $M\mapsto GM+MH^{\mathsf T}$. At off-diagonal position $(i,j)$ its value on a diagonal element is
$$
                        G_{ij} f(\alpha_j)+H_{ji} f(\alpha_i).
$$
Outside the three allowed offsets this vanishes identically, forcing both coefficients zero. On offset $+1$ this functional must be common to all positions. Two disjoint pairs of positions have four independent evaluations, so the common functional is zero. The same applies to offset $-1$, hence also to $-2$ by its prescribed relation to $-1$. Thus $G,H$ are diagonal. Their diagonal sum acts on $D$ by multiplication and must be constant. Indeed it is the evaluation of some polynomial of degree at most five, and multiplying by the evaluation of $x^5$ must still agree with degree at most five at $p>10$ points. On $V_\beta$ the multipliers at offsets $-1,-2$ in the same row must coincide. Thus $H_{i-1,i-1}=H_{i-2,i-2}$ for every $i$, and both matrices are scalar.

**Group symmetry and selection.** An equivalence $M\mapsto GMH^{\mathsf T}$ of two spaces carries $D$ to $D$. Since $GH^{\mathsf T}$ is invertible diagonal, $G$ conjugates the diagonal matrix of the $\alpha_i$ to a diagonal matrix. Its simple spectrum forces $G,H$ monomial with a common permutation. An image of $U$ has exactly $p$ nonzero off-diagonal positions, so must be a multiple of $U$. The permutation is therefore a cyclic rotation.

For a fixed rotation write the transformed values of the source $\beta$ in the new order as $\widetilde\beta_i$, and write $g_i,h_i$ for the nonzero row multipliers of $G,H$. The diagonal products $t_i=g_i h_i$ are determined up to a common scalar by the requirement that the rotated evaluation space multiplied by $t$ be $D$. Indeed the ratio of two such multipliers preserves $D$, hence is constant by the polynomial argument above. Normalize $t_0=1$. The relation on $U$ requires $g_i h_{i+1}=\mu$ independent of $i$. Consequently
$$
                     \mu^p=\prod_i t_i,\qquad
                     h_{i+1}/h_i=\mu/t_i .
$$
There are at most $p$ possibilities per rotation up to the two scalar freedoms. For a target with coefficients $\beta_i'$ the image of $V_\beta$ requires
$$
                    \beta_i'=\widetilde\beta_i h_{i-2}/h_{i-1}.
$$
This fixes $\mu$ uniquely for that rotation. In particular each stabilizer has at most $p$ elements modulo scalars and each equivalence class contains at most $p^2$ coefficient lists.

To test equivalence there is no need to extract roots. For each rotation solve the linear conditions on $t$ for inclusion of the rotated diagonal space after multiplication in $D$, requiring $t_0=1$. If an invertible solution exists it is the sole solution, since division by it reduces any solution to a multiplier of $D$, even allowing zero entries in the numerator. Check invertibility, recover the only candidate $\mu$ from the displayed ratio, and test the resulting matrices directly. All these operations use the chosen field model. In the conjugate case the count of lists is $q^p-1$ and otherwise it is $(q-1)^p$ with $q\ge p$. Both exceed $p^3q$. Greedy selection therefore obtains $pq$ inequivalent lists by examining at most $p^3q$ candidates. In the conjugate case brute force construction of the extension by enumerating monic polynomials and testing divisors costs $q^{O(p)}\le 2^{O(p\log p)}$. In the ground case the cost is polynomial in $p,q$.

## 2. The frame scheme and its rank estimates

We treat widths $n,c\to\infty$ with $c\le\delta N$, for a sufficiently small absolute constant $\delta>0$. Take
$$
                       d=\lceil 10+c/n\rceil,\qquad p=8d .
$$
Use [the frame construction, §§2–7](../CubicAlternatingAndRectangular/WidthFrontier.md), with the spaces of §1. Choose independent $p$-frames in $X,Y$, each modulo one common scalar. Identify their spans $X_0,Y_0$ with the two coordinate spaces of $T$. Write $X_i,Y_i$ for the spans of blocks of $d$ consecutive frame vectors. Take $s$ independent ordered projective points $z_i$ spanning $Z_0$. Require
$$
           A(X_i,-,z_i)=A(-,Y_i,z_i)=0,\qquad A(T,-)=0 .
$$
In addition require $A(S_i,z_i)=0$ for fixed coordinate spaces $S_i\subset X_0\otimes Y_0$ of dimension $d^2-3$ for $i=1$ and $d^2-1$ otherwise, chosen so that the following sum is direct:
$$
                  (X_i\otimes Y_0+X_0\otimes Y_i)+T+S_i .
$$
Such choices exist since the first summand has rank at most $2d$ on every element, below the minimum rank of $T$, and there is enough remaining dimension. Use coordinate matrices in fixed order to extend the first two summands. For a fixed configuration the incidence probability is $q^{-D_1}$ with
$$
                        D_1=2pn+sc-s-2 .
$$
Indeed the stars at each $z_i$ save $d^2$ duplicate conditions. The $T$ constraints add $sc$, and the scalar constraints add $sd^2-s-2$. This gives a square system in the projective parameters after removing redundant equations on suitable charts.

For the simplicity proof project a variation of the two frames and of the marked $Z$ points onto complementary coordinates. For the second moment project new marks modulo the corresponding old spans. Denote the projected list ranks by $r,t,w$, the projected block ranks by $r_i,t_i$, and the set of indices with nonzero $Z$ projection by $U$, of size $u$. Let $\ell$ be the rank of the simultaneous map on $T$ projecting the first and second factors separately, leaving the other factor unchanged in each output. Write
$$
                      R=2du+\sum_{i\notin U}(r_i+t_i).
$$
We recall the two basic estimates, with absolute constants.

* At given ranks, variation or new mark choices number at most $q^{n(r+t)+cw+O(p^2)}$. Choose independent projected columns, then coefficients and internal parts. All rank and activity patterns fit the same error.
* Conditional on the original incidence, the fresh equations cost at least $nR+c\ell-O(p^2)$. For the $XZ$ stars at each active $Z$ index the $d$ coefficient tensors are independent after projecting the $Z$ factor. For the other indices projection of the $X$ factor gives the indicated block ranks. This applies both to a dependence of the differentiated edges and to a dependence of new edges modulo the old. The $YZ$ calculation is identical. For the $XY$ tests take both projections, giving $\ell$. In each case test against a complement of both lists in the missing mode. The three sets of tests on entries outside the marked blocks are disjoint since the complementary coordinate occurs only in its own set. Dimensions lost in these tests cost at most $4p^2+2s^2$ equations.

When $\ell<s$, some matrix of rank at least $p-5$ is supported on both projection kernels, so $r,t\le5$. For $u>0$ we obtain
$$
               n(R-r-t)+c(\ell-w)\ge (2d-10-c/n)un\ge c.
$$
For $u=0$ and at least one nonzero frame projection we have $\ell>0$ by full support and $R\ge r+t$, again giving surplus at least $c$. When $\ell=s$ and $w<s$ the same lower bound holds. Finally for $w=s$ and $\max(r,t)\le d+5$ with $\ell=s$, the surplus is at least $n(2p-2d-10)\ge c$.

In all these cases the error $O(p^2)$ is absorbed by $c/2$ for large $n,c$ by taking $\delta$ sufficiently small, since $p^2=O(1+c^2/n^2)$. Thus these cases together contribute at most $q^{-c/2}$ to the failure or overlap count. The two remaining cases need more precise accounting.

## 3. Avoiding the quadratic loss

The error $O(p^2)$ in §2 can exceed $n$. Here we remove it precisely where a surplus of order $n$ has to suffice.

**Full $Z$ projection with $\max(r,t)>d+5$.** Suppose $r>d+5$, exchanging $X,Y$ if necessary. A nonzero member of $T$ projected in its first factor has rank at least $r-5>d$, by the matrix rank inequality. In particular the projected space is injective as an image of $T$.

First consider a fixed tangent in affine projective charts. External coordinates are complements of the original marked spans. Let $x',y',z_i'$ denote the external parts of the variations. Use the independent $z_i'$ as part of an external basis. We show that the derivative equations have full rank $D_1$ as constraints on the tensor modulo incidence.

Test the differentiated vector equations at all external coordinates in their missing mode. In the block with external $X$, marked $Y$ and external $Z$, the $XY$ derivative at any external $Z$ coordinate has coefficient space equal to $T$ projected by the $X$ variations. At $z_i'$ the $YZ$ star derivatives tested externally on $X$ also contribute all products of external $X$ vectors with $Y_i$. They contribute nothing on the other external $Z$ coordinates. These coefficient spaces are disjoint by the rank bound $r-5>d$. No other external test uses that block. Thus in any relation the $XY$ and $YZ$ external tests have zero coefficients. The block with marked $X$, external $Y$ and external $Z$ then gives independence of the $XZ$ external tests via the $z_i'$. These two-external entries are free under incidence.

The remaining tests have no two-external entries. The internal star tests, keeping one copy of each duplicate, together with the scalar tests at $z_i$, use at $z_i'$ the independent space
$$
                   (X_i\otimes Y_0+X_0\otimes Y_i)+S_i
$$
modulo $T$. Internal $XY$ derivatives use no such entries. They are themselves independent because at $z_i$ in the block with external $X$ and marked $Y$ they use the first-factor projection of $T$, while the forced entries there meet $Y_i$ only. This finishes the full rank proof. There are at most $q^{D_1}/(q-1)$ possible variations up to simultaneous scalar, giving failure probability at most $1/(q-1)$.

For the second moment take two configurations with these projected ranks. The two $Z$ lists are jointly independent. At any old $z_i$ the new $XY$ space projects modulo the old $X_0$ to a space of minimum rank greater than $d$, while all old constraints project into products with $Y_i$. Thus no fresh $XY$ equation is lost here. The same argument on a new $Z$ vertex works with the lists exchanged, since the rank of either frame modulo the other is the same. At every remaining $Z$ coordinate the two $XY$ spaces are disjoint. Hence the joint incidence probability is exactly $q^{-2D_1}$, including the cases of partial dependence of the $X,Y$ lists.

**All projections zero.** Internal tangent choices cost at most $q^{O(p^2)}$. If the two internal frame variations do not infinitesimally preserve $T$, testing its differentiated contractions on external $Z$ costs at least $c-s$ equations. The net probability is at most $q^{-c/2}$ as in §2. Otherwise both frame variations are scalar by §1 and vanish in the charts. Only $q^{s^2}$ internal $Z$ variations remain. Any nontrivial one moves some $z_i$ towards a different $z_j$. Testing the corresponding $XZ$ star derivative on external $Y$ gives at least $n-p$ fresh equations since the $X_i,X_j$ blocks are disjoint.

For two configurations, if the embedded $XY$ spaces differ the same $c-s$ argument applies. If they agree the two patterns are the same and, modulo scalar, there are at most $p$ choices for the new pair of frames by §1. If some star edge space differs, testing against external coordinates gives at least $n-p$ fresh equations against at most $p q^{s^2}$ choices. Otherwise the $Z$ lines are determined up to permutation. Indeed the lines $[z]$ with a nonzero product $x\otimes z$ in the $XZ$ star space are precisely the marked lines, by disjointness of the blocks. There are at most $p\,s!$ such configurations per original one.

## 4. Recovery, counting and time in the frame range

Require injectivity of the full $Z$ pencil and the pointed linear test of [§5 of the frame construction](../CubicAlternatingAndRectangular/WidthFrontier.md). With marked slices $M_i:X\to Y^*$ at $z_i$, that test asks that $PM_i=M_iQ$ together with $Qx=0$ at the first $X$ vector give only the zero endomorphisms. It suffices that whenever $0\ne U\subseteq X$ is mapped into $V\subsetneq Y^*$ by every $M_i$, then $\dim V>\dim U$. Apply this strict inequality to kernel and image pairs of a hypothetical solution, as in [the pointed comparison lemma](../TensorOrbitsAndMinRank/CycleExtension.md).

To rule out a violation put $l=\dim U$, $j=n-\dim V$, so $l+j\ge n$. The pair count is at most $16q^{2lj}$ by Gaussian coefficients. Before the scalar restrictions, each marked matrix kills $X_i$ and has image annihilated by $Y_i$. Containment costs
$$
                  (l-\dim(U\cap X_i))(j-\dim(V^\perp\cap Y_i))
$$
equations. Summing gives at least $(s-2)lj$ since the blocks are direct. The additional restrictions on this slice are supported on $X_0\otimes Y_0$. In the quotient by the two killed blocks, the containment equations are the product of the projected $U,V^\perp$. Their intersection with the projected marked tensor product has dimension at most $p\min(l,j)$ by using bases adapted to both pairs of subspaces. Hence the total loss is at most $sp\min(l,j)\le 2splj/n$. For $\delta$ small and $n$ large the surplus is at least $2lj$. Since $lj\ge n-1$, summing gives failure $q^{-\Omega(n)}$. Pencil noninjectivity costs at most $q^{c-N+D_1}=q^{-\Omega(N)}$ for the same choice of small $\delta$.

Count simple configurations passing incidence and these recovery tests, over the $pq$ selected spaces. Per pattern the mark count is
$$
        \frac{\prod_{i=0}^{p-1}(q^n-q^i)^2
                        \prod_{i=0}^{s-1}(q^c-q^i)}
                      {(q-1)^{s+2}}
           =q^{D_1}(1+O(1/q))
$$
uniformly by geometric summation. Set $e=O(1/q)+q^{-\Omega(\min(n,c))}$. The expected count is $pq(1+O(e))$. Sections 2–3 bound its second moment by
$$
                     (pq)^2(1+O(e))+O(pq)\,p\,s!.
$$
Here the last term permits all coincident edge spaces. The factor $p$ is why we chose $pq$ patterns. Cauchy–Schwarz gives decline probability at most $O(e)$.

Enumerate simple configurations by the [cubic-equation variant of simple-root enumeration, §8](../CubicAlternatingAndRectangular/WidthFrontier.md) on the charts of §7 there. There are $(n+c)^{O(d)}$ charts and $D_1=O(n+c)$ variables, so the total cost including pattern construction is $2^{O(n+c)}q^{O(1)}$. Keep one successful source configuration and try all successful ordered target configurations of the same pattern with every representative scaling. The number of free scalars is $s+2$. Solve $PM_i=M_i'Q$ with $Qx=x'$ at the marked seed. Whenever a transporter matches, composing differences with its inverse gives the homogeneous pointed test, so the solution is unique. Check uniqueness and invertibility, recover the label map by target pencil injectivity, verify the triples and remove duplicates. This proves the listing claim for the frame range.

## 5. Large subspaces

Let $W$ be a uniform subspace of dimension $c$ in $k^n\otimes k^n$ for $\delta N\le c\le N/2$. We prove that with probability $1-q^{-\Omega(n^3)}$ the only pairs of endomorphisms $G,H$ satisfying
$$
                        (G\otimes I+I\otimes H)W\subseteq W
                        \tag{1}
$$
are scalar pairs. This is a recognizable invariant condition by linear algebra.

Fix a nonscalar pair, meaning at least one factor is nonscalar. Denote the operator in (1) by $L$ and the codimension of its largest geometric eigenspace by $b$. We have $b\ge n$, by triangularizing the other factor over an algebraic closure and using the $n$ diagonal blocks of $L-\theta I$. First suppose $b<N/2$. The corresponding eigenvalue $\theta$ belongs to $k$ by Frobenius. For $B=L-\theta I$ of rank $b$, put $r=\dim BW$. A preserved $W$ meets $\ker B$ in dimension $c-r$ and meets $\operatorname{im}B$ in at least dimension $r$. For a fixed subspace of dimension $f$, the probability of intersection of dimension at least $j$ is at most
$$
                         16 q^{-j(N-c-f+j)}
$$
by counting its $j$-subspaces and subspaces containing them. Thus the respective costs in the exponent are $(c-r)(b-r)$ and $r(N-c-b+r)$. If $r\le\min(b,c)/2$ the first costs at least $bc/4$. Otherwise the second costs at least $bc/8$, since $N-c-b+r\ge N/4$ there. Summation over $r$ suffices.

For $b\ge N/2$ write a basis matrix $A$ of $W$ as a uniform $N$ by $c$ matrix conditioned to have full column rank, costing a bounded factor. Preservation implies $LA=AJ$ for some $c$ by $c$ matrix $J$. For $c\le N/4$, triangularize $J$ to get at least $bc$ equations, against $q^{c^2}$ choices. For larger $c$ use the following class count.

Let $z_M$ denote the dimension of the centralizer algebra of a matrix $M$. Over a splitting field write $a_{\lambda,i}(M)$ for the number of Jordan blocks of eigenvalue $\lambda$ and size at least $i$. Then $z_M=\sum_{\lambda,i}a_{\lambda,i}(M)^2$ and the dimension of the solutions of $LA=AJ$ is $\sum_{\lambda,i}a_{\lambda,i}(L)a_{\lambda,i}(J)\le\sqrt{z_L z_J}$. Indeed intertwining a pair of Jordan blocks of equal eigenvalue leaves the smaller block size in parameters, by the possible images of a cyclic generator, and unequal eigenvalues give zero. Rank is unchanged by extension. In particular $z_L\le N(N-b)\le N^2/2$.

There are at most $q^{O(c)}$ rational similarity classes of $J$ by the list of monic invariant factors and their degrees. A class has size at most $q^{c^2-z_J+c}$. To see this, the determinant on the centralizer has degree $c$ and is nonzero at the identity. A polynomial function of degree at most $c$ nonzero somewhere on a finite grid over $k$ is nonzero on at least fraction $q^{-c}$ of the full grid of field coordinates. Reduce exponents by $x^q=x$ first. For any occurring variable of positive degree take its leading coefficient and use induction in the remaining variables, then at least one choice in the last variable. Thus the centralizer contains at least $q^{z_J-c}$ invertible matrices. Summing over classes, the probability is at most
$$
             q^{c^2-Nc+\max_J(\sqrt{z_L z_J}-z_J)+O(c)}
                  \le q^{-c(N-c)+N^2/8+O(c)} .
$$
Here $c(N-c)\ge3N^2/16$. This completes the fixed-pair estimates. A union over at most $q^{2N}$ pairs proves the claim.

**Enumeration at a source passing (1).** Given a target subspace $W'$ of the same dimension, solve
$$
                            (P\otimes Q)W\subseteq W'
$$
for invertible $P,Q$ modulo a scalar on each. These are $c(N-c)$ quadratic equations by testing a basis of $W$ against a basis of the annihilator of $W'$. Use charts fixing one nonzero entry in each matrix to one. Every solution sought is simple in these $2N-2$ affine variables. Indeed composing a tangent on the left by the inverses of $P,Q$ gives a solution of (1), hence only the scalar variations removed by the chart.

For completeness, any system of $M$ quadratic equations in $D$ affine variables can have its full-Jacobian-rank zeros enumerated in $2^{O(D)}\operatorname{poly}(M,q)$ time over the ground field. For $M<D$ there are none. Otherwise use a $D$ by $M$ Vandermonde matrix with every $D$-column minor nonzero over an extension of size greater than $DM+1$. Multiply column $i$ by $t^i$ for $1\le i\le M$, and use the resulting matrix to combine the equations. At any full-rank zero the compressed Jacobian determinant is a nonzero polynomial in $t$ of degree at most $DM$. Indeed by Cauchy–Binet the highest term comes from the unique basis of rows of the original Jacobian of maximum index sum. Greedily taking independent rows in descending index order maximizes the number taken in every terminal interval and any different basis is strictly worse on some interval. Try $DM+1$ values and apply [square simple-root enumeration, §4](../TensorCyclesAndSearch/NextSelection.md) each time, filtering for ground entries and checking the original equations. The extension and grid can be constructed in polynomial time in $M,q$ by taking the least adequate degree and testing monic polynomials by trial division.

This procedure, followed by testing invertibility, restoring the two scalars and removing duplicates, lists every equivalence in $2^{O(N)}q^{O(1)}=2^{O(c)}q^{O(1)}$ time in the indicated range.

## 6. End widths, duality and tensors

Take the annihilator of a matrix subspace using the coordinate pairing whenever $c>N/2$. This replaces the dimension by $N-c$ and the two changes of factors by their inverse transposes. It preserves uniformity and gives a bijection of transporter lists. Thus for
$$
                         r=\min(c,N-c)
$$
tending to infinity we have proved the matrix-space listing statement. In the frame range this uses the uniformity of the image of a uniform pencil conditioned on injectivity. The conditioning probability is at least $1-q^{r-N}$ by a union bound, and the tests and outputs are basis invariant.

The estimates of §§2–4 in fact apply for all sufficiently large $n$ and $r$ above a fixed absolute threshold $r_0$ in the frame range. This follows by imposing $O(p^2)\le r/2$ there using $p^2=O(1+r^2/n^2)$, first fixing $\delta$ small and then $r_0$ large. Thus all $r\ge r_0$ have decline bound $O(1/q)+q^{-\Omega(\min(n,r))}$, uniformly as $n$ grows.

For decision and one witness at $r<r_0$, the zero space is trivial and at $r=1$ matrix rank and row and column operations suffice. For $2\le r<r_0$ ask whether the source contains two independent matrices $M_1,M_2$ with $M_1$ invertible and the centralizer algebra of $M_1^{-1}M_2$ of dimension at most $n$. This is an invariant linear algebra and enumeration test costing $q^{O(1)}\operatorname{poly}(n)$. Two independent uniform ambient matrices pass except at cost $O(1/q)$, before conditioning them to begin a basis. The first is invertible with probability $\prod_{i=1}^n(1-q^{-i})$. Given this event the normalized second matrix is uniform. A fixed nonzero vector is cyclic except with probability $O(1/q)$ by exposing successive images until first dependence. A commuting operator is then determined by the image of this vector. Conditioning the sampled basis matrices on linear independence preserves the estimate.

Extend a successful pair to a source basis. Try every ordered basis of the target in time $q^{O(1)}$ times a polynomial. Require $M_1'$ invertible and solve $PM_i=M_i'Q$ for all basis matrices. The space of solutions has dimension at most $n$. Indeed $P$ is determined by $Q$, and the possible $Q$ intertwine the normalized second matrices. The centralizer bound implies cyclicity of the source by the Jordan block formula of §5, since equality with $n$ forces all block counts $a_{\lambda,i}$ at most one. Thus over an algebraic closure an intertwiner is determined by one vector image, giving the same dimension bound over $k$.

In free parameters on this linear space expand $\det(P)\det(Q)$ and reduce by $x^q=x$ in each parameter. The resulting function is nonzero somewhere exactly when its reduced polynomial is nonzero, by repeated univariate interpolation. The same test after fixing one variable at a time produces an invertible pair when one exists. There are at most $n$ parameters and total degree at most $2n$, hence at most $\binom{3n}{n}$ monomials. For example expand determinants by successive initial rows, storing the minor for each column subset. This costs $2^{O(n)}q^{O(1)}$. An invertible solution gives the equivalence by left multiplication by $P$ and right multiplication by $Q^{-1}$. All possible label changes were tried, proving completeness.

Finally view a tensor as its $Z$ pencil in the matrix space. For $c\le N$ require injectivity. A uniform pencil fails this with probability at most $\sum_{i=0}^{c-1}q^{i-N}=O(1/q)$, uniformly up to $c=N$. Check target injectivity as well, reporting inequivalence when it fails against an injective source. For injective pencils each equivalence of their images gives a unique label map by linear algebra. In slice notation the equation is $P A(z)=B(hz)Q$, using matrices from $X$ to $Y^*$, and gives $(Q,P^{-\mathsf T},h)$. If $c>N$, require surjectivity instead, which fails with probability $O(1/q)$ by the same estimate on transposes. Two surjections are related by a change of labels alone, found by lifting a basis and matching kernel bases. A nonsurjective target cannot match. All matrix and pencil checks respect the independent changes of bases. This proves the theorem. $\square$
