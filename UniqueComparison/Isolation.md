# Optimal rounding for actual tensor comparisons

Let $X$ be the set of genuine comparisons of two explicit finite-field tensor systems in the model of [the full-order certificate](../UnambiguousTensorComparison/counting.md). This includes ordinary and special-linear tensor comparison and simultaneous constraints on products of determinant powers. Assume the component hypothesis of that certificate on positives. In particular the proof uses its frame procedures whenever large defining-characteristic components occur. For solvable stabilizers the frame part is unnecessary.

**Theorem.** On positives put $h=|X|$ and $j=\lfloor\log_2 h\rfloor$. Given any polynomial-time supplied list of positive polynomial-bit integers $T_i$ with sufficiently large polynomial initial bit length and successive bit-length gaps, a verifier accepts zero words on negatives and exactly $T_j$ on positives. Every accepting word outputs an actual map. Each map occurs either $\lfloor T_j/h\rfloor$ or $\lceil T_j/h\rceil$ times.

* The verifier is uniform if the characteristic $p$ is polynomially bounded in input length, even with unbounded explicit field degree.
* It is also uniform for arbitrary binary $p$ if every prime divisor of $h$ **other than** $p$ is polynomially bounded on positives. There is no bound on the multiplicity of $p$.
* For arbitrary binary $p$ and unrestricted orders the conclusion holds with polynomial advice depending only on input length. Alternatively a uniform verifier works with primitive elements supplied for the polynomial range of field degrees in §2.

All polynomial bounds are fixed for the family. The last case without advice or extra field data remains open here. This extends [optimal rounding for graphs](../IsomorphismAndExactPostselection/Fibres.md) without assuming an algorithm ranking arbitrary matrix-group cosets.

## 1. Isolating an index

Fix a candidate map $g$ checked directly. The unsigned comparison records of [the full-order theorem, §§1–5](../UnambiguousTensorComparison/counting.md) report $M\mid h$. Exactly one has $M=h$, and all others have $M\le h/2$.

Augment each record by digits and affirmative checks. We prove below that at full order there is a bijection between indices $0\le a<h$ and actual maps with one successful transcript per matched pair. Require the map to equal $g$. For each actual $g$ there is still one highest word at score $j$, and its report includes $a$ and $h$. Lower records may fail or have many extensions. Require $0\le a<M$ and polynomial bounds on time and length on every branch.

Give a word at score $i$ the target

$$
w_i(M,a)=\lfloor T_i/M\rfloor+[a<T_i\bmod M].
$$

Apply the first recurrence of [Rows](../IsomorphismAndExactPostselection/Rows.md) with highest mass one. From the previous count $F$, initially zero, form
$$
 F'=F+\sum_{u\text{ in row }i}(w_i(M_u,a_u)-F).
$$
Each subtraction rejects exactly the successful old indices in a domain of size $w_i$. If row words have length $m$ and current targets have at most $L$ bits, the new domain fits in $2^{L+m+1}$ indices whenever the old domain fits in every current target. The bit length of the ambient group order bounds the loss from division up to two rounding bits. Thus polynomial initial length and gaps suffice. The row words are independent of the targets. A branch makes at most one previous call per level. At the unique highest word the old count cancels and subsequent rows do nothing.

Finally guess $g$ itself in unique matrix encoding. Exactly $r=T_j\bmod h$ maps have the extra word. The variation distance from uniform is $r(h-r)/(hT_j)$, optimal by transferring units between fibres differing by at least two. This applies for example to sufficiently separated prime-exponent Mersenne totals.

## 2. Coordinates for scalar fibres

Use the compatible fields, sorted factor certificates and monomial systems of [the section proof, §§1–3](../FiniteFieldTensorEPAudit/circuits.md). Those procedures have unique transcripts, including the field identifications. A nonempty scalar fibre is a coset $C$ of a subgroup $L$ of a product of finite-field unit groups, specified by monomial equations. Sometimes we want $C/Z$ for an explicitly listed subgroup $Z\le L$.

Split the unit groups into prime-power parts. Only primes dividing $|L|$ need coordinates. For each such prime $\ell$ fix generators of the relevant cyclic primary groups in the compatible models. One can take a generator in a field with largest $\ell$-part and use powers for smaller parts via the common intersections of [the section proof, §2](../FiniteFieldTensorEPAudit/circuits.md). For all remaining primes the projection of $C$ is a singleton. Require an actual tuple $t\in C$, with digits in the chosen cyclic factors checked by forward powering against the corresponding primary projections. This gives unique digit data for a given tuple. There are no additional choices for omitted primary parts.

Order these cyclic coordinates once and use exponents $0\le e_i<n_i$ in a factor of order $n_i$. Let $L_i,Z_i$ be the subgroups with all previous coordinates trivial. Their images at coordinate $i$ have steps $d_i$ and $b_i$ in the cyclic group, with $d_i\mid b_i\mid n_i$, using step $n_i$ for a trivial image. Compute the sizes of the images by successive subgroup order ratios. For $L_i$ use the homogeneous section equations with the indicated primary projections set to one. For $Z_i$ use the list.

In each $Z$-orbit choose the representative with $e_i<b_i$ successively. After fixing earlier coordinates the remaining freedom is exactly $Z_i$, so the representative is unique. Given any allowed earlier prefix, the feasible next exponents before this restriction are a full residue class modulo $d_i$. The values below $b_i$ give each digit
$$
 \lfloor e_i/d_i\rfloor\in\{0,\ldots,b_i/d_i-1\}
$$
once. Every such choice extends, since subsequent normalizations leave the prefix unchanged. Thus mixed radix gives a bijection onto $C/Z$. No residue class of a fibre needs to be known before checking the tuple. For $Z=1$ index zero specifies one uniquely verifiable tuple.

### Availability of the generators

For polynomially bounded $\ell$, the successive root construction in [the section proof, §1](../FiniteFieldTensorEPAudit/circuits.md) suffices. For a maximal required order $\ell^a$, start with a primitive $\ell$th root, then take successive $\ell$th roots using first factors in fixed order. All intermediate absolute degrees divide a required field degree containing $\mu_{\ell^a}$. Transport the final root by the fixed embedding rules. This costs polynomial size also for binary $p$.

For polynomially bounded $p$, use [Shoup's primitive-root search](https://www.shoup.net/papers/primroots.pdf) giving a polynomial-size deterministic list containing a generator in small characteristic. To cover a requested absolute degree $d$ even if $p$ is large relative to $d$, work in degree $dp$ and take the norm to degree $d$. The norm sends a generator to a generator. Use the fixed field models and choose the first passing candidate by the complete factorization of the multiplicative order and the usual prime-divisor power tests. Those factorizations have unique sorted certificates. A full generator gives all required primary generators by powering.

For the advice assertion, fix a polynomial upper bound $B$ on the absolute degrees used from the field, section and model size bounds. It suffices to supply one primitive element in the fixed degree-$d$ model for each $1\le d\le B$ of the input characteristic. Here is why one polynomial advice string suffices even when the characteristic varies. All required field encodings have length bounded by a polynomial $b$ in input length, increasing it to cover the bit length of each field order. For a field of size $Q$, read a block of $b$ bits modulo $Q$ in a fixed enumeration. Every element has probability at least $1/(2Q)$ under uniform bits. If $Q-1$ has $s$ distinct prime divisors then
$$
\varphi(Q-1)/(Q-1)\ge\prod_{i=1}^s(1-1/(i+1))=1/(s+1),
$$
since the $i$th prime is at least $i+1$. A block therefore succeeds with probability at least $1/(4(b+1))$. Among fewer than $2^{b+1}$ possible encodings, a union bound shows that $8(b+1)(b+2)$ independent blocks have positive probability of hitting a generator in every required field. Fix one such string per length. Use the first passing block in each field, with no guessed block number left free.

## 3. Indexing the full comparison record

We spell out the group information used from [the full-order theorem, §§2–5](../UnambiguousTensorComparison/counting.md). All assertions here are needed only at full order. Let $H$ be the source stabilizer. Its action on the refined grades has kernel $P$, a coded $p$-group, and image $G_0$. The label action $\rho$ of $G_0$ has permutation image $\Pi$ and a normal subgroup $\Lambda\triangleleft\Pi$ with
$$
 \rho^{-1}(\Lambda)=K Y D,\qquad
 (KYD)/(YD)\simeq K/Z(K)=\prod_i S_i.
$$
Here $Y$ is the direct product of the coded small nondefining prime groups. The abelian $D$ is the part of $L=G_0\cap A^\times$ at primes above the ambient dimension cutoff, $A$ the recorded commutative reduced algebra. We have $YD=Y\times D$. The $S_i$ are the simple central quotients of the commuting components. In particular
$$
 h=|P|\,[\Pi:\Lambda]\,\Bigl(\prod_i|S_i|\Bigr)\,|Y|\,|D|.
$$

**Starting comparison and label lifts.** The full comparison record specifies a graded subspace $rA$ and a feasible section over $rA^\times$. Use its fixed invertible representative $r$ and the index-zero tuple of §2 for its scalar parameters. The homogeneous scalar group is $L$, since ratios of feasible graded lifts lie in $G_0\cap A^\times$ and each such element preserves feasibility. For fixed graded parameters the triangular correction in [the section proof, §3](../FiniteFieldTensorEPAudit/circuits.md) gives an actual lift by fixed linear pivots and displacement representatives. This selects a single comparison $g_0$. The same construction on the source generator records gives a graded lift for each canonical generator $\tau$ of $\Pi$ whose label lies in $\tau\Lambda$. This suffices for products and inverses because $\Lambda$ is normal.

**Permutation quotient.** At the first point take the $\Lambda$-orbits in its $\Pi$-orbit, ordered by least point. For each choose a fixed transporter in $\Pi$ of the first point to the least point of that orbit. These represent the cosets of $\Lambda\Pi_1$ in $\Pi$, with $\Pi_1$ the point stabilizer. Indeed the orbit of the first point under $\Lambda$ has setwise stabilizer $\Lambda\Pi_1$ by normality. Recurse on $\Pi_1/(\Pi_1\cap\Lambda)$. Stabilizer chains and orbit transporters give polynomial straight-line products in the recorded generators, with fixed choices of order. Equivalently the canonical transversal generators already include a transporter for each attainable next image. Use their graded lifts above. The resulting products represent the quotient of $G_0$ by $KYD$ exactly once.

**Remaining factors.** For each simple factor choose the representative described below. Their product represents every coset modulo $YD$ once inside $KYD$. Append an element of each coded factor of $Y$ by its ordered pivot digits from [the linear audit, §1](../FiniteFieldTensorEPAudit/structure.md). Append an element of $D$ by §2, imposing its prime-part restriction on $L$ by a power equation. This gives every element of $G_0$ once. Lift it to an actual self-comparison by the same fixed triangular correction, then multiply on the right by the ordered pivot digits for $P$. These are available for arbitrary binary $p$. The resulting element of $H$, multiplied on the left by $g_0$, gives all of $X$ bijectively.

All homogeneous groups requiring scalar coordinates thus far have order dividing $h$. For a listed component the conjugation action on its generating list has kernel its center. Index its simple quotient by permutation chain digits as above with trivial denominator subgroup, lifting the transversal products by the given matrices. This includes the full-list case. The only remaining issue is a framed simple factor.

## 4. Framed factors

Use the finite Lie models, ordered root subgroups and affirmative coordinate checks of [the Lie-type audit, §§1–4](../FiniteFieldTensorEPAudit/algebra.md). A frame is a homomorphism from the simply connected finite model to the actual component, inducing an isomorphism of simple central quotients. The digit representation there evaluates its matrices on root words, including torus coordinates by the rank-one root formulas. Thus it suffices to index the model modulo its center $Z$ and use one lift per index.

Use a Frobenius endomorphism $F$ in the model and the unique Bruhat coordinates
$$
 u\,t\,n_w\,v,\qquad
 u\in U^+,\quad t\in T,\quad
 v\in U_w=U^+\cap n_w^{-1}U^-n_w
$$
over the algebraic closure as in [the Lie-type audit, §2](../FiniteFieldTensorEPAudit/algebra.md). Here $T$ is the split geometric torus. The Weyl element $w$ must be fixed under the induced diagram action. Then both unipotent factors must be fixed, and the torus condition is
$$
 F(t)\,F(n_w)n_w^{-1}=t.
$$
For ordinary twists the chosen representative is fixed. In general the discrepancy belongs to $T$. For the special twists the center on geometric points is trivial, so one can guess its torus tuple and check the adjoint matrix uniquely. The equation has solutions because on cycles of coroot coordinates it reduces over the closure to taking a nonzero power root, with composite Frobenius power strictly greater than one. Solutions lie in the model field fixed by a suitable power of $F$, by uniqueness of the chart and the split representative over the prime field. They form a coset of $T^F$.

The center $Z$ of the finite cover acts on the torus coordinate only. Use §2 on that coset modulo $Z$, which has the polynomial-size list from the Lie-type audit. The torus equations are monomial equations in the model field. Every prime of $|T^F|$ divides either $|S_i|$ or $|Z|$, since $T^F$ lies in the finite cover. Thus in the second uniform regime these orders require only polynomially bounded primes, the torus order being prime to $p$.

**Unipotent digits.** Use the filtration by root heights for ordinary twists and by commutator layers for the special twists from [the Lie-type audit, §2](../FiniteFieldTensorEPAudit/algebra.md). The same filtration restricts to the inversion roots of $w$ defining $U_w$, since this root set is closed under positive root combinations that are roots and is stable under the twist. Each additive layer has a fixed space given by prime-field linear equations. A fixed prefix lifts to the next layer by an affine equation with linear part $F-1$. On each root cycle, substitution leaves an equation $c x^{p^a}-x=b$ over the closure, with $c\ne0$ and $a>0$. A solution exists and the resulting fixed prefix is defined over the model field, since a power of $F$ is split Frobenius there. Use fixed pivots for one solution plus independent prime-field digits in the kernel. This indexes all lifts once.

Write $p^{a_\alpha}$ for the power appearing on a root parameter in $F$. The kernel on a cycle has size $p^{\sum a_\alpha}$ over that cycle, by the same equation with zero right side and nonzero linear term. Consequently $|U_w^F|=p^{A(w)}$ where $A(w)$ is the sum of $a_\alpha$ over the positive roots sent negative by $w$. In bounded special types one can list all Weyl elements. In all unbounded types the $a_\alpha$ are equal within the model and $A(w)$ is a fixed multiple of ordinary length.

**Choosing a cell without listing an unbounded Weyl group.** The number of indices for $w$ is the common factor $|(U^+)^F|\,|T^F|/|Z|$ times $p^{A(w)}$. For unbounded rank, decompose the Weyl group through a chain of diagram-stable standard parabolics. In type $A$ delete the two endpoints together when the diagram reverses, otherwise one endpoint. In types $B,C,D$ delete the end of the long arm, stopping in bounded rank. The ordinary twist of $D$ preserves these deletions. The permutation and signed-permutation descriptions give indices at most $(r+1)r$ or $2r$ at rank $r$, and the number of steps is linear. Triality and the exceptional types have bounded rank.

At each deletion write $w=x y$ with $y$ in the smaller parabolic and $x$ the unique shortest representative of the coset. Lengths add. Indeed remove right descents belonging to the smaller simple system until none remain. The result sends all its simple roots, hence all its positive roots, to positive roots. Appending a reduced expression in the smaller system then increases length at each step, by the root sign criterion. This proves minimality and uniqueness. Enumerate the polynomially many representatives by left multiplication by simple reflections followed by this reduction, starting at identity. Uniqueness shows that a fixed $w$ has both factors fixed under the diagram action. Keep the fixed representatives. The weights $p^{A(w)}$ multiply down the chain, so at each level allocate to a representative its weight times the sum of the suffix weights. The latter sums are products of the later level sums. This selects $w$ and an index below $p^{A(w)}$ bijectively by integer division with remainder. All weights have polynomial bit length. The unipotent and torus digits now complete the chart.

This constructs a unique successful encoding for every map at full order. The proof uses the earlier group certificates as mathematical inputs, including their field and frame conventions. It gives neither a polynomial-time search for an accepting word nor a way of removing all lower-order records from the unrestricted comparison verifier.
