# Fixed incidence graphs over extension fields for rectangular tensor isomorphism

**Research draft.** Work with trilinear forms on distinguished spaces $X,Y,Z$ of dimensions $a\le b\le c$ over $k=\mathbb F_q$. A transporter from $A$ to $B$ is a triple of invertible linear maps over $k$ with $A(x,y,z)=B(fx,gy,hz)$.

**Theorem.** In the following formats there is a basis-invariant test declining on at most $O(1/\log L)$ of uniform sources as $L\to\infty$, uniformly over **all** prime powers $q$.

| Format | Growth parameter $L$ |
| --- | --- |
| $c\le a+b-2$ | $a$ |
| $c=a+b-1$ | $2a-b$ |
| $a=b=n$, $c=(d-1)n+\delta$, $2-\lfloor d^2/4\rfloor\le\delta\le2$ for fixed $d\ge3$ | $n$ |

The test, decision against an arbitrary target upon acceptance, and a finite-algebra description of all transporters take deterministic bit time
$$
                          2^{O(c)}\operatorname{poly}(\log q).
$$
Explicit listing takes $2^{O(c)}q^{O(1)}$. Constants may depend on $d$. In particular this covers the entire range $n\le c\le2n+2$ for $n,n,c$ tensors. For growing $q$ the explicit bound is $q^{o(c)}$. The fixed-field bound is exponential. A decline gives no decision.

The argument combines the [Frobenius orbit method](../TensorOrbitsAndMinRank/CycleRefinements.md) with four incidence patterns. Only a bounded number of vertices is needed in the quadratic equations. Their conjugates provide enough marked matrices for a linear comparison. The delicate cases are tight triangle margins and patterns that mark only two spaces.

## 1. Patterns, orbits and conventions

Write $\Delta=a+b-c$. Use one fixed labeled pattern $\Gamma$ for each format, choosing any applicable row in overlaps. An edge means that contraction against its two projective vertices vanishes identically in the third argument. Here are the choices.

* **A**, $\Delta\ge3$. Take one six-cycle in order $X,Y,Z,X,Y,Z$, as in [rectangular cycles](../TensorOrbitsAndMinRank/CycleExtension.md).
* **B**, $\Delta=2$. Take a single $XY$ edge as in [zero pairs](../TensorOrbitsAndMinRank/BoundaryTwo.md).
* **C**, $\Delta=1$. Take the two cycles of [the first boundary construction](../TensorOrbitsAndMinRank/BoundaryOne.md) with eight vertices in each mode. In each of the $XZ$ and $YZ$ graphs a cycle alternates between the two indicated spaces and runs through every marked vertex in them.
* **D**, the last row of the theorem. Use one of the fixed base graphs of [regular incidence graphs, §6](../TensorOrbitsAndMinRank/GraphAnchors.md). The graph is connected, bipartite, $d$-regular and twin-free, meaning distinct vertices on one side have distinct neighbor sets. There are $h$ vertices per side for a constant $h$. Left vertices belong to $X$ or $Y$, right vertices to $Z$. If $p_j$ counts the $X$ neighbors of right vertex $j$, then $\sum_j p_j(d-p_j)=(2-\delta)h$. For $\delta=2$ take the pure $X$ cyclic graph on $2d$ vertices per side with offsets $0,\ldots,d-1$. Two right vertices then have disjoint neighborhoods.

Each pattern has incidence rank $D_0=\sum_v(\dim V_v-1)$ on the tensor for fixed projective vertices independent within each mode, where $V_v$ is the mode of vertex $v$. This follows by counting coordinate lines of forced zeros in adapted bases. For A each adjacent-edge pair causes one duplication. B costs $c$. For C the cost is $16(a+b)-32$. For D the cost is $hdn-\sum_jp_j(d-p_j)$. In each case the projective equations also reduce on charts to $D_0$ quadratic or lower-degree equations, preserving differentials at solutions. For A keep $ZX$ in full, omit one $YZ$ component via its adjacent $X$ contraction and two $XY$ components via the two neighboring $Z$ contractions. For C and D keep $XZ$ in full and omit the components of the $YZ$ equations determined by contraction at the $X$ neighbors of each $Z$ point. Try every choice of the corresponding nonzero coordinate minors. B already has the right count.

Let $F$ be $q$-power Frobenius on an algebraic closure $K$. Use only split orbits of degrees
$$
           u=\lceil 30\log_2 L\rceil\le m\le v=\lfloor L^{1/4}\rfloor .
$$
Below a sufficiently large absolute cutoff, allowed to depend on the pattern, the test may decline. Choose the labeled tuple over $E_m=\mathbb F_{q^m}$ and require its $m$ conjugates together to be independent within each mode. In particular every line has exact degree $m$. Count configurations up to the $m$ shifts and the $g$ automorphisms of the labeled graph preserving modes, giving $gm$ descriptions per orbit. Conjugation acts transitively on the copies of the graph. For a bounded collection of orbits let $P$ denote the total number of marked vertices, so $P=O(L^{1/4})$.

We use two descent facts. The conjugates of a vector of degree $m$ have the same geometric span as its $m$ coefficient columns in a $k$-basis of $E_m$, by invertibility of the embedding matrix. A Frobenius-stable family of linear tests on $A$ costs its geometric rank in ground-field equations, since in ground coordinates the reduced row echelon form of their span is Frobenius-fixed. For independent lists one can use bases of marked representatives chosen compatibly with Frobenius and external vectors over $k$. Free tensor entries then have independent uniform values **per orbit of entries**, each in the field of that orbit degree. Indeed ground tensors are exactly the assignments fixed under the joint permutation of indices and field Frobenius. Edge conditions just kill entire orbits of entries. Different copies have no intersections of their forced lines. Thus one independent orbit costs $mD_0$ equations.

## 2. A scalar endomorphism test

Use the marked $X$ slices in A, B and C, and the marked $Z$ slices in D. Write them as maps $M_i$ from a space of dimension $l$ to one of dimension $r$, with $(l,r)=(b,c)$ or $(n,n)$ respectively. The range is the dual of the remaining space. In all cases $l\le r\le2l$. Require injectivity of the full pencil and that the only endomorphisms satisfying
$$
                          R M_i=M_i Q\quad\text{for all }i
                          \tag{1}
$$
over $K$ are simultaneous scalars. Use every marked slice in the given orbit. These tests are invariant under individual rescalings.

We bound failure conditioning only on the orbit's incidence and independence of its fixed vertices. Put $s$ equal to the number of slices used, a fixed positive multiple of $m$. Except for $O(P^2)$ further entries, each slice has prescribed zero rows and columns with each coordinate prescribed in at most a fixed number $D$ of slices, by the graph degrees. Consider rational subspaces $U,V$ of domain and range with $M_i U_K\subset V_K$ for all $i$. Except with probability $q^{-l+O(P^2)}$ we have
$$
                \dim V/r>\dim U/l\qquad(U\ne0,\ V\text{ proper}).
$$
Indeed put $t=\dim U,j=r-\dim V$. A violation requires $l-t\le lj/r$. There are at most $16q^{t(l-t)+j(r-j)}\le16q^{(l/r+r/l)tj}$ pairs. The cost before the extra entries is at least $(s-2D)tj$. To see this, project $U_K$ onto a set of $t$ pivot coordinates injectively. Its intersections with the killed column spaces have total dimension at most $Dt$ by counting those pivots. Apply the same argument to the annihilator of $V_K$ and the forced row spaces. After these losses the containment constraints on disjoint slices have the indicated rank by multiplication of available domain dimension and image codimension on each slice. These tests descend by §1. The extra prescribed entries lose $O(P^2)$ equations. Now $tj\ge l-1$ and $s\to\infty$, so summing over dimensions gives the bound.

The resulting strict inequality makes every nonzero rational solution of (1) invertible in both factors. Indeed $Q=0$ forces $R=0$ by joint spanning, and $R=0$ similarly forces $Q=0$ by the image pair. Otherwise the kernel and image pairs contradict the two strict inequalities upon addition if both maps are singular. If just $Q$ is singular, its kernel maps into zero, and if just $R$ is singular the image pair contradicts the inequality.

A nonscalar rational solution would therefore have an irreducible minimal polynomial of degree $e\ge2$ for the pair, since the algebra has no zero divisors. Both maps then define vector spaces over $\mathbb F_{q^e}$, and their intertwining space has ground dimension $lr/e$. Before conditioning, use a rational basis of the marked slice span in the label space. Its $s$ slices are independent uniform maps. Thus the probability of such a solution is at most $q^{l^2+r^2-slr/2}$ by counting all pairs. Conditioning costs only $mD_0=O(P l)$ in the exponent. Noninjectivity costs at most $q^{c-lr+mD_0}$. Both are negligible. Finally (1) descends as a linear system by §1. Its geometric dimension is its ground dimension. This proves the claimed scalar test except with probability $q^{-l+O(P^2)}$.

## 3. Simplicity and dependent pairs of orbits

Require the individual tuple to be simple, meaning its differential in the projective variables is injective. For a nonzero tangent solution take variations over $E_m$ and include their conjugates. In the compatible marked bases write each variation $t_i$ with zero coefficient at its vertex $e_i$, and denote by $u_i$ its external projection. An edge $ij$ gives
$$
                       A(t_i,e_j,-)+A(e_i,t_j,-)=0 .
                       \tag{2}
$$
The arguments are understood in mode order. Conditions from all conjugates descend. Count tuples up to one simultaneous $E_m^\times$ scaling on the initial copy, with conjugate scalings on the rest.

We show two estimates, with constants allowed to depend on the fixed graph.

1. Given incidence on an independent orbit, simplicity fails with probability $O(q^{-m})+q^{-L+O(P^2)}$.
2. For two fixed degrees in range, the total expected contribution of distinct orbit pairs with dependent combined lists to the count of simple incident pairs is at most $q^{-L+O(P^2)}+O(v^{C_0}q^{-u})$ for some constant $C_0$. In fact the polynomial factor in the last term is needed only in A, where one can take $C_0=6$.

For the first estimate, if the $u_i$ are independent in their modes, use them as part of external bases. The full differential tests cost $mD_0$ linear conditions on the free entries. In C and D retain all $XZ$ tests and the nonduplicated $YZ$ tests in marked coordinates. The terms varying $Z$ give distinct free entries $A(e_i,-,u_j)$ or $A(-,e_i,u_j)$, since a collision requires differently colored neighbors at the same $Z$ vertex and was removed. Other terms have marked $Z$ index. B has just one edge per copy and the same argument applies with $Y$ in place of $Z$. The independent case of A is detailed below. The $q^{mD_0}$ variation bound divided by $q^m-1$ gives the stated leading term.

Throughout, a projection list in a space of dimension $N$ of joint rank $w$ has at most $q^{Nw+O(P^2)}$ choices including internal parameters. Indeed conjugate columns change to ground coefficient columns. Choose a spanning sublist of those columns and specify the rest by coefficients. The same bound applies to joint vertex lists of two orbits even for different degrees. All ranks used below are computed geometrically.

### B. A single edge

If one variation has nonzero external projection, all conjugate edge coefficients are independent modulo the forced edges, by projecting to that external space and using independence of the marked partners. This costs $mc$ equations. If both variations are internal, a nonzero tuple gives an off-diagonal coefficient outside the original matching, costing $c$ equations against $q^{O(P^2)}$ choices. For the second estimate, simple pairs sharing a line must coincide because the kernel at either point is exactly its partner line, or there would be a tangent solution. Here and below we may restrict the pair estimate to simple orbits. For disjoint lines with joint ranks $w_X,w_Y$, the edge rank $z$ is at least both ranks and strictly greater than either deficient one. Choose independent first factors. A further edge in their span would, by contraction against a dual basis vector, force its second factor proportional to an earlier one. Exchange sides for the other bound. Thus for dependent lists the surplus is
$$
                       cz-aw_X-bw_Y\ge a-2z .
$$

### C and D. Regular bipartite graphs

In C treat the two bipartite graphs separately. In D the left factors are taken in $X\oplus Y$ with each vertex in its prescribed summand. For one bipartite graph of degree $D$ the coefficient tensors
$$
                           u_i\otimes e_j+e_i\otimes u_j
$$
on its edges have rank at least $D\max(w_1,w_2)$ where $w_1,w_2$ are the projection ranks on the two sides. Project onto either summand and choose vertices with independent projections. Each chosen vertex has $D$ independent marked neighbors. The same estimate for two orbits holds for the ordinary edge tensors $e_i\otimes e_j$ with the joint vertex ranks, choosing $D$ independent neighbors at each chosen vertex from its own copy.

These ranks contribute the missing-mode dimension per unit of rank, up to $O(P^2)$ total loss. Test against complements of all marks and external projections in that mode. The two colors use disjoint blocks, since a possible coincidence at the $Z$ argument would require a complementary coordinate in the very mode where the other test uses a marked vector or a projection. For (2) use just the coefficients in the two-external blocks. For the pair count use ordinary edge tensors tested off the marked spans.

In C with ranks $w_X,w_Y,w_Z$ the surplus before the $O(P^2)$ loss is at least
$$
        2b\max(w_X,w_Z)+2a\max(w_Y,w_Z)-aw_X-bw_Y-(a+b)w_Z.
$$
It is at least $2a-b=L$ unless the three ranks agree, since the two differences from $w_Z$ cost respectively at least $\min(a,2b-a)$ and $\min(b,2a-b)$ per unit. In D with left and right ranks $w_1,w_2$, the analogous surplus is at least
$$
             n(d\max(w_1,w_2)-w_1-(d-1)w_2)-O(P).
$$
It is at least $n-O(P)$ unless the ranks agree. In either case strictness in any edge rank bound adds at least $L$.

**Equality for tangents.** With equal ranks and equality in the edge bounds, projection of the coefficient span onto either summand is injective. Thus endpoints of every edge have simultaneously zero or nonzero projections. Connectivity and Frobenius transitivity force either all projections zero or all nonzero. In the latter case choose a basis among the projections on one side. Any further projection has nonzero coefficient at a basis vertex. Contracting the first summand with the corresponding dual functional shows that all its marked neighbors belong to the span of the neighbors of that basis vertex, because the basis vertices' edges already span the projected space. The neighbor sets would be identical, impossible by independence and absence of twins. This also works across copies with disjoint marked lists. Thus the lists are independent. In the all-zero case some internal variation has a coefficient at a different vertex in its mode. In an incident graph that vertex misses one neighbor of the original vertex by equal degree and absence of twins. Testing there externally gives at least $L-O(P)$ fresh equations, since the opposite variation cannot change the original index. This settles the tangent estimate.

**Equality for two orbits.** In each bipartite graph the neighbor span of any marked line has dimension exactly $D$, or extending the line to a vertex basis and counting its products would contradict edge rank equality. Choose a basis on the first side containing the whole first orbit's list. The edge space is the direct sum of each basis line tensored with its neighbor space. The neighbor spaces are distinct. Within one orbit this follows by independence and absence of twins. If a newly added basis vector had the same neighbor space as a first-orbit vector, its product with any of the latter's neighbors would belong to the edge span. That neighbor would then have $D+1$ independent partners **in the edge span**, its $D$ original partners and the new vector. Extending that neighbor to a vertex basis on its own side contradicts the rank equality. Every further first-side line has neighbor space contained in each of the neighbor spaces on its basis support, by dual contraction. Hence it is a basis line. Exchanging sides proves that all distinct lines are independent. Now a shared vertex forces identical neighbors, and by connectivity identical copies, hence identical orbits by conjugation. Without shared vertices the lists are independent. This completes C and D.

### A. Six-cycles near the triangle boundary

For one orbit put $s=2m$ marks per space, $N_i$ the mode dimension at a vertex indexed cyclically modulo six in its copy, and $r_i=N_i-s$. Test (2) externally on edges meeting an active vertex, meaning one with $u_i\ne0$. The coefficient at the two-external matrix of vertex $i$ in a left relation requires
$$
                 w_i\otimes u_{i+1}+u_{i-1}\otimes w_{i-1}=0 ,
$$
where $w_i$ tests edge $(i,i+1)$ and is zero on unused edges. A used edge thus has its $w_i$ confined to a space of dimension at most one by this or the next equation. The rank loss is at most $6m$.

If all are active with independent projections, the two equations place $w_i$ in the intersection of the spans of $u_{i-1},u_{i+2}$, giving full external rank. At marked tests, edge $i$ at $e_{i-1}$ duplicates edge $i-1$ at $e_{i+1}$, with a free entry involving $u_i$. Every other test away from the two neighboring tests has both one-external entries free. Repetition would require the same varying vertex and both its neighbors, precisely the duplication already counted. This adds $6m(s-1)$ equations giving full rank $mD_0$. If all projections vanish, any nonzero internal variation gives at least $a-s$ fresh equations on testing an incident edge externally, since the partner in that matching is unique.

For a mixed pattern, a maximal active run from $j$ through $j+t-1$ uses the edges starting at $j-1$ through $j+t-1$. Different runs use disjoint edges. Its surplus of external tests over active external parameters before rank loss is
$$
        \sum_{i=j-1}^{j+t-1} r_{i-1}-\sum_{i=j}^{j+t-1}r_i
                       =r_{j-2}+r_{j-1}-r_{j+t-1}.
$$
This is at least $a-s$ unless the run starts and ends in $Z$, and always at least $\Delta-s$. Thus one nonexceptional run suffices for an overall $a-O(P^2)$ surplus. Any dependence among active projections in one mode also saves at least $a-O(P^2)$ parameters by the rank count. This last argument covers the all-active dependent case as well.

If all runs start and end in $Z$, there are at least two inactive vertices in each gap. Any nonzero internal variation at an inactive vertex gives $a-s$ new equations on an unused incident edge tested externally, in the one-external blocks. Otherwise assume the active projections independent and all inactive variations zero. External tests then have full rank. On an edge with two active endpoints use the intersection argument above, and at an inactive endpoint the next vertex beyond it is inactive, forcing the test vector zero. For a run of length $t$ there are $(t+1)s$ marked tests, with one duplicate per active vertex and one vanishing test at each inactive end. All others after these omissions have distinct free one-external coefficients as in the all-active case. Subtracting $t(s-1)$ internal parameters leaves $s-2$ extra equations, hence exact surplus $\Delta-2$ per run. The active pattern is determined by a single six-cycle, with at most $2^6$ choices, and the simultaneous scalar saving is $q^m-1$ as above. This proves the tangent estimate.

For two distinct orbits, reorder the mode span dimensions as $p_1\ge p_2\ge p_3$ with corresponding ambient dimensions $N_1,N_2,N_3$. The ordinary edge ranks $z_{ij}$ satisfy $z_{ij}\ge\max(p_i,p_j)$ by choosing independent factors. Testing on complements in the remaining mode gives surplus at least
$$
              (N_2+N_3-N_1)(p_1-p_2)+N_3(p_2-p_3)-O(P^2).
$$
Any strict edge rank bound adds at least $a$. If all span dimensions are equal and every rank bound is tight, each matching is a matching on independent lists after removing repeated edges. Indeed a basis of first factors has independent partners, since the second span has the same dimension and all edges are spanned by these basis edges. The only rank-one lines in that span are the matched positions. Thus a shared line forces identical cycles and identical orbits, and otherwise the lists are independent.

It remains to treat $p_Z=r>p_X=p_Y=p$ with $z_{XY}=p$ and $z_{XZ}=z_{YZ}=r$. The $XY$ edges form a matching on independent lists as just proved. Each $Z$ line has a unique $X$ partner and a unique $Y$ partner, or extending this line to a vertex basis contradicts the corresponding rank bound. Group $Z$ lines by $X$ partner. The dimensions of their spans add to $z_{XZ}=r$ by independence of the distinct $X$ lines. Each partner occurs at most once per orbit, so each group has at most two distinct lines and is internally independent. Hence all distinct $Z$ lines are independent.

There must be a shared $X$ line, so the two degrees coincide, say $m$, by exact line degree. All repetitions are now between complete slot orbits, with a cyclic shift for each repeated slot. In particular $r-p\ge m$, and the number of repetition patterns is $O(m^6)$ by choosing for the six slots of one copy whether and where to repeat. For each pattern the number of choices is at most
$$
           (1-q^{-m})^{-6\cdot 2}q^{(a+b-2)p+(c-1)r}
$$
by counting distinct degree-$m$ projective representatives. The incidence rank is exactly $cp+(a+b)r-3r$. Indeed there are $p$ distinct $XY$ edges and $r$ edges of each remaining type. At each $Z$ vertex the two neighbors are not matched to one another in $XY$, by the original six-cycle and uniqueness of the matching. Thus there are no triple intersections, and each $Z$ gives three pairwise intersections of forced lines. The exact surplus is $(\Delta-2)(r-p)\ge m$. This proves the pair estimate even at $\Delta=3$.

## 4. Supply of orbits

Call an orbit good if incidence, independence of its marked lists, simplicity and the two tests of §2 hold. Let $W$ count good orbits. The independent line count per degree $m$ is
$$
        q^{mD_0}\big(1+O(q^{-m})+O(q^{-L+O(P)})\big)
$$
before dividing by descriptions. Indeed multiply the usual extension projective counts for the fixed slots. Dependence costs at most $O(q^{-L+O(P)})$ by the ground coefficient column count, first sampling uniform vectors and then conditioning them to be nonzero. Put $H=\sum_{m=u}^v 1/(gm)=\Theta(\log L)$. By §§1–3,
$$
             \mathbb EW=H(1+O(L^{-10})),\qquad
             \mathbb EW^2\le\mathbb EW+H^2(1+O(L^{-10}))+O(L^{-10}).
$$
For the second estimate the diagonal is exact. For two orbits with independent combined vertices the incidence probability is the product, so just discard their other tests for an upper bound. Sum the dependent pair estimate over at most $v^2$ degree choices. Thus except with probability $O(1/\log L)$ there are at least two good orbits by Chebyshev's inequality. In addition, the probability that any two distinct good orbits have dependent combined lists is $O(L^{-10})$.

Thus we can use two good orbits with independent combined lists. One supplies the slices used for comparison and the other fixes their relative scales.

## 5. Normalization using an auxiliary orbit

Take a main orbit and a distinct auxiliary orbit of degrees $m,m'$ with independent combined lists. The aim is a functional $\ell$ on the slice label space, defined intrinsically by the ordered auxiliary data up to scalar, which is nonzero on every main label $v_i$. Then use
$$
                          \widehat v_i=v_i/\ell(v_i) .
$$
The normalized main labels are equivariant up to **one common scalar**. We show the described tests fail, conditional on the two independent incidences alone, with probability $O(P q^{-u})$. The union bound over all incident independent ordered pairs costs $O(L^{-10})$ by the joint line count and incidence probability, even if all ordered descriptions are used.

**A, C and mixed D.** Use contraction with two marked auxiliary vertices in the other modes that are not adjacent to one another. Such a pair exists. In A and C choose nonadjacent $Y,Z$ vertices, and in mixed D choose any marked $X,Y$. Each main evaluation uses an unforced coordinate, whose orbit length is at least $m$ since it includes the main label. Thus the nonvanishing tests have the required estimate.

**B.** Write $M_x=A(x,-,-)$ and use an auxiliary zero pair $x_0,y_0$. Set $U=A(X,y_0,-)\subset Z^*$ with quotient map $\pi:Z^*\to Z^*/U$. Require $\dim U=a-1$ and
$$
         D=\pi M_{x_0}:Y/Ky_0\longrightarrow Z^*/U
$$
invertible. These conditions are exactly simplicity of the auxiliary pair, as the two summands of the tangent map must be injective with complementary images. The estimate of §3 for B still holds given both incidences. In its proof take all marks as internal, so the nonzero external case is unchanged and the internal case still has only a single forbidden partner per vertex. Define
$$
                       \ell(x)=\operatorname{tr}(D^{-1}\pi M_x)
$$
on the quotient domain. This is well-defined since $M_x y_0\in U$, and rescales by just the inverse scaling of $x_0$.

To check nonvanishing on a main label $x_i$, expose the auxiliary $X$ slices and all entries on marked $Y$ vectors. These determine $D,\pi$. At $x_i$, the values of $M_{x_i}$ on the external rational $Y$ basis remain independent uniform vectors over $\mathbb F_{q^m}$ in ground range coordinates. Indeed these entries and their conjugates are free, and each orbit encounters this $X$ vertex just once. The linear functional on these columns has a nonzero coefficient over $K$. Over $K$ the map $D^{-1}\pi$ is onto, and there is an external basis vector whose quotient class is part of a basis modulo $y_0$. Varying just this column can change the corresponding diagonal entry freely. A nonzero linear equation over $K$ in these independent field scalars has probability at most $q^{-m}$.

**Pure D.** Now the main slices $M_z$ are square maps $X\to Y^*$. Take the two auxiliary right vertices with disjoint neighborhoods specified in §1 from the same ordered copy. Write their matrices $R,S$. In
$$
                        \det(R+tS)
$$
require nonzero coefficients $c_d,c_{d+1}$ at degrees $d,d+1$, and require $D=R+(c_d/c_{d+1})S$ invertible. Rescaling $R,S$ by $\alpha,\beta$ multiplies the ratio by $\alpha/\beta$, so $\ell(z)=\operatorname{tr}(D^{-1}M_z)$ transports up to a common scalar.

Over $E_{m'}$ these two matrices are independent and uniform subject only to their respective $d$ forced kernel vectors. Indeed each comes from a distinct orbit of right vertices. Their two forced subspaces are disjoint and defined over that field. In an adapted domain basis the first $2d$ columns of the pencil are two blocks, one multiplied by $t$ and one constant. The underlying $2d$ vectors are independent except at cost $O(q^{-m'})$. Modulo their span the remaining columns give two independent uniform square matrices $R_0,S_0$ of side $n-2d$. Thus the determinant is a nonzero constant times $t^d\det(R_0+tS_0)$. Except at cost $O(q^{-m'})$, $R_0$ is invertible. Put $T=R_0^{-1}S_0$, uniform given this invertibility. Then $c_{d+1}/c_d=\operatorname{tr}T$. This trace is uniform, and conditional on any nonzero value $\tau$, $T w$ remains uniform for every nonzero $w$, by extending $w$ to a basis and using another diagonal position to absorb the trace constraint. Here $n-2d\ge2$ for large $n$. Summing over projective kernel lines gives singularity probability $O(q^{-m'})$ for $I+\tau^{-1}T$. This proves the pencil estimate. For each main slice the trace against $D^{-1}$ is nontrivial on its free columns, since the killed domain space is proper and $D$ is invertible. As in B each evaluation therefore vanishes with probability at most $q^{-m}$.

## 6. Algorithm and correctness

For each input enumerate the simple geometric roots of the square chart systems in §1 by [simple-root enumeration, §4](../TensorCyclesAndSearch/NextSelection.md). Retain only the roots meeting the chart conditions, the original incidence, the differential test and all orbit tests. A single system for a single copy suffices. Tag each tuple by its degree, testing $F^m$ on projective coordinates and forming the conjugates. Use all ordered pairs of main and auxiliary orbits satisfying joint independence and §5. Accept if at least one such pair survives. The tests are invariant under ground changes of bases. Sections 4–5 imply the claimed probability bound.

Fix any matching ordered choices on source and target, with like degrees and all slots aligned. In the notation of §2 let $M_i,M'_i$ be the respective normalized slices. Solve
$$
                         R M_i=M'_i Q \qquad(1\le i\le s).
$$
Retain only a one-dimensional solution space with an invertible pair of maps. Use the full target pencil and injectivity to solve uniquely for a label map $f_0$ satisfying
$$
                       R M_x=M'_{f_0 x} Q
$$
on **all** labels, now using the original unnormalized pencils. Require invertibility. The geometric triple has maps $f_0,Q,R^{-\mathsf T}$ in label, domain and remaining mode order.

For a genuine transporter, its image of a successful source choice is tried. The common normalization scalar of §5 means that its domain and inverse-transpose remaining maps, each up to scalar, solve the matched system. Composing on the left with the inverses of an invertible solution identifies that system with (1), so its dimension is one. The recovered label map is the genuine one up to scalar by injectivity. Thus every genuine transporter is recovered projectively.

Divide each of the three matrices by its first nonzero entry and test all entries by $F(z)=z$. For rational projective matrices in the original mode order $f',g',h'$, determine the scalar $\gamma$ with
$$
                   A(x,y,z)=\gamma B(f'x,g'y,h'z)
$$
from a nonzero coefficient, requiring nonzero $\gamma$ and checking the entire identity. This gives exactly the family $(u f',w g',\gamma(uw)^{-1}h')$ for $u,w\in k^\times$. It follows that decision and the represented list are correct even for a target with no good orbit pair.

Finally all operations before explicit listing work over finite reduced $k$-algebras representing geometric choices, as in [Frobenius orbit comparison, §5](../TensorOrbitsAndMinRank/CycleRefinements.md). Products of lists use tensor products of algebras, reduced by perfection. A zero test splits the algebra into kernel and image of multiplication, with inversion on the latter. This permits row reduction, rank tests, coefficient extraction and discard of components. Each split partitions geometric points. The chart systems have $O(c)$ variables with polynomially many charts and simple-root enumeration costs $2^{O(c)}\operatorname{poly}(\log q)$. The remaining tests take polynomial time in the list dimensions, $c,\log q$, including repeated squaring for the Frobenius powers. Only a constant number of list products is needed, independent of the extension degrees. The resulting algebras with their rational matrix entries and $\gamma$ give the stated representation. For explicit output split by equality with every scalar of $k$, enumerate the two scalar choices and remove duplicates. This proves the theorem. $\square$
