# An affine line of marked spheres on one complete probability space

Let $F_e\subseteq\mathbb Z^{\mathbb N}$ be arbitrary closed sets, indexed by $e=0,1,\ldots$. There is one countable zero-one matrix $C$ and one sequence of distinguished four by four identity blocks with the following properties for every $0\le t<1/4$.

Use the expected-cost sublevel $Y=\{p^\top Cq\le t\}$ on probability laws with the $\ell^1$ topology. A marked sphere is the set of disjoint-support laws on a specified identity block. There are two fixed marked spheres $P,Q$, a sequence of target spheres $D_e$, and a fixed sequence of observation spheres $B_j$. With consistent orientations,

$$
[D_e]=[P]+e[Q]\quad\text{in } H_2(Y;\mathbb Z).
$$

For each $e$, sending a retraction $Y\to D_e$ to its degrees on the $B_j$ induces a homeomorphism from the quotient by path components of the retraction space onto $F_e$. The degree map has a continuous section. In particular $D_e$ is a retract exactly when $F_e$ is nonempty.

The matrix and all marks can be made effective if the forbidden cylinders of the $F_e$ are uniformly computably enumerable. A single effective instance can therefore accommodate **all effectively closed sets** by varying this one affine mark. The spaces here are norm sublevels in infinite products of probability coordinates. No assertion about smooth manifold realizations is required.

## Selecting the correct integer fiber

Let $F$ be the closed relation of pairs $(e,x)$ with $e\ge0$ and $x\in F_e$, viewed as a subset of $\mathbb Z\times\mathbb Z^{\mathbb N}$. Closedness follows because the first coordinate is discrete. The construction in [Towers.md](Towers.md) gives a countable polynomial system for $F$ with unique auxiliary coordinates varying continuously on $F$. Use distinct variables even for coordinates not appearing in a forbidden cylinder.

Introduce a homogenizing variable $h$ and encode the polynomial system by quadratic gate equations at scale $h$, using $z_0$ for the first input coordinate. Thus $uv=w$ becomes $uv=hw$, and a linear equation with a constant is made homogeneous by replacing constants by their multiples of $h$ and then multiplying by $h$. When $h=1$ all original equations and unique gate values are recovered.

Write $a,b$ for variables to be evaluated on $P,Q$. Add the homogeneous quadratics

$$
(b-3h)^2=0,\qquad (a-h+3z_0)^2=0,\qquad a^2=hv,
\qquad h z_{j+1}=z_j^2\quad(j\ge0)
$$

using fresh $v,z_1,z_2,\ldots$. The $z_j$ for positive $j$ serve only this recurrence.

Suppose the chosen target imposes $a+eb=1$. If $h=0$ then $a=b=0$, impossible. For $h\ne0$, the recurrence gives $z_j=h(z_0/h)^{2^j}$. A nontrivial reduced denominator of $z_0/h$ would have arbitrarily high powers dividing the fixed nonzero integer $h$. Therefore $u=z_0/h$ is integral. The degree condition is now

$$
h(1+3(e-u))=1.
$$

The second factor is one modulo three, so it cannot be minus one. Thus $h=1$ and $u=e$. Conversely for every $x\in F_e$ these equations give unique additional integer coordinates, namely $a=1-3e$, $b=3$, $v=a^2$ and $z_j=e^{2^j}$. Together with the unique circuit and cylinder witnesses this gives a homeomorphism from the complete integer solution space with this mark to $F_e$.

## Realizing the affine line as actual embedded spheres

Use the countable wedge construction of [Diagrams.md](Diagrams.md), exhausted by finite subsystems. Each arithmetic variable has a two-sphere, with $P,Q$ for $a,b$ and $B_j$ for the sequence inputs. Each homogeneous quadratic gets its own pair of auxiliary spheres and four-cells, as in that note. At this stage there is no fixed degree-one wedge summand. The target will be provided by an additional marked sphere.

On the initial spheres joined by a tree, choose for each $e$ a map from a fresh sphere $A_e$ representing the sum of the inclusion of $P$ and $e$ times the inclusion of $Q$. Use the usual pinch map with $e+1$ summands and the paths in the tree. Include its simplicial mapping cylinder model, keeping the source $A_e$ as a disjoint tetrahedral boundary. More explicitly, use a collar from this boundary to a sufficiently fine subdivision, followed by the joins with the image simplices of a simplicial approximation, as in [Filtered.md](Filtered.md). The cylinder retracts to the initial complex while identifying the source up to homotopy with the stated sum. Each such piece uses fresh vertices outside the initial complex.

Keep all indicated spheres under relative subdivision, and use the nonincidence matrix of vertices and all nonempty faces. Each sphere gives an identity block by selecting its four vertices and its four facets. The comparisons in [Spectra.md](Spectra.md) preserve the marked inclusions up to homotopy and transport each orientation by row projection. At every stage containing $A_e$ this proves the homology identity for the corresponding $D_e,P,Q$. Including that finite stage into $Y$ preserves the identity.

## Checking classes with the moving target fixed

A degree condition by itself need not distinguish homotopies relative to a subspace. Fix $e$ and use the cofinal stages containing the chosen cylinder, $P$ and $Q$. After tree collapse, change the wedge basis by replacing $P$ by a new summand $T$. Map the old $P$ to the sum $T-eQ$ and keep every other summand. This is a homotopy equivalence of wedges, with inverse sending $T$ to $P+eQ$. The chosen cylinder source now maps up to homotopy to $T$ by degree one.

Collapse the other cylinders toward the initial space. On the chosen cylinder use the homotopy from the transformed attaching map to the inclusion of $T$ on a collar, so that the source maps by the chosen identification onto $T$. For every four-cell use the transformed attaching map. Homotopy invariance of attached cones gives a homotopy equivalence on total spaces, and the distinguished source sphere is identified with $T$. These comparisons commute with stage inclusions by fixing the basis change and collar homotopy once for this $e$.

We can now use the relative mapping-space comparison of [Classes.md](Classes.md). In the transformed wedge the target is a genuine fixed summand. Its degree is one, and the degree on the old $P$ is $1-eb$. All auxiliary spheres for removing the filling ambiguities are untouched by this basis change. Thus the component bijections and the surjections on fundamental groups of [Diagrams.md](Diagrams.md) apply to the transformed equations. They give precisely the integer equations with $a+eb=1$ imposed. In particular the loop argument continues to work even for a newly added equation involving an old coordinate.

The compatible-representative and compatible-path arguments of [Towers.md](Towers.md) identify the quotient by path components with the integer solution space, including a continuous section. The cofinal choice of stages loses no information since earlier maps are recovered by restriction. Finally [Completion.md](Completion.md) transfers the result to the full norm sublevel, using the chosen $D_e$ as its fixed sphere. This proves the claims for every target on the same matrix.

## Uniformity

For uniformly enumerable forbidden cylinders the polynomial system can be listed using increasing finite pieces of all chains. Gates can be expressed using fixed templates for addition, multiplication, sign, copying and the unit at scale $h$. The attaching maps for individual gate cells require only finitely many templates up to relabeling. The affine sum maps use repetitions of the usual pinch and fold, with simplicial models obtained by subdivisions. For instance one can represent the sum on a sphere by disjoint disks mapping with degree one to the designated summands and the complement mapping along the connecting tree, and use simplicial approximation on a subdivision. These are finite polyhedral constructions with effective choices. Use an ordered exhaustion, retaining earlier vertices, faces and entries. A row and a column can be read by their finite stage of introduction and finite incidence data.

For a universal list, index the enumerators of forbidden cylinders and take $F_e$ to be the complement of their enumerated union at index $e$. Every effectively closed set then occurs. In particular any predicate of the form “there is an integer sequence avoiding the uniformly listed forbidden prefixes for input $j$” reduces to the marked retraction question by taking the index of that enumerator with $j$ fixed. This assertion concerns existence. The continuous section on valid degree sequences is not asserted to be effective.
