# Isomorphism of solvable groups with unique encodings

**Theorem.** Abstract isomorphism of two finite solvable groups given by generators and efficient black-box operations with unique element encodings and polynomial-time validity tests has a promise $\mathrm{SPP}$ test relative to those operations. There is no ambient order, prime, exponent or derived length bound beyond the encoding size. The promise includes correctness of the group operations and solvability of the generated groups.

The assertion concerns a decision gap. It supplies neither a deterministic polynomial-time isomorphism algorithm nor a general selector for arbitrary cosets in automorphism groups of solvable groups. The [source comparison](extensions.md) explains why we give an independent proof of a bound stated previously.

The [coordinate theorem](groupy.md) gives preferred polycyclic presentations and signed bits for generated solvable subgroups. The [joint layer theorem](layers.md) handles arbitrary tested comparison cosets for groups supported on polynomially bounded primes. The [prime cutoff](cutoff.md) and [Hall constructions](hall.md) separate the two sets of primes. The [large prime argument](nilpotent.md) and [Lie word construction](metabelian.md) supply the remaining comparisons. We spell out the extra equivariance required here.

## 1. Setup and the gluing condition

Take $b$ to be the maximum of two and the two injectively padded encoding lengths (one extra bit suffices for variable lengths by appending a one and padding with zeros), so both order logarithms are at most $b$. Use the cutoff $b^2+1$ on both sides. Set
$$
 N=O_{\rm small}(G),\qquad L\text{ a large Hall subgroup},\qquad
 T\text{ a small Hall subgroup of }N_G(L),\qquad U=NT.
$$
Then $NL$ is normal by the cutoff lemma. The Frattini argument gives $G=N N_G(L)$ by conjugacy of the large Hall subgroups in $NL$. In particular $N_G(L)=LT$, $U$ is a small Hall subgroup, and $G$ has unique set factorization $UL$. The [Hall construction](hall.md) obtains these data by signed bits. Use primed names on the target. Any isomorphism can be followed by inner automorphisms to preserve $L$ and then $T$ by Hall conjugacy, and $N$ is intrinsic. The same holds for $U$.

We need an isomorphism $f:U\to U'$ preserving $N,T$ and an isomorphism $h:L\to L'$ satisfying
$$
 f(l n l^{-1})=h(l)f(n)h(l)^{-1},\qquad
 h(t l t^{-1})=f(t)h(l)f(t)^{-1}.
 \tag{1}
$$
The first equation concerns $n\in N$ and the second $t\in T$. They suffice. Indeed writing $u=nt$, rewrite $lu$ by moving $l$ first through $n$ and then through $t$. The two equations give the same rewrite on the target. Thus the bijection $ul\mapsto f(u)h(l)$ respects multiplication. The possible pairs are empty or a coset by composition and inversion.

## 2. The action on the small radical

For fixed $f$ check the first equation as follows. Consider all derived factors of $N$, then their primary components modulo the respective primes. These are intrinsic elementary abelian sections of total prime-field dimension at most $b$. The kernel of the action of $\operatorname{Aut}(N)$ on this list is small. Indeed on each abelian factor the kernel of reduction on its primary parts has only the respective primes, and the kernel on all derived factors is obtained by successive subgroups and extensions by groups of crossed homomorphisms into the factors, as in [the layer proof](layers.md).

The image of $L$ on each elementary section is abelian. Here are details of the dimension argument. In a coprime representation over an algebraic closure take an irreducible summand with faithful image $H$. Each normal primary subgroup of $H$ has only linear constituents on restriction by [the small representation lemma](nilpotent.md), since its prime exceeds $b$. Its weight spaces cannot be permuted nontrivially by $H$ because all primes of $H$ exceed their number. Hence each such normal subgroup acts by scalars by irreducibility. Thus the Fitting subgroup is central and $H$ is abelian by self-centralization of the Fitting subgroup. Complete reducibility gives the assertion for the full section. The kernel just discussed is small, so the action of $L$ on $N$ itself is abelian.

Transport the source action to $N'$ by $f$ and test equality with the target image by mutual generated subgroup membership in these abelian images. Automorphisms can be encoded by their values and inverse values on the prescribed generators, with operations using the fixed word coordinates. If unequal, reject. Otherwise take the common image $W$ in additive cyclic coordinates. Obtain both maps by expressing the action generators in one generated list. Since both actions are abelian these maps factor through
$$
               B=L/[L,L],\qquad B'=L'/[L',L'].
$$
Write them as $j:B\to W$ and $j':B'\to W$. Condition (1) on $N$ is now exactly $j'\bar h=j$, where $\bar h$ denotes the abelianization map of $h$. It remains to impose this condition and the equivariance for $T$, identified with $T'$ by $f$.

## 3. Large Hall groups with an external action and a prescribed abelian map

Put $M=[L,L]$. By [Lemma 4](nilpotent.md) the group $M$ is nilpotent, since every prime of $L$ exceeds every chief factor dimension. The same holds on the target. Check orders, abelian types and kernel primary orders for agreement. For each prime $p$ of $|L|$, including primes missing from $|M|$, write
$$
 E=L/M_{p'},\quad R=M_p,\quad P=B_p,\quad D=B_{p'},\quad K=\pi^{-1}(P)\le E,
$$
where $\pi:E\to B$ has kernel identified with $R$. Thus $K$ is a normal Sylow $p$-subgroup. All these subgroups and quotient maps are $T$-invariant.

**Invariant complements.** Choose a $T$-invariant complement to $R$ in $\pi^{-1}(D)$. In $\pi^{-1}(D)\rtimes T$ the kernel $R$ is a normal Sylow group. Choose a complement containing the specified $T$. Such a complement exists by Schur–Zassenhaus since a complement projects isomorphically onto $D\rtimes T$, and its subgroup over $T$ can be conjugated to the specified $T$ by an element of $R$. Its intersection with $\pi^{-1}(D)$ gives the required choice.

Use [Lemma 1](nilpotent.md) in this semidirect product to find any complement. Conjugate the generator lifts of $T$ to the specified generators by the simultaneous conjugator selector of [Section 3 of the Hall proof](hall.md) in $R$. The two resulting requirements are thus met without an extra recursion. Further, any two complements containing $T$ are conjugate by $C_R(T)$. A conjugating element of $R$ exists by complement conjugacy, and it must match the unique lifts of the elements of $T$ in both complements.

Consequently $E=K\rtimes D$ in compatible coordinates, with $T$ acting on both factors. An equivariant isomorphism above a given quotient map may be adjusted by inner conjugation from $C_{R'}(T)$ to preserve these complements, by the same argument applied to the two complements together with $T$. The quotient map stays unchanged.

**Character labels.** On $R/\Phi(R)$ record the distinct geometric characters of $D$ as in [Section 4 of the large prime proof](nilpotent.md). The action is independent of the section there because inner automorphisms from $R$ disappear. Inflate to $B$ by triviality on $P$. Take the union over $p$ with prime and degree tags. A trial bijection of the labels determines paired evaluations into common field models. Include also $j,j'$ in this paired list of homomorphisms. Test equality of their images in the common product by generated abelian coordinates. If equal take common cyclic coordinates and write the combined maps as
$$
                    k:B\longrightarrow V,\qquad k':B'\longrightarrow V.
$$
Preserving the labels and the prescribed maps is exactly $k'\bar h=k$. This equation separates over primary parts. The number of labels and total field degrees are polynomial by the dimension bound.

**Independent primary tests.** For each generator $d$ of $D$, choose a preimage in $D'$ of $k(d)$ under $k'$. It exists by equality of the images and primary decomposition. Any such preimage gives the same automorphism of $K'$. Indeed the quotient of two choices acts trivially on $R'/\Phi(R')$ by the character constraints and trivially on $P'$ since $B'$ is abelian. Apply [Lemma 2](nilpotent.md) to the $p'$-group $D'$. No compatibility among the trial lifts has to be guessed.

Use the [shared Lie words](metabelian.md) on $K,K'$ since their classes are strictly less than $p$. Form a finite abelian diagram with the following data.

* The Lie ring of $K$ with its bracket and the quotient arrow onto $P$, an additive homomorphism by functoriality.
* The actions on $K$ of the generators of $D$, matched with the chosen preimage actions on $K'$.
* The actions on $K$ of generators of $T$, matched by $f$ on the target.
* The map $k_p:P\to V_p$, with $V_p$ fixed pointwise by a marked generating list, matched with the target map.

Apply the [additive diagram theorem](rings.md). A successful comparison induces an isomorphism $a_p:P\to P'$ preserving the combined maps and intertwining the action of $T$ because the quotient arrow is onto. Conversely every genuine comparison preserving the labels gives such diagrams after the complement adjustments.

If all local tests succeed, combine the $a_p$ into $a:B\to B'$. This is equivariant under $T$ and $k'a=k$. For each $p$ the actual $a|_D$ gives exactly the precomputed actions by the independence just proved. The comparison on $K$ therefore extends by $a|_D$ to an equivariant comparison on $E$. All these comparisons are over the same $a$, so give an equivariant comparison $h$ on the fibre product over $B$. The fibre product is $L$ by injectivity and orders since $M$ is the product of its primary subgroups. The trivial $L$ is checked directly.

## 4. Quantifiers and signed depth

For fixed $f$, the trial label bijections accepted in Section 3 are exactly those induced by the possible $h$ in (1). The action on characters is covariant by inverse pullback. Hence the accepting set is empty or a coset on polynomially many letters. Use the [permutation coset test](groupy.md) to decide its nonemptiness. This provides a signed membership predicate on genuine comparisons $f$ between the small groups $U,U'$. Check the prescribed subgroup images first. By the gluing criterion the accepted $f$ are exactly the projection of the comparison coset preserving the configuration. The [joint layer theorem](layers.md) applies to this predicate, retaining the original input length in the characteristic bound. Its bit is the required answer by conjugacy of the configurations.

All order, section and subgroup calculations use the original encoding length as a bound on order logarithms. The auxiliary semidirect products with $T$ have polynomial-length coordinates and polynomial order logarithms. The repeated abelian lifts use direct evaluation in the original groups and fixed signed coordinate operations. There is no nested comparison test for each prime, normal layer or subgroup generator. There are polynomially many independent local diagrams, one permutation coset procedure and one simultaneous small group procedure. The signed transcript rule with independent private witnesses therefore gives one polynomial-length integer gap. No unpromised test is used as a bit on a truthful prefix. This proves the theorem.
