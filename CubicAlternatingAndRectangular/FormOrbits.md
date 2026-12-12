# Cubic and alternating forms via Frobenius orbits of twelve marked lines

**Research draft.** Let $V=k^n$ over $k=\mathbb F_q$ in standard field coordinates. Consider either homogeneous cubic polynomials on $V$ or alternating trilinear forms on $V$. The equivalence action is by **one** invertible linear change of variables. Equality of polynomials means equality of coefficients.

**Theorem.** In either problem there is a deterministic source test, invariant under all changes of bases over $k$, with decline probability $O(1/\log n)$ on the uniform distribution. On acceptance, against every target, one can list all changes of variables carrying the source to the target. On a further invariant class with the same decline bound one can also compute a canonical representative. The test and comparison cost
$$
                         2^{O(n)}q^{O(1)}
$$
bit operations with absolute constants. Decision on the accepted class takes $2^{O(n)}\operatorname{poly}(\log q)$ bit operations. The estimates are uniform in the field, including characteristics two and three. In particular for **every** $q=q(n)\to\infty$ this is $q^{o(n)}$ on a recognizable class of probability tending to one.

This gives growing-field analogues of the cubic and alternating questions in [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). Their asymptotic convention fixes $q$. The exponential bound here does not settle that case. Nor does a bound on the decline probability give a mean bound for a total algorithm. For earlier average-case algorithms see [Grochow, Qiao and Tang](https://arxiv.org/abs/2012.01085).

We use the extension-field idea of [six-cycle orbits](../TensorOrbitsAndMinRank/CycleRefinements.md). Here a single space replaces the three independent modes. Tensor entries now have symmetries, and the alternating case needs extra scalar equations to obtain isolated points.

## 1. The random tensors used in the proof

For a cubic $f$ use the symmetric trilinear form $A$ obtained by taking the coefficient of $uvw$ in $f(ux+vy+wz)$. This construction commutes with change of variables. In a coordinate basis the coefficients corresponding to three distinct indices, a double index and a triple index are respectively the corresponding polynomial coefficients multiplied by $1,2,6$. Thus we need just the following two laws.

* **Symmetric case.** The entries on unordered triples with repetitions allowed are independent uniform, except that in characteristic three the all-equal entries are zero.
* **Alternating case.** The entries on three distinct indices in increasing order are independent uniform. Extend by antisymmetry and zero on repeats. This includes the polarization of a uniform cubic in characteristic two.

For either cubic law the algorithm checks the original polynomial on all recovered maps. This is essential when polarization loses coefficients. We will in fact prove the same result for the indicated trilinear laws themselves. The conventions on entries persist in every basis, since the spaces of forms are invariant, including the characteristic-three condition $A(x,x,x)=0$.

## 2. The configuration and its incidence count

Use indices modulo $l=12$ and independent projective points with representatives $e_0,\ldots,e_{11}$ over the algebraic closure $K$. Require
$$
                         A(e_i,e_{i+1},-)=0
                         \qquad(0\le i<l).
                         \tag{1}
$$
Only in the alternating case, impose also the twenty-four equations
$$
          A(e_i,e_{i+2},e_{i+4})=A(e_i,e_{i+3},e_{i+6})=0
                         \qquad(0\le i<l).
                         \tag{2}
$$
These are twenty-four different unordered triples, containing no edge of the cycle, invariant as a set under rotations and reflections. Their cyclic gaps are $2,2,8$ or $3,3,6$.

For a fixed tuple extend the points to a basis. In the symmetric case (1) prescribes $ln-l$ independent entries, since neighboring edges share one triple and there are no triangles. No all-equal entry occurs. In the alternating case (1) prescribes $l(n-2)-l$ entries, since testing at either endpoint is automatic. Equation (2) brings the total in both cases to $l(n-1)$, the number of projective variables.

Use $F$ for $q$-power Frobenius. Take
$$
         u=\lceil20\log_2 n\rceil,\qquad v=\lfloor n^{1/4}\rfloor .
$$
Below a fixed threshold one may decline. For $u\le m\le v$ take a tuple over $E=\mathbb F_{q^m}$ and its $m$ conjugates. Require all $s=lm$ lines to be independent. Choose representatives of the initial tuple in $E$ and propagate by Frobenius. We count orbits of cycles up to rotation and reflection. The independence requirement ensures each such orbit has $2lm$ descriptions, accounting for the starting conjugate and the dihedral ordering.

In the single and joint estimates below, suppose one or two such orbits have $p$ jointly independent marked lines altogether. In a basis beginning with these lines and completed by rational vectors, the joint incidence probability is $q^{-p(n-1)}$. The assigned zero entries are disjoint between cycles. Although entries need not be independent over $k$ in the marked basis, the **rank** over $K$ of the full stable system is its cost over $k$. In ground coordinates the reduced row echelon form of a Frobenius-stable row space is rational. The same descent applies to all additional stable linear constraints below. The marked span is defined over $k$, since expanding an extension vector in a $k$-basis of its field produces coefficient columns with the same span as its conjugate columns, by invertibility of the matrix of embeddings.

## 3. Simplicity

Condition on all the stated independent incidences. We estimate the chance an individual cycle is not a simple point of (1) and, where applicable, (2) in the projective variables. A nonzero tangent solution can be chosen over $E$ by matrix rank. Write its variations $t_i$ modulo $e_i$, fixing the coordinate at $e_i$ to zero in the marked basis. This choice respects $F^m$, which fixes the marked vectors of the cycle and permutes the other marked lines. Take the conjugate variations on every conjugate cycle in this orbit.

Use $r=n-p$ external coordinates complementary to the joint marked span and write $u_i$ for the external part of each variation, suppressing the conjugate index. The differentiated edges are
$$
                   A(t_i,e_{i+1},-)+A(e_i,t_{i+1},-)=0 .
                   \tag{3}
$$
When tested externally, their two-external terms use independent free blocks over $K$, one symmetric or alternating bilinear matrix $R_i$ at each marked vertex. A left relation on these terms with test vectors $w_i$ at edges must satisfy at each vertex
$$
                 w_i * u_{i+1} \ \pm\ w_{i-1} * u_{i-1}=0 .
                 \tag{4}
$$
Here $*$ is ordinary degree-two multiplication in the symmetric algebra, or exterior product in the alternating case. Signs depend only on ordering and do not affect the rank bounds. This follows by collecting the coefficients of the two evaluations of $R_i$ on its incident edges. The symmetric block has unrestricted diagonal since the marked index is different from the external ones.

### Independent external projections

Suppose the $s$ projections of the orbit are jointly independent. When both neighboring projections are independent, (4) forces $w_i$ into the span of $u_{i-1},u_{i+1}$. This follows by projecting one factor modulo their span, or immediately in a basis containing them. At the next vertex $w_i$ must belong to the disjoint span of $u_i,u_{i+2}$. Thus the external tests have rank $sr$.

Use the independent projections as part of an external basis to count the remaining tests. In the symmetric case a test at an endpoint of an edge uses the free coefficient with the other endpoint's variation and two copies of the tested endpoint. In the alternating case omit both endpoint tests. In both cases the two tests on adjacent edges involving the same three consecutive vertices coincide up to sign. Their shared coefficient uses the middle variation and the two outer vertices. Keep one copy. All other marked tests have free one-external entries. A one-external entry can recur only when it uses the same variation and the same pair of marked vertices, which on the two incident edges gives precisely the duplicate just removed. In (2) each differentiated triple gives fresh one-external entries, since none of its pairs is an edge. This gives the remaining $s(p-1)$ independent tests, using no two-external entries. In particular it also works with additional marked vertices from the other cycles.

The total rank is $s(n-1)$. The initial cycle has $q^{ml(n-1)}$ choices of variations including zero. Simultaneous nonzero $E$-scaling preserves the solution property, so this case costs at most $1/(q^m-1)$ in probability.

### Exceptional projections

We give the rank details for vanishing or dependent projections. On a single cycle let $b$ projections be nonzero. For an edge touching a nonzero projection keep its external tests. At a vertex with both neighboring projections nonzero and independent, (4) restricts each participating $w$ to a space of dimension at most two. If just one neighboring projection is nonzero, the corresponding $w$ lies in its span in the exterior case and is zero in the symmetric case. At a vertex with two nonzero proportional neighboring projections, either participating $w$ determines the other up to at most one scalar parameter, by (4).

If $b=l$ these rules give left nullity at most $O(l)$ when some pair of neighboring projections at a vertex is independent. Otherwise the nullity is at most $r+O(l)$ by propagation from one edge, but all projections of each parity are proportional. Across all conjugates this last pattern has at most $2m$ independent projection columns, saving at least $(l-2)mr$ parameters up to $O(p^2)$.

For $0<b<l$ let $g$ be the number of runs of nonzero projections. There are $b+g$ used edges. On each run the edges internal to the run have only $O(l)$ parameters together in a relation. At a run endpoint with a further active vertex inside the run, its equation (4) has just one nonzero neighbor and constrains the first internal edge. Propagate along the run. For the two boundary edges of each inactive gap, a gap of length at least two costs at most two parameters, by (4) at its inactive endpoints. At a single inactive vertex between independent projections the two boundary edges cost at most four parameters. Only a single inactive vertex between proportional projections can cost $r+O(1)$. Thus the rank is at least $br-O(l)$ per cycle, with at least $r$ extra up to $O(l)$ whenever some gap is long or has independent flanking projections. When all gaps are single with proportional flanks, there is a dependence among the active projections.

The conjugates repeat the pattern. Across all $m$ cycles the $bm$ active projections have at most $q^{bmr}$ choices, and a dependence brings this down to $q^{bmr-r+O(p^2)}$. Indeed convert the conjugate columns to ground coefficient columns as in §2 and use the count of matrices of deficient rank. The same argument gives the larger saving for the parity pattern above. The internal variation coordinates and all patterns cost only $q^{O(p^2)}$. Combining the ranks and counts, including the case $b=l$ with joint dependence, gives probability at most $q^{-n+O(p^2)}$.

If $b=0$, pick a nonzero internal variation and one marked coordinate in its support. There is an edge incident to the varying vertex for which the selected coordinate is neither its opposite endpoint nor a neighbor of that endpoint. Indeed the two closed neighborhoods of the two neighbors intersect just at the varying vertex in a twelve-cycle. Testing this edge externally gives $r$ fresh equations. The term varying the other endpoint cannot cancel the coefficient because each variation omits its own coordinate. This also costs at most $q^{-n+O(p^2)}$. These bounds finish the proof of simplicity with the claimed high conditional probability.

## 4. Pointed recovery

For the $s$ marked vectors of a single orbit let $M_i:V_K\to V_K^*$ denote the slices $A(e_i,-,-)$, now indexing the entire orbit. Write $S$ for their marked vector span in $V_K$. Require that the system
$$
               P M_i=M_i Q\quad\text{for all }i,\qquad Q S=0
               \tag{5}
$$
has only the zero solution with **ground** endomorphisms $P,Q$. Test this by expanding extension equations over $k$. In particular the joint images span $V_K^*$, since their sum is Frobenius-stable and a proper sum would admit a nonzero rational annihilating map.

### A sufficient condition

Require that for every two nonzero rational subspaces $U,W\subseteq V$ with $\dim U+\dim W\ge n$, the form on $S\times U_K\times W_K$ is not identically zero. Equivalently any nonzero rational $U$ mapped by all $M_i$ into the extension of a proper rational subspace $B\subset V^*$ must satisfy $\dim B>\dim U$. In (5), a nonzero $Q$ is singular. Apply the strict inequality to the kernel pair and the image pair of $(Q,P)$. The image pair rules out $P=0$, the kernel pair rules out invertible $P$, and otherwise the two strict inequalities contradict each other on addition. For $Q=0$ the sufficient condition gives joint spanning and $P=0$.

We bound the cost of violating this condition given the incidence of all $p$ marked vectors. Write $u_0=\dim U$ and $j=\dim W$, arranging $u_0\ge j$ by symmetry or antisymmetry. Thus $u_0\ge n/2$. For these dimensions there are at most
$$
                   16 q^{u_0(n-u_0)+j(n-j)}\le16q^{2u_0 j}
$$
choices of the rational pair by the Gaussian coefficient bound.

Let $D$ be the joint marked span of dimension $p$, and $t=\dim(W_K\cap D)$. The external projections of $U_K,W_K$ have dimensions $u'\ge u_0-p$ and $j-t$. For each of the $s$ marked slices, the two-external block pays at least $(u'-1)(j-t)/2$ equations. Indeed the product of two subspaces of dimensions $b_1,b_2$ in the symmetric or exterior square has dimension at least $(b_1-1)b_2/2$. In bases adapted to their intersection of dimension $z$, at most $z(z+1)/2$ products are lost, including the possible vanishing diagonal. These blocks are disjoint.

Next restrict the third argument to $W_K\cap D$. This uses no two-external blocks. The products of $S$ with $W_K\cap D$ have dimension at least $(s-1)t/2$ by the same count. Modulo the forbidden marked edge positions they lose at most $2t$ more. To see this, choose $t$ pivot coordinates for $W_K\cap D$ among the marked vertices. Any product combination of $S$ with this space projects to zero in the symmetric or exterior square of $D/(W_K\cap D)$. The remaining nonpivot marked vectors project to a basis of that quotient. Hence an element of the intersection with the edge span is determined by its edge coefficients touching pivot coordinates, at most $2t$. Equations (2) have no external entries and do not reduce this rank. Testing the products against the external projections of $U_K$ therefore adds at least $(s-5)t u'/2$ equations in the one-external blocks.

The total cost over $k$ is at least $(s-5)(u_0-p-1)j/2$, by Frobenius stability. For large $n$ this exceeds $2u_0j$ by at least $2n$ because $p\le2lv=o(n)$ and $s\ge lu$. Summing over dimensions proves failure probability at most $q^{-n}$. This proof handles the dependence between slices of a symmetric or alternating tensor.

### Comparing representatives

Give all marked vectors a fixed ordering by the initial ordered cycle followed by its successive conjugates. Normalize them relative to the first vector $x_0$. For each other $x$ choose vectors $y,z$ from two distinct conjugate cycles, both cycles different from those containing $x_0,x$. Take the first admissible pair in the ordering. Require both entries below nonzero, and replace
$$
                        x\ \longmapsto\ x\,\frac{A(x_0,y,z)}{A(x,y,z)} .
$$
Use the original representatives in all ratios. Both entries are free since they involve three distinct cycles. Their individual vanishing probabilities are $q^{-m}$, since their unordered triples have Frobenius orbit length $m$. Indeed the three positions within the twelve-cycle may be chosen pairwise distinct when the two original positions differ, by requiring the positions of $y,z$ to be distinct from each other and from both original positions. We impose this additional rule in choosing the first pair. Each triple then has three distinct positions, so a shift fixing it must fix each vertex. This also avoids any sign ambiguity from permuting alternating arguments. Require the normalization tests in every ordered description. The total conditional failure probability for this requirement is $O(s^2 q^{-m})$.

A rational transporter carries the normalized lists to one another up to one common extension scalar. Let $a_i,b_i$ denote normalized source and target vectors, $M_i,N_i$ their slices. Solve
$$
                P M_i=N_i Q,\qquad Q a_i=\lambda b_i\quad\text{for all }i,
                \tag{6}
$$
where $Q$ is a ground matrix, $P$ an extension matrix and $\lambda\in E$. These are linear equations over $k$. A transporter $Q_0$ taking the ordered lines to the indicated target lines gives a solution with $\lambda_0\ne0$ and $P_0=\lambda_0^{-1} Q_0^{-\mathsf T}$.

In this situation **all** solutions are ground multiples of that solution. Indeed $Q_0^{-1}Q$ acts on every marked line by $\lambda/\lambda_0$. The ratio belongs to $k$ since Frobenius permutes those lines and the operator is rational. Subtract this multiple of the transporter solution and compose on the left with $P_0^{-1},Q_0^{-1}$ in the respective equations. We obtain a solution of (5) with rational second matrix and possibly nonrational first matrix. The equations of (5) are unchanged by individually rescaling slices. With the original conjugate slices the family is stable, and joint spanning makes its first matrix unique given the second. Thus it too is rational by Frobenius, and (5) gives zero. This proves the assertion without enumeration of extension scalars.

## 5. Second moment

A good orbit satisfies independence, incidence, simplicity, (5), and all normalization tests. Let $W$ count good orbits and put
$$
                  H=\sum_{m=u}^v\frac1{2lm}.
$$
For an ordered description in degree $m$, the initial projective tuple has $\big((q^{mn}-1)/(q^m-1)\big)^l$ possibilities before independence. In a joint list of one or two orbits, the independence restriction loses a fraction $O(q^{-n+p})$ by exposing the ground coefficient columns before conditioning each extension vector to be nonzero. Multiplying by $q^{-p(n-1)}$ cancels the leading projective powers. Sections 3–4 and the count of descriptions therefore give
$$
           \mathbb EW=H(1+O(n^{-10})).
$$
For two orbits with independent joint lists the same count ignoring all tests after incidence gives contribution at most $H^2(1+O(n^{-10}))$. The diagonal contributes $\mathbb EW$.

It remains to count distinct orbits with joint rank $r_0<p$. Put $L$ for the joint marked span. In the symmetric or exterior square of $L$ let $z$ be the joint rank of all edge products. We claim
$$
                             z\ge r_0+1.
                             \tag{7}
$$
To prove this let the first orbit span $D_1$ and the second $D_2$, with dimensions $s_1,s_2$, and put $t=\dim(D_1\cap D_2)>0$. Each edge space has dimension $s_i$. Their intersection is contained in the corresponding square of $D_1\cap D_2$, as seen in an adapted basis. Project onto $t$ pivot coordinates of this intersection in the first marked basis. The projection is injective on the intersection and hence on its square. At most $t$ edges survive, with equality only if the pivot set is a union of whole twelve-cycles. This follows since each connected component is a cycle and a proper nonempty subset induces strictly fewer edges than vertices.

The pivots can always be chosen to touch **part** of a cycle when $0<t<s_1$, unless the intersection is itself the coordinate span of a union of whole cycles. Indeed, if a chosen pivot set is a union of whole cycles but there is any nonzero coordinate outside it, exchanging one pivot for that coordinate is possible by a nonzero minor. This breaks a whole cycle. A coordinate intersection made of whole cycles would be stable under Frobenius, which permutes the first orbit's cycles transitively, ruling out a nonempty proper union. The same argument applied to the second orbit handles $t<s_2$. Thus equality of the edge intersection dimension with $t$ requires identical spans and identical edge spaces.

To exclude that last possibility for distinct orbits, reconstruct the graph from its edge space $B$. For a line represented by $x$ in the marked span consider $\{y:x*y\in B\}$. In the symmetric case the diagonal positions force $y$ to vanish on the support of $x$ and its remaining support lies in the common neighborhood of that support. Dimension two therefore singles out precisely the coordinate lines, since distinct vertices have distinct two-element neighborhoods.

In the exterior case the coordinate lines give dimension three, including the line itself. For a support $I$ of size at least two, the ratios $y_i/x_i$ must agree along every nonedge inside $I$. Outside $I$ only common neighbors can occur. For two adjacent vertices there are two free ratios and no common neighbor. For two nonadjacent vertices there is one ratio and at most one common neighbor. For three or more vertices there is no common neighbor, and the graph of nonedges on $I$ has at most two components, since three would give a triangle in the original graph. Thus dimension three again singles out precisely the coordinate lines. In either case edge membership between recovered vertices recovers the cycles, which give one orbit modulo dihedral ordering. This proves (7).

For given joint rank $r_0$, there are at most $q^{nr_0+O(p^2)}$ choices of representatives by counting the ground coefficient columns. Test the joint edge span on a complement of $L$ chosen over $k$. These entries are unrestricted before imposing incidence, even in characteristic three. The conditions have rank $(n-r_0)z$ by disjoint marked and complementary coordinates. All systems used together are Frobenius-stable. Consequently the total contribution of these overlaps is at most $q^{-n+O(v^2)}$, absorbing the polynomial number of degrees and ranks. By Cauchy–Schwarz
$$
                       \Pr[W=0]\le O(1/H)=O(1/\log n).
$$

## 6. Algorithm

Use projective charts fixing a nonzero coordinate per vector and a nonzero $l$-row minor of their list. Test each edge at the complementary coordinate vectors and at all marked points. In the alternating case omit both endpoints of the edge. In both cases discard the test at the preceding point on each edge, since the preceding edge retains the duplicate. Include (2) in the alternating case. The remaining $l(n-1)$ equations are equivalent on the chart also for their differentials, and have degree at most three.

Apply [simple-root enumeration, §4](../TensorCyclesAndSearch/NextSelection.md) with fourth powers in place of cubes. For $D=l(n-1)$ variables and equations $P_i$, use $U_i^4=tP_i$. The pairwise coprime leading monomials give a basis of size $4^D$. Each reduction lowers degree, and multiplication tables use monomials of degree at most $3D+1$, still $2^{O(D)}$ in number. The lift of a simple root to $P_i=t^{-1}U_i^4$ works unchanged, including in characteristic two. The determinant, coefficient recovery and reduced-algebra splitting of that lemma thus cost $2^{O(n)}\operatorname{poly}(\log q)$ per chart. There are only polynomially many charts.

For each degree construct a common field $E$ and extract its rational points from the geometric lists by [the field and trace-splitting procedures in §6](../TensorOrbitsAndMinRank/CycleRefinements.md). These cost polynomial factors in $n,q$ and list size. Filter by $F^m$ before splitting over $E$. Check all chart conditions, independence of the conjugate lists, incidence, full differential rank, (5) and the normalization requirements. Accept precisely if some good orbit occurs. Choose one such ordered source cycle and try all good ordered target cycles of the same degree. Solve (6), retaining one-dimensional solution spaces over $k$ and testing every nonzero ground multiple of the resulting $Q$ for invertibility and equality of the original inputs. Remove duplicates. Every transporter maps the chosen ordered cycle to one tried on the target, and §4 gives completeness. This finishes the proof. $\square$

## 7. Decision without field enumeration

For decision alone use the finite reduced algebras from elimination, keeping all geometric points of all the filtered lists together. Equation (5) has trivial kernel over $K$ if and only if it has trivial kernel over $k$, since its unscaled family is Frobenius-stable. Thus for a matching pair we can instead solve (6) entirely over $K$. In the presence of a true transporter, subtracting $\lambda/\lambda_0$ times its solution and composing with its inverse leaves a geometric solution of (5). Hence (6) is one-dimensional over $K$ in this case.

Divide the candidate invertible $Q$ by its first nonzero entry, require its entries fixed by Frobenius and check that the original source equals the target pulled back along this matrix times some nonzero scalar $\gamma$. Use the original polynomial for the cubic problem. An accepted source is nonzero by the pointed test. Determine $\gamma$ from a nonzero coefficient. A realizing scalar exists precisely when
$$
                      \gamma^{(q-1)/\gcd(3,q-1)}=1,
$$
by cyclicity of the ground multiplicative group. This tests every possibility without extracting cube roots.

Use tensor products of the source and target algebras for pairs of geometric points. They are reduced by perfection. Each zero test splits a finite reduced algebra into the kernel and image of multiplication by the element, computed by linear algebra. These are complementary ideals, and inversion on the image permits ordinary elimination on each part. Splits partition geometric points. Dimensions and numbers of pairs remain at most $2^{O(n)}$, including the number of charts, and each Frobenius operation costs polynomially many multiplications in $\log q$. Nonemptiness of the successful parts decides equivalence in the stated time.

## 8. Canonical forms using a block matrix

There is an additional choice of basis giving canonical representatives in $2^{O(n)}q^{O(1)}$ time with the same $O(1/\log n)$ decline bound. The construction also works for alternating forms in odd dimension, where every individual alternating slice is singular.

### A regular block matrix

For one ordered cycle take the four marked slices at positions $0,3,6,9$ before any normalization. Write these as $M_0,M_3,M_6,M_9$. Consider
$$
                    D=\begin{pmatrix}
                         M_0&M_3\\
                         M_6&M_9
                       \end{pmatrix}:V_E^2\longrightarrow (V_E^*)^2.
$$
The closed neighborhoods of these four vertices are pairwise disjoint on a twelve-cycle. We claim that conditional on incidence in §2, including possible other independent marks as there, $D$ is singular with probability at most $O(q^{-m})+q^{-n+O(p^2)}$ for fixed compatible representatives.

For a kernel pair $(v,w)$ over $E$ impose the two vector equations and their conjugates. If the $2m$ external projections are independent, their coefficients in the two-external blocks give $2mr$ independent external tests. Indeed the two matrices in a row are independent in geometric coordinates, and the image of a nonzero vector under arbitrary alternating matrices is its annihilating hyperplane. Two independent vectors give distinct hyperplanes whose sum is the full space. Symmetric matrices already give the full space on any one nonzero vector. Distinct rows and conjugates use disjoint matrices.

For the marked tests in one copy write $a,b,c,d$ for the four marked basis vectors in order, and let $s_1,s_2$ be the marked test vectors in a row relation. Using the two external projections as distinct basis vectors, the relation requires both
$$
                a*s_1+c*s_2,\qquad b*s_1+d*s_2
$$
to belong to the forbidden edge span of the marked graph. Other copies use different external projections. The first expression confines $s_1$ to the closed neighborhood of $a$ together with $c$, since otherwise the corresponding product at $a$ is free and cannot cancel. The second confines it to the closed neighborhood of $b$ together with $d$. These sets are disjoint. The analogous argument gives $s_2=0$. The marked tests therefore add $2mp$ equations independent of the external tests. The total $2mn$ against the number of kernel pairs up to simultaneous extension scaling gives a bound of $1/(q^m-1)$.

If at least one external projection is nonzero but the joint list is dependent, there are at most $q^{2mr-r+O(p^2)}$ choices by the coefficient column argument. Every row still pays at least $r-1$ equations in its own two-external blocks, giving probability $q^{-n+O(p^2)}$. If both projections are zero the pair is internal. For a nonzero pair at least one of $a*v+b*w,c*v+d*w$ is outside the edge span by the same disjoint-neighborhood argument, now using columns. This costs at least $r$ equations against $q^{O(p^2)}$ choices. This proves the claim.

### An invariant generation test

After normalization as in §4, allow four separate scalar coefficients in the four blocks of $D$. Require that the determinant polynomial is nonzero. This condition is invariant under rescaling and has the preceding probability bound, since nonvanishing at one choice before normalization suffices. Construct a fixed model for $E$ and try a grid of $2n+1$ elements in each coefficient. This suffices since the degree is at most $2n$ and $q^m>2n$. Take the first invertible choice in a fixed order.

Begin with the normalized marked vectors in their given order. Apply to retained independent vectors, by an ordered queue, all maps formed by applying a marked slice $M_i$, placing the resulting covector in either component of $(V_E^*)^2$, applying $D^{-1}$, and projecting to either vector component. Retain the first independent outputs, testing all maps in fixed order. Require that the span becomes $V_E$.

To see why this succeeds, let $U$ be the generated space over $K$ and put $B=\sum_i M_i U$. We have $D(U^2)\subseteq B^2$ and $D^{-1}(B^2)\subseteq U^2$ by closure. Thus $\dim B=\dim U$. Moreover $U$ is independent of the particular invertible block matrix used, even allowing any blocks from the marked slice span. Indeed any such matrix $D'$ sends $U^2$ onto $B^2$ by dimensions, so the queue for $D'$ stays in $U$, and conversely. Individual slice rescalings do not affect this closure. The marked vector and slice spans are Frobenius-stable. The independence just proved therefore gives rational descent of $U,B$. The sufficient condition of §4 forces $U=V_K$. Queue computations over $E$ give the same dimension by extension of scalars.

Require the two extra tests for every ordered description. Their total additional conditional failure probability is $O(s q^{-m})+q^{-n+O(p^2)}$. The first-moment bound in §5 persists, and the same second-moment upper bound applies to this smaller set. This proves the decline estimate.

### Returning a ground representative

Under a rational transporter all normalized marked vectors scale together. The chosen block coefficients agree, since the determinant tests are invariant. All the queue maps commute with the transporter since the common scalar factor of the slices cancels that of the block inverse. The ordered basis matrix $P$ thus transports by rational left multiplication and an overall extension scalar.

Use [canonical descent of a basis, §6](../TensorOrbitsAndMinRank/CycleRefinements.md). Explicitly, projectively normalize $P^{-1}F(P)$, then multiply by a deterministically chosen scalar so that the product of its $m$ successive conjugates in order is the identity. Such a scalar is found by norm lifting as there. The resulting matrix $T$ depends only on the projective transition matrix. Choose the fixed row-reduced ground basis of the solution space $TF(v)=v$ in extension coordinates. Applying $P$ gives an ordered basis of a scalar multiple of $k^n$, by the norm-one property. Divide the resulting matrix by its first nonzero entry. The ground basis thus recovered transports up to one ground scalar.

For every successful ordered description, take every nonzero ground scalar multiple of this ground basis. Write the **original** polynomial or trilinear form in these bases and return the lexicographically least coefficient list in fixed ground coordinates. The set of lists is invariant, and each represents the original input. The norm and field procedures have polynomial cost in $n,q$. The grid and queue have polynomial cost per description. Thus the canonical representative satisfies the claimed bound. $\square$
