# Sharp entropy intervals and simultaneous activation

For a finite union-closed family of size $m\ge2$, let $X$ be any random member and $p\le1/2$ an upper bound on every element frequency under its law. Write $a=\log_2m$ and let $h$ be binary entropy in nats. The [sharp entropy question](https://hexagonmath.org/abs/2612.07043v1) asks whether $H(X)\le a h(p)$ always holds. Independent bits of mean $p$ attain equality on a full cube. For the uniform law, this estimate would rule out all frequencies being below one half.

## Results and proof order

1. [Uniform intervals](Intervals.md) proves the sharp bound for **every** such family throughout $p\le c/\sqrt a$, and whenever $|p-(1-2^{-1/k})|\le c/(k\sqrt a)$ for some integer $k\ge2$. Here $c>0$ is absolute and nonexplicit. The proof uses two different noise channels to control missing patterns and excess multiplicities. It needs only the stability estimates through (9) of the next note.
2. [Entropy stability](Entropy.md) gives a sharp scalar inequality at fixed mean and entropy, a uniform stability estimate over all coordinate orders, and the equality classification at $p_k=1-2^{-1/k}$ for every $k\ge2$. It also gives a shorter argument for smaller intervals using disjoint members.
3. [Disjoint members](Fibers.md) proves the bound at **all** caps if the family contains $k\ge1$ disjoint nonempty members and has at most $2^{k+1}$ rows after including the empty set. The additional rows can meet the blocks arbitrarily. The final section also treats some families with unbounded ratios of total size to generated cube size.
4. [Simultaneous transport](Gates.md) increases the odds of every increasing event at once under a change of law with controlled relative entropy. It proves the sharp bound at **all** caps for arbitrary overlapping increasing activation rules on disjoint input and output families satisfying the law. There is no independence assumption on the row law.

For example, use a separate family from the disjoint-member theorem at every vertex and every edge of a hypergraph. Allow an arbitrary vertex choice. Allow a nonempty edge choice only if a specified quorum of its vertices made nonempty choices. Each edge can have its own quorum, and the edges may overlap arbitrarily. The resulting family satisfies the full sharp law, so its uniform law has a frequent element whenever it contains a nonempty row. Further layers can use whole such families as blocks.

The arguments are informal mathematical proofs. The intervals shrink with $m$, and neither structural theorem covers arbitrary union-closed families. The unrestricted sharp entropy law and Frankl's conjecture remain open here.
