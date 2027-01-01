# Transport between subgroups of prime order

We give a way of combining markers that can start **without a marker at the Sylow subgroup**. It produces one accepted subgroup table per coset of a subgroup $H$. When the construction uses every order-$p$ subgroup of a Sylow subgroup, either $H$ is the full group or it is strongly $p$-embedded. This yields an explicit ambiguity bound and several unambiguous cases.

Work with a colored graph or a table of fixed arity on $n$ points, with automorphism group $G$. The same proof applies to the homogeneous center action in [Markers](../CanonicalLabelCertificates/Markers.md) under its transport and membership hypotheses. In this case orders, indices, supports and cycles refer to the permutation image. All certificates below are informal and use the permutation algorithms and marker computations of that note, including the indicated preprint inputs.

## 1. The initial test

Fix a prime $p\le n$ and write $S$ for a Sylow $p$-subgroup of $G$. A line means a subgroup of order $p$. First assume the following.

* $S$ has $p$-rank at least two, so contains an elementary abelian group of order $p^2$.
* All its lines can be listed from its generators in polynomial time, in a manner independent of the generating list. Each admits an available marker.

For precision, the listing procedure must be sound on arbitrary candidate $p$-groups. It returns all lines or fails. Success must be invariant under relabeling. One sufficient regime is $|S|\le (n+2)^c$ for fixed $c$, by enumeration. Another is abelian $S$ with $|S[p]|\le(n+2)^c$, where $S[p]=\{x:x^p=1\}$. Compute the kernel of the power homomorphism by generating its graph and taking the kernel on the second copy, then enumerate just this kernel. Both tests can be used together. Merely bounding the number of lines in a general $p$-group is not assumed to supply an enumeration algorithm.


For a subgroup $U$ a marker is the equivariant auxiliary graph of [Markers, Section 1](../CanonicalLabelCertificates/Markers.md), with a fixed rule. Availability means a successful bounded-root refinement history with the stated threshold. Use a fixed polynomial list of rules. For each ordered pair of lines $U,W\le S$ and every common available rule, compute all automorphisms inducing a match of the two auxiliary graphs on the original points. This means computing the union by polynomially many coset descriptions, using all target root images and the restricted comparison algorithm. Generate $H$ from these sets, $S$, and all actual transpositions and single three-cycles in $G$, testing the latter directly. For each coset include a representative and its subgroup generators. Duplications do not matter.

These sets may contain elements failing to conjugate the lines. Crucially they contain **all** $g\in G$ with $gUg^{-1}=W$. Availability transports under every such $g$, so even when the available rules vary between lines at least one common rule works. In particular $N_G(S)\le H$. One may enlarge $H$ by the equivariant rounds of [Markers, Section 2](../CanonicalLabelCertificates/Markers.md), retaining the initial generators. All statements below apply with or without these rounds, fixing the convention in advance.

**Certificate.** Guess only a canonical table of a subgroup $B\le G$, checked by its generators and the canonical permutation-group presentation. Use the polynomial Sylow algorithm in $B$ to get $T\in\mathrm{Syl}_p(B)$. Check the hypotheses at $T$, testing rank by a pair of distinct commuting lines. Compute the subgroup above from $T$ and require equality with $B$. The check forces $N_G(T)\le B$, so $T$ is Sylow in $G$. Indeed any strictly larger $p$-group containing $T$ would have a strictly larger normalizer of $T$ within it, contradicting Sylow maximality in $B$.


Conversely the construction is equivariant, so every resulting group from a true Sylow passes. Its recomputed Sylow is conjugate to the original by an element of that group. The accepted groups are precisely the conjugates of $H$, and $N_G(H)=H$ since any element normalizing $H$ can be corrected inside $H$ to normalize $S$. Hence the number of successful words is
$$
                              m=[G:H].
$$
If the initial tests fail for a true Sylow there are no successful words. For two promised inputs, compute one such table on each side. Try all pairs of lines with common available rules and test for a genuine comparison matching their auxiliary graphs, taking the disjunction deterministically. Any genuine comparison can be adjusted by a target automorphism to match the selected Sylow subgroups and then carries every line to one on the list. Thus there are exactly $m_Xm_Y$ words for the correct decision, whether positive or negative, and none for the opposite decision. The same construction on explicit graphs gives a common canonical image on all successful words by taking the least over lines, available rules and successful rootings as in Markers, Section 3. For an application needing only positive comparison, a source certificate followed by the least isomorphism in its right $H$-coset has $m_X^2$ words on positive graph pairs.

## 2. Consequences independent of classification

If $H<G$, then
$$
                      p\nmid |H\cap gHg^{-1}|
                       \qquad(g\notin H).
$$
Indeed an order-$p$ subgroup in this intersection can be moved into $S$ by an element of $H$, as can its inverse image under $g$. Thus multiplying $g$ on the two sides by elements of $H$ gives a transporter between two lines of $S$, which was included. This is strong $p$-embedding. In particular no normal subgroup of $G$ contained in $H$ can have order divisible by $p$. The left action of $S$ on $G/H$ is free off the base coset, whence
$$
                            m\equiv 1\pmod{|S|}.
$$


### Normal subgroups and a plane

Put $N=O_{p'}(G)$, the largest normal subgroup of order prime to $p$. Then $N\le H$. In fact take any elementary abelian plane $A\le S$ of order $p^2$. For each prime $\ell\mid |N|$, the number of Sylow $\ell$-subgroups of $N$ divides $|N|$, so $A$ normalizes some such subgroup $Q$ by orbit counting. On $Q/\Phi(Q)$ the action of $A$ splits over an extension of $\mathbb F_\ell$ into characters, each trivial on some line. The fixed spaces of the lines therefore span already over $\mathbb F_\ell$ by scalar extension. Each vector fixed by a line lifts to a fixed element of $Q$, since the corresponding coset has size prime to $p$. The groups $C_Q(U)$ for lines $U\le A$ thus generate $Q$ by the Frattini property. Each lies in $H$ by the self-match for $U$. This gives the full $\ell$-part of $|N|$ inside $N\cap H$ at every prime.

It follows that $H=G$ whenever $O_p(G/N)\ne1$. The preimage of this normal $p$-group would lie in $NS\le H$, contrary to strong embedding for a proper $H$. This covers all solvable $G$, since a nontrivial finite solvable group has an elementary abelian minimal normal subgroup and $O_{p'}(G/N)=1$.

There is also a version requiring only a plane. Use an equivariant polynomial construction of a nonempty family of lines in $S$, containing all lines of some plane, and require availability just for these lines. The certificate and the inclusion $N\le H$ still hold by equivariance and the same argument. When $G/N$ has normal Sylow $p$-subgroup, $G=NN_G(S)$ by conjugating Sylows inside $NS$. Thus this weaker test still gives one word in that regime. For example, all lines of $Z(S)[p]$ work if this central elementary abelian group has rank two. There are then only $p+1$ markers to consider, irrespective of the order of $S$. The remaining results use the full line list.

### One cycle is sufficient

If $G$ contains a single $p$-cycle fixing all other points then $H=G$. Let $K$ be the normal subgroup generated by all these cycles. For $p=2,3$ it lies in $H$ by construction. For $p\ge5$ take the components of the hypergraph of their supports. The group is a direct product on these components. On each nonsingleton component $C$ the generated group $K_C$ is transitive and primitive. Moving any nonsingleton block of a nontrivial block system by a $p$-cycle would move at least $2p$ points, whereas if every generator preserves every block, transitivity fails.


If $|C|\ge p+3$, [Jordan's theorem, as stated by Jones](https://arxiv.org/abs/1209.5169), gives the alternating group on $C$. This group is generated by the actual three-cycles supported there and contains every generating $p$-cycle of $K_C$. Otherwise choose a $p$-cycle $x$ in $S\cap K_C$, possible since $S\cap K$ is Sylow in $K$ and hence contains a Sylow subgroup of each direct factor. There is a commuting order-$p$ element $y\in S$ outside $\langle x\rangle$. Take a central line if $x$ is noncentral, and use the rank hypothesis if $x$ is central. Multiply $y$ by a power of $x$ so it fixes the support of $x$ pointwise, using cyclicity of the centralizer of a full cycle on that support. The resulting element $z$ still has order $p$. It preserves $C$, because $G$ permutes the components and $z$ fixes a point of $C$. At most two further points remain there, so $z$ fixes all of $C$. Consequently $K_C\le C_G(z)\le H$ by the self-match on its line. This proves $K\le H$, again impossible for a proper $H$. The algorithm never needs to find the postulated $p$-cycle.

## 3. A general bound from strong embedding

**Theorem.** Under the full line assumptions in Section 1, if $m>1$ then one of the following holds.

1. $m=1+|S|$ and $|S|\le(1+(p-1)b)^3$, where $b$ is the number of lines of $S$.
2. $p>3$, $S$ is elementary abelian of order $p^2$, and $m=\binom{2p}{p}/2$.
3. $p\in\{3,5,11\}$ and $m$ is bounded by an absolute constant.

Thus one obtains promise $\mathsf{FewP}\cap\mathsf{coFewP}$ for $p=O(\log(n+2))$ and quasipolynomial ambiguity for polylogarithmic $p$. Without a restriction on $p$ the polynomial bound still holds outside the second case, for example if $S$ is not elementary abelian of order $p^2$. These estimates impose no bound on the size of the Sylow subgroup beyond the line assumptions.


**Proof.** Assume $H$ proper. In $X=G/N$ the image $Y=H/N$ is strongly $p$-embedded with Sylow subgroup $P=SN/N\simeq S$. Indeed both intersected groups upstairs contain $N$, of order prime to $p$. We have $O_{p'}(X)=O_p(X)=1$. Every minimal normal subgroup is a product of nonabelian simple groups of order divisible by $p$. There can be only one factor across all such subgroups. Otherwise the product of these subgroups is direct and its intersection with $P$ contains a Sylow subgroup of each factor. Each factor centralizes a line of $P$ in another factor, so lies in $Y$. This would put a normal subgroup of order divisible by $p$ inside $Y$. Thus the unique minimal normal subgroup $K$ is simple. Its centralizer is trivial, since a nontrivial centralizer would contain $K$. Consequently $X$ is almost simple with socle $K$.

We use the classification in [Parker and Stroth, Definition 2.4 and Propositions 2.5 and 2.7](https://arxiv.org/pdf/0901.0805#page=7), taking the classification of finite simple groups as input. For $p=2$ see also [Bender's theorem](https://doi.org/10.1016/0021-8693%2871%2990008-1). The rank hypothesis holds in $P$, and the subgroup generated by the normalizers in $X$ of nontrivial subgroups of $P$ lies in $Y$. Indeed each such normalizer element forces a nontrivial $p$-intersection. This checks the properness hypothesis. Write $Q=P\cap K$.

In case (i) of Proposition 2.5, $X/K$ has order prime to $p$, so $Q=P$. By the Frattini argument $X=K N_X(P)=KY$. The rank-one groups and the required Sylow data are as follows, with $q$ the defining field parameter in each row.

| $K$ | Order of $P$ | $[K:N_K(P)]$ |
|---|---:|---:|
| $\mathrm{PSL}_2(q)$ | $q$ | $q+1$ |
| $\mathrm{PSU}_3(q)$ | $q^3$ | $q^3+1$ |
| $\mathrm{Sz}(q)$ | $q^2$ | $q^2+1$ |
| $\,{}^2G_2(q)$ | $q^3$ | $q^3+1$ |

Each $P$ contains an additive group of order $q$. For the linear row use translations on the projective line. For the unitary row take the antidiagonal Hermitian form and the upper unitriangular group. The entry in position $(1,2)$ is arbitrary over $\mathbb F_{q^2}$, the entry in $(2,3)$ is its negative conjugate, and the trace of the entry in $(1,3)$ is minus the norm of the first entry. With the first entry zero we obtain the asserted additive subgroup. The same trace equation counts $q^3$ isotropic lines with last coordinate normalized to one, leaving only the first coordinate line. The unitriangular group acts regularly on the former set and fixes the latter line. Its normalizer is the stabilizer of this unique fixed line, an upper triangular group with diagonal quotient of order prime to $p$. Interchanging the outer coordinates and negating the middle one shows transitivity. Passing to the projective group leaves the counts unchanged. For the Suzuki and Ree rows use [Downs and Jones, Section 2](https://arxiv.org/pdf/1404.5470) and [Bäärnhielm, Proposition 3.1](https://arxiv.org/pdf/1206.0411#page=5), respectively, taking the central root subgroup.

Now $m=[K:K\cap Y]\le [K:N_K(P)]=1+|P|$, so the congruence in Section 2 forces equality. Also $q-1\le (p-1)b$ by counting elements of order $p$. This proves the first alternative.


In case (ii), $p>3$, $K=A_{2p}$, $[X:K]\le2$, and again $Q=P$ and $X=KY$. Here $P$ is generated by disjoint $p$-cycles on two $p$-sets. The even permutations preserving the unordered partition into these sets belong to $K\cap Y$. Indeed the two internal alternating groups centralize opposite lines. Their product is normal in the even partition stabilizer and contains $P$ as a Sylow subgroup, so the Frattini argument with $N_K(P)\le Y$ gives the assertion. This partition stabilizer is maximal in $K$. Any element breaking the partition gives, by conjugation of an internal three-cycle, a three-cycle meeting both parts. Internal alternating permutations and the interchange of the parts then supply all mixed three-cycles, which together with the internal ones generate $K$. Since $K$ cannot be contained in $Y$, the index is exactly the second value in the theorem.

All other cases of Proposition 2.5 have absolutely bounded $X$ and one of the three indicated primes. This proves the remaining alternative. The running-time and ambiguity statements follow from Section 1 and $\binom{2p}{p}\le 4^p$.

## 4. A second prime can remove all remaining choices

Use the optional enlargement rounds of Section 1. If at the terminal group $H$ an available rule works on a Sylow $r$-subgroup $T$ of $H$, then $N_G(T)\le H$ and $T$ is Sylow in $G$. The number of Sylow $r$-subgroups of $G$ is $m$ times that of $H$, giving $m\equiv1\pmod r$. In particular the following promises force $m=1$.

* For $p=2$, a terminal rule works at any odd prime.
* For odd $p\notin\{3,5,11\}$, a terminal rule works at $2$.

In the first bullet a proper index would have to be $1+|S|$, impossible modulo the odd prime. In the second, $1+|S|$ is even and $\binom{2p}{p}/2$ is even as well. Indeed the power of two in the central binomial coefficient has exponent the number of ones in the binary expansion of $p$, by the factorial valuation formula. An odd prime has at least two such ones.

These give one-word full group recovery and, on two promised inputs, comparison in promise $\mathsf{UP}\cap\mathsf{coUP}$. The initial availability and listing requirements concern the hidden Sylow subgroups. They have not been proved for arbitrary graphs, so the conclusions do not settle unrestricted graph isomorphism.

## 5. Bounding the exceptional prime by the refinement threshold

In the second case of Section 3 one can charge the threshold $d$ of the markers **instead of the prime**. Write $N$ for explicit input size in the following bound, and denote the normal subgroup called $N$ in Section 3 by $N_0$ here. We claim
$$
                  p=O(d+\log(N+2)).
$$
Consequently, under the full line hypotheses the two-sided decision has polynomial ambiguity for $d=O(\log(N+2))$ and quasipolynomial ambiguity for $d$ polylogarithmic. **No bound on the prime is needed.** This assumes the fixed polynomial caps on the listing procedure and sizes of the auxiliary graphs, as throughout.

In the alternating case write $\rho:G\to X=G/N_0$ and use the two disjoint $p$-cycles in $P=\rho(S)$. Take the line $U\le S$ mapping onto the first cycle group. Then $\rho(N_G(U))$ contains the alternating group on the other $p$ letters. To see the lifting, any element of $X$ normalizing $\rho(U)$ lifts to an element carrying $U$ into $N_0 U$. Since $N_0$ has order prime to $p$, the conjugate can be returned to $U$ by an element of $N_0 U$. One may take the correction in $N_0$ alone by discarding a left factor in $U$.

By equivariance the full auxiliary graph group for an available marker of $U$ induces a group on the original vertices containing $N_G(U)$. It has a subgroup of index at most a fixed polynomial in $N$ in $\widehat\Gamma_d$. Indeed take the stabilizer of a successful constant-length tuple and use the history group bound in [Primes, Section 1](Primes.md). Passing to the induced group, intersecting with $N_G(U)$ and then with the preimage of the indicated alternating group, and mapping into that alternating group gives $F\le A_p$ with
$$
                     F\in\widehat\Gamma_d,\qquad
                     [A_p:F]\le (N+2)^c
$$
for an absolute constant $c$ once the rules are fixed. These operations do not increase the index.

For completeness any subgroup in $\widehat\Gamma_d$ acting faithfully on $v\ge1$ points has order at most $(16d)^{v-1}$. Induct on the degree, multiplying the bounds on the orbits in the intransitive case. With a nontrivial system of $b$ blocks of size $a$, use the bound on the block image and on the $b$ projections of the kernel, since $(b-1)+b(a-1)=ab-1$. In the primitive case without the alternating group use the bound $4^v$ of [Praeger and Saxl](https://doi.org/10.1112/blms/12.4.303). In the other case $v\le d$ for $v\ge5$, since $A_v$ must embed in $S_d$, and the factorial bound suffices. Smaller degrees are immediate.

Now $(p/\mathrm e)^p\le p!\le 2(N+2)^c(16d)^{p-1}$. If $p>32\mathrm e d$ this forces $2^p\le2(N+2)^c$. Otherwise $p=O(d)$. This proves the claim, since the exceptional index is at most $4^p$.

In particular, for graphs the **total language** of isomorphic pairs whose source admits a prime satisfying the full line tests with threshold $O(\log(N+2))$ belongs to FewP. Use common sizes and fixed rules. Guess the prime in a unique encoding and use the positive verifier of Section 1. Passing the subgroup test certifies that the line hypotheses really hold at that prime. The extra factor in the word count is at most $n$. For either decision on a promise one can similarly allow any common working prime on both sides, requiring both certificates for that prime. With a polylogarithmic threshold the corresponding bounds are quasipolynomial. These existential variants need no prime supplied with the input.

## 6. Replacing the list of lines by conjugacy representatives

The tests and bounds above hold with a weaker listing condition. It suffices to produce a polynomial list of lines meeting every conjugacy class of lines **under the proposed Sylow subgroup itself**. As before require a sound procedure with invariant success or failure. The choice of representatives may depend on the input labeling. Require an available marker for every representative. In the first bound of Section 3 one may take $b$ to be just the number of conjugacy classes of lines in $S$.

**Proof.** Include $S$ at the outset. Any compatible comparison between lines can be multiplied on the source and target by elements of $S$ to obtain a compatible comparison between listed representatives, by equivariance. Thus the group generated is unchanged, as are the availability test, the comparison decision, and the set of possible canonical images. The terminal group is independent of the choices. To test the rank condition it suffices to detect two distinct lines. A nontrivial finite $p$-group has a central line, which can be paired with any other line. If more than one line exists, at least two must be represented because that central line is alone in its class.

The additive group of order $q$ used in Section 3 is central in $P$ in each row. This is immediate for translations and for the unitary matrices above. See [Downs and Jones, Section 2.2(4)](https://arxiv.org/pdf/1404.5470#page=5) and [Bäärnhielm, Proposition 3.1(3)–(4)](https://arxiv.org/pdf/1206.0411#page=5) for the other rows. Its lines are therefore all represented separately. This proves $q-1\le (p-1)b$ with the smaller $b$. All other index bounds are unchanged. $\square$

### A sufficient condition with a polynomial listing algorithm

For the input permutation $p$-group $S$ use the characteristic series
$$
            R_0=S,\qquad R_{i+1}=[S,R_i]R_i^p .
$$
It decreases strictly until one. Indeed any nontrivial normal subgroup $R_i$ has a nontrivial elementary abelian Frattini quotient. The action of $S$ on the dual of that quotient fixes a nonzero vector by orbit counting, giving an invariant homomorphism to $C_p$ vanishing on $R_{i+1}$. The series is computed by normal closures of commutators of generators and powers of generators, as in [Primes, Section 4](Primes.md). Each factor is central elementary abelian in $S/R_{i+1}$.

Fix a polynomial cap $B$. Assume that for each $i$ the elements of $S/R_i$ of order dividing $p$, including the identity, form at most $B$ conjugacy classes. This assumption has a polynomial test which also produces the required representatives.

Start in the trivial quotient with one representative and centralizer preimage $S$. Maintain a lift of each current representative $xR_i$ and generators of the full preimage $C\le S$ of its centralizer. The kernel $R_i/R_{i+1}$ has order at most $B$ if the next quotient passes, since its elements each constitute a separate class there. Test this by subgroup orders before listing its cosets. Form the fiber $xR_i/R_{i+1}$ and retain exactly the elements whose $p$th powers vanish in the next quotient. Two such lifts are conjugate in the next quotient precisely when they are in the same $C$-orbit, because any conjugator must centralize the common image. Conversely every required element upstairs can first be conjugated above its representative downstairs. Traverse these orbits using the generators of $C$ and obtain the new centralizer preimages as point stabilizers in $C$ by the Schreier method, compressing generators in the original permutation group. All calculations on cosets use membership tests. Stop on exceeding the cap for any quotient. At most $B^2$ lifts per step and $\log_2|S|$ strict steps are needed. At the final step take the groups generated by the nonidentity representatives, allowing duplicate line classes. No extra guess is used.

### Size of the saving

Let $k\ge2$, $A=(\mathbb Z/2^k\mathbb Z)^k$, and let an involution $t$ invert $A$. The group $S=A\rtimes\langle t\rangle$ acts faithfully on $n=k2^k$ points in $k$ disjoint cycles, by independent translations and simultaneous reflection. There are at least $2^{k^2}$ lines, one for each element of $At$. Yet the test above works with $B=2^{k+1}$. In additive notation $R_i=2^i A$ for $1\le i\le k$, using commutators with $t$ and squares. In the quotient at step $i$, the translation part has $2^k$ elements of order dividing two. In the other coset, conjugation by translations changes the parameter by any double, giving at most $2^k$ classes. Thus polynomially many representatives suffice even when the full list is superpolynomial in the permutation degree. This example concerns the listing algorithm alone. The graph applications still require the stated refinement tests.

