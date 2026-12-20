# The same removal question for typed arithmetic observations

This is a separate Manin/Ganz-style decidability test. Here the internal operations are Boolean tensor transports of finite sets of natural numbers. They are not assumed to occur in arbitrary gravitational systems.

## Syntax

A sort $u$ carries a vector of $d_u$ arbitrary finite subsets of the naturals, possibly empty. Primitive edges are Boolean matrices. An output coordinate is the union of the input coordinates selected by its row. Only named row probes return scalar sets. A vector variable may be transported along any well-typed path and then probed. Intermediate coordinates cannot otherwise be read. Distinct occurrences can share the same vector variable.

Scalar terms use these observations, scalar finite-set variables, singleton natural expressions, finite intervals with affine endpoints, the empty set and Minkowski sum. Natural expressions are nonnegative affine forms. The matrix of a sentence is a conjunction of set inclusions and Presburger conditions. There is no free scalar union operation. The base decision problem quantifies all variables existentially. A hierarchy extension permits alternating **natural** blocks, with all set witnesses local to the final existential block. The dual terminal convention negates a whole existential certificate with its variables universally quantified.

## Exact test

At $u$ collect the supports of all rows obtainable by pulling probes backwards along paths, multiplying matrices over Boolean OR and AND. Write $\mathcal M_u$ for the distinct nonempty masks. Say $k\preceq i$ when every reached mask containing $k$ contains $i$. Each mask is an upset of this preorder.

**Theorem.** If every nonempty mask at every sort is principal, the existential problem reduces to Presburger arithmetic. If one is not principal, existential truth is computably enumerable complete. More generally the latter case realizes the arithmetic hierarchy with the terminal conventions above. The principal test is effective in polynomial time on explicit matrices. It checks all substitutions by paths, including arbitrarily many trips around a cycle.

### The safe case

For a finite scalar set take its interval hull, retaining emptiness. Hull commutes with Minkowski sum and preserves inclusions. To realize **all** hulls of probes on one vector simultaneously, for each principal mask $C$ choose a generator $k_C$ with $C=\{i:k_C\preceq i\}$. Distinct masks have distinct chosen generators. At $k_C$ place the hull of the original observation for $C$, and set all unused coordinates empty. Any probe containing $k_C$ contains all of $C$, so this contributes only elements of its own hull. Each mask also sees its own generator. This constructs the required simultaneous hulls. Hull scalar variables independently. Empty masks stay empty.

Thus any solution has one with interval or empty coordinates, and the reverse is immediate. Emptiness flags, interval endpoints, addition and containment are Presburger definable. This also works pointwise for outer natural quantification with local set witnesses. It would not justify moving a set witness through an arbitrary universal set quantifier.

### Activation of union

A nonempty finite upset is principal exactly when every two of its elements have a common lower bound inside it. Iterate the pair condition to obtain a lower bound for the whole finite set. For a failing mask $C$ take $i,j\in C$ with no such bound. For each $k\in C$ choose a reached mask $B_k$ containing $k$ and missing $i$ or $j$. Use a fresh vector and let $V_B$ denote its observation along a realizing path. Impose
$$
 H\subseteq V_C,\qquad
 V_{B_k}\subseteq F\ \text{if }j\notin B_k,\qquad
 V_{B_k}\subseteq G\ \text{otherwise}.
$$
Then $H\subseteq F\cup G$. Conversely place $H\cap F$ at $i$, $H\cap G$ at $j$ and emptiness elsewhere. This proves exact definability of the indicated inclusion. Equality to a union follows by also imposing the opposite two inclusions.

### Multiplication with no multiplication primitive

For $s\ge1$ define a progression $P$ ending at $b$ using
$$
 \{0\}\subseteq P,\qquad P\subseteq\{0\}\cup(s+P),\qquad
 s+P\subseteq P\cup\{b+s\}.
$$
Here $s+P$ abbreviates translation by a singleton. Descent forces every element to be a multiple of $s$, the maximum must be $b$, and descent from the maximum supplies every intermediate multiple. Conversely the stated progression satisfies the constraints.

To enforce $xy=z$, choose $a\ge1,x,y,z$ and put $m=2a+1$. Require a progression $Q$ of step $m$ ending at $b$, and progressions of steps $m+1,m+y$ ending at $b+x,b+z$ respectively, each contained in $Q+[0,a]$. For either increment $h=1,y$, induction gives residue $jh\le a$ at index $j$ since the previous residue plus $h$ is at most $2a<m$ and membership forces it back into the allowed band. Thus each terminal index is $b/m$. The first forces $x=b/m$ and the second $z=xy$. Conversely take $b=xm$ and the genuine progressions.

Compile polynomial equations by gate variables and split signed coefficients between sides. The [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.4249/scholarpedia.7095) gives existential completeness. All finite witnesses are enumerable and verification is decidable. At fixed positive natural block depth, use an accepting certificate in a last existential block or forbid a rejecting certificate with a last universal block, putting all auxiliary variables there. This gives the corresponding $\Sigma_j^0$ or $\Pi_j^0$ completeness by starting polarity. Unrestricted finite prefixes give true arithmetic up to computable many-one equivalence by coding finite sets as natural numbers.

## Witness depth and removal

Backward breadth-first saturation starts from probes. Ignore empty or already seen rows at their sort. Check the principal criterion after each insertion. Failure persists on adding masks because the witnesses $C,i,j,B_k$ remain. Before failure there are at most $d_u$ distinct nonempty rows per sort, since each needs a different generator. Thus with $D=\sum_u d_u$ there are at most $D+1$ insertions through detection, and a witness needs depth at most $D$. Boolean row multiplication and the test are polynomial. To list all minimal generator sets one may apply this decision procedure to all sublibraries and retain minimal failures. Removal uses hitting sets because the explicit witnesses persist under extension.

The depth bound is attained with one dimension-$d$ sort for $d\ge2$, one probe $e_1$, and a matrix with rows $e_2,\ldots,e_d,\mathbf1$. The first $d$ observations are distinct singletons. The first full mask, at depth $d$, fails. For a different illustration put dimension two around a directed cycle with a single probe, identity transports except one with rows $e_2,\mathbf1$. Two complete laps yield the singleton pair and the full mask at the probe sort. Removing any edge leaves at most one probe path from each sort. The result drops to the Presburger case. Thus a single repeated internal operation can change decidability, and every edge of an arbitrarily long cycle can be essential.
