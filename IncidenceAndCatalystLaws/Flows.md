# Fixed quadratic flows realizing diagrams of schemes and topological links

A constant forcing vector in a single quadratic differential equation can select any stage of a prescribed finite diagram by the nonhalting pattern of a list of programs. We give two realizations. In the algebraic one a fixed affine slice of the Zariski closure of an observed attractor retains the prescribed nilpotents. In the topological one a single linear equality on the actual attractor suffices to produce prescribed links after observation. Even when the underlying sliced point set is always a singleton, its algebraic length can carry an exact hierarchy of decision costs.

## 1. The observation mechanism

A program is run on empty input. For a tuple of $n$ indices let $B\subseteq[n]$ consist of the indices of the positions that never halt. A forcing family means a fixed rational quadratic vector field $P$ and rational constant terms $c$ obtained effectively from the indices, giving the systems

$$
 \dot y=P(y)+c .
$$

Only the constant terms change. All our systems on these inputs have a compact global attractor $\mathcal A$ attracting every bounded set. Every forward trajectory converges to the unique equilibrium. The only invariant probability is its point mass and time averages of every continuous observable converge uniformly on bounded initial sets. The equilibrium and the forcing can be made arbitrarily small with any prescribed positive effective bound. The Jacobians at the equilibria are rationally similar to a single diagonal integer matrix. The required state dimension can depend on the fixed diagram and on $n$.

We use the constant-forcing theorem and complete-orbit description in [Undecidable stability under constant forcing alone, Theorems 2–3](../CubicIncidenceAndDecisionProblems/Attraction.md), which depend on the [quadratic lift](../CubicSectionsAndQuadraticFlows/Stability.md), [angular construction](../UniversalDynamics/README.md) and [fixed replicator reduction](../FixedReplicator/README.md). These in turn use [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1) and [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92). The earlier [dimension theorem](../UniversalDynamics/Degree.md) uses a count of positive side lengths. We will use their full pattern and polynomial relations among them.

**Theorem 1.** Fix any finite list of increasing Boolean predicates $p_i$ of $B$ and any positive integer $D$. There is a forcing family with a fixed rational linear observation whose image of $\mathcal A$ is exactly

$$
 \{(v^\alpha)_{1\le|\alpha|\le D}: 0\le v_i\le h_i\},
 \qquad h_i>0\ \Longleftrightarrow\ p_i(B)=1 .
$$

No positive lower bound on nonzero $h_i$ is required. In particular, its complex Zariski closure with reduced structure is the graph of these monomials over the coordinate space on the active indices.

**Proof.** The complement of each predicate can be detected by waiting for enough halts. At each stage test the predicate on the set of positions not yet observed to halt. Halt a fresh program at its first false result. This gives one program per predicate, including constant predicates. Use independent copies of the constant-forcing construction with these program inputs. Their product attractor is the product of the attractors by the characterization via bounded complete orbits. On each such orbit the moving variable $w_i$ has a trace observation $v_i=\|w_i\|^2$ ranging on the attractor over exactly the interval in the theorem. The velocity of the concatenated moving vector $w$ is a fixed linear function $V$ of the original state, by the displayed lift equations in that construction. In particular it uses no changing coefficient.

Adjoin symmetric powers $u_k$ of $w$ through degree $2D$, with $u_1=w$, and write symmetric products by juxtaposition. Use the triangular equations

$$
 \dot u_k=k u_{k-1}V-\mu_k (u_k-wu_{k-1})\quad (2\le k\le 2D)
$$

with distinct positive integer rates avoiding the absolute values of the old eigenvalues. This is still a fixed quadratic field plus the original forcing. Errors $e_k=u_k-w^k$ satisfy
$\dot e_k=-\mu_k e_k+(kV+\mu_k w)e_{k-1}$, $e_1=0$. They converge to zero uniformly on bounded initial sets by successive integration, since the original flow remains bounded uniformly on those sets. Thus the graph of the powers over the previous attractor is invariant and attracts all bounded sets. The equilibrium has zero moving part and zero added coordinates. The original linearization and the new negative scalar blocks have disjoint spectra, so the block triangular linearization is rationally diagonalizable by solving successive eigenvector equations. The pointwise convergence, probability and time-average statements follow as in the constant-forcing theorem. In particular any weak limit of time-average probabilities with initial data in a bounded set is supported in a common compact ball and is invariant by time translation. Pointwise convergence forces any invariant probability to be the equilibrium measure by bounded convergence.

Every desired monomial is a fixed linear combination of coordinates of one added power. Finally the box contains a real relatively open subset of its active coordinate space and is therefore complex Zariski dense there. Projection onto the degree-one coordinates inverts the closed graph embedding. $\square$

## 2. Scheme selection

**Theorem 2.** Suppose a closed subscheme $X_S\subseteq\mathbb A^q$ over $\mathbb Q$ is specified for each $S\subseteq[n]$, with $X_S\subseteq X_T$ scheme-theoretically whenever $S\subseteq T$. There is a forcing family with one fixed linear observation and one fixed rational affine subspace such that the scheme-theoretic intersection of the reduced complex Zariski closure of the observed attractor with this subspace is exactly $X_B$ after complexification, by projection onto the same $q$ coordinates in every case. The identifications respect all inclusions between stages. Before slicing, every closure is smooth and irreducible.

**Proof.** Choose finite generating lists $f_{Sj}$ for the defining ideals $I_S$. Use $q$ always active coordinates $x$ in Theorem 1. Add one coordinate $u_{Sj}$ per generator, active precisely when $B$ is not contained in $S$. This is an increasing predicate. Take the monomial order sufficiently high for all the polynomials. Impose the fixed affine equations

$$
 u_{Sj}=f_{Sj}(x),
$$

written linearly in the observed coordinates. On the graph from Theorem 1 the inactive variables are identically zero. Active variables eliminate freely. The resulting coordinate ring is

$$
 \mathbb C[x]\Big/\sum_{S\supseteq B} I_S\mathbb C[x]
 =\mathbb C[x]/I_B\mathbb C[x] .
$$

This uses the sum of ideals without radicalization. All coordinates of the inverse embedding are the same polynomial expressions at every stage. The closure before slicing is an affine space in graph coordinates. $\square$

For instance, on any antichain one can prescribe unrelated affine schemes in the same ambient space and complete the diagram by the empty scheme below and the whole space strictly above. Small physical side lengths are harmless here because closure precedes intersection. The next theorem uses actual real points instead.

## 3. Topological selection on the real image

**Theorem 3.** For each $S\subseteq[n]$ let $K_S$ be a finite simplicial complex with $K_S\subseteq K_T$ if $S\subseteq T$. There exist a forcing family, a fixed linear hyperplane constraint on the state and a fixed linear observation such that the observed image of the actual global attractor intersected with that hyperplane has link at zero homeomorphic to $|K_B|$. Specifically the link is the intersection of the image with any sufficiently small sphere centered at zero. Radial normalization to the unit sphere gives exactly the positive spherical realization of the barycentric subdivision. The identifications preserve inclusions. One can use $D=2$ in Theorem 1 regardless of the dimensions.

**Proof.** Take one coordinate $v_\sigma$ per nonempty face of $K_{[n]}$ with active predicate $\sigma\in K_B$. On the monomial graph impose the single linear equation in the recorded quadratic coordinates
$$
 \sum_{\{\sigma,\tau\}\text{ incomparable}}v_\sigma v_\tau=0 .
$$
Add a dummy always inactive coordinate and include its square, so the constraint is a genuine hyperplane even for a chain. Observe only the face coordinates. Nonnegativity makes the support of every observed point a chain of active faces. Conversely all such points within the box occur. At a radius smaller than the least positive side length the upper bounds impose no additional restrictions. If there are no active faces the link is empty. Otherwise normalizing by the coordinate sum gives the usual simplicial realization, with inverse by Euclidean normalization. $\square$

In particular any finite filtration of complexes is possible by using the number of nonhalting programs to choose its stage. This is a statement about a section followed by projection. No such claim is needed about the homology of the full attractor.

**Theorem 4.** One fixed rational quadratic field with rational constant forcings has an undecidable simple-connectivity problem for the links of Theorem 3. The alternatives can be chosen as two connected finite complexes of equal dimension and identical integral homology. Also, for one fixed forcing of one fixed equation, deciding nullhomotopy of loops in the normalized link is undecidable, even for words in a finite alphabet of prescribed arcs.

**Proof.** Take the connected presentation complex $K$ of
$$
 \langle x,y,z\mid x^2=xyz,\quad y^3=xyz,\quad z^5=xyz\rangle .
$$
In abelianization the relation matrix has rows $(1,-1,-1),(-1,2,-1),(-1,-1,4)$, of determinant $-1$. Thus the complex has trivial reduced integral homology, using its cellular chain groups of ranks $1,3,3$. Its fundamental group is nontrivial. Map $x$ to $(12)(34)$, $y$ to $(135)$, and $z$ to the inverse of their product. Their product $xy$ is a five-cycle and all displayed powers map to the identity. Use a finite two-dimensional simplicial model, for example cap triangulated mapping cylinders of the relator loops by disks. Attach a filled triangle at one vertex. Take this triangle as the empty-index stage, and the whole enlarged complex as the singleton-index stage. Theorem 3 gives simple connectivity precisely for halting inputs.

For the fixed example use a Novikov–Boone presentation with undecidable word problem. The same simplicial construction with constant predicates and fixed nonhalting inputs places it in one normalized link. Edge loops for its generators after subdivision, mapped by radial normalization, use a fixed finite list of arcs. Concatenation represents multiplication and proves the claim. The presentation-complex method is also used in [the cubic conductor construction](../CubicSectionsAndQuadraticFlows/Pinching.md). $\square$

## 4. Exact costs invisible to the reduced set

**Theorem 5.** Given any positive integer $n$, one fixed forcing family and one fixed linear section of a reduced observation closure have the following properties.

* The section is supported at the origin for every input, and the actual real image also meets the section only at zero.
* The section length is $1+|B|$ and the embedding dimension is $|B|$. Computing even the parity of either quantity has precisely the same batch costs in ordinary halting queries as computing both. For successive batches of capacities $b_1,\ldots,b_r$ the condition is
$$
 \prod_j(1+b_j)\ge n+1 .
$$
* More generally, give each $S\subseteq[n]$ an arbitrary finite nonempty set of legal answers. Require any legal answer for the coordinate support of the Zariski tangent space of the section, read on the designated linear coordinates. The same product test holds with $n$ replaced by the least worst-case number of answer changes needed to remain legal on the deletion graph of subsets starting at $[n]$.

Inputs for these assertions can consist of the rational forcing vector alone, with the promise that it belongs to the constructed family.

**Proof.** Use one coordinate $v_i$ per nonhalting predicate, recording through degree two. Set all recorded quadratic coordinates equal to zero. The section ring is
$$
 \mathbb C[v_i:i\in B]/(v_i:i\in B)^2.
$$
This gives the point, length and tangent claims. It also identifies the tangent support with $B$ intrinsically, so any two tuples producing identical forcing must give the same subset.

A generating tuple is recovered by enumeration and exact comparison on the promise. Its halts enumerate a finite deletion walk, allowing simultaneous deletions as edges. Conversely from a program enumerating such a walk, let program $i$ halt exactly when the walk first removes $i$. This gives a forcing by the specified effective construction and preserves every legal answer. Apply the [finite evidence graph theorem, Theorem 2](../DecisionSwitches/Queries.md) to these two transformations. For the parity and full-value tasks any one-at-a-time deletion chain forces $n$ changes and no walk needs more. This proves the exact bound. $\square$

The same lower and upper bounds for parity apply to the dimension of the real link by using nested simplices of dimensions $0,1,\ldots,n$ indexed by subset size in Theorem 3. Thus a topological dimension in the real construction and a purely infinitesimal multiplicity in the algebraic construction can have identical computational costs despite the latter having constant point support.
