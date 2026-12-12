# Tensor isomorphism at the first boundary above rational cycles

**Research draft.** Write $A$ for a trilinear form on distinguished spaces $X,Y,Z$ over $\mathbb F_q$ of dimensions
$$
                     a\le b,\qquad c=a+b-1
$$
respectively. Let $\lambda=2a-b$.

**Theorem.** Suppose $q\to\infty$ and $\lambda\to\infty$. A deterministic algorithm recognizes a basis-invariant class of sources of uniform probability $1-o(1)$, and on acceptance lists all isomorphisms to any target in $q^{o(c)}$ bit operations, including the source test.

Here a random tensor rarely has a rational pair of lines $x,y$ with $A(x,y,-)=0$. The expected number of such pairs is at most $4q^{a+b-2-c}=4/q$. Thus [ordinary rectangular kernel cycles](CycleExtension.md) cannot work on a typical source in this range. Instead each selected $Z$ line will have two $X$ and two $Y$ neighbors. We use two cycles on the same set of $Z$ lines.

## 1. Incidence patterns

Fix $8\le s\le\lambda^{1/4}$. Choose $s$ independent projective points in each mode. On the $Z$ points choose two undirected Hamiltonian cycles, one indexed by $X$ and one by $Y$. They may be identical. Bijections identify the edges of the first with the marked $X$ points and those of the second with the marked $Y$ points. For each edge in the first cycle with label $x$ and endpoints $z,z'$, require
$$
                         A(x,-,z)=A(x,-,z')=0.
$$
Likewise require $A(-,y,z)=A(-,y,z')=0$ on the second. The resulting incidence graph consists of two connected cycles $XZ,YZ$ on their respective bipartite vertex sets. Every vertex has two neighbors in each incident bipartite graph, and no two vertices on the same side of such a graph have the same two neighbors.

In adapted bases the $XZ$ incidences force $2sb$ entries and $YZ$ force $2sa$. Their intersections are exactly the four per selected $Z$ vertex. Thus the probability of the entire pattern is $q^{-D}$ for
$$
                       D=2s(a+b)-4s=s(a+b+c-3).
$$
We work first under this conditioning, with all other entries independent uniform.

Require the pointed comparison tests of [§1 of rectangular tensor isomorphism](CycleExtension.md), using all $s$ marked $X$ slices, each marked $Y$ vector as possible seed, and injectivity of the $X$ pencil. Each slice has two prescribed row constraints and no prescribed zero columns before imposing the additional $YZ$ entries. Each row occurs in just two slices. By the variant of §2 there, the linear test fails with probability at most
$$
            16bc\,q^{2s^2-(s-4-b/c-c/b)(b-1)}
                        \le q^{-b+O(s^2)}
$$
for sufficiently large $\lambda$, since $b\le c\le 2b$ and $s\ge8$. Noninjectivity costs at most $q^{a-bc+D}\le q^{-b}$ by dividing the unconditional bound by the incidence probability.

## 2. Isolated simple configurations

Require the incidence equations to have trivial tangent kernel in the projective point variables. Work over the ground field, which suffices for this rank test. Denote a marked representative by $e_i$ and a projective variation by $t_i$ with coefficient at $e_i$ equal to zero in the adapted bases. Write $u_i$ for its projection to the external coordinates, those outside the marked spans. Each incidence $ij$ gives the differentiated equation
$$
                    A(t_i,e_j,-)+A(e_i,t_j,-)=0
$$
with arguments assigned by mode. We bound the probability of any nonzero solution.

**Independent external projections within the three modes.** Test the equations on external coordinates in the missing mode. The two-external matrices at each marked $X$ or $Y$ vertex give full row rank. Indeed that matrix is evaluated at the two independent projections of its $Z$ neighbors, giving two freely specifiable vectors. All such matrices are independent. This accounts for $2s(b-s)+2s(a-s)$ equations.

In testing at marked coordinates, at each $Z$ vertex the four combinations of its two $X$ and two $Y$ neighbors give duplicated equations. At such a combination only the variation at that $Z$ vertex contributes, the other terms vanishing by incidence. Use the $u_i$ as part of external bases. The entry involving this $Z$ projection and the two neighbors is free. On every other marked test both one-external entries are free. Repetition of a one-external entry requires the same varying vertex and the same two other marked arguments, hence one of the four duplications at a $Z$ vertex. Keeping one copy each adds $4s^2-4s$ independent tests, using no two-external matrices. Thus the total rank is $D$. There are at most $q^D/(q-1)$ nonzero tuples up to simultaneous scaling, giving probability at most $1/(q-1)$.

**A weighted rank bound.** For nonnegative integers $p,t,r$ set
$$
       G(p,t,r)=2b\max(p,r)+2a\max(t,r)-ap-bt-(a+b)r.
$$
Here $G$ is the sum of a term equal to $(2b-a)(p-r)$ if $p\ge r$, or $a(r-p)$ otherwise, and a term equal to $(2a-b)(t-r)$ if $t\ge r$, or $b(r-t)$ otherwise. Thus $G\ge\lambda$ unless $p=t=r$.

Let $p,t,r$ be the ranks of the three lists of projections in $X,Y,Z$, respectively. The variation tuples number at most $q^{ap+bt+cr+O(s^2)}$ by choosing spanning sublists and freely counting internal coordinates. For the $XZ$ edges consider the tensors
$$
                        u_i\otimes e_j+e_i\otimes u_j
                       \qquad (i\in X,\ j\in Z)
$$
on those incidences and let $R_{XZ}$ be their rank. Projection to the first summand and a choice of $p$ independent $u_i$ give $R_{XZ}\ge 2p$, since each has two independent marked neighbors. Likewise $R_{XZ}\ge 2r$ and $R_{YZ}\ge 2\max(t,r)$.

Test the $XZ$ equations on a complement in $Y$ of all marked vertices and variation projections in $Y$, and likewise test $YZ$ on the corresponding complement in $X$. In the two-external blocks these two families of coefficients are disjoint. In particular, entries shared through a marked $Z$ vertex would need a complementary index in the very space where the other equations use variation projections. The total rank is therefore at least
$$
                       b R_{XZ}+a R_{YZ}-O(s^2).
$$
Subtracting the parameter count gives a surplus at least $G(p,t,r)-O(s^2)$, using $c=a+b-1$. Any strict edge rank bound adds at least $a$.

Suppose $p=t=r$ with $0<p<s$ and both edge rank bounds are equalities. Projection onto the $u_i\otimes e_j$ part on $XZ$ is then injective on the edge span, and so is projection onto the $e_i\otimes u_j$ part. Thus along any incidence the projections at its endpoints are either both zero or both nonzero. Connectivity gives all nonzero. Choose $p$ independent $X$ projections. Any further $X$ projection is a combination of these, with some nonzero coefficient. Both its marked $Z$ neighbors must belong to the span of the two neighbors of that selected $X$ vertex. Indeed this follows by projecting onto the first summand, whose span is already generated by the selected vertices' edges, and contracting with a dual basis functional there. Independence of the marked $Z$ vectors forces identical neighbor sets, impossible.

Finally if $p=t=r=0$, choose a nonzero internal variation at one vertex. In one incident bipartite graph, the two neighbors of that vertex have neighbor spans intersecting exactly at its own line, by the distinct-neighbor-set property. On an edge to one of them the variation therefore has a nonzero component outside that neighbor's prescribed kernel. Testing this edge externally costs at least $a-s$ equations. The two differentiated terms use disjoint entries since the variation omits its own coordinate. This covers all internal tuples at cost $q^{-a+O(s^2)}$.

Combining with §1, the conditional probability of failing the tests is at most $O(1/q)+q^{-\lambda+O(s^2)}$. Call a configuration good if it passes all tests.

## 3. Many patterns and their overlaps

Count good configurations without ordering the marked vertices, writing $W$ for their number. For each set of $s$ distinct points per mode there are
$$
                 \left(\frac{(s-1)!}{2}\,s!\right)^2
$$
choices of the two cycles and the two edge bijections. The incidences determine all these choices. To count the sets themselves, for each dimension $N$ take $\prod_{i=0}^{s-1}\frac{q^N-q^i}{q-1}$ and divide by $s!$. Put
$$
                    H_s=\frac{(s-1)!^2}{4s!}.
$$
Multiplying the counts by $q^{-D}$ and using §2, for $s/q$ sufficiently small we obtain
$$
                \mathbb EW
                  =H_s(1+O(s/q)+O(q^{-\lambda+O(s^2)})).
$$
In the second moment the diagonal contributes $\mathbb EW$. Distinct configurations with independent combined lists in each mode contribute at most $(1+O(s/q))H_s^2$ since the two sets of forced entries are then disjoint.

For all other pairs let $p,t,r$ be the dimensions spanned by the joint lists in $X,Y,Z$. The choices of vertices and patterns number at most $q^{ap+bt+cr+O(s^2)}$. Let $R_{XZ},R_{YZ}$ now denote the ranks of the combined lists of ordinary edge tensors $e_i\otimes e_j$. As before, $R_{XZ}\ge2\max(p,r)$ and $R_{YZ}\ge2\max(t,r)$ by selecting independent vertices and using two independent neighbors per selected vertex. Testing against complements of the combined spans in the omitted modes gives at least $bR_{XZ}+aR_{YZ}-O(s^2)$ constraints. Hence §2 gives a surplus of at least $\lambda-O(s^2)$ unless $p=t=r$ and both edge rank bounds are equalities.

We prove that the exceptional case forces identical configurations. In the $XZ$ graph, a vertex line at either side has joint neighbor span of dimension exactly two. Otherwise extend that line to a basis of its joint vertex span chosen from the two configurations, and take three independent neighbors there and two at every other basis vertex, contradicting the rank equality.

Choose a basis of the joint $X$ span containing the entire first $X$ list and completed from the second. Let $P_i$ be the $Z$ neighbor plane of each basis vertex. The $XZ$ edge span is precisely the direct sum of the products of the basis lines with their respective planes. The $P_i$ are pairwise distinct. This holds for basis vertices belonging to a common configuration by independence and distinct neighbor sets. If a new basis vertex had the same plane as a first vertex, its products with both original $Z$ neighbors of the first vertex would lie in the edge span. At either original neighbor the two original adjacent $X$ vertices together with the new one would give three independent first factors paired with the same $Z$ line. Extending that $Z$ line to a vertex basis and using the rank count again gives a contradiction.

For any further $X$ vertex its neighbor plane is contained in every $P_i$ on its basis support, by contracting with the corresponding dual functionals. As these planes are distinct it is a basis line. By the same argument with sides exchanged and then on $YZ$, all distinct vertex lines are independent after removing duplicates. In those coordinates there are at most two neighbors per vertex in each incident bipartite graph. Thus any shared vertex forces its neighbors to coincide and connectivity gives identical configurations. In the absence of shared vertices the combined lists are independent, already handled above.

Consequently
$$
             \mathbb EW^2\le\mathbb EW+
                 (1+O(s/q))H_s^2+q^{-\lambda+O(s^2)} .
$$
Taking $s=\lfloor\min(\lambda^{1/4},\sqrt{\log_2 q})\rfloor$, which eventually exceeds eight, gives $H_s\to\infty$. Cauchy–Schwarz proves $\Pr[W>0]\to1$.

## 4. Recovery algorithm

Use all labelings and cycle choices. Normalize one coordinate per projective point. Keep all $XZ$ equations and omit two components per $YZ$ equation using a nonzero minor of the two $X$ neighbors of that $Z$ vertex. The contractions with both these neighbors already vanish. Thus on each chart the system is equivalent also for the differential, with $D$ quadratic or lower-degree equations in $D$ variables. Try all minor choices. The [simple-root enumeration procedure](../TensorCyclesAndSearch/NextSelection.md) gives all simple rational configurations after checking the chart restrictions, the full incidence and differential, and independence. Apply the remaining tests of §1 to determine acceptance.

Fix a successful ordered source configuration and try all matching labeled target configurations with all nonzero representative scalings. Use [the linear comparison of §5](CycleExtension.md). A genuine transporter carries the marked vectors to an enumerated choice, and composing homogeneous solutions with its inverse proves uniqueness by the pointed test. Recover the label map by injectivity and verify every triple, removing duplicates. The cost over all charts and labelings is $2^{O(cs)}q^{O(s)}$ bit operations, including $c^{O(s)}$ chart choices and $\exp(O(s\log s))$ patterns. This gives the claimed bound. $\square$
