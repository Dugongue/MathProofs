# Removing degeneration and arbitrary catalysts at equal matrix size

For a nonempty list $P$ of positive integers let $T_P$ have matrix slices given by the identity matrices on disjoint diagonal blocks of sizes $a\in P$, one separate slice per occurrence. Work over $\mathbb C$. Write $PD$ for the list of all pairwise products with multiplicities, and $|P|_1$ for the sum of the entries. A degeneration means membership in the Zariski closure of images by three linear maps to the target format. Group corresponding legs in tensor products.

**Theorem.** Let $|P|_1=|Q|_1$. For each positive integer $R$ the following are equivalent.

1. For some nonzero three-tensor $C$ of second flattening rank at most $R$, the tensor $T_P\otimes C$ degenerates to $T_Q\otimes C$.
2. For some nonempty list $D$ with $|D|_1\le R$, one can partition the entries of $PD$ into groups whose sums are the entries of $QD$.
3. There is an exact restriction with a returned block catalyst $T_D$ whose largest flattening rank is at most $R$.

In particular the least catalyst cost, measured by largest flattening rank, is the same for degeneration and restriction. Replacement of the catalyst is allowed. The unbounded existence question still has an existential integer list in its criterion.

The implication from 2 to 3 uses common row and column permutations and identification of the flags in each group. The reverse direction from 3 to 1 is immediate. The issue with 1 is that indecomposable direct summands need not persist in limits. We instead count stable constituents in a suitably chosen subrepresentation.

## A subrepresentation selected by the catalyst

Trim $C$ to its flattening supports. This preserves the degeneration by composing with inclusion and projection. Regard the slices of $C$ as arrows $V\to W$ of the two-vertex quiver with parallel arrows, where $V$ is the dual second leg and $W$ is the first leg. Put
$$
 \rho=\min_{0\ne U\subseteq V}\frac{\dim C(U)}{\dim U},
 \qquad C(U)=\sum_j C_j U .
$$
The minimum is positive because the common kernel is zero. For any pair of spaces $(U,Y)$ use the additive weight $\theta=\dim Y-\rho\dim U$, scaled by a positive denominator when an integral weight is required. Every subrepresentation of $C$ has nonnegative weight. This property holds for direct sums by intersecting a subrepresentation with the first summand and projecting to the rest. Appending zero arrows does not change it.

In any representation with that property, weight-zero subrepresentations are closed under sums and intersections by additivity. They therefore have a unique largest member. For a direct sum it is the direct sum of the largest members, by the same intersection and projection argument and comparison of dimensions. Write $L$ for this member in $C$. It is nonzero by attainment of the minimum, and it is semistable in the convention that total weight is zero and subrepresentation weights are nonnegative.

Use the semistable category at this weight. Its simple objects are the stable representations. We use the standard separatedness consequence of [King, *Moduli of representations of finite dimensional algebras*, Proposition 3.2 and Theorem 4.1](https://www.math.uni-bielefeld.de/~sek/sem/stability/king.pdf). For a fixed dimension vector, if two sequences of semistable representations are termwise isomorphic and converge to semistable limits, the limits have identical multisets of stable factors. Indeed the two points of the moduli space agree at every step, hence at the limit, and its points classify associated graded objects. The semistable locus is open, also seen by projecting the closed incidences of forbidden dimension vectors from products of Grassmannians. A weight-zero subquotient along a weight-zero filtration of a semistable object is semistable by lifting subobjects.

Let $L$ have distinct stable types $S_i$ with multiplicities $m_i$ and domain dimensions $u_i=\dim (S_i)_V$. These dimensions are positive and so are the codomain dimensions, since $\rho>0$. Define $D$ to contain $u_i$ entries of value $m_i$ for every $i$. Then
$$
          1\le |D|_1=\dim L_V\le \dim V\le R .
$$

## The integral packing survives the limit

Take a sequence of images converging to the desired target. This is possible because the image of the parameter space is constructible over $\mathbb C$, so its ordinary and Zariski closures coincide. The first two maps are eventually invertible since source and target have equal full matrix-leg dimensions. The third map just mixes the arrows, after which the two invertible maps change bases.

Before arrow mixing the source is the direct sum, over occurrences $a\in P$, of $a$ copies of $C$ padded by zero arrows outside the corresponding flag. Keep the direct sum of the copies of $L$ and filter it one copy at a time by a fixed composition series for $L$. These subrepresentations remain subrepresentations after arbitrary arrow mixing. Transport the whole filtration by the two basis changes. Pass to a convergent subsequence in the two flag varieties. Incidence is closed, so the limiting filtration consists of target subrepresentations of weight zero. Its largest term has the dimensions of $|P|_1$ copies of $L$, hence is exactly the largest weight-zero subrepresentation of the target because $|P|_1=|Q|_1$.

All limiting successive quotients are therefore semistable. One can take converging bases adapted to the flags by local flag charts, so the corresponding quotient representations converge as well. They are eventually semistable by openness. For fixed occurrence $a$ and type $i$ there are $a m_i$ such quotients, termwise isomorphic since all copies in that flag use the same arrow mixing. Their limits have a common multiset of stable factors by the moduli argument.

On the target side the stable constituents are copies of $S_j$ padded with zero arrows outside the target flag $b\in Q$, each with multiplicity $b m_j$. Different flags give nonisomorphic types because each stable constituent has a nonzero arrow. Within a flag the distinct types stay distinct. Denote by $c_{ai,bj}$ the multiplicity of that target type in the limit of one source quotient of label $(a,i)$, indexing repeated entries by occurrence. Jordan–Hölder uniqueness and domain dimensions give
$$
 b m_j=\sum_{a,i} a m_i c_{ai,bj},
 \qquad u_i=\sum_{b,j} c_{ai,bj}u_j .
$$
Thus each of the $u_j$ bins of size $b m_j$ receives $c_{ai,bj}$ items of size $a m_i$ from each source label. The second identity uses every item exactly once. This proves 2.

## Strong NP-completeness with all tensor-power ranks supplied

For these equal-size inputs, ordinary degeneration is equivalent to exact partition of $P$ into $Q$ by taking $R=1$. Deciding degeneration, or deciding exact restriction, is strongly NP-complete even for $3m$ source flags and $m$ target flags with all target sizes equal to $B$ and each source size strictly between $B/4$ and $B/2$. Use [Garey and Johnson, 3-PARTITION (SP15)](https://perso.limos.fr/~palafour/PAPERS/PDF/Garey-Johnson79.pdf) with polynomially bounded numbers. The fully written arrays have polynomial size and binary entries. A partition is a certificate, and the bounds force triples. Equivalently the same hardness holds for orbit closure after padding the target flag space with zeros to source size, since invertible matrices are dense in square matrices and projecting off the padding recovers the original degeneration.

On both sides, writing $N=mB$, the ordinary and border ranks of **every** grouped power of order $k\ge1$ are exactly $N^k$, by matrix-leg flattening and the diagonal decomposition. Thus even the whole rank sequence together with its exact exponential growth rate does not settle this decision. This is a conversion hardness theorem. It gives no hardness for approximating asymptotic rank itself.

The bounded catalyst version with a unary bound belongs to NP by the packing criterion and is NP-complete when the bound is part of the input. The preceding reduction uses bound one.

## A strict separation for arbitrary catalysts

Take $P$ consisting of three copies of $2$ and $Q$ consisting of two copies of $3$. The divisibility of $\gcd(PD)$ into $\gcd(QD)$ required by packing fails for every $D$ since these numbers are $2\gcd D$ and $3\gcd D$. Thus even degeneration with an arbitrary finite catalyst fails. Yet the conversion succeeds at unit asymptotic rate. In fact at every grouped power $k$, **two** direct-sum copies of the source restrict to one copy of the target. Each of $2^k$ target bins needs $\lceil 3^k/2^k\rceil$ source blocks of size $2^k$ if the last is compressed. The total number used is at most $3^k+2^k\le 2\cdot 3^k$. Merging the flags completes the restriction. For the definition with no extra direct sums, one more source power supplies two copies by restriction, and a rate above one is impossible by flattening. The same argument gives unit asymptotic rate and failure under catalytic degeneration for $b$ blocks of size $a$ versus $a$ blocks of size $b$ whenever $1<a<b$ and $a$ does not divide $b$.

## NP-completeness at each prescribed budget, with exact cost on yes instances

For every fixed $K\ge2$, deciding catalytic degeneration with budget $K$ is strongly NP-complete even for the equal-size binary tensors above with twice as many source as target flags. The same holds for catalytic restriction. The promise is minimum cost exactly $K$ versus strictly greater than $K$ (possibly infinite). The reduction is uniform in unary $K$. We may price a catalyst by its largest flattening rank or just its second flattening rank.

Start with [exact cover by triples](https://perso.limos.fr/~palafour/PAPERS/PDF/Garey-Johnson79.pdf), discarding instances with an uncovered element as trivial negative cases. Use nonempty universes. Form a system of equations, each summing distinct nonnegative variables to one. Introduce variables $u_1,\ldots,u_K,s$ with
$$
 \sum_i u_i=1,\qquad u_i+s=1\quad(1\le i\le K).
$$
For each element impose
$$
 s+\sum_{E\ni e} x_E=1
$$
where $x_E$ is the variable of triple $E$. Every variable occurs at least twice. In a solution on the grid $\{0,1/t,\ldots,1\}$, the forced value $u_i=1/K$ implies $K\mid t$. At $t=K$ a solution is equivalent to an exact cover by reading the $x_E$ of value $1/K$.

### A numerical realization of the grid

Construct items and bins so that a packing of $t$ copies of the items into $t$ copies of the bins is equivalent to a grid solution. First work with formal integer linear forms. Every equation $j$ receives independent symbols $b_j^+,b_j^-,h_j$. At each incidence with this equation introduce a positive and a negative position. The two token values for a position of sign $\sigma$ are
$$
      b_j^\sigma\quad\text{and}\quad b_j^\sigma+\sigma h_j,
$$
called off and on respectively. Supply globally for each sign one on token and $\deg(j)-1$ off tokens, where the degree counts incidences.

For each variable list its incident equations in any order, visiting first all their positive positions and then all their negative positions **in the same order**. On this cycle put one selector item $a_i$ per position with $a_1$ a fresh independent symbol for this variable and
$$
      a_{i+1}=a_i+\sigma h_j
$$
at position $i$ of sign $\sigma$ and equation $j$. The cycle closes. The selectors are distinct as formal forms, since the running sets of $h$ symbols are the growing prefixes and shrinking suffixes of a list of distinct labels. At position $i$ require a bin of value
$$
      a_i+b_j^\sigma+\sigma h_j=a_{i+1}+b_j^\sigma .
$$
Thus the only two-item solutions as formal identities are selector $i$ with on or selector $i+1$ with off. The fresh variable symbol forces one selector from that variable, the $b$ symbol forces the token type, and distinctness then forces the selector. Total item and bin sums agree because the two signs of each equation cancel and the selectors are counted once.

Numerically specialize all symbols to positive integers avoiding every unintended pair equality, allowing repetition within pairs. For $H$ forbidden nonzero linear forms, assign symbols in order from $1,\ldots,H+1$, avoiding at each step the at most $H$ values that would zero a form whose last nonzero coefficient occurs now. This uses polynomial time and polynomial size values. Add a common large integer to every item and twice that integer to every bin to make all values positive. Double the resulting values and add one to each token and to each bin, leaving doubled selectors unchanged. For a mixed pair the equality test is unchanged, and the other pair types fail by parity. Call these numbers the offsets. All bin offsets are odd.

Finally add $M$ to every item offset and $2M$ to every bin offset, with $M$ greater than $10K$ times the largest offset. Each bin in an ordinary packing must take exactly two items. In a $t$-copy packing let $n_i$ count the bins at position $i$ taking on. Selector $i$ is used $n_i+t-n_{i-1}$ times, forcing $n_i$ constant on each variable cycle. The on-token counts give exactly the equations on division by $t$. Conversely any grid solution prescribes these integer counts and uses every token and selector. This proves the numerical realization.

### Excluding nonuniform auxiliaries

Use all items as $P$ and all bins as $Q$. If $D$ with $|D|_1\le K$ allows a packing, let $d$ be its smallest entry and $t$ its multiplicity. Consider a bin scaled by $d$. It cannot hold three or more items since every scale is at least $d$. If it holds one or two items the sum of their scales must be $2d$ by the choice of $M$, as the total offset error is less than $M$. A single item would have scale $2d$, impossible since the bin offset is odd. Thus both scales are $d$. These bins use all items at the least scale by counting, so dividing by $d$ gives a $t$-copy packing. Hence $K\mid t$, forcing $t=K$ and $d=1$. Conversely a cover gives a packing with $K$ copies at scale one. Together with the theorem, this proves the claimed gap even against arbitrary catalysts and limiting transformations.
