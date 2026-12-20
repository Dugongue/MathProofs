# Finite lattice transport and arithmetic activation

Here is a different boundary for the same detection method. It concerns unbounded natural numbers in finite sets. The conclusions are decidability and arithmetic completeness rather than polynomial hierarchy claims.

## Reduction to masks

Consider finitely many types. At type $v$ a variable is a finitely supported stream on the naturals with values in $L_v^{d_v}$ for a finite distributive lattice $L_v$ with bottom. Edges act pointwise by maps preserving bottom and binary joins. Each named measurement follows a typed path and returns the finite set of indices where an output coordinate dominates a specified nonzero join-irreducible. A join-irreducible is an element that cannot be expressed as a join of two strictly smaller elements. Intermediate coordinates can only be accessed by permitted measurements. A typical edge on chains is a max–min matrix.

Scalar variables are finite sets. Allow empty sets, singleton natural expressions, integer intervals with natural endpoints and Minkowski addition. Numeric conditions and expressions are Presburger. Existential truth asks for a simultaneous solution of scalar inclusions and numeric conditions. No scalar union is built in.

**Representation lemma.** Replace each coordinate at type $v$ by one independent finite set per nonzero join-irreducible $j$. At index $t$ decode the join of the $j$ whose sets contain $t$. This represents every stream, by induction decomposing each nonzero element into join-irreducibles. In a distributive lattice,
$$
 j\le a\vee b\quad\Longrightarrow\quad
 j=(j\wedge a)\vee(j\wedge b)
$$
forces $j\le a$ or $j\le b$. Thus each path measurement returns exactly the union of those input sets whose single supported generator would pass the test. The set of their coordinate labels is its mask. Hidden coordinates may have nonunique representations, but all their observations factor through the decoding. Surjectivity consequently preserves both existential and universal quantification. Join preservation alone without the prime property would not justify the test.

## Predicting the boundary

At each type collect all nonempty masks reached by pulling measurements backwards along directed paths. Write $k\preceq i$ if every such mask containing $k$ contains $i$. Each mask is upward for this preorder. Call it principal if it consists of all labels above a single member.

**Theorem.** If every reached mask is principal, existential truth reduces to Presburger arithmetic. Otherwise it is computably enumerable complete. With outer natural quantifiers and local terminal certificates the hard case realizes all finite arithmetic levels. A failure has a witnessing family of paths each of length at most
$$
 D=\sum_v d_v\,|J(L_v)|,
$$
where $J$ denotes the nonzero join-irreducibles.

**Proof.** Replace every scalar variable by its interval hull, retaining emptiness. This preserves inclusions because interval hull commutes with Minkowski addition. To realize the hulls of all measurements of a stream simultaneously, choose a generator for each principal mask and put the hull of that mask's original output at its generator, leaving unused coordinates empty. Different masks cannot share a generator. Any mask seeing a chosen generator contains its whole principal mask, so the construction adds nothing outside the intended hull. Every mask sees its own generator. Decode the stream. A solution therefore exists exactly when interval coordinates with emptiness flags suffice, a Presburger test.

If a finite nonempty mask $C$ is not principal, some $i,j\in C$ have no common predecessor inside $C$. Otherwise iterate the pair property to get a predecessor of all elements. For each $k\in C$ choose a mask $B_k$ containing $k$ but missing $i$ or $j$. With a fresh stream and its measurements $V$, impose
$$
 H\subseteq V_C,\qquad V_{B_k}\subseteq F\text{ if }j\notin B_k,
 \quad V_{B_k}\subseteq G\text{ otherwise}.
$$
This implies $H\subseteq F\cup G$. Conversely put $H\cap F$ at $i$, $H\cap G$ at $j$ and emptiness elsewhere in the independent-set representation. The conditions hold whenever the union inclusion holds.

For completeness, a progression of positive step $s$ ending at $b$ is specified by
$$
 \{0\}\subseteq P,\quad P\subseteq\{0\}\cup(s+P),\quad
 s+P\subseteq P\cup\{b+s\}.
$$
Finite descent forces multiples of $s$ and the maximum must be $b$. To require $xy=z$, take $a\ge1,x,y,z$ and $m=2a+1$. Require a progression $Q$ of step $m$ ending at $b$, and progressions with steps $m+1,m+y$ ending at $b+x,b+z$, both inside $Q+[0,a]$. For increment $h=1$ or $y$, the residue at index $j$ is $jh\le a$ by induction, since the next addition from an allowed residue cannot reach $m$. Hence both terminal indices equal $b/m$. The first gives $x=b/m$, the second gives $z=xy$. Genuine progressions witness the converse.

Arithmetic circuits now compile by existential gate variables. The Davis–Putnam–Robinson–Matiyasevich theorem supplies existential polynomial representations of computably enumerable sets. Enumeration gives the reverse upper bound. Use accepting certificates at a final existential block or forbid rejecting certificates with a final universal block, negating the full certificate including its set witnesses. This transfers the corresponding natural quantifier levels because all finite set witnesses have natural codes. The easy result for local witnesses does not assert unrestricted Presburger elimination of alternating set quantifiers.

Finally each edge pulls a mask back by union of the input masks for its selected output generators. Empty masks stay empty. Before a failure there are at most $D$ distinct nonempty masks over all types, since distinct principal masks need distinct generators. Pull back in increasing path length. Failure persists when further masks arrive because its explicit witnesses remain valid. If no new masks occur at a depth, closure is complete. This proves the bound. A single Boolean type of dimension $d\ge2$ with first-coordinate probe and matrix rows $e_2,\ldots,e_d,\mathbf1$ attains depth $d$. The first $d$ masks are singletons, then the full mask fails.

The Boolean special case and the arithmetic progression construction also appear in [the earlier typed observation argument](../InternalGenerators/Arithmetic.md). The lattice lift specifies exactly which additional observation levels it covers.
