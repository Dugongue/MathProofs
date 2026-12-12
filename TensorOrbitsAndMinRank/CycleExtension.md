# Rectangular tensor isomorphism throughout the strict triangle range

**Research draft.** Let $A$ be a uniform trilinear form over $k=\mathbb F_q$ on $X,Y,Z$ of dimensions $a\le b\le c$. Put
$$
                       \Delta=a+b-c.
$$
The three spaces are distinguished. All isomorphisms are triples of invertible linear maps, one per space, with $A(x,y,z)=B(fx,gy,hz)$.

**Theorem.** If $q\to\infty$ and $\Delta\to\infty$, there is a deterministic test accepting a basis-invariant class of sources of probability $1-o(1)$. For every accepted source and every target it lists the entire set of isomorphisms. The test and comparison cost $q^{o(c)}$ bit operations in standard field coordinates. This includes arbitrarily slow divergence of either parameter. The bound uses the **largest** dimension $c$ as reference.

More precisely, take $6\le S\le\Delta^{1/4}$ and $H=\sum_{s=6}^S 1/s$. For $S/q$ sufficiently small and $\Delta$ sufficiently large the running time is $2^{O(cS)}q^{O(S)}$, with rejection probability at most
$$
                O(1/H+S/q)+q^{-\Delta+O(S^2)} .
$$
Take $S=\lfloor\min(\Delta^{1/4},\sqrt{\log_2 q})\rfloor$, declining when it is below six.

We adapt [the cycle construction for equal dimensions](../TensorCyclesAndSearch/LongCycles.md). This argument needs neither square slices nor one-dimensional kernels. In particular, two cycles can share a line and then separate. Three ingredients handle rectangular shapes. A family of marked matrices determines a unique pointed linear comparison. A run of nonzero tangent projections gains at least the triangle margin in the equation count. A separate weighted count controls cycles that overlap. The test can decline, and the time bound does not apply to total decision on the rejected inputs.

## 1. Incidence and the pointed linear test

A cycle of period $s$ consists of $L=3s$ projective points $e_i$ in repeating order $X,Y,Z$, indexed modulo $L$ starting in $X$. The $s$ points in each mode must be independent. We write $e_i$ also for representatives and assign arguments of $A$ to their spaces. Impose
$$
                    A(e_i,e_{i+1},-)=0 \quad(i\bmod L).
                    \tag{1}
$$
In bases extending these lists, the edges force coordinate lines of entries to vanish. Only adjacent edges intersect and there are no triple intersections. The probability of (1) is $q^{-s(a+b+c-3)}$. Given (1) all other entries are independent uniform. All estimates of a single cycle below use this conditional law.

Use the marked $X$ slices $M_i:Y\to Z^*$ in cyclic order, with $1\le i\le s$. Write $y_j$ for the marked $Y$ representatives. The following test requires just linear algebra. For each $j$ require that
$$
             P M_i=M_i Q\quad(1\le i\le s),\qquad Qy_j=0
             \tag{2}
$$
has only the zero solution in endomorphisms $P$ of $Z^*$ and $Q$ of $Y$. Also require that the full pencil $x\mapsto A(x,-,-)$ is injective. All these conditions are invariant under rescaling representatives.

Here is a sufficient condition for (2). For every $0\ne U\subseteq Y$ and $V\subsetneq Z^*$ with $M_i U\subseteq V$ for all $i$, require
$$
                     \frac{\dim V}{c}>\frac{\dim U}{b}.
                     \tag{3}
$$
Taking $U=Y$ shows that the images jointly span $Z^*$. Suppose $(P,Q)$ satisfies (2) and $Q\ne0$. Then $Q$ is nonzero singular and the kernel and image pairs both satisfy the containment condition. If $P=0$, the image pair immediately contradicts (3). Otherwise the kernel pair gives $\ker P\ne0$ by (3). Applying (3) to both pairs and adding gives $1>1$. Finally if $Q=0$ joint spanning gives $P=0$.

## 2. Why the pointed test works

Put $u=\dim U$, $d=c-\dim V$. It suffices to rule out $u,d\ge1$ with $c-d\le cu/b$, so $b-u\le bd/c$. Slice $M_i$ has a prescribed zero column in one marked $Y$ direction and image in a prescribed hyperplane of $Z^*$ from a marked $Z$ direction. The columns are distinct among the slices, and so are the hyperplanes. Apart from these restrictions, at most $s$ further entries per slice are forced zero by the $YZ$ matching.

Let $j$ be the number of these column lines in $U$, and let $h$ count the hyperplanes containing $V$. For specified subsets of indices the number of choices for $U,V$ is at most
$$
          16 q^{(u-j)(b-u)+(d-h)(c-d)}
$$
by counting in quotients and intersections, using the Gaussian coefficient bound $\binom{N}{t}_q\le4q^{t(N-t)}$ from the product formula. Before the extra zero entries, each slice is an independent uniform map from the quotient by its marked line to its row hyperplane. The containment on that slice costs $(u-\epsilon_i)(d-\eta_i)$ equations, where $\epsilon_i,\eta_i$ indicate the two incidences. Summing gives at least $sud-jd-hu$ equations. Conditioning on the extra entries loses at most $s^2$ in the exponent.

The surplus over the pair count before this last loss is at least
$$
  sud-u(b-u)-d(c-d)-j(d-b+u)-h(u-c+d).
$$
The two unmarked costs together are at most $(b/c+c/b)ud\le(5/2)ud$ since $1\le c/b<2$. For the term with $j$, use $j\le u$ and $d-b+u\le d$. For the term with $h$ use $h\le d$ and $u-c+d\le u$. The surplus is at least $(s-9/2)ud$, hence at least $3ud/2$. Also $ud\ge b-1$ since $d\ge b-u$ gives this for $1\le u<b$ and $d\ge1$ suffices for $u=b$. Summing over at most $bc$ dimensions and $4^s$ index choices gives failure at most $q^{-b+O(s^2)}$.

Noninjectivity of the full pencil costs at most $q^{a-bc+s(a+b+c-3)}$ by a union bound before conditioning and division by the probability of incidence. This is at most $q^{-b}$ for large $\Delta$, since $s\le\Delta^{1/4}\le b^{1/4}$ and $b\le c<2b$. This proves the required pointed estimate.

**Variant for other patterns.** The proof of (3) works for independent slices with several prescribed zero rows and columns. Suppose all such columns come from a single basis, all such row constraints from a single dual basis of linear functionals on the range, and each particular column or row occurs in at most $D$ slices. Let $C_i$ denote the killed column subspace and $R_i$ the span of the row constraints in slice $i$. Then
$$
   \sum_i\dim(U\cap C_i)\le Du,\qquad
   \sum_i\dim(V^\perp\cap R_i)\le Dd.
$$
Indeed select pivot coordinates for $U$ by an injective coordinate projection onto $u$ positions. An intersection with a coordinate subspace has dimension at most the number of pivots in that subspace. Sum these bounds and do the same for $V^\perp$. Thus containment costs at least $(s-2D)ud$ equations before any further entries are fixed. This argument also allows any $b\le c$ if $s-2D-b/c-c/b$ is positive. Specifically, for $\ell$ additional forced zero entries over all slices, the failure probability for (3) is bounded by
$$
       16bc\,q^{\ell-(s-2D-b/c-c/b)(b-1)} .
$$
This variant only proves the linear test, leaving injectivity and incidence probabilities to be checked for the given pattern.

## 3. Simplicity in unequal dimensions

Require (1) to be simple in the projective coordinates, meaning that the differential has trivial kernel. Write $N_i$ for the dimension of the mode of vertex $i$, so $N_{i+3}=N_i$. Use the complement of the $s$ marked vectors in each adapted basis as its external space, denoted by $E_i$ of dimension $r_i=N_i-s$. A projective variation $t_i$ is represented with zero coordinate at $e_i$. Write $u_i$ for its external projection. The differentiated edges give
$$
                A(t_i,e_{i+1},-)+A(e_i,t_{i+1},-)=0.
                \tag{4}
$$
Rank can be tested over $k$. We count nonzero variation tuples over $k$ satisfying (4), still conditioning only on incidence.

First test the equations externally. In the independent free matrices $R_i=A(e_i,-,-)$ restricted and ordered on $E_{i-1}\times E_{i+1}$, their terms are
$$
                  R_i(-,u_{i+1})+R_{i+1}(u_i,-).
$$
The remaining terms involve only entries with at most one external index. For test vectors $w_i\in E_{i-1}$ a relation among the rows involving the free matrices requires
$$
               w_i\otimes u_{i+1}+u_{i-1}\otimes w_{i-1}=0
               \quad\text{for every }i.
               \tag{5}
$$

**Independent projections within each mode.** A nonzero relation propagates around the cycle and forces some $w_i\ne0$ to be proportional to both $u_{i-1}$ and $u_{i+2}$, impossible. Thus the external equations have full rank $\sum_i r_i$. Extend the $u_i$ in each mode to its external basis. Testing (4) on the $s$ marked vectors of the missing mode adds $L(s-1)$ independent equations. Indeed the test at $e_{i-1}$ on edge $i$ duplicates the test at $e_{i+1}$ on edge $i-1$, leaving one free one-external coefficient $A(u_i,e_{i-1},e_{i+1})$. The other $s-2$ tests per edge away from both neighboring tests have both one-external coefficients free. Repetition of a coefficient would involve the same $u_i$ on both its incident edges and hence exactly the duplicated test. The total rank is $\sum_i(N_i-1)$. Counting tuples up to simultaneous scalar bounds this case by $1/(q-1)$.

**All projections nonzero but dependent in some mode.** By (5) a relation is specified by one $w_i$, which is constrained to a line. Thus the external tests lose at most one in rank. Some $u_j$ is determined by the other projections in its mode up to at most $q^{s-1}$ linear combinations. Even counting all internal parameters freely, this gives probability at most $q^{-a+O(s^2)}$.

**Some but not all projections zero.** Call vertex $i$ active if $u_i\ne0$. Use only external tests on edges meeting active vertices and put $w_i=0$ for unused edges. On a used edge $i$ with $u_{i+1}\ne0$, (5) places $w_i$ in the span of $u_{i-1}$. If $u_i\ne0$, the next relation places it in the span of $u_{i+2}$. Hence the rank loss is at most $L$.

Consider one maximal run of active vertices $j,\ldots,j+l-1$ in cyclic order. Its used edges start at $j-1,\ldots,j+l-1$. Different runs give disjoint lists of edges. Before the rank loss, the excess of external tests over external variation parameters on this run is
$$
       \sum_{i=j-1}^{j+l-1}r_{i-1}
        -\sum_{i=j}^{j+l-1}r_i
        =r_{j-2}+r_{j-1}-r_{j+l-1}\ge\Delta-s.
$$
The inequality follows since the first two terms use distinct modes. Charge all internal variation choices, the active pattern and the rank loss to $O(s^2)$. This gives at most $q^{-\Delta+O(s^2)}$.

**All projections zero.** There are at most $q^{O(s^2)}$ variation tuples. Choose $t_i\ne0$. Testing edge $i$ externally, the first term of (4) uses a nonzero combination of free entries in each external coordinate. The only marked partner of $e_{i+1}$ in the mode of $i$ is $e_i$, whose coordinate in $t_i$ is zero. The second term has disjoint entries. This costs at least $a-s$ equations.

Combining these bounds with §2, the conditional probability of failing any of simplicity, (2) or injectivity is at most $O(1/q)+q^{-\Delta+O(s^2)}$. Call a cycle good when it passes all these tests.

## 4. Counting cycles that may share vertices

Count good cycles up to cyclic rotation by three, writing $W$ for their total over $6\le s\le S$. Every orbit has $s$ orderings by independence. For each period, the number of ordered choices before incidence is
$$
     \prod_{N\in(a,b,c)}\prod_{i=0}^{s-1}\frac{q^N-q^i}{q-1}
$$
where the outer product has three factors even if dimensions coincide. Multiplication by the incidence probability gives $1+O(S/q)$ uniformly in the stated range. Hence
$$
     \mathbb EW=H(1+O(S/q)+O(q^{-\Delta+O(S^2)})).
$$

The diagonal contribution to $\mathbb EW^2$ is $\mathbb EW$. For distinct cycles with independent combined lists in all modes, all coordinate restrictions from the two cycles are disjoint. Using the preceding product with the sum of periods in place of $s$ and dividing by both rotation factors bounds their contribution by $(1+O(S/q))H^2$.

For all other distinct pairs, including pairs sharing vertices, let $p_1\ge p_2\ge p_3$ be the joint span dimensions in the three modes, reordered accordingly. Write $N_i$ for the mode dimensions in **this** order. The number of possible ordered lists is at most $q^{\sum_i N_i p_i+O(S^2)}$ by choosing spanning sublists first. Let $r_{ij}$ be the rank of the list of edge tensors in modes $i,j$. Every vertex appears in such an edge, so
$$
                  r_{ij}\ge\max(p_i,p_j).
$$
Indeed choosing edges with independent first factors gives independent tensors, and the second factors give the other bound.

Test each edge on a complement to the joint span in the missing mode. The three families use disjoint blocks. Their cost in equations is at least
$$
        N_3r_{12}+N_2r_{13}+N_1r_{23}-O(S^2)
$$
since replacing $N_i-p_i$ by $N_i$ loses only $O(S^2)$. Using the displayed rank bounds, the main surplus over the count of lists is at least
$$
           (N_2+N_3-N_1)(p_1-p_2)+N_3(p_2-p_3).
$$
If the span dimensions are unequal this is at least $\Delta$.

Suppose instead all three span dimensions equal $p$. Any strict rank bound gives surplus at least $a$. To see why one must be strict, first consider a shared line with two distinct neighbors in another mode. Choose a basis of the first vertex span from its vertices including that line. Taking one edge per basis vector and a second at the shared line gives $p+1$ independent tensors by contraction with dual basis vectors. If a line is shared but there is no such branching, the coincidence propagates around the cycles, which therefore agree up to rotation. This is excluded.

Finally, if all lines are distinct across cycles, some mode has fewer independent vectors than its list length, hence all three do. In any matching select $p$ edges whose first factors form a basis. If an extra edge were in their span, contracting with a dual basis vector at a nonzero coefficient would force its second factor proportional to a previous one, again impossible. This proves the strict bound in every remaining case.

After summing over dimensions and periods these pairs contribute at most $q^{-\Delta+O(S^2)}$. Thus
$$
           \mathbb EW^2\le\mathbb EW+(1+O(S/q))H^2
                             +q^{-\Delta+O(S^2)}.
$$
Cauchy–Schwarz gives the stated lower bound on $\Pr[W>0]$.

## 5. Deterministic comparison

Enumerate all simple rational cycles by the [simple-root method, §4](../TensorCyclesAndSearch/NextSelection.md). Explicitly, on each affine chart fix one nonzero coordinate per vertex to one. Keep every $ZX$ equation. On a $YZ$ edge omit one coordinate using the adjacent $X$ vertex already paired with $Z$. On an $XY$ edge omit two coordinates using a nonzero minor of the preceding and following $Z$ vertices. The omitted contractions vanish by the retained edges, first restoring $YZ$ and then $XY$. This is valid locally also for the differential. There remain $s(a+b+c-3)$ equations of degree at most two in that many coordinates. Try all $c^{O(s)}$ chart choices, check the chart minors and the full incidence and differential, then check independence, the pointed test and injectivity. This takes $2^{O(cs)}q^{O(1)}$ bit operations per period. Accept the source if it has a good cycle.

Take a good ordered source cycle, then try every good ordered target cycle of that period. For each try all nonzero scalings of its representatives. Write $M'_i$ for the target slices and $y'_1$ for the first marked target vector in $Y$. Solve the linear system
$$
                     P M_i=M'_i Q,\qquad Q y_1=y'_1.
$$
Discard systems without a unique solution or with singular $P,Q$. Recover the candidate $f$ from the full pencil by solving
$$
                     B(fx,-,-)=P A(x,-,-)Q^{-1}
$$
in map notation from $Y$ to $Z^*$. Check solvability and invertibility and verify the triple $(f,Q,P^{-\mathsf T})$ directly. Remove duplicates.

To see completeness, a genuine transporter sends the source cycle to a good target cycle with actual representatives among those tried. For that trial $(P_0,Q_0)=(h^{-\mathsf T},g)$ solves the system. Composing any homogeneous solution on the left by $(P_0^{-1},Q_0^{-1})$ gives a solution of (2), so uniqueness holds. The injective pencil then determines $f$. This proves correctness against arbitrary targets, including those with no isomorphism. The extra scalings cost only $q^{O(s)}$, yielding the asserted complexity. $\square$

The same result holds for uniform $a$-dimensional subspaces of $c$ by $b$ matrices under left-right equivalence. Conditioning the random pencil on injectivity discards probability at most $q^{a-bc}$ and gives a uniform image. Any choice of basis for that image is allowed by invariance. The label map $f$ is unique for fixed $P,Q$, so dropping it lists exactly the matrix equivalences.

## 6. Sharpening at the triangle boundary

**Theorem.** Assume $a\to\infty$ and $q\to\infty$. The density-one conclusion remains valid even for $\Delta\ge3$. At $\Delta=2$ the test accepts a positive absolute fraction of sources. The time is still $q^{o(c)}$. Here we use the same algorithm with $S$ specified below.

Keep $6\le S\le a^{1/4}$. Only the mixed projections in §3 and the overlap surplus in §4 can require a growing margin. We refine both estimates.

### Shortage of external equations

In §3, for a run from $j$ to $j+l-1$ the excess before rank loss is $N_{j-2}+N_{j-1}-N_{j+l-1}-s$. Unless $j$ and $j+l-1$ are both in mode $Z$, the excess is at least $a-s$. Indeed if the final mode is one of the first two in the expression the remaining dimension is at least $a$. If it is neither of them, subtracting any mode other than $Z$ leaves at least $a$. All runs have excess at least $-s$. Thus any pattern containing a run other than one starting and ending in $Z$ contributes at most $q^{-a+O(s^2)}$.

Suppose every run starts and ends in $Z$. Every intervening inactive gap then has at least two vertices. If an inactive vertex has a nonzero internal variation, test an unused edge incident to it, whose other endpoint is also inactive. This adds at least $a-s$ independent equations using just one-external entries as in the last case of §3. These costs add to the previous external test estimate, obtained in the two-external blocks. If the **active** projections within any mode are dependent, the count of active parameters instead saves at least $a-O(s)$ by a first dependence. Both cases are absorbed into $q^{-a+O(s^2)}$.

It remains to consider independent active projections, with all inactive variations zero. The external tests on used edges now have full row rank. In (5) each $w_i$ for a used edge is either zero or forced into the span of a neighboring projection. If both endpoints are active, the two conditions place it in the intersection of the spans of $u_{i-1},u_{i+2}$, which is zero. If one endpoint is inactive, the next vertex beyond that inactive endpoint is also inactive, so the one applicable condition forces zero.

On a run of length $l$, there are $(l+1)s$ marked tests on its used edges. The tests at neighboring vertices duplicate once per active vertex, as in §3. At each inactive endpoint just outside the run the corresponding test vanishes, since the incident unused edge has zero variation. All other tests still involve a free one-external entry of an active projection and no such entry is repeated after discarding the duplicates. Thus the marked tests add $(l+1)s-l-2$ equations. Subtracting $l(s-1)$ internal parameters leaves $s-2$ extra equations. Combining with the external excess $\Delta-s$ gives $\Delta-2\ge0$ per run. Dividing the variation count by $q-1$ for simultaneous scalings, and summing over the at most $2^{3s}$ patterns, bounds the total simplicity failure by
$$
                 O(2^{3s}/q)+q^{-a+O(s^2)} .
$$

### Exact overlap count

In §4 the rank surplus is at least $a$ if any edge rank exceeds the maximum of its two span dimensions, or if $p_2>p_3$. The equal-span case is already covered there. For $p_1>p_2=p_3$ the surplus is at least $a$ unless mode one is $Z$. It thus remains to treat
$$
              p_Z=r>p_X=p_Y=p,\qquad
              r_{XY}=p,\quad r_{XZ}=r_{YZ}=r,
$$
where subscripts here label the original spaces.

The $XY$ list consists of exactly $p$ different pairs forming a matching of independent lists, after repetitions are removed. Indeed choose $p$ edges whose first factors are a basis. Their other factors must span the $Y$ list by the edge rank equality, so are a basis as well. In matched coordinates a rank-one tensor in this edge span is a single matched position up to scalar. Every $Z$ line has a unique $X$ neighbor across both cycles, since a second neighbor would raise the $XZ$ edge rank above $r$ by the basis argument of §4. The same holds for $Y$ neighbors.

The distinct $Z$ lines are also independent. Group them by their $X$ neighbor. Their spans within these groups have dimensions summing to $r_{XZ}=r$, because the distinct $X$ lines are independent. Each group has at most two distinct lines, one from each cycle, and hence is independent internally. The count of distinct $Z$ lines is therefore $r$, proving the assertion.

In these coordinate lists there are $p$ distinct $XY$ edges, $r$ distinct $XZ$ edges and $r$ distinct $YZ$ edges. Each $Z$ vertex has two neighbors that are not matched to each other in the $XY$ list, since its own cycle uses different matched pairs there and the matching is unique. Thus there are no triangles. Exactly $3r$ pairwise intersections occur among the forced coordinate lines, one of each pair of edge types per $Z$ vertex. The incidence cost is
$$
                       cp+(a+b)r-3r .
$$
For fixed repetition patterns the vertex choices are bounded by a factor $(1-1/q)^{-2p-r}$ times $q^{(a+b-2)p+(c-1)r}$. The exact surplus is therefore
$$
                        (\Delta-2)(r-p).
$$
There are at most $\exp(O(S\log(S+1)))$ repetition patterns, period choices and assignments combined, by labeling at most $6S$ slots with at most $6S$ names. For $S/q$ small the factor from projective normalization is bounded. Consequently this boundary contribution to the second moment is at most
$$
               \exp(O(S\log(S+1)))q^{-(\Delta-2)} .
$$

For $\Delta\ge3$ take $S=\lfloor\min(a^{1/4},\sqrt{\log_2 q})\rfloor$. The boundary contribution tends to zero, as does the conditional failure bound. Applying §4 yields density tending to one. For $\Delta=2$ take just $s=S=6$. The first moment tends to $1/6$, and the second moment is bounded by an absolute constant. This proves positive density. Section 5 applies unchanged. $\square$
