# Counting maps into a fixed finite target

**Proposed theorem.** For each fixed finite nonabelian group $H$, both counting homomorphisms and counting epimorphisms from a finitely presented group into $H$ are $\#\mathsf P$-complete under one-query polynomial-time metric reductions. For abelian $H$ both functions are in FP. This is a counting refinement of the [decision theorem](Epimorphisms.md). It uses a different choice of presentation from the version with individual multiplication tables. A metric reduction allows polynomial-time processing of the returned integer.

For abelian targets use the Smith factors of the abelianization. Each cyclic source factor of order $a$ contributes the number of target elements killed by $a$, each infinite cyclic factor the target order. Recover surjective counts by subtracting counts onto proper subgroups in order of increasing size. All targets here are fixed. For arbitrary finite targets the two functions are in $\#\mathsf P$ by guessing the generator images in unique encodings.

## 1. Full rows from short columns

Take the commutator-only presentation in [Section 4](Epimorphisms.md) with $m=|H|$ labels and now $d=m^2+2$. Let $N=m|\mathcal I_d|$ be the number of generators and $c$ the number of satisfying assignments on the circuit wires. Forced gate values make this the input assignment count. Counting satisfying inputs of Boolean circuits is parsimoniously complete for $\#\mathsf P$ by simulating a witness verifier with fixed-length witness bits.

For any surjection to a nonabelian subgroup $L\le H$ write $a_{A,g}$ for the image of the generator labelled $g$ at subset $A$. Let $Z=Z(L)$ and $Q=L/Z$. For fixed $g$ use the vector-valued table
$$
         M(A,B)=\bigl([a_{A,g},a_{B,h}]\bigr)_{1\le h\le m}.
$$
It has at most $m$ rows and obeys the union identity. The stable partition and commuting idempotents $T_i$ in [the table lemma](Epimorphisms.md) exist without the nonidentity or gate assumptions. Its classes have representatives of size at most $m-1$. Write $T_A=\prod_{i\in A}T_i$, and $x$ for the empty-set class. Then $T_A x$ is the class of $A$ for every $|A|\le d$.

Define $\widehat M(A,B)=v(T_{A\cup B}x)$ using the empty-column value $v$ on classes. It agrees with $M$ when $|A\cup B|\le d$ and has at most $m$ rows, as it depends on $A$ only through $T_A x$. The discrepancy $M\widehat M^{-1}$ satisfies the union identity and has at most $m^2$ distinct rows. A smallest union witnessing a discrepancy would have size greater than $d$, forcing at least $d+1$ distinct rows by the subset and complementary-column argument of the lemma. Thus the tables agree everywhere. In particular equality on the stable partition implies equality of full rows.

With our commutator convention, $[a,b]=[a',b]$ precisely when $a'a^{-1}$ centralizes $b$. As the generator images generate $L$, full row equality is exactly equality of $a_{A,g}$ modulo $Z$. Hence for each label every generator image has a representative modulo $Z$ with a short subset, and adding a bit to that representative realizes $T_i$ on its class.

## 2. Splitting the central quotient

For a wire $i$, form subgroups $S_i,K_i$ of $L$ generated respectively by
$$
        a_{A\cup\{i\},g},\qquad a_{A,g}a_{A\cup\{i\},g}^{-1}
                       \quad(|A|\le d-1,\ 1\le g\le m).
$$
These subgroups commute elementwise. Indeed in a commutator with a generator from $S_i$ one may adjoin $i$ to the other index without changing the union. Equality of the two commutators implies that the corresponding difference centralizes that generator. The two subgroups generate $L$ modulo $Z$ by short representatives. Their images in $Q$ intersect trivially. A representative from $S_i$ of an element in the intersection differs from a representative in $K_i$ by a central element and therefore commutes with both subgroups, hence with $L$. The full preimages of the two factors commute across the split.

Let $P_i$ be projection in $Q$ onto the $S_i$ factor. It sends each short generator class to its shifted class. These endomorphisms commute, since one can calculate both composites on generating representatives of size at most $m-1$ by two insertions. The complementary projections $q\mapsto qP_i(q)^{-1}$ commute with the others too, by the direct product description. Split successively by the projections. Each previous image and kernel is preserved by subsequent projections and their complements, so this gives an internal direct product
$$
                 Q=\prod_{\sigma} Q_\sigma
$$
over the nontrivial simultaneous factors, each with a distinct bit vector $\sigma$ specifying the projections acting as identity there. Distinct factors have commuting full preimages in $L$ because some split separates them. Their number $r$ is at most $\lfloor\log_2|Q|\rfloor$.

On factor $Q_\sigma$ the class of $a_{A,g}$ is the component of $a_{\varnothing,g}$ if $A\subseteq\operatorname{supp}\sigma$ and identity otherwise, by applying the projections successively. In particular the projected empty-set list generates each factor.

## 3. Every factor reads a satisfying assignment

For fixed labels $g,h$ let $c_\sigma$ be the commutator of any lifts of their two empty-set components on factor $\sigma$. It is well-defined modulo changes of lifts by $Z$, as an actual element of $L$. The different $c_\sigma$ commute. Every factor has some label pair with nonidentity commutator, since otherwise its generating lifts and the center would generate an abelian preimage commuting also with all other factors. The preimage would then be central, contradicting nontriviality of the factor.

For each gate or output the commutator relation for subset $A$ becomes
$$
          \prod_{\sigma\,:\ A\subseteq\operatorname{supp}\sigma}
                         c_\sigma^{e(\sigma)}=1 .
$$
The integer errors are $\sigma_i\sigma_j-\sigma_k$, $\sigma_i+\sigma_k-1$ and $\sigma_o-1$ respectively. Their possible values are $-1,0,1$. To isolate a particular factor, choose one distinguishing coordinate for each other factor. Let $P$ be the chosen coordinates with required bit one and $B$ those with required bit zero. Multiply the equations for $A=P\cup J$, $J\subseteq B$, with exponents $(-1)^{|J|}$. These equations exist since $|P|+|B|\le r-1\le d-2$. Inclusion-exclusion leaves just the required factor. For its noncommuting label pair this forces $e(\sigma)=0$. Thus every $\sigma$ satisfies the whole circuit.

## 4. Exact enumeration and inversion

Conversely choose $r$ distinct satisfying assignments in sorted order. Choose an ordered internal decomposition of $Q$ into $r$ nontrivial factors with commuting full preimages across factors. Choose one ordered generating $m$-tuple in each factor. The component rule of Section 2 prescribes every generator image modulo the center. These classes generate $Q$. For a fixed label all the prescribed elements commute with each other, as they are subproducts of the same factor elements. The inclusion-exclusion product on the distinguishing coordinates from Section 3 isolates that label in a single factor. This recovers all its generators. Every lift satisfies the presentation because its commutators depend only on those classes and each chosen assignment satisfies the gates. Moreover the coordinate projections prescribed by these assignments on this decomposition act on the generator classes exactly by adjoining a wire. Hence they are exactly the $P_i$ recovered in Section 2 for a generating lift. Their simultaneous factors recover the decomposition and the chosen tuples. There is no overcount from automorphisms or permutations of factors.

For any generating list in $Q$ of length $N$, the number of lifts generating $L$ is the same positive integer
$$
       u_N(L)=\sum_{\substack{B\le L\\BZ=L}}\mu(B,L)\,|B\cap Z|^N ,
$$
where $\mu$ is the Möbius function of the finite subgroup lattice. Indeed all elements of the list lift into $B$ precisely when $BZ=L$, and in that case each has $|B\cap Z|$ lifts in $B$. Invert the count by the subgroup generated. Positivity follows by applying this common formula to a list lifted from an enumeration of $L$ padded with identities, since $N\ge |L|$.

Let $D_r(L)$ count the ordered decompositions and generating lists just specified. These are constants depending on the fixed target and label count. The number of surjections to $L$ is exactly
$$
       u_N(L)\sum_{r=1}^{\lfloor\log_2|Q|\rfloor} D_r(L)\binom cr.
$$
Here $D_1(L)>0$, so the expression is strictly increasing in $c$. This proves a one-query reduction to epimorphism counting by taking $L=H$ and recovering $c$ by binary search. For homomorphisms sum over the actual image subgroups $L\le H$. Abelian subgroups contribute constant-in-$c$ counts of generating $N$-tuples, computed by subgroup inversion. Every nonabelian subgroup gives the displayed increasing expression. The sum is strictly increasing too. The constants involve only fixed finite groups. All nonconstant integers have polynomial bit length, including the upper bound $2^{|I|}$ used for the search.

For nilpotent targets one can impose the target exponent on each generator and the nilpotency relations of [Section 2](Epimorphisms.md). They hold under every map to $H$, so the counts are unchanged and the sources are finite nilpotent. This also works for finite $p$-group sources when the fixed target is a $p$-group.

**Consequence.** Total unambiguous exact computation of either count for one fixed finite nonabelian target yields every $\#\mathsf P$ function in total FUP by the metric reduction. Every PP decision then has a unique total transcript by comparing the exact count with the threshold. As $\mathsf{UP}\subseteq\mathsf{NP}\subseteq\mathsf{PP}$, this forces $\mathsf{PP}=\mathsf{UP}=\mathsf{coUP}$ and profile A. This concerns computation of the count in binary. Conversely if $\mathsf{PP}=\mathsf{UP}$, threshold tests for any $\#\mathsf P$ count are in UP with complements in UP by complement closure of PP. Binary search gives total FUP computation. This equivalence uses the exact count, while the decision theorem above uses only its support.
