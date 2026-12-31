# Graph comparison with two different errors in a lattice

## 1. Main result

Use dense finite-field tensor systems in ordered slots on named spaces. Duals, repeated slots and simultaneous prescriptions on products of determinant powers are allowed. Assume smooth geometric stabilizer schemes with one-dimensional maximal-torus weight spaces in each space, or use the larger domain of successful line and reflection tests in [Compression, Section 2](../TensorComparisonBeyondBoundedIncidence/Compression.md). There is no incidence bound. GL denotes ordinary comparison, SL special-linear comparison.

Let $N\ge 2$ be the input length, $B$ the signed incidence matrix on nonzero coefficients in geometric weight frames and $m$ its number of rows plus its number of columns. Write $T_B$ for the torsion subgroup of the integral cokernel of $B$. Only primes $s\le 4m^2$ different from the field characteristic need be considered. Fix constants $c,d\ge 0$.

**Theorem 1.** For each such $s$, allow up to $d$ of the nonzero Smith entries of $B$ to have **arbitrarily large** $s$-part. Suppose the others have $s$-part at most $N^c$. Then the exact rational comparison count, including zero, is computable in polynomial time with GI queries and complete finite-field polynomial factorizations. This applies to both inputs, with no bound on the number of exceptional primes, the product of their powers, or the number of smaller Smith entries. In particular it works for cyclic $T_B$ of arbitrary order. Section 4 gives a stronger numerical test.

The GL and SL decisions on this domain are each GI-hard, even on concise three-tensors over each fixed field. At polynomially bounded characteristic they are polynomial-time Turing equivalent to GI. With arbitrary characteristic the following are equivalent.

* GI belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
* GL comparison on this domain belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
* SL comparison on this domain belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
* The exact comparison count on this domain, including the determinant prescriptions, belongs to total $\mathsf{FUP}$ with the default convention below.

Section 5 removes **all numerical bounds on Smith entries and their multiplicities** under a hypothesis on the permutation action. A support with trivial automorphism group satisfies that hypothesis regardless of the matrices.

### Reduction used here

We recall the exact interface of [Compression, Sections 2–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). Write $q$ for the field size. On the lines there is a corrected Frobenius permutation $\tau$ inducing $\rho$ on coefficient rows. Put

$$
 C=P_\tau-qI,\quad C'=P_\rho-qI,\quad BC=C'B,\quad
 A=\begin{pmatrix}B\\C\end{pmatrix}.
$$

Both $C$ and $C'$ are invertible over the rationals. The support graph carries names, ordered slots, directed arrows and the ordinary colors of Compression. Its isomorphisms induce the coordinate permutations. For each of a polynomial list of distinct relevant primes the remaining data are

$$
 h=s^b\le 4m^2,\qquad V_h=(\mathbb Z/h)^m,\qquad
 K_h=(\mathbb Z^m\cap\operatorname{im}_{\mathbb Q} A)\bmod h,\qquad r\in V_h.
$$

Write $r_X,r_Y$ for the two supplied vectors. Their representatives need not be chosen equivariantly. A support isomorphism $\pi$ is feasible before the determinant conditions just when

$$
                    r_Y-\pi r_X\in K_h(Y)                  \tag{1}
$$

at every prime. The subgroups are carried to one another by every support isomorphism. We need the whole coset of feasible permutations, with generators, even when we want only the count. Sections 2–3 are general results about this interface.

## 2. Comparing lists on a common graph

Fix a prime for the moment. Write $V=V_h$ and $K=K_h$. Suppose there is an equivariant second subgroup $R\le V$. Assume that for any labels $a_X,a_Y$ we can attach polynomial-size colored graphs to the two supports so that a given support isomorphism extends exactly if

$$
                         a_Y-\pi a_X\in R(Y).
$$

Each attachment must use fresh auxiliary vertices with recognizable roles, connected to the appropriate original support positions. Section 4 supplies such graphs. Only existence of an extension matters. Define

$$
        J=K+R,\qquad M=J/R,\qquad E=J/K .
$$

**Lemma 2.** Suppose $|M|$ and $|E|$ are each polynomially bounded at every prime. Then all tests (1) together reduce to one graph transporter with generators followed by polynomial-time permutation group operations. The size bound uses a sum over the primes, even if the products of the orders are superpolynomial.

**Proof.** In a single graph, for each prime put one copy of the attachment for each $t\in M$, with label $r+\widehat t$ for any lift $\widehat t\in J$. Give the copy a root with color specifying the prime, connected to all its private vertices. Use the same support vertices for every copy. The roots at a prime are interchangeable. Use separate types for support, roots and internal vertices. No copy carries a color for $t$.

For fixed $\pi$ a necessary and sufficient condition to match the copies is equality of their label sets modulo $R$, since the attachments have no shared auxiliary vertices. Those sets are exactly the affine cosets $r+J$ reduced modulo $R$, with no repetitions. Thus this graph tests (1) with $J$ in place of $K$ simultaneously at every prime. Integer normal forms give the subgroups and the lists. Colored graphs and ordered relations of bounded arity can be encoded by ordinary graphs as in [Compression, Section 6](../TensorComparisonBeyondBoundedIncidence/Compression.md).

Get a transporter and generators using GI and successive point individualizations. Project to the support, with no count of the auxiliary maps. If the coset is empty, stop. Pull back the target by a representative. Now $P$ is the group preserving the source modulo $J$ at all primes. Set

$$
      c(g)=g r_X-r_X+K,\qquad v=r_Y-r_X+K
$$

in $E$. Both expressions have representatives in $J$. The first satisfies $c(g_1g_2)=c(g_1)+g_1 c(g_2)$. Thus $g$ acts on $E$ by $z\mapsto gz+c(g)$. Put these explicit actions on a disjoint union, retaining the faithful support action. We need to send the marked zero in each $E$ to its prescribed $v$. Fix these images successively by orbit and stabilizer calculations. Each step leaves a single coset or emptiness. This gives exactly (1). $\square$

We use polynomial-time permutation group operations as in [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The two errors play different roles. $M$ accounts for true translations one graph attachment would omit. $E$ accounts for extra translations the enlarged graph accepts.

## 3. Large errors assembled from small subgroups

An attachment for $R$ will be called a **relation on offsets** here if it has one specified directed $h$-cycle over each position, without markings. Over a fixed support map, its possible vectors of translations of those cycles must be exactly $R$ on the target. A directed $h$-cycle has just the translations as automorphisms, including for $h=2$. Marking point $a$ in each coordinate gives the attachment of Section 2. The constructions below use ordered ternary addition tables on these cycles. Translating the three arguments of the relation $x+y=z$ preserves it precisely when the offsets satisfy that same equation.

First use GI on the support to get a match and generators of its full group $G$, or conclude that there is no match. Identify the two supports using this match. All subsequent constructions may use arbitrary choices made once on the common support, provided they are respected by $G$.

**Lemma 3.** Let $R$ have a relation on offsets. Suppose $M$ is generated as a sum by a polynomial list of individually $G$-invariant subgroups $M_i$ of polynomial size. Suppose the character group $E^*=\operatorname{Hom}(E,\mathbb Z/h)$ is similarly generated by individually invariant subgroups $D_j$ of polynomial size. Given these lists, the conclusion of Lemma 2 holds after the preliminary support computation. The tests at different primes may use different lists.

**Proof.** We first realize the inverse image of one $M_i$ in $J$ by a relation on offsets. Give it external cycles for the coordinates of a vector $u$. For each $t\in M_i$ make a private copy of the relation for $R$, with its own cycle offsets $v_t$, and connect the copy to the external cycles by one bijection per position. In a fixed labeling of the cycles the bijection sends external $x$ to internal $x+\widehat t$ coordinatewise. As before only the root of the copy and its role are specified. The element $t$ is not a color.

If $t$ goes to $t'$ above $g\in G$, preservation of these bijections is exactly

$$
                      v_t=u+\widehat {t'}-g\widehat t .
$$

The offset on the left is measured on the target positions. We require $v_t\in R$. Hence a permutation of all the copies is possible precisely for $u+R\in M_i$, by $t'=gt-(u+R)$. Every required $v_t$ then extends independently. The bijections can be encoded as ordered relations with their copy roots. No additional choice of a map on the copies can change the displayed necessity.

Build this relation for every $i$, ordering the *subgroups* once and for all by distinct colors. Add their output offsets in this order at each position, using successive addition tables, and mark the resulting cycles by $r$. The sum of the inverse images is $J$. For an empty list take $R$. Thus we have the graph for $J$ without listing $M$.

On the other side take the quotients $E/D_j^\perp$. Each has size $|D_j|$ by the perfect pairing with the character group, or by Smith form. Their kernels intersect trivially. The affine actions in Lemma 2 descend to these quotients because the linear parts preserve each annihilator. Send zero to the required target in all of them using one disjoint union. This forces precisely the desired equality in $E$. $\square$

Here are useful variants.

* To find lists, compute generators by Smith form and close each cyclic subgroup additively under the given group generators until stable. Stop if the prescribed size bound fails. The action on $E^*$ is by precomposition with inverses. A uniform bound on every such generated subgroup is sufficient and independent of the generating sets. For a total test one may instead fix the construction and check just the lists actually used.
* For $E$ one may use a descending invariant series ending in zero with polynomial-size factors, even without small generating subgroups of the dual. Suppose the current coset has already been matched modulo $E_i$. Pull the target back by its representative. Both the new displacement and the required target difference lie in $E_i$, by exactly the definition of the coset. Apply the same affine action on $E_i/E_{i+1}$. The number of nontrivial steps is at most $\log_2|E|$. In particular trivial linear action suffices for $E$ of any rank.
* On the graph side one may replace an individually invariant $M_i$ by a collection permuted by $G$ when the collection is indexed by actual support positions or ordered tuples and admits the following additional data. Each member has specified coordinate set $S_i$ and lies in the image modulo $R$ of vectors supported there. At each coordinate the members using it have an order transported by $G$. Require the external offsets for that member to vanish off $S_i$ and bind its root to its index. Use the sum in the prescribed order at each position and add one unrestricted copy of $R$. This realizes $J$ because every generator has an allowed supported lift, and every possible sum lies in $J$. Missing coordinates in a sum contribute zero. This permits a large permuted collection on disjoint coordinate sets.

All constructions use a polynomial number of copies of the original relation. In particular, one does not iterate a construction that replaces the whole graph by a list of copies at every generator.

## 4. Two small errors from one truncation

Work over the local ring $\Lambda=\mathbb Z_{(s)}$. Reduction of the localized saturation modulo $h$ is the usual integral reduction since denominators prime to $s$ are units modulo $h$. Let

$$
 U=(\operatorname{im}_{\mathbb Q}B)\cap\Lambda^{\mathrm{rows}(B)},\qquad
 T=U/B\Lambda^n,\qquad n=\mathrm{cols}(B).
$$

Here $T$ is the $s$-part of $T_B$. Both lattices defining it are preserved by $C'$, which therefore induces an endomorphism $\gamma$ on $T$. Choose **any** power $w$ of $s$, possibly one. Write $H[a]$ for the subgroup killed by $a$ in an abelian group $H$.

Define $R$ by the following congruences on offsets $(x,y)$ modulo $h$ on coefficients and arrows respectively. Require lifts $X,Y$ and some $z$ modulo $h w^2$ with

$$
       Bz=wX\bmod h w^2,\qquad C'X-BY=0\bmod hw .         \tag{2}
$$

This is the formula of [Compression, Lemma 5](../TensorComparisonBeyondBoundedIncidence/Compression.md) with the exponent replaced by an arbitrary cutoff. At this cutoff it may err **in both directions**.

**Lemma 4.** For the two errors of Section 2 there are equivariant descriptions

$$
 M\ \text{is a quotient of }\ (w\ker\gamma)/h(w\ker\gamma),
 \qquad
 E\ \text{embeds in }\ \big(w(T/\gamma T)\big)[h].          \tag{3}
$$

In particular both orders are at most $|(wT)[h]|$.

**Proof.** Put $D(X,Y)=C'X-BY$ on $U\oplus\Lambda^n$. Its image is $I=C'U+B\Lambda^n$, and its kernel reduces to $K$. Indeed $D=0$ gives $X=BC^{-1}Y$ over the rationals, and conversely. The projection to $X$ followed by reduction in $T$ carries $\ker D$ onto $\ker\gamma$, since for any such $X$ one can solve $BY=C'X$.

In this notation $R$ is exactly the reduction modulo $h$ of the pairs satisfying

$$
                  X\in U,\qquad wX\in B\Lambda^n,\qquad
                  D(X,Y)\in hwU .                         \tag{4}
$$

Indeed (2) implies that $Bz/w$ is integral at $s$, agrees with $X$ modulo $hw$ and belongs to $U$. Replace $X$ by this value. The last condition follows by saturation of $U$. The converse follows by reducing exact witnesses for (4).

The surjection $\ker D\to K/(K\cap R)=M$ kills all pairs whose $X$ class in $T$ is killed by $w$, by (4). So it factors through $w\ker\gamma$, and then through reduction modulo $h$ since $M$ is killed by $h$. This proves the first assertion.

For a pair in (4) map its residue to

$$
                        D(X,Y)/h+I\in U/I=T/\gamma T .
$$

Changing representatives alters the pair by $h$ times a member of $U\oplus\Lambda^n$ by saturation. Hence this map on $R$ is well-defined. Its image lies in $w(U/I)$ and is killed by $h$. Its kernel is $R\cap K$. Indeed, if $D(X,Y)/h$ belongs to $I$, subtract $h$ times a preimage to get an exact kernel pair. Conversely any lift in the exact kernel gives value zero. All maps commute with the support permutations. This proves (3).

For any finite abelian group $H$ one has $|H/hH|=|H[h]|$. The first bound follows from $w\ker\gamma\le wT$, the second from the surjection $wT\to w(T/\gamma T)$ after reducing modulo $h$. $\square$

### Implementation and proof of Theorem 1

Take $w$ the largest power of $s$ at most $N^c$. If the nontrivial cyclic factors of $T$ have orders $s^{a_i}$ and $w=s^f$, then

$$
                      |(wT)[h]|=s^{\sum_i\min(b,\max(0,a_i-f))}.
$$

This is at most $h^d$ under Theorem 1. One may just test polynomial bounds on the two groups in (3) or directly on $M$ and $E$. In particular no bound on the orders of $T$ is needed at a prime where $\gamma$ is invertible. For split arrows $\gamma$ is multiplication by $1-q$.

For (2) give each unknown of the larger modulus a directed cycle, with projections to smaller cycles enforced by the graphs of reduction. Use a table of the map for multiplication by a fixed scalar. Compute the sums for $B$ by consecutive ternary additions in the given slot order, with the indicated signs, including repeated occurrences. For $C'$ use the distinguished row successor and the row itself. Marking zero at a result enforces offset zero. A translation preserves each table exactly if the offsets satisfy its equation, so this gives the required relation on offsets. All stages are attached to their rows and identified by role and position. No ordering at a line of its incident rows is required. The largest cycle has length $hw^2$, polynomial for the stated cutoff. Integer normal forms suffice for all the groups, quotients, maps and lifts here, using [Kannan and Bachem](https://doi.org/10.1137/0208040). Only valuations at the specified small primes are needed.

Apply Lemma 2. From the resulting exact coset use [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md) to restore determinants by the homomorphism on feasible permutations, count scalar solutions using the **original unsaturated** augmented matrix, and convert from aligned to rational comparisons. Neither the truncation nor the number of auxiliary graph maps enters the count. Define the total function to give zero on failed format or domain tests. If GI has unambiguous verifiers for both answers, guess every requested answer with its corresponding verifier and use the unique sorted complete field factorizations. This gives one completed computation even for count zero. At polynomially bounded characteristic the field work is deterministic.

Conversely [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md) gives a common graph reduction for both actions with a private column for each incidence, hence $T_B=0$. It meets the smooth line hypotheses. Testing positivity or zero of a total unambiguous count gives the two verifiers. This proves Theorem 1. $\square$

## 5. A condition only on the induced symmetry action

**Theorem 5.** In Theorem 1 drop the restriction on Smith entries. Let $G$ be the support group including the ordinary colors. For each relevant prime suppose the additive span of the operators induced by $G$ on $T$ can be generated by at most a fixed number $a$ of endomorphisms. Then the same count reduction and complexity equivalences hold. It suffices to use the action on $wT$ for a polynomially bounded cutoff as in Section 4. In particular it suffices that the induced action on $wT$ have bounded image group, even with arbitrarily many independent factors of unbounded order and arbitrarily large support group.

**Proof.** Use (2). By (3), $M$ and $E$ are equivariant subquotients of $wT$. If an integer combination of group elements is zero as an operator on $wT$, it vanishes on both subquotients. Thus the group operators on either have additive span generated by at most $a$ elements. Inverting the group elements permutes the list of operators, and dualizing is additive, so the same bound holds on $E^*$. On a module killed by $h$ the subgroup spanned by the orbit of a single element therefore has order at most $h^a$. Generate the two lists by closing the individual generators as in Lemma 3.

For an explicit test, on Smith generators of $wT$ represent an endomorphism by its tuple of images in a product of copies of $wT$. Start with the identity and close the additive span under left multiplication by group generators. Strict enlargements double its order at least, and the ambient product has polynomial bit length for its order. The dimension modulo $s$ times the final additive group is its minimum generator number, by the cyclic decomposition. A preliminary GI computation supplies the group. Incompatible supports can be rejected for comparison right away. If membership in the domain itself is required use the separate automorphism groups on both sides. The graph reduction used for hardness has zero torsion, so is still admitted. $\square$

As a variant one may simply test the two lists of Lemma 3 on each prime after computing $M,E$. They can be much smaller than what one obtains by looking at all of $T$. Also one may take $R=\operatorname{im}(A\bmod h)$, using just the local equations for $A$. This gives $E=0$ and $M$ canonically isomorphic to the torsion subgroup of $\operatorname{coker} A$ **reduced modulo $h$**. Indeed, writing $S$ for the saturated column lattice, $S\cap h\mathbb Z^m=hS$, so $M=S/(\operatorname{im}A+hS)$. By Smith form this agrees with the $h$-torsion subgroup in order and abstract group type. The actions in the two descriptions need not agree, so use reduction for the equivariant test.

### Examples

Take distinct named spaces of dimension one with scaling variables $x_0,\ldots,x_k$. Nonzero unit entries in the appropriate primal and dual slots have exponent rows

$$
              e_{i+1}-2e_i\quad(0\le i<k),\qquad e_k .
$$

The row presentation eliminates successive generators and leaves $2^k e_0=0$. Transposition preserves Smith entries, so $T_B$ is cyclic of order $2^k$. In odd characteristic the diagonal group $\mu_{2^k}$ is smooth, and the special-linear group on these spaces is trivial. One chain is covered by Theorem 1. Use $k$ separately named chains of length $k$ for Theorem 5. The action on the entire torsion subgroup is trivial, while the number of exceptional factors and their orders grow together. The input length is polynomial in $k$ over a fixed field.

One may combine the chains with an arbitrary graph incidence tensor from Descent. Include one additional named scalar line $z$ pinned by a nonzero entry. Append its primal slot to the graph tensor and to every chain tensor. Its column can be cleared using the pin row. Neither torsion nor comparison changes, including for SL. The incidence graph is now connected, the torus weights on the original spaces are unchanged, and the stabilizers remain smooth. This illustrates strict enlargement of the Smith conditions even in systems that include all GI instances. It is not a separation from every other possible method.

Theorems 1 and 5 still use a GI oracle. The argument does not show that either the correction sizes or the required action bounds hold in general.
