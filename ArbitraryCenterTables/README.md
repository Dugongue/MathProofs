# Polynomial canonization for arbitrary centers below products of simple groups

**Theorem 1.** Let $G$ be a finite group given by its multiplication table. If $G/Z(G)$ is a direct product of nonabelian simple groups, a canonical table of $G$, an isomorphism to it and generators of the full automorphism group are obtainable deterministically in time polynomial in $n=|G|$.

There is no restriction on the invariant factors of the center. In particular the center may have unbounded exponent, unbounded rank, arbitrarily many distinct cyclic lengths at one prime and arbitrarily many primes. There is no restriction on simple factor repetitions or on splitting of the extension.

**Theorem 2.** The same conclusion holds if the solvable radical $V$ is abelian, $Q=G/V$ is a direct product of nonabelian simple groups and
$$
 V=V^Q\oplus [Q,V]
$$
with each primary part of $[Q,V]$ elementary abelian and completely reducible under $Q$. The fixed summand $V^Q$ is arbitrary.

For context see [Grochow and Qiao, Algorithms for Group Isomorphism via Group Extensions and Cohomology](https://doi.org/10.1137/15M1009767) and [Parallel Algorithms for Group Isomorphism via Code Equivalence](https://drops.dagstuhl.de/storage/00lipics/lipics-vol370-swat2026/html/LIPIcs.SWAT.2026.30/LIPIcs.SWAT.2026.30.html) for results on elementary abelian central radicals. We extend the coordinate-basis method of [Code Equivalence and Group Isomorphism](https://doi.org/10.1137/1.9781611973082.107) to chains of subgroups of a finite abelian group. The main counting step bounds the number of successive coordinate choices by a single exponential in the **total additive lengths** of two groups. Paying independently for a full coordinate search at every precision would not give this bound.

## 1. Maps from an abelian group up to domain automorphisms

Fix a prime $p$. Write $B,S$ for finite abelian $p$-groups killed by $p^a$, and put
$$
 B=\bigoplus_{j=1}^a (\mathbb Z/p^j)^{d_j}.
$$
Use $B_t=B[p^t]$ for $0\le t\le a$ and $B_{a+1}=B_a$. For a homomorphism $f:B\to S$ put $U_t=f(B_t)$. These subgroups satisfy
$$
 0=U_0\le U_1\le\cdots\le U_a,\qquad pU_t\le U_{t-1}.
$$
Put $U_{a+1}=U_a$. An additive length means $\log_p$ of the group order.

**Lemma 3.** Two maps $f,g:B\to S$ differ by an automorphism of $B$ if and only if their $U_t$ agree. Given the common chain, one can construct a representative, transporters and generators of the stabilizer by additive linear algebra and polynomial work in $p$ and the written sizes.

*Proof.* The chain is invariant. For the converse put
$$
 E_t=B_t/(B_{t-1}+pB_{t+1}),\qquad
 F_t=U_t/(U_{t-1}+pU_{t+1}).
$$
The first is canonically supported on cyclic summands of length exactly $t$, with their generators reduced modulo $p$. The induced maps $f_t,g_t:E_t\to F_t$ are surjective. Choose invertible $\alpha_t$ with $g_t\alpha_t=f_t$.

For each standard generator $x$ of a length-$t$ summand take a lift $y\in B_t$ of $\alpha_t[x]$. The difference $f(x)-g(y)$ lies in $U_{t-1}+pU_{t+1}$, so add a preimage from $B_{t-1}+pB_{t+1}$ to $y$. These choices define an endomorphism $\alpha$ of $B$ with $g\alpha=f$. It is invertible, since modulo $pB$ it is triangular by increasing summand length with the invertible diagonal maps $\alpha_t$. Surjectivity modulo $p$ implies surjectivity by iteration of $p$ and hence invertibility.

For a representative from the chain, map the first $\dim F_t$ generators at length $t$ to fixed lifts in $U_t$ of a basis of $F_t$, and all others there to zero. This is well defined since $p^t U_t=0$. Call the resulting image chain $U'_t$. We have $U'_t\subseteq U_t$ by $pU_j\subseteq U_{j-1}$. The selected lifts give
$$
 U_t\subseteq U'_t+U_{t-1}+pU_{t+1}.
$$
Inductively $U_t\subseteq U'_t+p^r U_a$ simultaneously for every $r\ge0$. For the step from $r$ to $r+1$ substitute the old bound into the last term, use $pU'_{t+1}\subseteq U'_t$, and induct upward on $t$ for $U_{t-1}$. Taking $r=a$ gives equality.

For stabilizers take $g=f$. All independent choices of $\alpha_t$ with $f_t\alpha_t=f_t$ lift by the construction above. Generate these groups by elementary shears and general linear generators on the kernels of $f_t$ in adapted bases. The remaining kernel consists of $1+c$ with $fc=0$ and $c$ inducing zero on every $E_t$. Let $I$ be the additive group of such $c$. It is closed under multiplication, and $I^{a^2}=0$, since modulo $pB$ every such map strictly lowers the length blocks, so a product of $a$ maps sends $B$ into $pB$. Take additive generators of $I$ by the linear conditions, then of its successive powers by products and additive reduction. The elements $1+c$ for lifts of additive generators of $I^j/I^{j+1}$ generate the kernel by successive cancellation. These are polynomially many module operations.

For explicit costs, additive systems can be treated over $\mathbb Z/p^a$ by presenting cyclic summands with their order relations. Pivot on a nonzero entry of least valuation, remove the unit factor, clear its row and column by divisibility and continue. Submodule membership, quotient generators and lifts follow by adjoining unknown coefficients of the defining relations. Use fixed pivot rules on fixed coordinates. $\square$

## 2. Successive coordinate choices for a chain

Take labeled cyclic coordinates
$$
 S=\bigoplus_{\nu=1}^l \langle e_\nu\rangle,
 \qquad |e_\nu|=p^{b_\nu}.
$$
The coordinate labels may be permuted subject to preserving the lengths and any other given incidence data. We encode the entire chain $U_t$ by trying some auxiliary choices. These choices are equivariant under every permitted coordinate permutation.

Start at $S/U_0=S$. At step $t$ retain cyclic coordinates on $S/U_{t-1}$ with the same labels as before, some shortened or deleted. Denote the current lengths by $b'_\nu$. In this quotient
$$
 W_t=U_t/U_{t-1}\subseteq (S/U_{t-1})[p]
$$
is a vector space with ambient basis $p^{b'_\nu-1} e_\nu$ on the surviving labels. Select a set of pivot labels so that their coordinate functionals restrict to a basis of $W_t^*$, always giving priority to **shorter current lengths**. Precisely, for each $i$ the selected labels of length at most $i$ must span the restrictions of all functionals from labels of length at most $i$. Such sets exist by basis extension in order of increasing length. Try all sets satisfying the rule, without any ordering inside the set.

There is one row of $W_t$ per selected label $\nu$ with value one there and zero at the other selected labels. It has the form
$$
 p^{b'_\nu-1} e_\nu+
 \sum_{\mu\text{ unselected},\ b'_\mu\ge b'_\nu}
       a_{\nu\mu}\,p^{b'_\mu-1}e_\mu. \tag{1}
$$
Indeed every shorter unselected coordinate is a combination of the shorter pivot coordinates on $W_t$. Record the pivot subset and all coefficients in these rows.

For the next quotient shorten each selected label by one and delete zero lengths. Use primed vectors for this new coordinate system. Send an unselected $e_\mu$ to $e'_\mu$, and for selected $\nu$ send
$$
 e_\nu\longmapsto e'_\nu-
       \sum_{\mu\text{ unselected},\ b'_\mu\ge b'_\nu}
                a_{\nu\mu}p^{b'_\mu-b'_\nu} e'_\mu ,
$$
with $e'_\nu=0$ for a deleted label. Use the integer representatives $0,\ldots,p-1$ for the coefficients. These assignments respect the old orders and kill (1). They are onto, since all unselected generators are available for clearing the displayed errors. The order ratio equals $|W_t|$, so the quotient is exact. The formulas use no ordering of labels. Conversely the recorded data recover each $U_t$ as the preimage of the corresponding row space under the accumulated quotient. Thus the records are complete and equivariant for a marked chain.

## 3. A single-exponential bound on all the choices

Write
$$
 L_B=\sum_j j d_j,\qquad L_S=\sum_\nu b_\nu .
$$
The following is the counting point of the construction.

**Theorem 4.** For chains $U_t=f(B[p^t])$, the entire number of valid pivot histories in Section 2 is at most $\exp(2L_B+L_S)$. They can be enumerated in $\exp(O(L_B+L_S))$ times polynomial work in $p$ and written size.

*Proof.* At step $t$, for $i\ge1$, the number of pivots of current length at most $i$ is at most
$$
 \sum_{j=t}^{\min(a,t+i-1)} d_j . \tag{2}
$$
In fact modulo $U_{t-1}$ the layer is generated by the images of $p^{j-t}x$ for each standard length-$j$ generator $x$ of $B$ with $j\ge t$. When $j\ge t+i$ these images belong to $p^i(S/U_{t-1})$ and project to zero on all current summands of length at most $i$. Thus (2) bounds the rank of this projection and in particular the number of independently selected coordinates there.

Assign the pivots at this step injectively to individual source generators of lengths $j\ge t$ so that a pivot of current length $i$ has $j-t+1\le i$. The eligible lists are nested by increasing $i$, so (2) gives such an assignment by greedy selection. These assignments are used only in the proof. They can be made afresh for each $t$.

Charge a pivot at time $t$ on label $\nu$ the quantity $\log(1+t/b_\nu)$ with the **original** length in the denominator. If it is assigned to a generator of length $j$, its charge is at most
$$
 \log\left(1+\frac{t}{j-t+1}\right)
       =\log\frac{j+1}{j-t+1},
$$
because $b_\nu$ is at least its current length. Using natural logarithms, the total charge to that source generator is at most
$$
 j\log(j+1)-\log(j!)\le j,
$$
by the integral lower bound on $\log(j!)$ and $\log(1+1/j)\le1/j$. Hence the total charge $C$ of any history is at most $L_B$.

For the count, a pivot history is specified by the subset of times at which each original label is selected. The rows and new quotient coordinates are forced by these subsets for a fixed chain. Ignore any consistency conditions and sum $\exp(-2C)$ over all subsets of the label-time pairs. This gives
$$
 \prod_{\nu=1}^l\prod_{t=1}^a (1+(1+t/b_\nu)^{-2})
 \le \exp\left(\sum_\nu\sum_{t\ge1}(1+t/b_\nu)^{-2}\right)
 \le \exp(L_S),
$$
where the last bound follows by integrating the decreasing function from zero to infinity. Each valid history contributes at least $\exp(-2L_B)$, proving the count.

For enumeration, at each node try at most $2^l$ subsets of the current labels and keep exactly the valid pivots by linear algebra. Every retained prefix extends, since the quotient is exact and the next priority basis always exists. Thus the number of retained prefixes is bounded by one plus $a$ times the number of histories. The stated cost follows. $\square$


## 4. The cohomology of the center

For Theorem 1 put $A=Z(G)$ and $Q=G/A=\prod_i T_i$. Fix a prime $p$ of $A$ and write $A_p$ for its primary component with exponent $p^a$. Set
$$
 R=\mathbb Z/p^a,\qquad B=\operatorname{Hom}(A_p,R),
 \qquad S=H^2(Q,R)
$$
with trivial action. Normalized cocycles are functions $c(x,y)$ zero when either argument is one, with
$$
 c(x,y)+c(xy,z)=c(y,z)+c(x,yz).
$$
We divide by the coboundaries $b(x)+b(y)-b(xy)$. These are explicit additive linear equations and images throughout the proof.

A normalized section realizes a central extension by the table
$$
 (v,x)(w,y)=(v+w+c(x,y),xy).
$$
The cocycle equation gives associativity and a change of section adds a coboundary. Conversely this table is a group by solving for inverses. Thus equivalence over the identity of both kernel and quotient is exactly equality of cohomology classes. Different primes of $A$ are handled by projecting to their coordinates. The total cocycle is the sum of these components.

For any perfect group $T$ and $1\le j\le a$, the inclusion $\mathbb Z/p^j\to R$ taking one to $p^{a-j}$ induces
$$
 H^2(T,\mathbb Z/p^j)\ \simeq\ H^2(T,R)[p^j]. \tag{3}
$$
Indeed if an included cocycle is a coboundary, its correcting function projects to a homomorphism from $T$ to $R/p^{a-j}R$, hence vanishes there by perfection. This proves injectivity. If the class of $c$ is killed by $p^j$, write $p^j c$ as the coboundary of $b$. The projection of $b$ modulo $p^jR$ is again a homomorphism and vanishes. Write $b=p^j b'$ pointwise. Subtract the coboundary of $b'$ from $c$. The resulting function is killed pointwise by $p^j$, proving surjectivity in (3).

Now evaluate the extension class by all characters of the additive kernel with values in $R$. This gives
$$
 f:B\longrightarrow S,\qquad \lambda\longmapsto[\lambda c_p].
$$
The correspondence is an isomorphism $H^2(Q,A_p)\simeq\operatorname{Hom}(B,S)$. To verify it decompose $A_p$ into cyclic summands. A generator of the dual of a length-$j$ summand takes its generator to $p^{a-j}$. Thus (3) identifies the corresponding component of the class with the allowable image of that dual generator, independently for each summand. The identification is natural for all coefficient movements because it was defined by composition.

The evaluation pairing identifies $A_p$ with the dual of $B$ by the same cyclic calculation. Consequently every automorphism of $B$ is the dual of an automorphism of $A_p$, and composition on the coefficient side corresponds to precomposition of $f$. Lemma 3 therefore classifies these extensions over the fixed quotient by just the subgroup chain $U_t$. Moreover all inducing coefficient maps can be recovered. Equality of classes after the indicated movements gives an actual table isomorphism by solving for the correcting function. In a central extension over a perfect quotient this correction, when it exists, is unique since two differ by a homomorphism to the center.

### The total coordinate length

There is a natural decomposition
$$
 S=\bigoplus_i H^2(T_i,R).
$$
Indeed lifts of distinct factors in a central extension commute. Their commutators are central and depend only on the two projected elements, and are multiplicative in each argument by centrality. Each factor is perfect, forcing triviality. Choosing the product of sections gives a cocycle which is the sum of the inflations of the restrictions. The inverse is restriction, proving the decomposition.

Use fixed models of each simple group and deterministic cyclic coordinates on each $H^2(T_i,R)$ separately. For a uniform bound we use [Guralnick, Kantor, Kassabov and Lubotzky, Presentations of finite simple groups, a quantitative approach](https://arxiv.org/abs/math/0602508). Their cohomology bound with trivial irreducible coefficients gives $\dim_{\mathbb F_p} H^2(T_i,\mathbb F_p)\le C_0$ for an absolute constant. By (3) this bounds the number of cyclic summands of $H^2(T_i,R)$. Each has length at most $v_p(|T_i|)$. Indeed summing the cocycle equation over $z$ shows $|T_i|c$ is the coboundary of $x\mapsto\sum_z c(x,z)$.

In particular, denoting the two additive lengths in Section 3 by $L_{B,p},L_{S,p}$ at each prime, we have
$$
 \sum_p L_{B,p}\le\log_2 |A|,\qquad
 \sum_p L_{S,p}\le C_0\sum_i\sum_p v_p(|T_i|)
                       \le C_0\log_2 |Q| .
$$
Thus Theorem 4 permits **all** prime histories simultaneously in polynomial time in $n$. In addition the total number of cyclic coordinate labels is logarithmic. These bounds are independent of the largest exponent index.

## 5. Factor permutations and canonical tables

Compute $A$ by centrality tests and find additive cyclic presentations, for instance from generators named by every element with the additive table relations. One can use the primary moduli $p^{v_p(|A|)}$ and the additive elimination in Lemma 3, then retain the actual exponent of each component. Recover the factors of $Q$ by finding its minimal nontrivial normal subgroups, obtained by taking the minimal nontrivial normal closures of individual elements. These are the factors in the stated direct product, since a normal subgroup with a nonidentity projection onto a factor contains it by commuting with that factor. Simplicity and generation can be checked by the same table procedures.

Use the two-generation theorem for nonabelian finite simple groups, for example the stronger result of [Kantor, Lubotzky and Shalev](https://www.sciencedirect.com/science/article/pii/S002186931100545X). Try every ordered generating pair of each simple factor and order elements by first words in a fixed breadth-first traversal. Take the least resulting table as model. Mark one identification with its model on each factor. All such choices are obtained from pairs, so the number of simultaneous trials is at most $\prod_i |T_i|^2=|Q|^2$. For these marks a quotient comparison only permutes identical model factors. It transports the cyclic cohomology coordinates literally by the factor permutation, since they were chosen on each based simple model independently.

In a trial choose one pivot history per prime. Retain the ordered list of primary invariant factors of $A$. Make a colored graph as follows.

- Give each simple quotient factor a vertex colored by its model.
- Give each cyclic coordinate of $S$ at each prime a vertex incident with its factor. Color it by the prime, coordinate index within that factor's model, initial length and subset of pivot times.
- For each row (1) record the directed edges from the pivot label to the unselected labels with nonzero coefficients, marked by the time and the coefficient. Missing entries mean zero.

Use distinguished colors for the vertex kinds and directed incidences. A directed labeled edge can be subdivided into two new vertices with distinct tail and head colors encoding the label. The number of vertices after subdivision is polynomial in $\log n$ by the length bounds and $a\le\log_2 n$. Sort the dictionary of long color strings and include it as part of the code. If needed encode vertex colors by attached leaf counts separated by more than the old vertex count, using at least two leaves per old vertex. This preserves the claimed size bound. Apply [Babai, Canonical Form for Graphs in Quasipolynomial Time](https://par.nsf.gov/servlets/purl/10179675). Quasipolynomial time on these graphs is polynomial in $n$. Witnesses and automorphism generators follow by individualizing vertices successively, testing images by canonical comparison and lifting transversals in the point stabilizer chain.

An isomorphism of marked inputs preserves the graphs. Conversely the graph bijection supplies the factor permutation and all coordinate identifications. The successive shortening formulas of Section 2 then identify the complete chains for every prime. Lemma 3 and duality give the simultaneous coefficient map, and the cocycle equations give the group isomorphism. The marked comparison is therefore exact.

To obtain a representative, order the factors by the canonical graph. Rebuild all $U_t$ by the quotient formulas. Construct $f$ by Lemma 3 in the induced coordinates. Invert (3) on the images of the dual generators, taking deterministic cocycle representatives by additive linear solves. Sum the inflations and use the displayed extension multiplication in fixed coordinates. This is a table in the original orbit, with the witness supplied by the same comparison.

Lift generators of the graph automorphism group to these tables. The remaining kernel on quotient factors is given by the coefficient stabilizers of Lemma 3, dualized to the $A_p$ and lifted by the cocycle equations. No further automorphism acts trivially on both quotient and center by perfection of $Q$. This gives the full marked group.

Minimize the marked code over the polynomially many trials. An unmarked comparison carries the choices of identifications and histories along. Every isomorphism to the selected output pulls its marks back to a winning trial, so the resulting cosets from the witnesses and marked groups exhaust the isomorphisms. Translating by one winner yields the full unmarked automorphism group. This proves Theorem 1. $\square$

## 6. Simultaneous noncentral summands

Under Theorem 2 compute the solvable radical by testing solvability of normal closures, and the intrinsic direct summands by fixed points and differences of the quotient action. Project the cocycle to these summands. On $V^Q$ use the arbitrary-exponent construction just proved. On $[Q,V]$ use [completely reducible abelian radicals, Sections 2–3](../CompletelyReducibleRadical/README.md) with the same quotient identifications. We recall the relevant bounds.

For each nontrivial isotypic summand let $J$ consist of the simple quotient factors acting nontrivially. A simple constituent has dimension at least $2^{|J|}$, by passing to one absolutely simple constituent and using the tensor product description for direct products of groups. All active factors remain active since the original simple algebra acts faithfully on that constituent. The extension projected to this summand is determined by restriction to the subproduct on $J$. The complementary perfect product acts trivially on the coefficients. Its lifts act on the restricted extension by crossed homomorphisms modulo principal ones, an abelian group. Perfection therefore permits correcting the lifts to centralize the restricted extension, uniquely since the active group has no fixed coefficient vectors. This splits off the complementary product.

Mark an order on every such support. The number of choices is polynomial since $\sum_J 2^{|J|}\le\log_2 |[Q,V]|$ counting one occurrence per summand and $\log(|J|!)=O(2^{|J|})$. Each ordered restriction has a canonical label over its fixed factor tables by the cited projective kernel construction. Specifically the simple type, multiplicity and kernel of the relation map determine the projected extension since the semisimple coefficients kill all restrictions from the projective cover. Add one vertex with this label and its ordered support incidences to the graph of Section 5. This adds only polynomially many vertices in $\log n$.

The resulting single factor permutation works on both kinds of coefficients. Their inducing maps and section corrections combine independently by the intrinsic direct sum. On the noncentral parts include the coefficient stabilizers fixing each relation image pointwise and the additive groups of crossed homomorphisms, as in [the complete stabilizer construction](../CompletelyReducibleRadical/README.md). This supplies the full marked group. Minimize over the combined trials as above to finish Theorem 2. $\square$
