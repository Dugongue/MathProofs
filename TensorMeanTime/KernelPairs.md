# Comparing four-tensors through a small excess of columns

**Research draft for review**

Let $k=\mathbb F_q$. Flatten the four ordered modes of a uniform tensor into a matrix with $m=ab$ rows and $cd=m+e$ columns, where $a\le b$, $c\le d$ and $t=d-c$. Isomorphisms act by four independent changes of bases. Fix $C\ge1$, assume $b/a,d/c\le C$, and take the minimum side sufficiently large in terms of $C$.

**Theorem.** There is a deterministic algorithm, exact on every pair, returning all isomorphisms once each with polynomial working space and streamed output. Its mean bit time including the maximum over presentations of the uniform source and arbitrary targets satisfies the following bounds in standard field coordinates.

| Format | Mean upper bound |
|---|---|
| $e\ge3$ and $e\ge 2d/c+\epsilon$ for any fixed $\epsilon>0$ | $q^{O_{C,\epsilon}(e)}\operatorname{poly}(cd,\log q)$ |
| All $e\ge2$ | $q^{O_C(e+t)}\operatorname{poly}(cd,\log q)$ |

In the first line the minimum side threshold can also depend on $\epsilon$. The constants for $e=2$ are independent of $t$. In particular, for fixed fields the bounds are polynomial for logarithmic $e$ in the first line and logarithmic $e+t$ in the second. With $c=d$ and bounded $b/a$, **every fixed excess $e\ge2$** gives polynomial mean time in the tensor length and $q$. This includes $ab=c^2-2$ whenever the aspect hypothesis holds.

The [direct result for bounded differences](Problem17.md) uses a rank-deficient row flattening, a population of order $q^{-(e+1)}$. The present result includes full row rank and charges all exceptions. It is a partial advance on [Li et al., Problem 1.8](https://arxiv.org/pdf/2604.00591#page=14). The $q$ dependence here is polynomial for fixed parameters and includes the cost of printing scalar maps. The general unequal-format problem remains open.

## 1. Linear completion and a moment bound

For a family of $u$ by $v$ matrices $A_i$ use the space
$$
                 H=\{(P,Q): P A_i=A_i Q\text{ for every }i\}.
$$
To compare with $A_i'$ solve $P A_i=A_i' Q$. If invertible solutions exist this linear space is isomorphic to $H$ by composition. Skip if its dimension differs and otherwise enumerate its elements, retaining invertible solutions. This controls the work by $|H|$ times a polynomial regardless of the target. On tensor factors the pair gives the maps $P,Q^{-T}$, with the corresponding dual convention for covectors.

For $u\ge v$, independent uniform matrices and any fixed integer $\ell\ge2u/v+\epsilon$ samples, with $u/v\le C$, we use
$$
                            \mathbb E|H|\le O_{C,\ell,\epsilon}(q^2).
                            \tag{1}
$$
Here is a derivation including the three-square-matrix case. Let $\rho(P)$ be $u$ minus the dimension of the largest geometric eigenspace of $P$, and similarly for $Q$. At defect $x$ there are at most $q^{1+2ux}$ matrices, by factoring a rank-$x$ deviation from a rational scalar for $x<u/2$, and using the trivial bound otherwise. The rank cost of $PA=AQ$ is at least $\max(vx,uy)$ for defects $x,y$, by triangularizing one matrix and solving successively for columns, and then transposing.

When $x,y\le\eta v$ for a sufficiently small fixed $\eta$, the cost is at least $vx+uy-2xy$. In fact the kernel dimension is the dot product of the two arrays counting Jordan blocks of length at least $i$ at each eigenvalue, with total masses $u,v$ and largest entries $u-x,v-y$. Sorting both in decreasing order bounds this dot product by $(u-x)(v-y)+xy$. The formula follows since two blocks at the same eigenvalue contribute their smaller length and unmatched blocks contribute zero. Choose $\eta$ so $\ell(1-\eta)>2u/v+\epsilon/2$. The defect count and independence now sum to $O(q^2)$ for these pairs, since $2xy\le\eta(vx+uy)$.

For the remaining pairs write $z_P,z_Q$ for the respective sums of squared block counts, the dimensions of their centralizers. There are $q^{O(u+v)}$ rational similarity types by counting ordered lists of monic invariant factors. A type of $P$ has at most $q^{u^2-z_P+u}$ representatives. The determinant on the centralizer has degree $u$ and is nonzero at identity, hence at least the fraction $q^{-u}$ is invertible. For this last estimate reduce polynomial functions by $X^q=X$ and induct on an occurring variable, keeping its leading coefficient and at least one good value of the variable. By Cauchy–Schwarz the kernel dimension is at most $\sqrt{z_P z_Q}$. The exponent after collecting a pair of types, up to $O(u+v)$, is at most
$$
 (1-\ell v/(2u))(u^2-z_P)+(1-\ell u/(2v))(v^2-z_Q).
$$
Both coefficients are bounded away from zero on the negative side, and $u^2-z_P\ge ux$, $v^2-z_Q\ge vy$. Thus this part is negligible. This proves (1).

## 2. Orienting the kernel

The input defines a linear map from the tensor product of the last two **dual** spaces to the tensor product of the first two spaces. Write $H_0$ for its kernel, a subspace of $c$ by $d$ covector matrices, and $j$ for the row deficiency. Then
$$
        \dim H_0=e+j,\qquad \Pr(j)\le4q^{-j(e+j)}.
$$
Count $j$-spaces in the left kernel for the latter estimate. Conditional on rank the kernel is uniform. Given the kernel, the induced map from the quotient is a uniform injection into the $m$-space. Evaluations at any independent list modulo the kernel therefore give independent uniform $a$ by $b$ matrices conditioned on linear independence, at a cost factor at most four. This remains true for lists chosen using only the kernel in the original uniform presentation.

Fix $L=\lceil 8(C+1)\rceil$. If the rank is below $L$ exhaust all four maps. The probability cost $q^{-(m-L)(cd-L)+O(1)}$ absorbs this, since $a^2+b^2+c^2+d^2=O_C(m+cd)$. On all other inputs the mean size of the endomorphism space for the first two modes using *all* $cd$ slices is $O_C(q^2)$ conditional on the kernel, by (1) using any $L$ independent quotient directions. This size is invariant under all basis changes.

Suppose $\dim H_0\ge\ell$ for a fixed integer $\ell\ge2d/c+\epsilon$. Minimize the simultaneous endomorphism dimension over independent ordered $\ell$-tuples in $H_0$. Try the corresponding target tuples, at a cost factor $q^{\ell(e+j)}$. For each use §1 to enumerate the two dual maps on modes three and four. Undo their primal maps on the target and solve for the first two maps on all slices. Check the full equation and the prescribed tuple. A true map fixes the target tuple uniquely. Reject different ranks at the outset.

The minimizing dimension is presentation invariant. Conditional on rank, its mean space size is at most the mean on a random ordered independent tuple of ambient matrices, bounded by four times (1). The final space size has the uniform conditional mean just proved, so the product costs $O(q^4)$ in expectation. Summing $q^{\ell(e+j)}4q^{-j(e+j)}$ proves the first line by choosing $\ell=\lceil2d/c+\epsilon\rceil$. For $e=2$ the same procedure handles large enough kernel dimensions. The next sections give a two-matrix alternative.

## 3. Payment for a pair of kernel matrices

For any $e\ge2$, if $h=\dim H_0\ge L$, use §2 with $\ell=L$, at mean cost at most $q^{O_C(e)}$ times a polynomial after summing over deficiencies. Otherwise $2\le e\le h<L$ is bounded. For an ordered independent pair $R,S$ of $c$ by $d$ matrices in $H_0$ we will construct a list of $k_0=L+h$ independent covector matrices in the ambient $c$ by $d$ space, with at most $W(R,S)$ choices for the corresponding target list when the images of $R,S$ are specified. We bound both the source work and the number of target trials by $W$ times a polynomial. All enumeration caps and the upper bound $W$ are determined by the isomorphism type of the ordered pair, or by the tests described below. The required estimate for **independent uniform ambient draws**, conditioned on linear independence, is
$$
                     \mathbb E W\le q^{O_C(1+t)}\operatorname{poly}(d).
                     \tag{2}
$$

Choose a source pair minimizing this work bound by trying all pairs in the kernel, dovetailing the constructions if needed. The choice can be based on the invariant bounds specified below. There are at most $q^{2h}$ pairs. Keep the first $L$ list entries independent modulo $H_0$, retaining their positions. Try all target pairs and corresponding target lists, and compare the resulting $L$ evaluations as in §1. For each proposal of maps on the first two factors, undo those maps on the target and use all $ab$ slices to solve for the last two. The source endomorphism space in this last solve is exactly a scalar line: a nonscalar pair would impose at least $c$ independent tests on every matrix of a space of codimension $h<c$, by §1. Unequal scalars would kill all slices. Verify on the original tensor and check all the guessed images. Enumerate the final target lists without multiplicity, or check against the unique parameters extracted from a proposed map as specified below.

For arbitrary source presentations we need care in charging the first solve. For a given invariantly bounded source pair there can be several choices made in building the list. Use the following convention. Enumerate **the same parameter families on the source as on the target**, including at most $W$ choices on each side. Discard invalid source lists. Compute the minimum first-solve dimension over all allowed source lists, and all allowed independent selections of $L$ positions, then fix a minimizing one. These families are covariant, as verified below. The minimum is invariant, and the target loop uses one pass through its candidates. The source and target costs add, with only the target pass multiplied by the first-solve space size. Ties between ordered kernel pairs of least bound are resolved by the same minimization over all tied pairs. Conditional on $H_0$, the mean size of that minimizing space is bounded using any one valid list chosen from $H_0$ alone. Conditional on rank the mean of the least $W$ is bounded using a random ordered kernel pair, whose distribution is the one in (2). The row deficiency in this part is bounded, so (2) suffices.

**Default method.** Use all lists of $k_0$ rank-one covector matrices that are linearly independent in the matrix space. They exist by using coordinate matrices. This costs $q^{k_0(c+d)}$ per side times a polynomial. One can enumerate distinct rank-one matrices by normalizing the first factor and retaining scale in the second. This cost is affordable on events of probability $q^{-\Omega_C(c^2)}$. When $t\ge c$ the default alone suffices for (2). Assume below $t<c$.

**Regular square method.** For $d=c$ and a regular pencil put $A=R+z S$ over the rational function field. Use the matrices
$$
                     A(A^{-1}S)^i,\qquad 0\le i<k_0.
$$
They transform exactly as $R,S$. Clear denominators with the $k_0$th power of the monic associate of $\det A$, and read the coefficient matrices in fixed order, retaining independent ones. Polynomial arithmetic has bounded polynomial cost since $k_0$ is bounded. If the coefficients do not span $k_0$ dimensions then $A^{-1}S$ has minimal polynomial degree less than $k_0$. Over a splitting field some eigenspace has dimension at least $c/k_0$ by the Jordan block description. Thus a projective pencil member has that much corank over the algebraic closure. Indeed $S-\lambda A$ is a nontrivial combination and the vanishing minors are homogeneous binary polynomials over $k$. A common projective zero in an extension gives a common zero over $\bar k$ by univariate gcds. Regularity bounds the degree of the parameter by $c$.

For a fixed finite parameter over an extension, condition on $S$ and expose the rows of $R+\lambda S$. If rank is $\le c-u$, choose $c-u$ rows spanning the rest. Each remaining independent row belongs to their extension span with probability at most $q^{-u}$ by projecting onto pivot coordinates. The cost is at most $2^c q^{-u^2}$ including the choice of rows. Infinity is identical with $S$ alone. Summation over at most $1+\sum_{i=1}^c q^i$ parameters with $u=\lceil c/k_0\rceil$ permits the default on failure.

## 4. A descending family for rectangular pencils

Put $j_0=c-\operatorname{rank} R$ and view $R,S$ as maps from a $d$-space to a $c$-space of covectors. If one of $S\ker R$ or $S^T\ker R^T$ is nonzero it gives an inexpensive vector in the indicated factor. This section uses the first choice. The second will be used in the square singular case.

For $d>c$, first suppose $S\ker R\ne0$. Take every nonzero $x$ in that image, at most $q^{t+j_0}$ choices. We combine it with $k_0$ independent covectors $y_i$ of dimension $d$ to form $xy_i^T$. For the second factor construct
$$
        W_0=k^d,\qquad W_{i+1}=R^T((S^T)^{-1} W_i).
$$
The inverse here means full preimage. The spaces decrease to a stable space $W_\infty$ of dimension $w$. All transport as subspaces of the second covector factor, since transposition makes the first input a dual variable. Every step loses at most $t+j_0$ dimensions. Indeed the preimage has dimension at least $c-d+\dim W_i$, and applying $R^T$ loses at most $j_0$.

If $w<k_0$, take the last space of dimension at least $k_0$. Its dimension is at most $k_0+t+j_0$. Try all independent ordered $k_0$-tuples there. The resulting bound is $q^{t+j_0+k_0(k_0+t+j_0)}$. Its mean fits (2), since $\Pr(j_0\ge j)\le4q^{-j(t+j)}$ by counting left kernels.

If $w\ge k_0$, try each $y_1\in W_\infty$ and each successive lift
$$
         R^T z_i=y_i,\qquad y_{i+1}=S^T z_i\in W_\infty
                    \quad(1\le i< k_0).
$$
Try the lists that are linearly independent. This scan costs at most $q^{t+j_0+w+(k_0-1)j_0}$. If none exists use all independent $k_0$-tuples in $W_\infty$ instead, adding $q^{t+j_0+k_0 w}$. To make these cost bounds decidable before the long scan one may charge the actual attempted scan to each pair in a parallel race. More explicitly, advance each pair's construction one unit of enumerated parameter budget at a time, padding empty branches to the stated scan bounds. Stop at the first budget with a completed pair and retain every pair completing at that budget. Whether the scan has any independent list is invariant. On that budget the tied families are fully available by rescanning. This realizes the minimization of §3 without paying for any larger bound. The same convention applies to §5. Distinct $x,y_i$ are kept as extra markings, and lifts can be checked individually on recovered maps by their known dual actions. Thus equal outer products arising from different factor choices cause no duplicate outputs.

To bound the mean, stability gives a $w$-space $X$ in $k^c$ with $R^TX=W_\infty$ isomorphically and $S^TX\subseteq W_\infty$. For fixed $X,W$ of dimension $w$, imposing the two inclusions costs $2w(d-w)$ equations. The choices cost at most $16q^{w(c-w)+w(d-w)}$. Thus the combined probability bound for their existence is $16q^{-tw}$. Given these tests and the isomorphism, the quotient block of $R^T$ is uniform $(d-w)$ by $(c-w)$ and its nullity is $j_0$. This gives the extra factor $4q^{-j_0(t+j_0)}$ independently. Moreover
$$
                        S^T|_X (R^T|_X)^{-1}
$$
is a uniform endomorphism on $W$. If the scan failed its minimal polynomial has degree less than $k_0$, since some vector realizes the full minimal polynomial by rational canonical form. A uniform $w$-square matrix has this small degree with probability at most $q^{-\Omega_{k_0}(w^2)+O_{k_0}(1)}$, by the same eigenspace and pivot-row bound as in §3 applied to a scalar shift. This extra probability is independent of the quotient block. These calculations condition on the **fixed** spaces and tests, with no conditioning on the eventual stable space being exactly $W$.

Summing first over $j_0$ leaves a bounded power of $q$ times $q^t$. The scan costs a further sum of $q^{(1-t)w}$, at most $c+1$ because $t\ge1$. The additional enumeration costs a sum bounded by $\sum_{w\ge1} q^{(k_0-t)w-\Omega_{k_0}(w^2)+O_{k_0}(1)}$. This proves (2) in this case.

## 5. Singular square pencils and the missing first vector

Use this additional scan for singular square pencils and for rectangular pencils with $S\ker R=0$, except for the full-row-rank case below. For square matrices take the cheap vector from $S\ker R$ if available, or interchange the two factors if only $S^T\ker R^T$ is nonzero. There are at most $q^{j_0}$ choices then. Otherwise take every nonzero vector in the first factor. In the other factor use the lift scan from §4 with $W_\infty$ replaced by the whole $d$-space, requiring the $y_i$ to be independent but discarding branches with no lift. This costs at most $q^{c+d+O_{k_0}(1+j_0)}$, or just $q^{d+O_{k_0}(1+j_0)}$ when a first vector is cheap. The same verification convention applies.

**Why there is a list.** If $j_0>c/(10k_0)$ use the default of §3. This has probability $q^{-\Omega_{k_0}(c^2)}$. Otherwise use coordinates making $R^T$ the leading identity rectangle of rank $p=c-j_0$. Let $D$ be the leading $p$-square block of $S^T$ and $B$ the remaining $d-p$ rows of its first $p$ columns. With lifts supported in the leading $p$ coordinates the scan contains
$$
                  u,Du,\ldots,D^{k_0-1}u
$$
padded by zeros, for $u$ satisfying $BD^i u=0$ for $0\le i<k_0-1$. For square inputs $B$ has $j_0$ rows. In the other case $S\ker R=0$ implies $\operatorname{im}S^T\subseteq\operatorname{im}R^T$ so $B=0$. The space of such $u$ has dimension at least $p-(k_0-1)j_0\ge 9c/10$.

Conditional only on $R$, the matrix $D$ is uniform. Except with probability $q^{-\Omega_{k_0}(c^2)}$, every nonzero polynomial $f$ of degree below $k_0$ has $\dim\ker f(D)<p/2$. Otherwise a geometric eigenspace has dimension at least $p/(2k_0)$ by factoring the polynomial and using subadditivity of nullities of products. Apply the earlier row bound. The union of these kernels has at most $q^{k_0+p/2}$ elements. Hence at least one $u$ supplies an independent list. This sufficient condition is for the probability argument. The actual scan is intrinsic. For the transpose option apply the same estimate in that orientation before imposing any conditions on $S$. On actual scan failure use the default.

**What pays for the scan.** For a singular square pencil there are spaces $U,W$ of dimensions $u,u-1$ with both matrices taking $U$ into $W$. Indeed take a nonzero polynomial kernel vector of $R+zS$ with nonzero constant term after canceling powers of $z$. Its coefficient span $U$ satisfies $RU\subseteq SU$ by the coefficient recursion, and $SU$ has dimension at most $u-1$ by the top coefficient. For fixed spaces the two inclusions cost $2u(c-u+1)$ tests. The Grassmannians cost at most $16q^{u(c-u)+(u-1)(c-u+1)}$, leaving $16q^{-c-1}$ per dimension. Conditional on these inclusions the two diagonal blocks of $R$ have sizes $(u-1)$ by $u$ and $(c-u+1)$ by $(c-u)$ and are independent uniform. Thus $j_0$ is at most one plus their two deficiencies from maximal rank, by block triangularity. Each deficiency has tail at $i$ at most $4q^{-i^2}$. This pays $q^{c+O_{k_0}(1+j_0)}$ on singular square pencils with a cheap vector.

If neither vector is available in the singular square case, $j_0\ge1$ and at fixed $R$ the matrix $S$ must kill the right and left kernels on the respective sides. This costs $2cj_0-j_0^2$ tests. The probability of this $j_0$ for $R$ costs a further $j_0^2$ in the exponent up to a factor four. The sum weighted by $q^{2c+O_{k_0}(1+j_0)}$ fits (2).

In the rectangular case with $S\ker R=0$ and $j_0\ge1$, the inclusion alone costs $(t+j_0)c$ tests, in addition to the $j_0(t+j_0)$ rank loss. Since $t\ge1$, this pays $q^{c+d+O_{k_0}(1+j_0)}$ up to a factor $q^{O_{k_0}(1+t)}$.

Finally, if $S\ker R=0$ and $j_0=0$, both matrices factor through the common quotient by $\ker R$ of dimension $c$. The first induced map $\bar R$ is an isomorphism. Use the covectors
$$
               (\bar S\bar R^{-1})^i R,\qquad 0\le i<k_0 .
$$
The ordered family transforms exactly like $R$. At fixed $R$ conditional on $S\ker R=0$, the endomorphism $\bar S\bar R^{-1}$ is uniform, so dependence costs $q^{-\Omega_{k_0}(c^2)}$ as before. The default is affordable. All the estimates for (2) can finally be conditioned on the two original draws being linearly independent at cost at most four.

Before trying a target construction check the invariants determining the source budget and interrupt at that budget, with the same padding of enumerations. An incompatible target need not admit a valid list, and rejection after reaching the bound is safe by equivariance. This finishes the proof. The scans can be regenerated by index or by polynomial-depth loops. Since the number of ordered kernel pairs for §3 can be exponential in $\log q$, the budget race there may instead run all pairs in sequence with successively doubled common budgets, finishing the first round admitting any completed pair. Retain every completed pair from that round as a family by rescanning. The budget predicates depend only on the invariant dimension and success tests. The geometric sum of costs and number of passes can be absorbed in (2) up to a polynomial. This ensures polynomial working space without storing a list of partial computations. $\square$

## 6. Boundary of the argument

A single excess column leaves just one kernel covector on the full-row-rank event. A [separate construction](OneColumn.md) treats this case. The first line of the theorem also has exponential cost in $e$ if the excess is large. The proof is informal and calls for independent review, especially the integration over presentations in §3 and the weighted singular events in §§4–5.
