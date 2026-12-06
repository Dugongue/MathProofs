# Three-member promise equivalence classes

**Theorem.** Suppose every polynomial-time promise equivalence family whose equivalence slices have classes of size at most three and equivalent lengths differing by at most one bit admits a polynomial-time complete invariant on its equivalence slices. Then NP = RP and PH = BPP. Under the analogous hypothesis for ordinary polynomial-time equivalence relations, UP is contained in RP. These are informal proofs.

A promise family is described by a polynomial-time relation $R(a,u,v)$. A complete invariant must satisfy $f(a,u)=f(a,v)$ exactly when $R(a,u,v)$ on every parameter $a$ for which the slice is an equivalence relation. The construction below makes the equivalence slices exactly the parameters with at most one witness. [Fortnow–Grochow, Definition 4.5 and Theorem 4.6](https://arxiv.org/html/0907.4775v2#S4.SS1)

## A relation with a chain for each witness bit

Let $V(a,w)$ be a polynomial-time witness verifier with prescribed witness length $k$ polynomial in $|a|$. Cases with witness length zero can be decided directly. Pad a witness with a fixed zero bit when necessary and view it as a vector $\widehat w$ of even dimension $D\ge k$. Let $J$ act as $(x,y)\mapsto(y,x+y)$ on consecutive pairs over $\mathbb F_2$. The maps $I$, $J$, and $I+J$ are invertible.

For each witness-bit index $\alpha$, use disjoint levels with points $(u,s)$ at level $i$, where $u\in\mathbb F_2^D$ and $s\in\{0,1\}^i$. Encode the index and $u$ in fixed-width fields and let the suffix length specify the level. On the boundary from level $i$ to level $i+1$, a witness with $w_\alpha=i\bmod 2$ induces the map
$$
(v,sb)\longmapsto (v+L_b\widehat w,s),\qquad L_0=I,\quad L_1=J.
$$
Declare a lower point and its upper preimages equivalent, and declare the two upper preimages of the same lower point equivalent. Add equality. These pair rules are evaluated by recovering the candidate witness from the points and checking $V$. For a cross-level pair, the final upper bit determines $L_b$ and the difference of the vector fields determines $\widehat w$ via its inverse. For an upper pair with opposite final bits and the same preceding suffix, the difference of the vector fields gives $\widehat w$ via the inverse of $I+J$. Check the padding and the required witness bit in both cases. All other distinct pairs in the chain are unrelated.

With exactly one witness, the active boundaries alternate, so active boundaries never share a level. On each active boundary the map is exactly two-to-one. It partitions the two levels into triple classes, each comprising one lower point and two upper points. With zero witnesses all classes in the chains are singletons. All equivalent pairs differ in length by at most one bit.

Add a separately tagged block of points in $\mathbb F_2^{k+1}$, relating distinct points precisely when their difference is $(1,w)$ for a verified witness $w$. Zero witnesses give singletons and a unique witness gives pairs. If there are two distinct verified witnesses with corresponding vectors $d_1,d_2$, there are edges from $0$ to $d_1$ and from $d_1$ to $d_1+d_2$. The nonzero difference $d_1+d_2$ has first bit zero, so there is no edge from $0$ to $d_1+d_2$. This makes the slice nontransitive. All malformed points are singleton on equivalence slices. The complete relation on triples $(a,u,v)$ is polynomial-time decidable. For an unambiguous verifier it is an ordinary equivalence relation by additionally including the parameter in the input strings and disallowing pairs across parameters.

## Extracting a witness

Fix a parameter with a unique witness and fix an index $\alpha$. Let $T$ be a polynomial upper bound on the length of the invariant output on level-zero points for all indices of this parameter. Such a bound follows from the invariant algorithm's polynomial clock. Let $K=T+4$. For each level $i\le K$, let $p_i$ be the fraction of points whose invariant output has length at most $T$. Then $p_0=1$. Across an active boundary $p_i=p_{i+1}$, since the two-to-one map takes a uniform upper point to a uniform lower point and preserves the invariant value.

One index $j$ among $K-2$ and $K-1$ is the lower level of an active boundary. Distinct lower points at that boundary lie in distinct classes, so their invariant outputs are distinct. There are fewer than $2^{T+1}$ binary outputs of length at most $T$ and $2^{D+j}$ points on that level. Thus $p_j\le 1/4$. Telescoping shows that some boundary has positive drop at least $3/(4K)$, and such a boundary must be inactive. Estimate all the fractions to additive error at most $1/(16K)$ using independent uniform samples. Hoeffding's bound and a union bound over all levels and bit indices give simultaneous accuracy with probability at least $1/2$ using polynomially many samples. The largest estimated drop for each index is then on an inactive boundary. Its parity determines the opposite parity bit of the witness. Verify the reconstructed witness before accepting.

For an unambiguous verifier this is an RP algorithm. For an arbitrary NP verifier, use Valiant–Vazirani isolation as a randomized polynomial-time reduction to parameters with a unique witness on a noticeable fraction of trials. Always verify the resulting candidate against the original verifier and the chosen hash constraints. Zero-witness inputs never accept, and bad isolation trials can at worst fail to return a witness. Repetition yields NP = RP. Zachos's hierarchy collapse then gives PH = BPP. [Valiant–Vazirani](https://ics.uci.edu/~vazirani/ValVaz.pdf) · [Zachos](https://doi.org/10.1016/0022-0000(88)90037-2)

The ordinary result also gives Las Vegas witness enumeration for any total polynomial-time verifier with polynomially bounded, polynomial-time computable witness count. Use the sorted list of all witnesses as a unique certificate, checking its order, length, distinctness, and each listed witness. Repeat the witness extraction until the list passes verification.

