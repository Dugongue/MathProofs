# Removing inner actions from local determinant tests

We give a group step that can be inserted in the character reductions of *Local words for permutation actions of bounded nilpotence class* and *Stripping coprime actions from local determinant tests*. The removed factors may have order divisible by the prime being tested. They can be permuted, act on overlapping sets of labels, and have common central elements.

The group-theoretic starting point is the passage from a perfect subgroup to its centralizer in Xuda Ye, *A Quasipolynomial Diameter Bound for Finite Simple Groups*, proof modules *The residual and its generators* (Removing a centralizer), *The new kernel and short generators* (module 12, part 1), and *Normal subgroups of the product* (module 3, part 1). We recall the centralizer argument below. Our use of it needs neither a radius nor a diameter estimate. In place of short representatives in generators we need to read individual responses of a representative with boundedly many point queries.

## 1. The group step

Let $G$ be a group on a finite set $X$ of labels, and let $D\triangleleft G$ be perfect with
$$
 \overline D = D/Z(D)=\prod_{i\in I} T_i,
$$
where each $T_i$ is nonabelian simple. Fix identifications of factors of each isomorphism type with one model $T$. Write $D_i$ for the derived subgroup of the preimage of $T_i$ in $D$. The following three assumptions use constants $b,t,s$.

1. Each $T_i$ has generators numbering at most $t$. For each $i$ there is a tuple $B_i$ of at most $b$ points whose pointwise stabilizer in $D_i$ is contained in $Z(D_i)$. The tuples may be unrelated.
2. Each point is moved by at most $s$ of the $D_i$, meaning that at most $s$ of them fail to fix it pointwise.
3. For each model choose a subgroup $U_T\le\operatorname{Aut}(T)$ with $U_T\cap\operatorname{Inn}(T)=1$. Every component isomorphism induced by $G$ on $\overline D$, expressed in the chosen identifications, belongs to $U_T\operatorname{Inn}(T)$. We may take $U_T=1$ if the action is by permutations and inner maps.

Let $H$ be the subgroup of $G$ whose component maps all belong to the chosen $U_T$, with arbitrary induced permutation of factors. In particular $H$ can include elements inducing nontrivial outer actions. If the action on $\overline D$ is inner and $U_T=1$, then $H=C_G(D)$.

**Theorem.** At any stage of the local word reductions above one may pass from $G$ to $H$ under these hypotheses. More precisely, a word on arbitrary forward and inverse tables locally supported on $G$ gives a word of the same length locally supported on $H$ to any desired constant width, starting at a sufficiently large constant width. All cyclic fiber shift sums are preserved modulo their orders, assumed to divide the coefficient modulus $M$. The same holds for homomorphisms to abelian groups killed by $M$ that can be read on a bounded tuple, in the sense of *Determinants on filtered spaces with separate local anchors*.

Consequently a bounded number of these steps may be interspersed with the preliminary coprime steps before the terminal normal Sylow step in the cited reductions. The deterministic polynomial many-one conclusions remain the same, including a single ordinary three-tensor comparison over the original fixed finite field, with the same requirements on the codes or the closure of the original projected group. The new group data are promises. None are used in building the comparison.

## 2. A bounded observation of a component map

Conjugation permutes the $T_i$ because they are exactly the minimal nontrivial normal subgroups of $\overline D$. Indeed a normal subgroup projecting nontrivially to a factor contains that factor, by commuting an element with noncentral projection with elements of the factor and using simplicity.

The preimage $E_i$ of $T_i$ equals $D_i Z(D)$ since $T_i$ is perfect. Thus $D_i=E_i'=D_i'$ and $Z(D_i)=D_i\cap Z(D)$, the latter by projection to the centerless $T_i$. Conjugation permutes the $D_i$ accordingly. Whenever an element centralizes the image of a perfect subgroup of $D$ modulo $Z(D)$, it centralizes that subgroup. Indeed the commutators give a homomorphism from the perfect subgroup into $Z(D)$, necessarily trivial. This is the centralizer argument mentioned above. It proves the assertion about $C_G(D)$ and shows that distinct $D_i$ commute. The $E_i$ generate $D$, so taking commutators gives $D=\prod_i D_i$.

Choose lifts $S_i\subset D_i$ of at most $t$ generators of $T_i$. They generate $D_i$, since together with the center they generate and $D_i$ is perfect. Observe the images under $g$ of the tuple consisting of
$$
 B_i,\qquad uB_i,\qquad uvB_i\quad (u,v\in S_i).
 \tag{1}
$$
This determines the target index of $i$ and the entire induced component isomorphism $T_i\to T_{g i}$.

Indeed let $k$ be the ratio of two possibilities, in the order fixing (1). If $k i\ne i$ then $k u k^{-1}$ commutes with $v$ for $u,v\in S_i$. But
$$
 uvB_i=(k u k^{-1})v B_i=v(k u k^{-1})B_i=vuB_i.
$$
Hence every two generators commute modulo $Z(D_i)$ by the hypothesis on $B_i$, a contradiction. Now $k i=i$ and $(k u k^{-1})B_i=uB_i$. Thus $k$ acts as the identity on $T_i$, proving the claim. In particular no point exclusive to the $i$-th action is required.

Write the component isomorphism of $g$ out of $T_i$ uniquely as
$$
 \lambda_i \circ \operatorname{Int}(\bar d_i),
 \qquad \lambda_i\in U_T,\quad \bar d_i\in T_i ,
$$
where $\operatorname{Int}(a)$ is conjugation by $a$. Uniqueness follows from the trivial intersection and the trivial center. Take a fixed representative $d_i\in D_i$ of each possible $\bar d_i$. Then
$$
 d(g)=\prod_i d_i,\qquad h(g)=g d(g)^{-1}\in H .
$$
One need not have $D\cap H=1$ or a homomorphism $g\mapsto h(g)$.

## 3. Projection of tables

We recall the local condition used here. A letter consists of arbitrary forward and inverse tables on $X$. Genuine letters are the two tables of a permutation in the given group. At width $w$, for any common list of at most $w$ queries to the two tables, count the ordered subwords of length at most $w$ giving any specified pattern of responses. If any position has no genuine letter realizing its responses then the count must vanish modulo $M$.

A bounded test is a function of a bounded number of letters evaluated using a bounded number of possibly adaptive queries, with all the group data available in this correctness argument. Any identity of bounded tests on genuine letters persists after summation over subwords of the given length, for values in an abelian group killed by $M$. Indeed, separate by transcripts, take the union of their queries across the letters, and sum over the unspecified responses. Transcripts violating the identity each have count zero under the local condition at sufficient width.

For a point $x$ let $I_x$ consist of the indices of factors moving $x$. The set $I_x$ is constant on $Dx$, by normality of the $D_i$ in $D$. Thus to read $d(g)^{\pm1}x$ it suffices to use (1) for $i\in I_x$ and apply just the indicated factors, at most $s$ of them.

For $h(g)x$ read $g$ at the resulting point $d(g)^{-1}x$. For $h(g)^{-1}x$ first read $y=g^{-1}x$ and then $d(g)y$ using $I_y$. Use fixed defaults for impossible responses. This constructs a new letter from each old one and is correct on genuine letters. Each query costs at most $L=1+sb(1+t+t^2)$ original queries. Hence to obtain the local condition at width $k$ it suffices to start at width $Lk^2$, by the transcript argument on the indicator of any prohibited pattern. The number of factors in $D$ does not enter this bound.

## 4. Preserving the readings

Every homomorphism of $G$ to an abelian group vanishes on $D$. If its value can be read on a bounded tuple, the equality of its readings on $g$ and $h(g)$ therefore persists in sums by the transcript argument. The same tuple works for $H$.

For a cyclic fiber family let $c_x(g)$ be the shift from the chosen origin at site $x$ to the fiber over $g x$, relative to its chosen origin. The homomorphism is $\sum_x c_x(g)$, which itself need not be a bounded test. We verify the sum identity using smaller tests.

First, on a $D$-orbit $O$ of sites, **one bounded observation** suffices to read all the shifts of $d(g)$ at once. Indeed let $o$ be one origin over $O$. Every other origin over $O$ is obtained by a member of $D$ followed by a cyclic translation. These translations commute with the action, so all origins use the same $I_o$. The observations (1) for $I_o$ determine $d(g)$ on the entire family over $O$. For genuine $g$,
$$
 \sum_{x\in O} c_x(d(g))=0
$$
because the orbit sum is a homomorphism on the perfect group $D$. Hence its sum over letters vanishes as well. On arbitrary letters use the same fixed choices for each component reading, so the orbit test continues to equal the sum of the individual readings.

Next, writing $h=h(g)$ and $d=d(g)$, on genuine letters
$$
 c_x(g)=c_x(d)+c_{d x}(h).
$$
Each side is a bounded test, using defaults if necessary. For arbitrary letters choose the defaults in each $D_i$, so $d$ is still a genuine permutation even when the given tables are arbitrary. Thus $\sum_x c_{d x}(h)=\sum_y c_y(h)$ holds by reindexing on each individual letter. Using the preceding orbit sums and the transcript identity, summation over letters and sites proves preservation of all the readings.

Increasing the width backwards through any bounded list of steps still gives a constant. Apply the construction after conditioning on an anchor image and identifying the target with the source by a reference comparison, as in the cited local word reductions. A permutation recovered at the last stage locally agrees with a subgroup of the original anchored group. Thus the original relation and code argument, or the original closure promise, applies unchanged. The subgroup steps occur only in the proof of soundness.

## 5. An example outside the coprime promise

Take $2m$ copies of the set $T=A_5$. Partition the indices into $m$ named pairs, within which the two copies can be exchanged. Name the equivalence relation of being in the same copy and name each simultaneous right translation on all copies. The allowed group is
$$
 T^{2m}\rtimes C_2^m ,
$$
with independent left multiplications and swaps inside each pair. One may include ordered pairs of points as extra labels with their projections, so that two factors can act on the same label. For example one can test the sign of the action on the $2m$ copies by adjoining the copies as labels with membership, then using the two orderings of every unordered pair of copies as a cyclic fiber. These added labels introduce no new choices.

Use $D=T^{2m}$. The regular copies give one-point tuples, and all factor maps are untwisted. The remaining group is elementary abelian. In contrast, after fixing any bounded number of labels and taking $m$ large, some untouched coordinate still gives a copy of $A_5$ in the stabilizer. This copy injects through any sequence of quotients by normal Sylow subgroups, since its intersection with each kernel is normal in the copy and cannot be the whole simple group. The final Sylow two-subgroup cannot be normal, since it would then contain the involutions of that copy. Thus even after bounded anchoring the earlier coprime condition alone fails here.
