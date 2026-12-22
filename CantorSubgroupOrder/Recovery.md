# A sharp rank bound for simultaneous recovery constraints

Here is a quantitative form of analytic reflection using the synchronized trees that also occur in [the subgroup argument](Proof.md). All spaces below are Baire space or coded products thereof.

Let $A$ be an analytic set of possible records. Present it by a tree $T$ on pairs of natural numbers with a root, so $x\in A$ exactly when
$$
 T_x=\{s:(x\upharpoonright |s|,s)\in T\}
$$
has a branch. Let $F$ be an analytic set of forbidden infinite sequences of records. Assume $A^\omega\cap F$ is empty. Repetitions are allowed. Countably many constraints can be combined by union, and finite patterns of positive arity by ignoring the tail.

**Bound.** There is a single explicit countable ordinal $\rho$ such that the Borel enlargement
$$
 B=\{x : \operatorname{rk}(T_x)>\rho\}
$$
still avoids every forbidden sequence, in every set forcing extension with the same codes. Here rank is root rank, leaves have rank zero and a node above a branch has rank infinity. The strict comparison is sharp for every countable ordinal.

Present $F$ by a closed witness relation on $((x_i)_{i<\omega},w)$. Use its tree of finite approximations with level $n$ recording the first $n$ entries of $w$ and of each $x_i$ for $i<n$. Include the empty root even for an empty relation. At level $n$ adjoin nodes $s_i$ of length $n-i$ in $T_{x_i}$ for $i<n$. Order by simultaneous extension. Call the result $S$. A branch gives exactly a forbidden tuple with witnesses for all records, and conversely. Thus $S$ is well-founded. Take $\rho$ to be its root rank.

Fix a forbidden tuple and one witness. At any node consistent with these fixed data, if every active $s_i$ and every inactive root has rank at least $\alpha$ in its corresponding section, the node has rank at least $\alpha$ in $S$. Induct on $\alpha$. Zero and limits follow directly. For $\alpha=\beta+1$ extend each active witness by one step retaining rank at least $\beta$, and do the same from the new root at index $n$. Only finitely many choices are involved. The child satisfies the inductive hypothesis. At the root this rules out a forbidden tuple in $B$ by taking $\alpha=\rho+1$.

For each fixed node, rank at least a given countable ordinal is a Borel test by the same recursion using existence of a child at successors and countable intersections at limits, starting with node membership. The rank map on $S$ survives forcing and the induction applies to new records too. To see sharpness take the same rooted tree of rank $\rho$ on one clopen piece for every record there, and the full tree elsewhere. Use a first-bit partition so this defines a tree presentation. Trees of any countable rank exist by attaching below a root trees whose successor ranks have the prescribed supremum. Forbid a single constant tuple from the first piece with a unique witness. The synchronized tree maps level by level into the fixed tree by its first witness coordinate, giving the upper rank bound, and the induction gives equality. A weak inequality admits the forbidden tuple.

**Application.** Take records $(y,x)$ of observations and compatible states. Forbid $k+1$ distinct states at one observation, or infinitely many pairwise distinct states there if only pointwise finiteness is known. Add any countable collection of analytic constraints on simultaneous answers, for example violations of a distance bound between answers at two observations. Provided the original relation satisfies them, the same rank cutoff gives a Borel list containing every possible answer and satisfying all constraints together. Its sections are finite, so the Lusin–Novikov theorem gives a countable family of partial Borel functions listing them. Discard repetitions in order and take the first, second and subsequent surviving entries on their Borel domains. For a fixed bound $k$ this gives just $k$ partial functions. The enlargement may answer at observations outside the original domain.

