# Epimorphisms onto a fixed finite group

**Theorem 1.** Fix a finite group $H$. Given an ordinary finite group presentation, decide whether the presented group has a surjective homomorphism onto $H$. For abelian $H$ this is in P. For every nonabelian $H$ it is NP-complete under deterministic polynomial-time many-one reductions. For nilpotent nonabelian $H$ the hard instances can themselves present finite nilpotent groups of class at most the class of $H$.

This is a proposed proof for independent review. The source is specified by generators and relators and can in general be infinite. The reductions do not write its Cayley table. The polynomial degree and constants may depend on the fixed target. For context see [Kuperberg and Samperton](https://arxiv.org/abs/1707.03811), [epimorphism testing with virtually abelian targets](https://arxiv.org/abs/2501.05283) and [Elder, Shen and Weiß, Theorem A and survey](https://arxiv.org/abs/2610.39487). These include earlier hardness results for nonabelian simple and non-nilpotent dihedral targets. We make no priority assertion. The proof below uses no named constants in the target and needs no structure theorem for finite groups.

## 1. A finite table lemma

Consider a Boolean circuit with AND and NOT gates, wires indexed by a finite set $I$, and output wire $o$. Put $\mathcal I_s=\{A\subseteq I:|A|\le s\}$. Choose integers $m\ge1$ and $d=m+2$.

Let $M(A,B)$, $A,B\in\mathcal I_d$, take values in a group, with identity $1$. Suppose it has at most $m$ distinct rows, at least one entry other than $1$, and
$$
             A\cup B=A'\cup B'\quad\Longrightarrow\quad
             M(A,B)=M(A',B').
$$
Write $v(A)=M(A,\varnothing)$. Suppose for every $A\in\mathcal I_{d-2}$ we have the following equalities for every applicable gate, and the output equality.
$$
\begin{array}{ll}
 v(A\cup\{i,j\})=v(A\cup\{k\}) & k=i\wedge j,\\
 v(A\cup\{i\})\,v(A\cup\{k\})=v(A) & k=\neg i,\\
 v(A\cup\{o\})=v(A). &
\end{array}
$$

**Lemma.** Under these conditions the circuit is satisfiable.

**Proof.** Partition all row indices by equality on columns in $\mathcal I_t$, for $t=0,\ldots,m$. There are at most $m$ classes, and these partitions only refine. Hence for some $0\le t<m$ the partitions at $t$ and $t+1$ agree. Denote this equivalence by $\sim$. If $A\sim B$ and both sets have size at most $d-1$, then
$$
             A\cup\{i\}\sim B\cup\{i\}.
$$
Indeed on each column $C$ of size at most $t$ move the extra index $i$ to the column by the union identity, then use equality at $t+1$.

Every class has a representative of size at most $m-1$. To see this, take a shortest representative and insert its elements one at a time. If two prefix sets have the same class, omit the intervening insertions and append the remaining elements. The preceding implication, applied at sizes below $d$, preserves the final class. This contradicts minimality, so the prefixes including the empty one have distinct classes.

Consequently adjoining $i$ to a short representative defines a map $T_i$ on the classes, independent of that representative. It agrees with adjoining $i$ to any representative of size below $d$. These maps commute and are idempotent, since two insertions into a short representative are permitted and union has these properties. The value $v$ is constant on each class. Some class has nonidentity value. To see this, choose a nonidentity entry with union $U$ of minimum size $r$. If $r>d$, for every $d$-subset $A$ of $U$ the column $U\setminus A$ has size at most $d$ since $r\le2d$. In that column row $A$ is nonidentity. Every other $d$-subset of $U$ gives identity in the same column, since its union with the column misses an element of $A$. There would be at least $\binom rd\ge d+1>m$ distinct rows. Thus $r\le d$, and $v(U)$ is nonidentity by the union identity.

Order classes by reachability under the $T_i$, allowing zero moves. This is a partial order. If $y=P x$ and $x=Qy$ for products of these maps then $x=QP x$, so $P x=PQP x=QP x=x$. Choose a maximal class $x$ among the classes of nonidentity value. Let $g=v(x)\ne1$ and set $b_i=1$ exactly when $T_i x=x$. A product of the $T_i$ fixes $x$ precisely when every factor does, since intermediate classes can only move upwards. Thus any such product sends $x$ to a class of value $g$ if all its bits are one and to a class of value $1$ otherwise.

Use the gate equations at a shortest representative of $x$. The AND equality gives the correct product of bits. The NOT equality forces exactly one of the two bits to be one, since neither $1$ nor $g^2$ equals $g$. The output equality forces its bit to be one. No commutativity assumption on the range group was used. $\square$

## 2. The group presentation

Use circuit satisfiability with AND and NOT, which is NP-complete by polynomial-time verifier simulation. Put $m=|H|$ and $d=m+2$. For each $A\in\mathcal I_d$ and $h\in H$ introduce a generator $x_A(h)$. Impose the multiplication table of $H$ at every $A$ separately. For each ordered $g,h\in H$ use the commutator words
$$
           M_{g,h}(A,B)=[x_A(g),x_B(h)],
           \qquad [x,y]=x^{-1}y^{-1}xy .
$$
Impose the union identities and the three displayed gate and output relations of Section 1 on these words, separately for every $g,h$. An equality of words is one relator by multiplying by the inverse of the right hand side. The number of subsets is at most $(1+|I|)^d$, so even enumerating four row or column indices for the identities costs polynomial time for fixed $H$. The letter $h$ in a generator name does not constrain that generator to map to any particular element.

Given a satisfying assignment $b$, send $x_A(h)$ to $h$ when every bit of $A$ is one, and to the identity otherwise. The empty set supplies every target element. Each commutator takes the value $[g,h]$ when all bits of the union are one, and identity otherwise. This verifies every relator, including the ordered product for NOT.

Conversely, suppose the presentation maps onto $H$. Some two generator images fail to commute, since otherwise they generate an abelian group. Fix their labels $g,h$. The corresponding table has at most $m$ rows up to equality because each row depends only on the image of $x_A(g)$, and at most $m$ columns by the same reasoning. It has a nonidentity entry. The lemma gives a satisfying assignment, proving hardness.

**Finite nilpotent sources.** If $H$ is nilpotent of fixed class $c$, additionally kill every left-nested commutator of weight $c+1$ in the generators and their inverses. These relators hold in the target, so they preserve both directions. They enforce class at most $c$. Indeed the weight $c$ commutators on generators are then central. Modulo the center the analogous condition holds one weight lower, so induction applies, starting at the abelian case. There are polynomially many relators for fixed $c$. The resulting finitely generated nilpotent group is finite. Its abelianization is finite because of the individual table relations, and each successive lower central quotient is generated by the multilinear commutator images of tensor powers of this finite abelianization. For the latter assertion, expanding commutators of products modulo the next lower central term discards conjugations and gives additivity in each variable. Replacing an entry by a commutator raises the weight by at least one. Induction up the finite series proves finiteness. This proves the promised source restriction.

## 3. Complexity consequences

An epimorphism is verified by giving generator images, evaluating all relators and checking generation in the fixed finite table. For an abelian target compute the abelianization by [Smith normal form](https://doi.org/10.1137/0208040) on the exponent-sum matrix. For each target prime and each positive exponent up to its largest target exponent, the number of source cyclic factors reaching that exponent, including each free factor, must be at least the corresponding target number. Necessity follows by taking consecutive power layers. Sufficiency follows by matching the primary factors in descending order and combining across primes by the Chinese remainder theorem.

## 4. A simultaneous strengthening

Fix an integer $m\ge1$. One polynomial-time construction maps every Boolean circuit to a single presentation with the following gap.

* If satisfiable, the group surjects onto **every** group of order at most $m$.
* If unsatisfiable, **every** homomorphism to every group of order at most $m$ has abelian image.

Use $d=m+2$ and $m$ generator labels per subset without imposing any multiplication tables. Impose exactly the commutator identities above for every ordered pair of labels. For a satisfying assignment assign the labels any generating list of the chosen target, padded by identities, and use the same switches. For an unsatisfiable circuit any nonabelian image has two noncommuting generator images and yields the forbidden table. This proves the two statements simultaneously. More generally the no conclusion holds whenever the target has center of index at most $m$, as central multiples give identical commutator rows. For a fixed bound on nilpotency class on the yes side one may again impose the corresponding commutator identities and impose that each generator has order dividing $m!$. This gives finite nilpotent sources by the same proof. For a single fixed nonabelian $p$-group target use its exponent instead. All lower central layers are then finite abelian $p$-groups, so the sources are finite $p$-groups.

For one fixed nonabelian $H$ the original construction even splits its positive surjections by the map $h\mapsto x_{\varnothing}(h)$. On a negative instance that map need not embed $H$. The simultaneous construction shows NP-completeness of **detecting a nonabelian image** as well. It also gives a counting threshold. If there are $s$ source generators, every commuting $s$-tuple in $H$ automatically satisfies the commutator-only presentation. Their number is polynomial-time computable for fixed $H$ by inclusion-exclusion over the sets $B^s$ for the finitely many maximal abelian subgroups $B$. A homomorphism count strictly exceeding that baseline is equivalent to satisfiability. See [the exact counting refinement](EpimorphismCounts.md).

## 5. Unambiguity consequences

For any of the NP-complete languages $L$ above,
$$
 L\in\mathsf{UP}\iff\mathsf{NP}=\mathsf{UP},\qquad
 L\in\mathsf{coUP}\iff\mathsf{NP}=\mathsf{coNP}=\mathsf{UP}=\mathsf{coUP}.
$$
The first equivalence uses many-one completeness. For the second, $\mathsf{NP}\subseteq\mathsf{coUP}$ implies $\mathsf{coNP}\subseteq\mathsf{UP}\subseteq\mathsf{NP}$, so NP equals coNP and both unambiguous classes coincide with them. Then the polynomial hierarchy collapses to NP by induction on quantifier blocks. In particular the first membership allows only tensor profiles A, B and E, with positive certificates for every graph problem discussed here. The second allows only A, with both graph polarities. Conversely every profile outside A excludes coUP for every one of these nonabelian targets. Every profile missing a positive tensor polarity excludes both UP and coUP for all of them. None of the implications establishes a general class equality from a tensor upper bound.
