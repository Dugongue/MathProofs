# Canonical group tables by simple multiplicities and repeated factor orbits

Let $G$ be an arbitrary finite group of order $n$ given by its Cayley table. In a normal series with elementary abelian and centerless semisimple sections there are two ways repeated objects can enter the cost. On an elementary abelian layer one counts repeated **simple modules** outside the Frattini subgroup. On a centerless layer one counts repeated **transitive orbits of simple factors** with the same stabilizer and outer action data. The size of a transitive orbit is not a multiplicity charge.

We give a deterministic algorithm with polynomial work per system of these choices. It yields polynomial time for bounded multiplicities with no solvability assumption on the input group. Repetitions on a final centerless layer require no factorial charge at all.

## 1. The theorem and parameters

Use an isomorphism-invariant series $G=G_0\ge\cdots\ge G_t=1$ normal throughout, so each $G_i$ is normal in $G$. Each nontrivial section is elementary abelian or a direct product of nonabelian simple groups. A polynomial-time choice is described below. Process in the displayed order, passing from $Q=G/G_i$ to $Y=G/G_{i+1}$ with kernel $V=G_i/G_{i+1}$.

**Elementary abelian cost.** In characteristic $p$ let $M=V/(V\cap\Phi(Y))$, where $\Phi$ denotes the Frattini subgroup. This is a semisimple $\mathbb F_p Q$-module. Use the flag $0\le M$, or any isomorphism-equivariant flag of $Q$-submodules determined in polynomial time from the full group. For each positive simple multiplicity $d$ on each successive quotient, with $u$ the order of the endomorphism field of that simple, include a factor
$$
 B(u,d)=\prod_{j=1}^d\frac{u^j-1}{u-1}
$$
in $\mathcal B$. Take the product over all elementary abelian layers and let $b$ be the largest such $d$, rounded up to one.

**Centerless cost.** On $V=\prod_{i\in I} T_i$ with each $T_i$ nonabelian simple, $Q$ permutes the simple factors since inner automorphisms of $V$ fix them. For an orbit choose a root $i$, identify $T_i$ with a representative simple group $T$ and record
$$
 (T,\ U=Q_i,\ \theta:U\longrightarrow \operatorname{Out}(T)).
$$
Here $\theta$ is induced by conjugation on $T_i$ by lifts of the stabilizer. Its values modulo inner automorphisms are independent of the lifts. Take this record up to moving the root by $Q$ and changing the identification by an automorphism of $T$. Equivalently allow simultaneous conjugation on the subgroup and domain by $Q$ and conjugation of the values by $\operatorname{Out}(T)$. For each resulting type in this layer let $c$ be its number of orbits. Include $c!$ in $\mathcal C$, except that the whole layer is omitted if it is the final step $Y=G$. Record the maximum charged multiplicity $c_{\max}$ rounded up to one. Both products have empty value one.

**Theorem 1.** A canonical table, an isomorphism to it and generators of the full automorphism group of $G$ are obtainable deterministically in time
$$
 \mathcal B\,\mathcal C\, n^{O(1)} .
$$
In particular the time is polynomial for bounded $b,c_{\max}$. More generally one can use
$$
 n^{(b-1)/2+O(1)}\,c_{\max}^{\,\sum r_i}
$$
where $r_i$ counts the transitive orbits in charged centerless layer $i$. A large family of pairwise inequivalent orbits has no factorial cost. The bound is for full group tables. The exponent in the polynomial part is absolute for the series below, adding separately the cost of any other intrinsic markings.

## 2. Preparing the series

For a nontrivial current quotient take the product of all minimal nontrivial normal subgroups, its socle. These subgroups are found by forming the normal closures of all individual nonidentity elements and taking minimal members under inclusion. This works because the normal closure of any nonidentity member of a minimal normal subgroup equals that subgroup. All operations are polynomial in the table length.

A minimal normal subgroup is characteristically simple and thus elementary abelian or a product of isomorphic nonabelian simple groups. For the latter assertion take automorphic images of an internal minimal normal subgroup. Distinct ones commute and together they generate the whole characteristically simple group. In the nonabelian case their centers are trivial and their product is direct, forcing each to be simple. Likewise distinct nonabelian minimal normal subgroups of the ambient group give a direct product commuting with the abelian part of the socle. The abelian part is a direct product of elementary abelian primary subgroups, since commuting generators of order $p$ have product of order dividing $p$.

Starting at one, lift the nonabelian part of the socle first, then its abelian primary parts in increasing prime order. Repeat on the quotient by the full socle until the entire group is obtained. The lifted chain in descending order has the required properties. A different invariant series of the stated types works as well.

Within a centerless layer find the individual simple factors as its internal minimal normal subgroups. They are the coordinate factors because commutation with a single coordinate detects every nontrivial projection of a normal subgroup and forces that coordinate into it. For the following construction use the two-generation theorem for nonabelian finite simple groups, for example the stronger invariable generation result of [Kantor, Lubotzky and Shalev, Invariable generation and the Chebotarev invariant of a finite group](https://www.sciencedirect.com/science/article/pii/S002186931100545X). Try all ordered generating pairs of a simple table, ordering the elements by the first words reaching them in a fixed breadth-first traversal. Minimizing the resulting tables gives a canonical model. Enumerating the pairs also supplies all isomorphisms to that model since two specified generators determine a homomorphism. There are at most $|T|^2$ isomorphisms per simple factor. In particular the tables for its automorphisms, inner subgroup and outer quotient can be formed in polynomial time.

## 3. Marking a centerless layer

Give every $T_i$ an identification $\lambda_i$ with its canonical simple model, and choose a root in each $Q$-orbit. At a nonfinal step also number the orbits inside each type of Section 1 by distinct integers $1,\ldots,c$. This number is a mark of the orbit, attached to its root. All these are auxiliary choices. The types can be grouped by enumerating the conjugations of Section 1 on the explicit tables. To check the intrinsic description, changing a root $i$ to $q i$ conjugates $Q_i$ by $q$ and transports the local action by the identification supplied by a lift of $q$. All other choices differ by automorphisms of the model simple group. A comparison on $Q$ therefore carries the partition into types along.

At one fixed layer the number of identification trials is at most $|V|^2$. The root choices cost at most $2^{|I|}\le |V|$, since each orbit size is bounded by two raised to that size. Thus over all layers these two types of marks cost at most $n^3$. The ordinal marks cost precisely $\mathcal C$. We will keep the marked groups at all nonfinal stages solvable in their allowed automorphism actions.

For a chosen lift of $x\in Q$ write
$$
 a_i(x)=\big[\lambda_{xi}\circ\operatorname{conj}_{\widetilde x}
                  \circ\lambda_i^{-1}\big]\in\operatorname{Out}(T)
$$
on the factor with index $i$. These values are independent of the lift and satisfy
$$
 a_i(xy)=a_{yi}(x)a_i(y).
$$
The conjugation map of $Q$ into $\operatorname{Out}(V)$ is exactly the permutation of the factors together with these values. Indeed automorphisms of $V$ permute the individual simple factors and give an isomorphism on each one, while inner automorphisms are independent inner actions in each coordinate.

**Lemma 2.** For a rooted transitive orbit with the specified identifications, the record
$$
 (T,\ U=Q_i,\ a_i:Q\to\operatorname{Out}(T))
$$
determines all its outer movement data up to the unique rooted relabeling over $Q$. Include its ordinal when one was chosen. Two such records match over a prescribed $\sigma\in\operatorname{Aut}(Q)$ exactly when the subgroup is transported by $\sigma$ and the function is precomposed by $\sigma^{-1}$, with the other labels equal.

*Proof.* Use the left cosets $Q/U$ with root $U$. A factor $y i$ is $yU$ and the permutation action is left multiplication. The missing outer value at this factor is
$$
 a_{yi}(x)=a_i(xy)a_i(y)^{-1}.
$$
The expression is independent of the representative by the cocycle identity. A rooted permutation respecting quotient movement is forced by $yU\mapsto\sigma(y)U'$. The displayed rule verifies necessity and sufficiency of record equality. $\square$

The full record uses all of $Q$, unlike the intrinsic type used to assign ordinals, which uses only the stabilizer. Equality of full records implies equality of the intrinsic type for the same based $Q$. Thus in a nonfinal layer there are no repeated full records after adding the ordinals.

## 4. Canonical centerless extension and stabilizer

Suppose the marked quotient $Q$ is in fixed coordinates with full allowed group $H$ on these coordinates. At this stage $H$ is solvable and we have a polynomial-size integer $e_H$ divisible by all its element orders, as proved in Section 5.

Normalize the multiset of rooted records under $H$. To give an explicit algorithm, for fixed simple type and ordinal encode the subset $U$ and the values $a_i(x)$ by a binary vector $z$ in $j$ positions indexed by $Q$ and fixed labels. Use ordinary indicator bits for the values in the fixed outer group. Quotient movement permutes only the $Q$ index. Keep separate fixed labels for each multiplicity in the multiset. For each such list of distinct vectors encode their set by
$$
 \sum_z (1,z)^{\otimes j}
$$
over $\mathbb F_2$. Padding by the first coordinate gives the sums of all square-free monomials as entries. These determine the indicator of every point by expanding products of coordinates and their complements. Thus the encoding is injective. Its binary tree network is of polynomial size by taking direct sums of pure terms along the bonds. The case of zero positions uses a scalar presence bit. All sets of labels can be ordered from the fixed simple models, the ordinals and multiplicities, keeping the label list itself in the record.

Use [solvable linear actions, Theorem 2](../SolvableLinearActions/README.md) with the faithful permutation action of $H$ on $Q$ and the odd part of $e_H$. Treat these tensors as external-only operations with one-dimensional target and identity observation, on the duals of the common permutation spaces. The group may be retained on an additional faithful domain even if individual tensors see less. The theorem gives a single transporter and the full stabilizer under the prescribed group. Apply the transporter to the actual multiset and sort it. Injectivity proves exact canonization. The written dimensions and numbers of records are polynomial in $n$ since every outer group here has order at most $|T|^2$.

Reconstruct the coordinate set by sorted records and ordered cosets as in Lemma 2. Let $\alpha:Q\to\operatorname{Out}(V)$ be the resulting action. The group
$$
 E_\alpha=\{(\delta,x)\in\operatorname{Aut}(V)\times Q:
                              [\delta]=\alpha(x)\}
$$
is the required extension. In fact $y\mapsto(\operatorname{conj}_y|_V,\bar y)$ embeds $Y$ into this group, as its kernel is contained in $Z(V)=1$. Both groups have order $|V||Q|$ because the kernel on the right is $\operatorname{Inn}(V)\simeq V$. Use the specified identifications and rooted relabeling for the witness. To write the target table choose an automorphism representative in each individual simple coordinate for the prescribed outer action of every $x$. Then list the products with the $|V|$ inner elements. This lists only the desired fiber product and does not enumerate $\operatorname{Aut}(V)$.

For a quotient movement $\sigma$ preserving the multiset, match the equal records after transport. By Lemma 2 the resulting rooted permutation induces $\pi$ on $V$ using the identity between identified copies. The map on the fiber product is
$$
 (\delta,x)\longmapsto(\pi\delta\pi^{-1},\sigma x).
$$
Every marked comparison has this form, since conjugation on $V$ and the quotient coordinate determine an element. For nonfinal steps the matching is unique by the ordinal marks, so the whole marked automorphism group embeds in $H$. Return the displayed lifts of generators. In a final centerless step, allow arbitrary permutations of equal rooted records, realized by the same coset identifications. Adjoin adjacent swaps in each list of equal records. Together with the chosen generator lifts these generate the full marked group. This last group need not be solvable, and it is not used as input to any further step.

## 5. Alternating with elementary abelian layers

At an elementary abelian step choose complete flags refining the intrinsic flags separately on each simple multiplicity space of $M$. There are exactly $\prod B(u,d)$ choices for this step by choosing lines successively in quotients. These are the remaining auxiliary marks. Use [solvable group multiplicities, Sections 2–4](../SolvableGroupMultiplicities/README.md) with $Q,H$ as supplied at the present step. We recall why no solvability of $Q$ itself enters that step.

For $A=\mathbb F_p Q$ take a projective cover $P$ of the augmentation ideal with kernel $R$ in the radical of $P$. An extension is represented by $f:R\to V$ up to restrictions of maps on $P$. One has $V\cap\Phi(Y)=(\operatorname{rad} A)V+\operatorname{im} f$, by testing all split simple quotients of the extension. This proves the semisimplicity assertion for $M$. For a projective cover $W$ of $M$ and a lift $w:W\to V$, the sum map
$$
 R\oplus W\longrightarrow V,\qquad (r,z)\mapsto f(r)+w(z)
$$
is onto by nilpotence of the radical. Normalize the multiplicity profile under $H$ and then the kernel of this sum map under the simultaneous semilinear movements of $P\oplus W$ preserving the cover to the augmentation ideal and the marked multiplicity flags. Lifting through the surjection using projectivity represents both changes of cocycle by a coboundary and changes of the chosen lift $w$. Thus the one kernel encodes the entire extension including its module structure. The cited lemma gives exactly the marked isomorphisms and a polynomial procedure with the following order bounds.

Specifically the auxiliary linear group over the identity on $Q$ is an extension of a subgroup of the diagonal multiplicity scalars by a $p$-group. Put
$$
 t_V=\prod_{S\ {\rm active}}
                  (|\operatorname{End}_{A}(S)|-1)\le |V|
$$
over distinct simples occurring in $M$. The linear action uses the prime-to-$p$ part of $e_H t_V$ as an order multiple. The resulting marked automorphism group is solvable if $H$ is solvable. Its kernel over $H$ has prime-to-$p$ order parts dividing $t_V$ and $p$-parts dividing $|V|$, by its affine action on each coset of $V$. Therefore we may use $e_H |V| t_V$ as the next common multiple. All of this applies to group algebras of arbitrary finite $Q$. Solvability is used only for the group of permitted movements.

Start the tower with the trivial group and order multiple one. At each nonfinal centerless layer the movement group embeds in the previous one, so use the same multiple. At an elementary abelian layer the increase in the multiple is by a factor at most $|V|^2$. Hence every necessary multiple is at most $n^2$. The procedures at all steps take polynomial time per marked trial. All previous marks are on the quotient groups and are retained. Different transporters to a fixed earlier marked target differ by its full stabilizer, so each later normalization sees precisely the remaining equivalences. Use generator lists determined on canonical targets by the local stabilizer procedures. There are at most $\log_2 n$ strict layers.

Finally take the least complete marked canonical record over the trials, return its group table and forget the marks. Every unmarked comparison bijects the trial choices. Conversely every isomorphism to the selected output pulls the selected marks back to a trial on the source, so the winning cosets exhaust all such maps. Translating by one winner gives generators of the full unmarked group.

The number of trials is at most $\mathcal B\,\mathcal C\,n^3$. The elementary estimate
$$
 \mathcal B\le \prod_{(u,d)}2^d u^{d(d-1)/2}
                  \le n\,n^{(b-1)/2}
$$
follows from $\prod u^d\le n$, since the order of a simple module is at least that of its endomorphism field. The other product satisfies $\mathcal C\le c_{\max}^{\sum r_i}$. This proves Theorem 1. $\square$

## 6. A family of examples

Let $T$ be any nonabelian finite simple group, and let a solvable group $Q$ act on $r$ copies of $T$ through any homomorphism $Q\to\operatorname{Out}(T^r)$. Form the corresponding centerless extension by the fiber product above. The kernel $T^r$ is the stable term of the derived series, since it is perfect and the quotient is solvable. Thus it is intrinsic. Use the derived series of the quotient refined into elementary abelian layers, and add $T^r$ last. The bound is $\mathcal B\, n^{O(1)}$ with $\mathcal B$ measured entirely on $Q$, even for $r$ identical fixed factors or arbitrary repeated nontrivial permutation orbits. No splitting of the extension is used.

For a transitive centerless section at any earlier step there is just one orbit, regardless of the number of simple factors. The rooted record keeps all the outer transport values, so a nontrivial action twisting the coordinates is covered by the same bound.
