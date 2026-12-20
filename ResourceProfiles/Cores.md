# Uniform local simulation and cancellation for Boolean tensors

## One program across all settings

Fix $r\ge2$ sites with finite alphabets $X_i$ and a finite set $P$ of settings. A device is a family of supports $R_p\subseteq\prod_i X_i$. A simulation $R\to S$ uses a single relation $A_i\subseteq X_i\times Y_i$ at each site, independent of $p$. The image of each support under the product relation must equal $S_p$. This is Boolean local tensor transformation. Composition is relational composition.

Store on every tuple the set of settings in which it is active. Monotone devices on a finite stock poset can store just the minimal settings of each such set. **Exact comparison** amounts to assigning each source letter a subset of target letters. For every target tuple, union the labels of all source tuples mapping to it and require equality to its label. Necessity follows by expanding the Boolean product, sufficiency by reading back the relations. An equivalent witness search picks a source tuple for every active target occurrence at each setting, inserts the required letter pairs, and checks that no forbidden occurrence is created anywhere. If a solution exists these pairs can be taken inside it.

Checking settings separately can fail even for nested supports. Take the constant source $I_2$ and the target $\{(1,1)\}$ then $I_2$. Separate maps work. A fixed map has constant image.

## Literal recovery theorem

A slice fixes one letter at one site and collects all tuples of remaining letters **together with their settings**. Remove any slice that is a union of other slices in that mode, allowing the empty union. Deletion is a projection, and the reverse relation copies the contributing letters to the deleted letter while retaining their original outputs. Iterate to a reduced family $K(R)$. For the all-empty family allow all alphabets empty.

**Theorem.** If a reduced $R$ goes to $S$ and back, the forward relations contain injections at every site exhibiting $R$ as a literal induced subfamily of $S$, simultaneously at every setting. Consequently two devices simulate each other exactly when their reduced families agree up to independent permutations. Every reduction order gives the same core up to those permutations. It minimizes the number of letters at every site simultaneously.

**Proof.** Write $A$ for the forward map and $B_0$ for a return. Take a common positive power of the local composites $B_0 A$ making each idempotent. Indeed in each finite semigroup powers eventually repeat periodically, so take a large common multiple of the periods. Write this return cycle as $E_i=B_i A_i$ by absorbing the extra traversals into the return. The full product fixes $R$. Applying just $E_i$ to that fixed image leaves it unchanged by idempotence. Thus each slice at $x$ is the union of the slices at letters $z$ with $E_i(x,z)=1$, using output-first matrix notation. Irredundancy forces $E_i(x,x)=1$.

Choose $f_i(x)$ reached from $x$ by $A_i$ and returning to $x$ by $B_i$. If two letters share a witness the two off-diagonal entries of $E_i$ are present, forcing both slice inclusions and hence equality, impossible for distinct letters. Forward transport gives every required occurrence on these injections. Return transport rules out every extra occurrence. This proves literal recovery. Apply it in both directions to two reduced representatives and use finite cardinalities. Applying it with any intermediate gives minimality. $\square$

**Rigidity.** Between equivalent reduced devices each conversion contains a unique tuple of permutation isomorphisms. After relabeling by the selected isomorphism the relations include the diagonals. An extra arrow $x\to y$ is possible exactly when the slice at $x$ is contained in the slice at $y$, by keeping all other coordinates fixed. All such arrows may be added independently since each local map alone preserves the family. A permutation moving only upward in a finite partial order is the identity by tracing cycles. This proves uniqueness and shows that the selected isomorphisms compose. The total number of conversions is the number of isomorphisms times $2^m$, where $m$ counts strict comparable pairs across all site slice orders.

## Composition and cancellation

Direct sum uses disjoint site alphabets and only same-summand tuples. The external tensor product pairs letters and uses independent settings $(p,q)$, requiring both support conditions. Simulations compose under both operations. For a shared setting restrict the external product to the diagonal and reduce again. Any setting substitution is a pullback of labels followed by reduction. A shared product need not stay reduced.

For external products of nonempty families,
$$
 K(R\otimes T)\cong K(R)\otimes K(T).
$$
Indeed each reduced slice has a point missed by all its strict subslices, or it would be their union. Product slices are nonempty rectangles after regrouping coordinates and settings. Containment is factorwise and the pair of private points excludes every strict subrectangle from the slice list. No distinct slices coincide. Thus the product is reduced. Direct sums of reduced devices are reduced by disjointness in the other coordinates.

**Cancellation.** If $T$ has some supported occurrence and $R\otimes T$ and $S\otimes T$ are mutually simulated, then $R$ and $S$ are mutually simulated. Work on cores. For a finite test with $r$ sorts of vertices and edges marked by settings $p$, count sort-preserving maps taking each marked edge to a supported tuple at its setting. Fix $q$ with a supported tuple of the reduced $T$ and mark every test edge by $(p,q)$ in the product. The count factors into the counts on the two cores, and the second factor is positive by collapsing each sort to the corresponding letter of that tuple. Cancel. Equality of all such counts implies isomorphism. In detail, subtract maps with nontrivial kernel partitions within sorts, counted by injective maps of smaller quotient tests. Induction gives equality of injective counts, hence embeddings in both directions by using the two cores as tests. Equal sort sizes and equal edge counts per setting make these bijections isomorphisms. Empty devices follow directly. Likewise equivalent positive external powers of the same exponent imply equivalent bases by using repeated setting labels and taking integer roots.

## A sharp distinction for one-way conversion

Write $T_m$ for the order matrix $[i\le j]$ and $I_k$ for equality. For $k\ge2$, $T_{k^2}$ cannot produce $I_k$ since its row neighborhoods are nested and remain so under both local union maps. Yet
$$
 T_{k^2}\otimes T_k\longrightarrow I_k\otimes T_k .
$$
In both modes select the labels $((b-1)k+a,k+1-b)$ for $1\le a,b\le k$. Comparison across different blocks fails in one coordinate, within a block it is precisely the order on $a$.

Any nonzero matrix catalyst $C$ needs at least $k$ reduced rows and $k$ reduced columns. The maximum induced matching size cannot increase under local maps, since for each diagonal output one can choose a supported preimage and forbidden crosses must remain absent. In $T_{k^2}\otimes K(C)$ rows with the same second letter are nested, so an induced matching has at most as many edges as there are reduced rows of $C$. The target has at least $k$ by repeating one edge. Transpose for columns. This proves sharpness. Cancellation of mutual simulation and catalytic assistance for directed simulation coexist.

The [Lean selection lemma](Engine.md) covers the injection and induced-support argument once the single-mode fixed-slice equations have been established.
