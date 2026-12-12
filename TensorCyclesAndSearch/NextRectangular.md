# Pointed recovery in width one above square

**Research draft.** Write $A:X\times Y\times Z\to k=\mathbb F_q$ with dimensions $m,n,n$, and $M_x:Y\to Z^*$ for contraction.

**Theorem.** For $m=n+1$, deterministic search can recognize a source class of probability at least $1-q^{-n/2+O(\sqrt n)}$ and recover a witness for each possible determinant triple against every target, in $q^{n/2+O(\sqrt n)}\operatorname{poly}(n,\log q)$ time. Moreover for fixed $q$ and $m=n+\delta$ with $1\le\delta=o(n)$, a total deterministic algorithm lists all isomorphisms with
$$
 \mathbb E_A\max_{A'\simeq A,\,B} T(A',B)
       \le q^{m/2+O_q(\sqrt n+\delta)}.
$$
Here the original source is uniform and isomorphisms act independently in the three modes.

This fills the recognition gap in [Rectangular pencils](../ExactAverageTensorSearch/Rectangular.md) and extends [Exact average time](../ExactAverageTensorSearch/ExactAverage.md). At excess one an alternating kernel walk can immediately be forced back to its starting point. We use the two neighboring kernels together.

## 1. Pointed records

Until §5 take $m=n+1$. Fix a line in $X$, represented by $x$. We construct equivariant lists as in §1 of Rectangular pencils, with fixed-line failure $q^{-n+O(\sqrt n)}$ and cost $q^{O(\sqrt n)}\operatorname{poly}(n,\log q)$. Use that section directly for invertible anchors. Throughout try all scalar representatives of marked lines, cap kernel enumerations at $\lceil 3\sqrt n\rceil$ dimensions, and require injective slice maps in all modes. Violations anywhere cost $q^{-2n}$ or less for large $n$ by the Gaussian kernel bound and a union over lines. Indeed a random map from dimension $a$ to $b$ kills some $s$-space with probability at most $4q^{-s(b-a+s)}$. We use the Gaussian coefficient bound $4q^{s(a-s)}$ throughout.

Our singular records give ordered bases in all modes. Two bases suffice since the third space embeds in a coordinate space via contraction and can use the reduced row echelon basis of its image. Keep the tensor entries in those bases. All branch choices below are enumerated or determined by the marked data. For generation by operators, process an ordered queue retaining the first linearly independent vectors and applying the operators in order to retained vectors. No basis-dependent choices enter that rule.

Here is a useful test with $r=16$ marked square matrices of side $a$ between two spaces. Look for an invertible combination $D$ of the first two of the form $M_1+tM_2$ over a fixed extension of size greater than $a$, trying each $t$. Also allow any specified auxiliary pencil below. A nonzero determinant polynomial suffices. Use the base-field coefficient matrices of $D^{-1}M_i$ in a fixed extension basis as operators starting at a marked nonzero domain vector. If the queue fails to span, there are proper nonzero equal-dimensional spaces $U,V$ with $M_i U\subset V$ for all $i$ provided $D$ is in the extension span of the tested family. Indeed the combined images span dimension at most $\dim U$ over the extension, hence over $k$. If the queue spans, the images span the range too. Extension construction and evaluation cost only polynomial factors in $a,q$ by elementary enumeration.

For independent random matrices, the pencil fails with probability $q^{-a+O(1+\log_q a)}$ by the unrestricted pencil count of Rectangular pencils §3. The simultaneous subspace condition costs at most
$$
 16\sum_{s=1}^{a-1}q^{-(r-2)s(a-s)}
$$
by counting pairs. Conditioning on boundedly many zero entries changes these estimates only by constant powers of $q$.

## 2. A deficient neighbor

Suppose $M_xy=0$ for $y\ne0$ and $A(-,y,-)$ has kernel in $X$ containing a second independent $x'$. Include also the transposed case. Enumerate these choices and form a chain in $Z$ of length $L=3r+2$,
$$
 M_x^{\mathsf T}z_0=0,\qquad
 M_x^{\mathsf T}z_{i+1}=M_{x'}^{\mathsf T}z_i\quad (0\le i<L-1).
$$
Require independent $z_0,\ldots,z_{L-1}$. Enumerate the affine solution fibers with the same cap. A chain without independence and with $z_0\ne0$ always exists. The polynomial matrix $M_x^{\mathsf T}-t M_{x'}^{\mathsf T}$ has image in $y^\perp$ and thus a nonzero polynomial kernel vector after clearing denominators. Divide out the common power of $t$ and take coefficients, padding with zeros.

Fix $x,y,x'$ in advance. The two vanishing contractions cost $2n$ equations against at most $q^{2n+1}$ choices of $y,x'$. Given these constraints, a specified independent prefix of $j$ vertices costs $j(n-1)$ equations. In bases extending the vertices the columns of both transposed maps are independent uniform vectors in $y^\perp$, with the indicated equalities imposed. A dependent next vector costs another $n-1$ equations using the fresh last column of the second map, against at most $q^j$ choices. Summing over prefixes, whose count is at most $q^{nj}$, costs $q^{-n+O(1)}$.

For a full chain form $r$ maps $X\to Y^*\oplus k$ by
$$
 u\mapsto (A(u,-,z_i),A(u,y,z_{i+2})),\qquad i=1,4,\ldots,3r-2.
$$
Conditionally these are independent uniform square matrices subject only to the four zeros on columns $x,x'$ in the $y$ and extra rows. Indeed their two special columns above the extra row use disjoint pairs of the independent common values along the chain. All remaining columns use unrestricted entries. The square test from $x$ therefore works except at cost $q^{-n+O(1+\log_q n)}$, including the chain union bound. It gives bases of $X$ and, by projection of the range basis and independent selection, of $Y^*$.

## 3. Higher corank

We can now assume that every kernel neighbor has full rank. If the corank is at least two choose independent kernel vectors $y_1,y_2$ and independent transpose-kernel vectors $z_1,z_2$. Put $E=X/kx$. The maps
$$
 L_i:Z\to E^*,\quad v\mapsto A(-,y_i,v),
 \qquad N_j:Y\to E^*,\quad u\mapsto A(-,u,z_j)
$$
are invertible. The four values $p_{ij}=L_i z_j=N_j y_i$ seed a queue for $L_2L_1^{-1},N_2N_1^{-1}$. A full queue gives bases of $Y,Z$ by pullback.

For fixed neighbors the kernel constraints cost $4n-4$ equations against at most $q^{4n}$ choices. The four values are independent uniform, and dependence costs $q^{-n+O(1)}$. Given independent values and invertibility, the operators are independent uniform invertible subject to their two specified images each. Indeed the four maps have independent remaining columns and we can fix $L_1,N_1$ first. A common invariant $s$-space containing the four values costs at most $O(1)q^{-2(s-2)(n-s)}$ per space by unrestricted random columns followed by conditioning on invertibility. There are at most $4q^{(s-4)(n-s)}$ such spaces. Summing for $4\le s<n$ proves the required bound.

## 4. Full neighbors at corank one

Take nonzero $y,z$ in the two kernels with $L,N$ as in §3 invertible. Write $p=Lz=Ny$, $U=\ker p\subset E$, $a=n-1$. Both $Y/ky$ and $Z/kz$ are now identified with $U^*$ by restriction. The slice at $x$ gives a nonsingular tensor $B\in U\otimes U$. Choose arbitrary linear sections lifting $U$ to $X$ and the two copies of $U^*$ to $Y,Z$. Restricting along these sections gives $T:U\to U\otimes U$. Changing sections changes $T(w)$ by
$$
                \gamma(w) B+u\otimes w+w\otimes v
                \tag{1}
$$
for some $\gamma\in U^*$ and $u,v\in U$. Terms from two simultaneous changes vanish by the kernel conditions and $p(w)=0$.

At fixed neighbors the kernel constraints cost $2n-1$ equations against $q^{2n}$ choices. Given the neighbor maps, $B$ conditional on corank one is uniform nonsingular and $T$ is independently uniform for sections fixed from the neighbor data. Indeed the block on complements of $kx,ky,kz$ supplies a uniform tensor even on restricting the first variable to $U$.

### Intrinsic contractions

Put $R=B^{-1}$, $S=R^{-1}R^{\mathsf T}$, $H=S+S^{-1}$. Here $R$ is a bilinear form on $U$. Since $S^{\mathsf T}RS=R$, $H$ is self-adjoint for both $R$ and $R^{\mathsf T}$. Except with probability $q^{-\Omega(n^2)}$ the symmetric forms
$$
           (R+R^{\mathsf T})H^j,\qquad 0\le j\le 2r+1
           \tag{2}
$$
are linearly independent even in characteristic two.

Indeed dependence gives a nonzero annihilating polynomial of bounded degree for $S$ by clearing negative powers in $(1+S)f(S+S^{-1})=0$. The top Laurent term cannot cancel. Some irreducible polynomial of degree $e=O(1)$ thus has kernel of dimension $d=\Omega(n)$ on $S$, by subadditivity of nullity under products. On that kernel $S$ is a direct sum of $d/e$ copies of a simple operator. There are at most $4q^{d(a-d)}$ choices of subspace and $O(1)q^{d^2-d^2/e}$ choices of restriction by conjugation since its centralizer contains $\mathrm{GL}_{d/e}(q^e)$. The polynomial has $q^{O(1)}$ choices.

For a specified restriction $J$, the equation $R^{\mathsf T}=RS$ on this subspace forces one off-diagonal block from the other in adapted bases, costing $d(a-d)$ equations. In the internal block $C$ it says $C^{\mathsf T}=CJ$. Diagonalize $J$ over a splitting field, transforming $C$ by congruence. Then $C_{ji}=\lambda_j C_{ij}$, permitting only reciprocal eigenvalue pairs. There are at most $d^2/e$ ordered such pairs since each eigenvalue has multiplicity $d/e$. The solution dimension is at most $d^2/(2e)+d$ by identifying opposite entries. Scalar extension preserves dimension. Hence the net cost is at least $d^2/(2e)-d$ in the exponent up to constant factors for conditioning on invertibility. This proves (2).

Choose a nonzero polynomial $f$ of degree at most $r+1$ satisfying
$$
     b_j=(R+R^{\mathsf T}) f(H)H^j,\qquad
     \langle b_j,B\rangle=0,\quad 0\le j\le r
$$
where brackets denote contraction. There are $r+1$ equations on $r+2$ coefficients. Use the first solution in fixed coefficient order excluding zero. By (2) the $b_j$ are independent by polynomial multiplication. Put $c_j(w)=\langle b_j,T(w)\rangle$. The covectors
$$
                   d_j=c_j-c_0\circ H^j,\qquad 1\le j\le r
$$
are independent of all section choices. Indeed the shift in $c_j(w)$ is $b_0(H^jw,u+v)$ by symmetry and self-adjointness. For uniform $T$ all $c_j$ are independent uniform and hence so are the $d_j$. Except at cost $q^{-n+O(1)}$ the vectors $w_j=R^{-1}d_j$ are independent. Lift them to $X$ by trying all $q^r$ choices of representatives.

### Generation after conditioning

Fix all $c_j$. The blocks $T(w_j)$ are independent uniform subject to $r+1$ linear equations per block, since the $w_j$ are now fixed independent vectors. Analyze just the lifts supplied by the sections. In bases starting at $y,z$ the slices with $Y$ as rows and $Z$ as columns are
$$
         K_j=\begin{pmatrix}0&w_j^{\mathsf T}\\ w_j&T(w_j)\end{pmatrix},
         \qquad K_0=\begin{pmatrix}0&0\\ 0&B\end{pmatrix}.
$$
Use their transposes as maps starting at $y$ in the square test, including $K_0^{\mathsf T}$ in the family.

The pencil $K_1+tK_0$ is regular except at cost $q^{-n+O(1+\log_q n)}$. First discard the bounded number of equations on $T(w_1)$. For $F=B^{-1}T(w_1)$, $v=B^{-1}w_1$, singularity over $k(t)$ implies $w_1^{\mathsf T}(F+tI)^{-1}v=0$ by the Schur complement. Expanding at infinity gives an invariant space containing $v$ inside the hyperplane cut out by $w_1^{\mathsf T}$. For dimension $s$ the choices number at most $4q^{(s-1)(a-1-s)}$ against $s(a-s)$ equations, leaving $a-1$ in the exponent. Summation and restoring the bounded conditioning suffice.

If generation fails, the domain subspace in §1 contains $y$, so the range contains its $r$ independent images. For dimension $r\le s\le n-2$ each random block pays at least $(s-1)(n-1-s)$ equations by projecting the domain modulo $y$ and the available range $z^\perp$ modulo the range subspace. For $s=n-1$ that subspace cannot equal $z^\perp$, because the domain would be annihilated by all $r$ independent first-column functionals. Thus at this endpoint each pays $n-2$ equations. These costs against $2s(n-s)$ in the count of pairs suffice since in the interior $(s-1)(n-1-s)\ge s(n-s)/4$. Bounded conditioning costs only $q^{O(1)}$. This finishes the fixed-line proof.

## 5. Recognition and first stage

Use coordinate subspaces of dimensions $\lceil m/2\rceil$ and $m+1-\lceil m/2\rceil$. Require a record at each projective point of the first. Every isomorphism carries at least one such line into the second, hence transports an enumerated occurrence to another tried occurrence. The union bound gives the stated rejection probability. For singular records sort by entries, storing one occurrence per determinant label of its three bases within each record. Ratios recover every attainable determinant triple. For invertible records use §1 of Rectangular pencils including the two scalar parameters. The convention $P M_x=M'_{f x}Q$ gives maps $(f,Q,P^{-\mathsf T})$.

For listing retain all occurrences. As in Exact average time §2, matched pairs cost at most $q^{m/2+O(\sqrt n+\delta)}(1+|\mathrm{Aut}(A)|)$ up to polynomial factors, since for a given source occurrence and transporter the target line is forced. For $\delta\ge2$ use the pointed test of Rectangular pencils §4. The expected stabilizer size stays bounded for fixed $q$ since maximum geometric eigenvalue defect $s>0$ costs at least $sn^2$ equations by triangularizing the other two factors, against at most $(s+1)^3 q^{3+6ms}$ choices by factoring scalar differences when the largest eigenspace exceeds half the dimension and trivial counting otherwise.

For adversarial presentations use the disjoint graphs of Exact average time §6 with dimension $\lfloor m/2\rfloor$ in the first mode. The expected number of uncovered points in the whole space is $q^{O_q(\sqrt n+\delta)}$, invariant under changes of bases. Each failed graph requires its own uncovered point. Thus the expected first-stage cost obeys the assertion and the chance of exhausting all graphs is at most $q^{-m/2+O_q(\sqrt n+\delta)}$.

## 6. An exponentially reliable second stage

Take $D=32$ and raise all kernel caps to $\delta+\lceil\sqrt{(2D+4)n}\rceil$. Over all modes and lines the probability these caps can matter is at most $q^{-2Dn}$ for large $n$, by §1. Noninjectivity of any slice map costs still less. We prove that except with probability $q^{-Dn}$ there is at least one successful singular record, using §2 for excess one and Rectangular pencils §4 for larger excess.

**Root supply.** For $\delta\ge2$ use the singular-block lemma of Exact average time §3 to get at least $60D$ independent singular roots in $X$ from disjoint constant-size coordinate blocks, with failure at most $q^{-2Dn}$. Apply it to the first $n$ coordinates with parameter $15D$. For $\delta=1$ instead obtain at least $4D$ independent roots $y$ in $Y$ for which $A(-,y,-)$ has rank less than $n$.

For this last assertion use a block of $b$ coordinates and one representative of each of its $l=(q^b-1)/(q-1)$ lines. Expose the first $n-1$ rows of the resulting $n$ by $n+1$ matrices. If any has deficient row rank the block already succeeds. Otherwise all kernels are planes. Except at cost $q^{-n+O_{q,b}(1)}$ their sum is direct. Indeed at a first dependence choose one nonzero vector from each participating plane in a minimal relation. The preceding vectors are independent and the last in their span. The tensors of these vectors with their respective root labels are independent, since a nonzero coefficient in the dependence would otherwise require proportional labels. Thus for $j$ participating planes the kernel equations cost $(n-1)j$ against at most $q^{(n+1)(j-1)+O_{q,b}(1)}$ choices. Given directness, last-row restrictions to these planes are independent uniform, so block failure is at most $(1-q^{-2})^l+q^{-n+O_{q,b}(1)}$. Choose fixed $b$ large enough to make this at most $q^{-4Db}$ for large $n$. Disjoint blocks are independent, so fewer than $4D$ successes cost at most $q^{-2Dn}$ by the binomial bound.

**Path counting.** In either case follow $4D$ attempts in sequence for counting only. Choose each root outside the span of all previously marked vertices of its own mode. For the large-mode walks at most thirteen such vertices per path are used, so the supply suffices. The root choices taken from the blocks cost only $q^{O_{q,D}(\log n)}$ in the union bound. Do not condition on their selection.

For excess one choose two independent $x,x'$ killed at $y$, then the chain of §2, using a polynomial kernel vector there. For larger excess follow the thirteen-vertex walk of Rectangular pencils §4, always avoiding the incoming line on a return to $X$. In either procedure stop on the first non-root vertex in the span of previously marked vertices of its own mode, including earlier paths. Retain its final equation. Full paths are among the choices tried by the algorithm outside the cap exception.

For fixed data, $j$ non-root vertices, including dependent endpoints, cost at least $nj-O_D(1)$ equations. Here are details ensuring independence despite possible early stops. For each mode pair restrict the contraction equations to a complement of all marked vectors in the third mode. Different pairs then use disjoint entry blocks. Within each pair the coefficient tensors are independent:

* In the alternating walk an outward step from $X$ uses a fresh $X$ vector for that pair, since its arrival if present involved the other small mode. A return uses a fresh small vector appearing only on its incoming edge so far. Its new large vector is independent of the incoming one even at a dependent stop.
* In excess one the two starting equations use a fresh $y$ and independent $x,x'$. For the chain the tensors are $x\otimes z_0$ and $x\otimes z_{i+1}-x'\otimes z_i$. At a first dependent endpoint the previous $z_i$ are independent, so the $x'$ components certify independence of all differences, and $z_0$ is nonzero. Both $x,x'$ are fresh relative to earlier paths whenever a chain starts.

Thus if $h$ paths stop by dependence, the count of vertex choices beyond the roots is at most $q^{m(j-h)+O_D(1)}$. The number $j$ is bounded in terms of $D$ only. The case $h\ge2D$ costs $q^{-2Dn+O_{q,D}(\delta+\log n)}$.

Otherwise retain only $2D$ full paths and forget all other constraints. All retained vertices are jointly independent within each mode. In adapted bases, for excess one each path's matrix test uses its own disjoint $Z$ slices. The chain equations are confined to these slices, and other paths' starting equations only prescribe boundedly many further entries there. Those entries are unrestricted under the path's own equations since the other paths have distinct $X$ coordinates. Conditional on all retained equations the tests are therefore independent, each failing with probability at most $q^{-n+O_{q,D}(\log n)}$ by §2. For larger excess each path instead uses its own disjoint $X$ slices and all edge equations are confined to those slices. The same bound follows directly from Rectangular pencils §§3–4 for a fixed scaling. Completing bases needs only injectivity handled above. Multiplication and the vertex count with $h=0$ bound joint failure by $q^{-2Dn+O_{q,D}(\delta+\log n)}$. This proves the claimed second-stage estimate.

## 7. Completion

After graph exhaustion search every source line until one raised-cap singular occurrence is found. Match this fixed occurrence against all target lines and verify every triple. The cost $q^{m+O_q(\sqrt n+\delta)}$ is paid only on graph exhaustion. Absence of such an occurrence is invariant under all basis changes, so §6 controls the probability of reaching the last stage even in the worst presentation.

Finally use Exact average time §§5–6 with twelve independent $X$ labels minimizing the dimension of the simultaneous endomorphism space $E$ of their slices. The minimum is invariant. The second moment of $|E|$ is bounded by the same constant as there, by comparison with twelve originally sampled coordinate slices of side $n$. Enumerate the images of the twelve labels, skipping intertwiner spaces of dimension different from $\dim E$, as an invertible pair would identify the two spaces. Enumerate retained solutions and complete the label map by linear equations. Require equal pencil kernel dimensions $l$ on the two sides. This costs at most a polynomial times $q^{12m}|E|q^{ml}$ including tuple selection. At $l=0$ Cauchy–Schwarz gives expected cost at most a polynomial times $O_q(1)q^{12m-16n}$. For $l>0$ the same inequality gives at most a polynomial times
$$
            O_q(1)\sum_{l=1}^m q^{12m+ml+(l(m-l)-n^2l)/2}
$$
by the Gaussian kernel bound. Both are negligible. Bounded dimensions permit exhaustive search. This proves the theorem, also for uniform $m$-spaces of matrices given in adversarial bases by conditioning the original pencil on injectivity.
