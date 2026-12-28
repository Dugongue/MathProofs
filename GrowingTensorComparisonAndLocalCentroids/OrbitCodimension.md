# Orbit codimension and a sharp caveat about format

**Theorem.** For fixed $D$, ordinary equivalence of labeled dense tensors over explicit finite fields has deterministic polynomial-time decision whenever the geometric orbit of the source has codimension at most $D$. Even the tensor order may vary. The Frobenius cycle lengths on geometric transporter components and hence the extension-degree spectrum are obtained in the same bound. An invariant recognizable class contains all these sources. No orbit dimension oracle is needed.

Here is the reduction to *Deterministic ordinary equivalence for a fixed number of slices*. Reject any discrepancy in corresponding ranks along the way. Zero inputs, scalars, vectors and matrices have elementary rank comparisons with connected nonempty transporters. Remove unit modes by absorbing their scalars into another factor, retaining connected free scalar fibers.

Replace each mode by its support. For a mode of size $t$ with flattening rank $r$ and product $P$ of other dimensions, the original orbit dimension exceeds the compressed one by $r(t-r)$ from the support Grassmannian. The original orbit codimension thus exceeds the compressed one by $(t-r)(P-r)\ge0$. Transporter lifts in adapted bases add a free off-diagonal block and a general linear group, so preserve components and all extension comparisons.

For a concise largest mode $c>P/2$, replace its image in the other tensor factors by its annihilator in their duals, of dimension $P-c$. This operation is called castling. The distinguished basis change is uniquely determined by the others since the distinguished flattening is injective. Inverse transpose on the other factors identifies the two transporters, with regular inverse by solving for the unique distinguished change in fixed image bases. Orbit codimension is unchanged since stabilizer dimensions coincide and $Pc-c^2=P(P-c)-(P-c)^2$. For $c=P$ all images are full and comparison is immediate with connected transporter. Repeat support reduction and castling. Each nontrivial step decreases the sum of dimensions and never increases dense size.

At termination sort remaining dimensions using the same ordering on both sides, breaking ties by labels. Write $b,c$ for the largest two and $a$ for the product of the earlier dimensions. At order $h\ge3$ one has $b\le c\le ab/2$. Orbit codimension is at least
$$
abc-b^2-c^2-\sum_{i=1}^{h-2}n_i^2\ \ge\ (a-h)b^2,
$$
by monotonicity of $abc-c^2$ in this interval. Since $a\ge2^{h-2}$, the bound $D$ implies $a\le h+D$ and bounded $h$. The latter inequalities alone give a recognizable sufficient format test after reduction.

Group the earlier modes into a bounded slice space. Restrict its transformations to tensor products of the individual general linear groups. Inside $\mathrm{GL}_a$ this image is defined by the rank-one flattening minors on the reshaped matrix in $\bigotimes_i\operatorname{End}(k^{n_i})$. A rational nonzero pure tensor factors rationally by normalizing a nonzero entry. Invertibility forces each factor invertible. Add these equations to the projected transporter in the cited proof. The resulting nonempty projected transporter remains a coset of a closed group. The product representation has connected split scalar kernel, and the strict two-mode kernel is the connected group of units of an endomorphism algebra. Hence the connected-kernel and Lang arguments of that proof still apply. This proves the claims without increasing the number of elimination variables beyond a constant depending on $D$.

## Why the format invariant cannot replace orbit codimension

Every concise $n$-cube with $n\ge3$ embeds by an equivalence-preserving polynomial-size transformation into a concise triple with
$$
a^2+b^2+c^2-abc=4.
$$
Pad the second mode to $B=n^2-2$, then castle the third to $C=nB-n$. The new image is the annihilator of the old $n$-space in the product of the first two modes. A defect of first support would force the old image to contain a whole $B$-dimensional fiber. A defect of second support would force it to equal an $n$-dimensional fiber with second support one. Both are impossible. Third support is full by construction. The displayed invariant equals $2n^2+B^2-n^2B=4$. Reversing castling and compressing support recovers exactly the original comparison, over every extension. Thus a bound on this expression alone, even with initial conciseness, leaves the concise cube problem intact.
