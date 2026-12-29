# Stripping coprime actions from local determinant tests

A permutation group with a normal Sylow subgroup can mix that subgroup and its complement, even on a single orbit. We give a transfer theorem for simultaneous character tests that permits this mixing. The main ingredients are a short tuple in each orbit of the normal subgroup and a way of restricting **ordered words** of partial matches. A single global tuple distinguishing the complementary action may need unbounded length.

## 1. Statement

Use the setting of *Prescribed character sums by local words of nilpotence class two*. Labels carry bounded-arity relations and possibly linear codes over a fixed finite field $K$. Above a set of sites there are cyclic fibers, with the projections and all translations preserved. In chosen coordinates a comparison sends $(i,t)$ to $(\sigma i,t+c_i)$, and we test sums of the $c_i$ over all sites. There may be polynomially many such systems, with bounded cyclic orders and simultaneous linear requirements. This includes permutation signs via the two orderings above each unordered pair. It also includes products of multipliers on permuted one-dimensional spaces by using their nonzero vectors as fibers.

Fix a prime $r$ and take the $r$-primary part of the tests, using quotient fibers for this part. Require $r\ne\operatorname{char}K$ if codes are present. The following is a sufficient promise on the group of source permutations after fixing some bounded tuple of labels.

* In a bounded number of steps, possibly zero, pass from the current group $G$ to $G/N$, where $N$ is a normal Sylow $p$-subgroup of bounded nilpotence class, $p\ne r$.
* In the resulting group, the Sylow $r$-subgroup is normal and has class at most two (extended to arbitrary bounded class in Section 5). The trivial subgroup is permitted.

The bounds are constants. The other primes, exponents and orbit sizes need no bounds. No groups, series, generators or anchor choices are required as input.

**Theorem.** Under this promise, existence of a comparison with the prescribed values reduces deterministically in polynomial time to one ordinary three-tensor comparison over $K$. For purely relational inputs one can instead target ordinary graph isomorphism. Several primary parts can use different promises and different anchors. One can also take an arbitrary ordinary tensor system admitting the pointed comparisons on its labels, if the projected group after anchoring satisfies the promise and is $d$-closed for a fixed $d$. Here $d$-closed means that agreement on every tuple of length at most $d$ with some group element, allowed to vary with the tuple, implies membership.

The class-two bound in the last step comes solely from the local word theorem used there. Section 4 states a transfer rule independent of that bound. For signs over an odd-characteristic field, the last step also allows any fixed bound on both class and exponent, by *Prescribed signs with bounded central series*.

For instance a normal elementary abelian Sylow two-subgroup with any odd-order complement qualifies for sign tests. The opposite order is also useful. One can first remove a normal elementary abelian Sylow three-subgroup on which a class-two Sylow two-subgroup acts, then test the two-part, with no direct product requirement in either step.

## 2. How many points distinguish the complement locally?

Let $N$ be a normal Sylow $p$-subgroup of $G$, of nilpotence class at most $c$. Write $G=N\rtimes Q$. We recall briefly why a complement exists. Induct on $|N|$, first passing to the quotient by a nontrivial characteristic elementary abelian subgroup of $Z(N)$, for instance the subgroup killed by $p$. In the preimage of the quotient complement it suffices to split an extension of a $p'$-group $L$ by an elementary abelian $p$-group $V$. The factor set $f(x,y)$ of a section satisfies
$$
 f(x,y)+f(xy,z)=x f(y,z)+f(x,yz).
$$
Averaging over $z$ gives $f(x,y)=a(x)+x a(y)-a(xy)$, where $a(x)$ is the mean of $f(x,z)$. Subtracting $a$ gives a homomorphic section.

For every $N$-orbit $B$ there is a tuple $D_B$ of at most $1+2c$ points in $B$ with this property. Writing $g=q n$ with $q\in Q,n\in N$, the image $gD_B$ determines the entire bijection $q|_B$ to its image block.

**Proof.** The setwise stabilizer $Q_B$ fixes some $x\in B$. Indeed, pass to the orbits of the characteristic elementary abelian subgroup above, and use induction on $|N|$ to obtain an invariant orbit. On that orbit the group $Q_B$ acts by affine maps of an elementary abelian space, since the transitive abelian translation group is regular modulo its kernel. An affine average of a point over $Q_B$ is fixed.

Write $H=N_x$ and use the lower central series $N=N_1\ge\cdots\ge N_{c+1}=1$. For each $i$ the children of the node $N_i H/H$ in $B=N/H$, at the next partition by cosets of $N_{i+1}H$, are indexed by the abelian $p$-group
$$
 V_i=N_i/\big(N_{i+1}(N_i\cap H)\big).
$$
Conjugation by $Q_B$ acts on $V_i$. The kernel on $V_i/pV_i$ in $\operatorname{Aut}(V_i)$ is a $p$-group. Indeed the endomorphisms mapping $V_i$ into $p V_i$ form a nilpotent ideal of $p$-power cardinality and adding the identity gives this kernel. Hence the image of $Q_B$ is detected modulo $p$.

By [Halasi and Podoski's coprime base theorem](https://arxiv.org/abs/1212.0199), two vectors in $V_i/pV_i$ suffice to detect an element of that image. Lift them to points $u x$ with $u\in N_i$. Include these points for each $i$ and include $x$ in $D_B$.

If $g=q n$ fixes the tuple then $q\in Q_B$ and $n\in H$. The group $H$ acts trivially on these child sets since $[H,N_i]\le N_{i+1}$. Thus $q$ acts trivially on every $V_i$. In the entire tree of cosets, choose one representative $b$ of each node $b N_i H$. In the resulting child coordinates the action of $q$ is a translation followed or preceded by its action on $V_i$. Indeed write $q b q^{-1}=b' u h$ with $b'$ the representative of the image node, $u\in N_i$, $h\in H$. Passing a child representative from $N_i$ past $h$ changes it only modulo $N_{i+1}$. Tree permutations with only translations in these coordinates form a $p$-group, by induction on depth with a product of translation groups at the last level. As $q$ has order prime to $p$, it fixes $B$ pointwise. Applying this to the ratio of two possible maps proves the property, since projection onto $Q$ is a homomorphism. $\square$

## 3. Two projected systems of local matches

We detail the transfer to avoid assuming that the letters at distinct positions of a formal word have simultaneous global lifts. Suppose for each source subset $T$ of size at most $w$ there is a word on the alphabet of its possible images under $G$. Restricting a word to a smaller subset means relabeling each letter by the restricted image, with order retained. We require compatibility under these restrictions. 
Words may live in any of the free group quotients used for local tests, provided maps of alphabets including deletion induce homomorphisms. All counts below are exponent sums modulo the coefficient modulus. They have row and column consistency, with a common total mass $s$ that can be zero. In particular, with a prescribed partial match held fixed, summing over the preimage of a further target point recovers the count of that partial match. We include the forced preimage if the point was already matched.

Take $b=1+2c$ and $w\ge (b+1)k+2b+2$. We construct two compatible systems through width $k$, supported on $N$ and $Q$, respectively. For $T$ adjoin $D_B$ for each block meeting $T$. On this enlarged source set each letter determines, on $T$, both
$$
 q|_T,\qquad n|_T=(q^{-1}g)|_T.
$$
The first uses Section 2 and the second uses the actual images in the letter. Relabel the enlarged word in these two ways separately. For $T'\subseteq T$ the enlarged source sets are nested and both relabelings commute with restriction on allowed letters. This proves word compatibility and the support assertions. Row consistency and total mass follow.

Here are details for column consistency. The proof applies also to purely additive arrays with no word variables. Hold fixed a partial projected match on $T$ of size less than $k$. Work one original letter at a time on the enlargement of $T$, summing its extensions with counts.

* For the $N$ projection and target point $y$ in block $B$, adjoin $D_B$ and fix its image as well. Now $q|_B$ is fixed. Sum over the preimage of $q y$ in the original action. This preimage must be in $B$ and is exactly the preimage of $y$ under $n$. Marginalizing the added tuple gives the required count.
* For the $Q$ projection and target $y$, use column consistency to sum over all original preimages of $y$, grouped by source block $B$. Within each such group adjoin $D_B$ and sort by its images. Summing away the original preimage within $B$ retains exactly the counts of extensions for which $qB$ contains $y$. Each such extension specifies a unique preimage under $q|_B$. Conversely, in summing projected preimages in $B$, that same extension is used exactly once, by the construction on the source set enlarged by that preimage. Extra entries are marginalized if necessary. This yields the original conditioned count when summed over $B$.

The character test on a system of words is the sum, over sites, of the shift on the image of its origin, weighted by the corresponding singleton counts. If the orders divide the modulus, this is independent of simultaneous changes of origin in the source and target copies of the same system. Indeed changing origins adds a difference of site functions, and the two sums cancel by row and column consistency on the sites and compatibility with projection to the sites.

If $p=r$, choose origins equivariantly for $Q$. The stabilizer of each site in $Q$ acts trivially on its $r$-power fiber by coprimality, so transport from an orbit representative works. As $g=q n$, the shift of each letter is precisely that of $n$ at the same site. Thus the $N$ projection leaves the weighted test unchanged.

If $p\ne r$, choose origins equivariantly for $N$. In each $N$-orbit $B$ of origins fix an image of $D_B$. Then $q$ is fixed on $B$, and $n$ permutes $B$. For each $z\in B$ the weighted number of occurrences of $z=n x$ as $x$ varies in $B$ is exactly the count of the fixed tuple match. This is the first column argument with $qz$ as target. Hence summing the shift of $q$ at $n x$ gives the same value as summing it at $x$, after weighting. This proves that the $Q$ projection leaves the test unchanged.

## 4. Applying the transfer

The general rule is as follows. Suppose the terminal $r$-group admits a fixed-width theorem for supported compatible words, with the marginal conditions above. For arbitrary mass it should realize the weighted values by a permutation locally agreeing with that group on tuples through any required fixed length $h$. The same conclusion then holds for the original action, at a larger constant width. Indeed, at each preliminary step use the $Q$ projection, identifying $Q$ with $G/N$ in its actual permutation action. At the terminal normal Sylow step use the $N$ projection. Iterate the width bound of Section 3 backwards. Each step keeps the complete vector of weighted values. Every subgroup used at the end acts on the original labels.

For the class-two case use Sections 4 and 5 of *Prescribed character sums by local words of nilpotence class two*, taking $h$ at least two and at least the relation arity bound. The resulting permutation preserves the relations by local agreement. For each code, average a linear projection onto it over the terminal $r$-group, possible by the characteristic hypothesis. The resulting projection still has that image and is invariant under this group. Its entries are constant on orbits of ordered pairs, so the resulting permutation commutes with the projection and preserves the code. Thus it belongs to the original automorphism group. In the general tensor version use $h\ge d$ and the closure promise instead.

For the alternative on signs with bounded class and exponent, use the additive arrays of *Prescribed signs with bounded central series* in place of the words. Section 3 projects them with both marginal rules intact. To see that the terminal two-group can be treated as a bounded-arity automorphism group, choose $h$ also at least the lengths of the local distinguishing tuples of Section 2 plus one. 
A permutation agreeing locally with the terminal group belongs to the original group by the preceding paragraph. At a preliminary step write it as $q n$ and test it against $Q$ on $D_B$ together with an arbitrary $x\in B$. The matching complement element must act as $q$ on $B$, so $n x=x$. This proves membership in $Q$ at each such step. At the final normal Sylow step use local agreement with $N$ on $D_B$ to see that $q$ fixes each block pointwise. Thus the terminal group is exactly the automorphism group of its tuple orbits through length $h$, as needed for that theorem. Ordering fibers of pairs can equivalently be read on their two endpoints by marginal consistency.

Finally use the guarded tests of the respective local theorem at the increased width, plus the promised anchor length. A genuine comparison supplies single-letter words or its own tuple matches. Conversely, condition in the proof on the image of the unknown anchor, identifying each possible branch with the source by any ordinary comparison on that branch. Each centered contribution is realized by an automorphism as proved above. The total value is a sum of these contributions and of the reference comparison values weighted by branch masses. The latter masses sum to one. This lies in the actual comparison coset, simultaneously on all coordinates. If no comparison exists the support and unit mass conditions already contradict each other.

The local tests use only positive pointed comparisons, finite group constraints and additive tests as detailed in the cited constructions. Neither the projected words nor the orbit tuples are constructed by the reduction. Its width is constant and the output size is polynomial. Primary tests combine by conjunction because every nonempty joint character image is a coset of a finite abelian subgroup, hence a product across primary parts.

This proves the theorem. In particular the permutation signs arising on the directed arcs in *Reading intrinsic determinants by weighted pair reversals* can use this group promise whenever the ordinary conditions on the relevant branch give the stated relational, code or closed action. The result concerns the indicated characters. An arbitrary linear determinant has no given description by shifts on polynomially many labels.

## 5. Removing the terminal class-two restriction

**Stronger conclusion.** The terminal normal Sylow $r$-subgroup can have any bounded nilpotence class, with unrestricted exponent. The other hypotheses and conclusions are unchanged.

For this use Theorem 1 and Sections 7–8 of *Local words for permutation actions of bounded nilpotence class*. Its proof after conditioning on the anchor gives a word of letters with forward and inverse tables, each possibly incorrect. Counts modulo $M$ of ordered subwords on a bounded common query set vanish whenever any of the restricted letters is impossible. Here $M$ is the $r$-power modulus of that note. Its bounded test rule allows an identity on genuine letters to be summed over positions whenever it uses a bounded number of lookups. The projection must handle both tables, including inverse responses at points chosen adaptively.

For a genuine $g=q n$ and $x$ in block $B$, read $gD_B$ and $g x$ to obtain $q x$ and $n x$. Use the same procedure on the inverse table to obtain $q^{-1}x$, by the homomorphism to $Q$. To obtain $n^{-1}x$, first read $gD_B$ to find $q x$, then read $g^{-1}$ at $q x$. Make deterministic default choices for impossible local data. Each projected query uses at most $b+1$ original queries. Any $k$ such queries on an ordered subword of length at most $k$ need at most $(b+1)k^2$ original queries altogether. Partition by the lookup transcript. On genuine letters the projected answers are genuine, so the bounded test rule gives the local condition on the projected word. Thus we can iterate by choosing the width backwards with $k$ replaced at each step by $(b+1)\max(k,3)^2$.

Changing origins is valid in each word by the forward and inverse counting identity of that note. For $p=r$ choose $Q$-equivariant origins. At each site $i$ the identity $c_i(g)=c_i(n)$ on genuine letters is a bounded test. For $p\ne r$ choose $N$-equivariant origins. On genuine letters
$$
 c_i(g)=c_{n i}(q)=\sum_j {\bf1}_{n i=j}\,c_j(q).
$$
The intermediate term uses one site response, so the first equality holds upon summing over positions. Use defaults of site sort for incorrect tables. In each summand replace the indicator by $\mathbf{1}_{n^{-1} j=i}$ under the same summation, by the bounded test rule. Summing over $i$ gives $c_j(q)$ for each $j$, since the inverse table returns a single site. This preserves all weighted totals simultaneously. These arguments use only boundedly many queries per identity even when there are many sites.

At the terminal step invoke the local theorem on the projected word for the $r$-group. Its permutation agrees locally to the requisite arity and realizes the totals. Section 4 now finishes the proof. In particular, the extension does not require a bound on the number of layers in a series with elementary abelian factors.
