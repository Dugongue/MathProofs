# Narrow augmentation flags and the size of submodule heads

## 1. Two-sided unambiguous comparison

Use dense tensor systems on named spaces $V_v$ over a bounded finite field $k=\mathbb F_q$ of characteristic $p$. Repetitions, dual slots and any number of simultaneous prescriptions on products of determinant powers are permitted. Charge the dimensions, slot lists, entries and signed binary exponents to the input length $N$. In particular this covers ordinary and special-linear isomorphism of single three-tensors. On each object separately write $H$ for the ordinary rational stabilizer and $Q=O_p(H)$ for its largest normal $p$-subgroup. The groups are unknown.

For a finite $p$-group $A$ on a space $V$ write $J_A$ for the augmentation ideal of its group algebra. The **width** on $V$ is the maximum dimension of a grade of
$$
                    V\supset J_AV\supset J_A^2V\supset\cdots .
$$
Ignore zero grades. This filtration terminates because the group acts unitriangularly in some basis, by successive nonzero fixed spaces in characteristic $p$. Its associated graded module is $M=\bigoplus_{i\ge0} M_i$ with $M_i=J_A^iV/J_A^{i+1}V$. Each $g-1$ for $g\in A$ induces a degree-one operator on $M$. Let $\mathfrak l$ be the Lie algebra they generate under ordinary commutators in $\operatorname{End}_k M$.

**Theorem 1.** Fix constants $d,c\ge1$. On each side and for every named space $V$, suppose there exists a subgroup $A\le Q$ of width at most $d$ on $V$ for which $\mathfrak l$ has nilpotency class at most $c$. The subgroup can depend on the space. It need not be normal, unique, or given. In particular the following simpler conditions suffice.

* Only the width of $Q$ is bounded on the named spaces, and $Q$ has bounded nilpotency class.
* In each projection of $Q$ there exists a subgroup of bounded class and bounded width. Other projections of the same subgroup are unrestricted.

Then the exact rational comparison count, including zero, belongs to promise $\mathsf{FUP}$. Both ordinary and special-linear comparison are in promise $\mathsf{UP}\cap\mathsf{coUP}$. One also obtains generators and orders of the full stabilizers and, on success, a transporter. The number of tensor slots need not be bounded.

**Theorem 2.** For fixed arity and fixed $\epsilon>0$ the same conclusions hold if
$$
                    c=O\big((\log(2+N))^{1/2-\epsilon}\big)
$$
in the subgroup hypothesis, and the width of $Q$ itself is bounded by a constant as well. In particular one may take $A=Q$ and allow nilpotency class in the displayed range. More generally the extra width hypothesis on $Q$ can be replaced by a constant bound on the $p$-parts of the images of $H$ on individual grades of the $Q$-flags.

At fixed arity Theorem 1 also works over polynomial-size fields of bounded absolute degree. Section 4 gives a joint bound allowing the field, the width and the class to grow.

Neither theorem assumes a normal Sylow subgroup, bounded total $p$-part of $[H:Q]$, or a width hypothesis about subgroups between $Q$ and $H$. The computational input to the proofs is [the normalizer and flag method](../TensorStabilizersByFlagsAndWeights/Fullness.md). The mathematical step below bounds the number of generators needed for *every* invariant subspace. For the growing-class case we also sharpen the list construction of that method. The results are independent of order maximization or any proposed general selector for finite linear groups.

## 2. A weighted monomial estimate

Let $\mathcal D$ be a finite down-set of monomials in finitely many commuting variables with basis labels. Thus each monomial $m e_j$ brings all its divisors with the same label. The labels have weight zero, the variables have integer weights in $[1,c]$, and at each weight there are at most $d$ members in total. Divisibility requires equality of labels.

**Lemma 3.** Every antichain in $\mathcal D$ has size at most
$$
             D=O\big(cd\,\log^3(2cd)\big)
$$
with an absolute constant, independent of the number of labels and variables.

**Proof.** Put $L=4cd$. First consider a monomial with some exponent at least $L$. It has fewer than $L$ letters outside that variable, counting multiplicity. Otherwise, use the first $L$ copies of the variable and any list of $L$ other letters. Products of two prefixes, one from each list, are $(L+1)^2$ distinct divisors of weights from zero to $2cL$. But $(L+1)^2>d(2cL+1)$. This proves the assertion. In fact the outside count is less than $3cd$ by the same argument with both lists of length $3cd$.

For each such member of the antichain keep its outside letters intact and vary the large exponent from $3cd$ through $4cd$. These divisors for distinct members are disjoint. One recognizes the varied variable as the unique one with exponent at least $3cd$. With the same variable, outside part and label the two originals would be comparable. All the divisors have weight at most $7c^2d$, yielding at most $d(7c^2d+1)/(cd+1)$ such antichain members.

For the remaining nonconstant monomials the number $k_0$ of distinct variables is at most $B=O(\log(2cd))$. Indeed their $2^{k_0}$ squarefree divisors have weights at most $ck_0$, so $2^{k_0}\le d(ck_0+1)$. One may take $B=4+2\lceil\log_2(2cd)\rceil$ using $k_0\le2^{k_0/2}$ for $k_0\ge4$. Group these monomials by dyadic ranges $r\le\max a_i<2r$ for the largest exponent. Choose one maximizing variable in each monomial and reduce its exponent to each of $1,\ldots,r$. Each resulting divisor has weight at most $2crB$ and comes from at most $B$ original antichain members in this range. Indeed the varied variable still occurs, and for a fixed choice of it the originals would otherwise be comparable. Thus the number in that range is at most
$$
                  B\,d(2crB+1)/r .
$$
There are $O(\log(2cd))$ ranges. Adding at most $d$ constants proves the estimate. $\square$

## 3. From graded commutators to arbitrary submodules

**Proposition 4.** In the notation of Section 1 suppose $A$ has width at most $d$ on $V$ and $\mathfrak l$ has class at most $c$. Every $A$-invariant subspace $W\le V$ satisfies
$$
                   \dim_k W/J_A W\le D
$$
with the bound of Lemma 3. In particular $W$ need not be a term of an augmentation filtration.

**Proof.** The associated graded $M$ is generated by $M_0$ under the degree-one operators. This follows from spanning $J_A^i$ by products of $i$ differences $g-1$. The algebra $\mathfrak l$ has a homogeneous basis of weights in $[1,c]$ because a bracket word has weight equal to its length. If $A$ itself has class at most $c$ then this Lie bound always holds. Indeed for group elements $a,b$ the identity
$$
       (a-1)(b-1)-(b-1)(a-1)=([a,b]-1)ba,\qquad
                           [a,b]=aba^{-1}b^{-1},
$$
shows inductively that a nested commutator of differences of length $r$ agrees with the corresponding group commutator minus one modulo $J_A^{r+1}$. In that induction a commutator of length $r$ minus one lies in $J_A^r$, and replacing a factor known modulo one higher power increases the final error by one power. Passing to degree $r$ gives the assertion. The same argument works with the image of $A$ on $V$.

Use a second, increasing filtration on $M$ by products of at most $j$ homogeneous basis elements of $\mathfrak l$ applied to $M_0$, starting with $M_0$. These subspaces respect the first grading. Each Lie basis operator increases this filtration by at most one. On the associated graded for this second filtration the induced operators commute, since the commutator of two basis operators is a linear combination of single basis operators. This is the filtration argument behind the [Poincaré–Birkhoff–Witt theorem](https://people.brandeis.edu/~syzygy/LieGroups.pdf#page=31). Here we need only this direct commutation identity, in every characteristic.

The resulting module $M'$ is therefore a quotient of a free polynomial module $F$ with labels a basis of $M_0$ and one variable per homogeneous Lie basis operator. Give a variable its original weight and the labels weight zero. The quotient map preserves weights. Each weight piece of $M'$ has dimension at most $d$ because passing to the second associated graded preserves dimensions within each original grade.

Filter $W$ first by $W\cap J_A^iV$ and then filter its graded image by intersection with the second filtration. The resulting $W'$ is a graded polynomial submodule of $M'$. Write $K=\ker(F\to M')$ and let $U$ be the inverse image of $W'$. With any multiplicative module monomial order, form the leading monomial submodules $\operatorname{in}K\subseteq\operatorname{in}U$. Monomials outside $\operatorname{in}K$ form a down-set $\mathcal D$ with at most $d$ members of each weight. Indeed ordinary echelon reduction in the finite-dimensional space of each weight leaves exactly a basis of the quotient, since the relations are homogeneous.

The minimal monomials of $\operatorname{in}U$ under divisibility which lie outside $\operatorname{in}K$ are an antichain in $\mathcal D$. For each choose one homogeneous relation in $U$ with this leading monomial. Their images generate $U/K$. To see this, reduce leading monomials in $\operatorname{in}K$ by elements of $K$. For every other leading monomial use a monomial multiple of one chosen lift, since a minimal divisor in $\operatorname{in}U$ cannot lie in $\operatorname{in}K$ in this case. This decreases the leading monomial and terminates within its weight. Thus $W'$ requires at most $D$ generators. They can be chosen homogeneous for **both** gradings, since the two kernels are bigraded and retaining the component containing the leading term preserves it.

Lift these generators through the increasing filtration. Subtraction of the lifted operator products representing a leading class leaves strictly smaller filtration degree. Hence the lifts generate the graded image of $W$ under $\mathfrak l$, and hence under the original degree-one differences since brackets are operator polynomials. Now lift once more to $W$. Each degree-one operator lifts to an element of $J_A$. Subtracting a representation of a leading class now leaves a member in a strictly *deeper* intersection with $J_A^i V$. Both inductions terminate by finite dimensionality and exhaustiveness. These at most $D$ elements generate $W$ over $k[A]$. Their residue classes span $W/J_AW$, as claimed. $\square$

A useful feature of Proposition 4 is that the auxiliary group $A$ never needs to enter a certificate. If $Q\le P\le H$ is any $p$-overgroup and $W=J_P^i V$, then $W$ is invariant under the chosen $A\le Q$ and
$$
            \dim W/J_P W\le\dim W/J_A W\le D .                     \tag{1}
$$
Consequently even when $Q$ has arbitrarily large class, the widths **above it** are all controlled. Applying [Full stabilizers by normalizers, Theorem 1](../TensorStabilizersByFlagsAndWeights/Fullness.md) now proves Theorem 1 here.

## 4. A quadratic exponent for the search for flags

Here is a quantitative version explaining the zero-count and uniqueness assertions, and proving Theorem 2. Allow $q$ to vary. Suppose all widths in (1) are at most $D$, and the order of the image of $H$ on each grade of $F(Q)$ has $p$-part at most $b=p^e$ for a fixed nonnegative integer $e$. In contrast to $e$, the integer $b$ may grow. For bounded arity it suffices that
$$
                         q^{D^2}\le (2+N)^{O(1)}.                 \tag{2}
$$
Use format-computable upper bounds throughout. In Theorem 2 for bounded fields one can use a sufficiently large fixed multiple of $\lceil\sqrt{\log_2(2+N)}\rceil$ for $D$, by Lemma 3. When $F(Q)$ has bounded width $d_0$ and $[k : \mathbb F_p]$ is bounded, take $e=[k : \mathbb F_p]d_0(d_0-1)/2$ or a fixed larger bound, by the orders of general linear groups. This proves the stated field extension of Theorem 1 once the algorithm is established.

More generally one can substitute the bound of Lemma 3 for $D$ in (2) whenever the image hypothesis holds. For example at fixed $q$ the product $cd$ can be as large as a fixed multiple of $\sqrt{\log(2+N)}/(\log\log(4+N))^3$.

### The bounded-index search

For a $p$-group $K$ given by generators, list systems of flags covering every $F(P)$ of width at most $D$ for $P\triangleleft K$, $[K:P]\le b$. The list may include additional flags of that width. Process spaces in fixed order and generate each flag from the top down using only $K$-invariant subspaces. At each prefix let $B$ be the kernel in $K$ on all the grades already written, including earlier spaces. Stop if $[K:B]>b$. Let $R$ be the current nonzero term. The zero term leads to the next space.

We describe a search for the next term $S$ that uses only **two consecutive grades** at a time. In an inner tree start with $C=B$. At each node try $J_C R$ as $S$. Keep the result only if it is $K$-invariant, of codimension in $[1,D]$ in $R$. To produce additional nodes, stop if $[K:C]>b$ or $\dim R/J_C^2R>2D$. Otherwise try every linear functional $f$ on $J_C R/J_C^2R$ and every $v$ from a basis of $R$. On $C$ use
$$
               \lambda(g)=f\big((g-1)v\bmod J_C^2R\big).
$$
This is a homomorphism to the additive group of $k$, by expanding $gh-1$. For each nonzero such homomorphism continue from its kernel in place of $C$, retaining only kernels of index at most $b$ in $K$. These kernels need not be normal in $K$. Only the **output subspaces** are required to be $K$-invariant. Deduplicate the trials $S$. For each retained next term update $B$ in the outer tree by taking its kernel on $R/S$.

To prove coverage follow a desired path. The desired $P$ is contained in $B$ and gives $S=J_P R$. At a node with $P\le C$, one has
$$
             \dim R/J_C^2R\le\dim R/J_P^2R\le 2D ,
$$
since $R$ is an actual term of $F(P)$. If $J_C R=S$ the trial was made. If $J_C R>S$, then
$$
                      S+J_C^2R\subsetneq J_C R .
$$
Indeed $S$ is invariant under $C$ and a nonzero submodule $J_C(R/S)$ cannot be its own augmentation image by nilpotence. Take $f$ zero on the image of $S$ and nonzero on the quotient by that image. Some basis vector $v$ has $\lambda\ne0$, since the differences applied to the basis span $J_CR$. The associated kernel contains $P$ and has smaller order than $C$. This proves coverage by descent.

At each inner node one tries at most $q^{2D}\dim R$ homomorphisms. The inner depth is at most $e$ because the groups are $p$-groups. There is only one outer choice not decreasing $B$, namely $S=J_B R$, since all trials lie inside $J_B R$ and trivial action requires the opposite containment. Thus there are at most $e$ decreases on any retained outer path. The number of prefixes is polynomial, by specifying the path length, the locations of these exceptional transitions and their choices. All small image kernels and generator compressions here are polynomial by [Full stabilizers by normalizers, Section 4](../TensorStabilizersByFlagsAndWeights/Fullness.md), starting with a simultaneous triangular basis for $K$. This replaces the enumeration of subspaces in dimension $D^2$ in Lemma 3 and Section 5 of that note. In particular there is no $q^{D^3}$ requirement, even when $p$ varies.

### Why the search certifies the full order

For supplied width-$D$ flags the parabolic operations in [the same note, Section 4](../TensorStabilizersByFlagsAndWeights/Fullness.md) take deterministic polynomial time under (2) at bounded arity. Indeed every diagonal block group has order at most $q^{D^2}$, each tensor summand sees at most a bounded number of them and all strict triangular pivots have bounded additive images. One obtains the stabilizer of given flags inside $H$, its order, generators, its $p$-core, and the comparison coset between two given flag systems imposing determinant equations. For the core of a listed polynomial-size group one tests the normal closure of each element for $p$-power order, and uses the inverse images on the grades as there. For constant width, variable arity still works because a tensor summand with $j$ slots of grade dimensions at least two has dimension at least $2^j$, while all one-dimensional slots act by a single scalar.

Guess only a width-$D$ flag system $F$ in a unique echelon encoding. Compute $L=H_F$ and $K=O_p(L)$. Require $F=F(K)$. Then $L=N_H(K)$, since the normalizer preserves the flag and $K$ is characteristic in $L$. For every flag system $E$ in the bounded-index list on $K$ require $H_E\le L$, tested by the generators preserving $F$.

The true $F(Q)$ passes, with $L=H$. Conversely $Q\cap L\le K$ by normality, so $N_{QK}(K)=K$. The normalizer condition in the $p$-group $QK$ gives $Q\le K$. The group $G=H/Q$ acts faithfully on the collection of all grades of $F(Q)$, because its kernel upstairs is normal and unitriangular and contains $Q$. If $S=K/Q$ is nontrivial choose a minimal normal subgroup **among normal subgroups $U$ of $G$ with $[S,U]\ne1$**. Such a subgroup exists because $O_p(G)=1$. Choose a grade action $\pi$ detecting this commutator. Put $M=U\cap\ker\pi$ and $T=S\cap\ker\pi$. Then $S$ centralizes $M$ by minimality. For $t\in T$, $u\in U$, one has $t^{-1}t^u\in M$. Both $t$ and $t^u$ centralize $M$, so this commutator lies in $Z(M)$ and commutes with $t$. Thus it has $p$-power order. The $p$-part of $Z(M)$ vanishes by normality in $G$, giving $[T,U]=1$. Yet $U$ cannot normalize $S$, since otherwise $[S,U]\le S\cap U\le O_p(U)=1$.

The inverse image $P$ of $T$ in $H$ is normal in $K$, contains $Q$ and has index $[K:P]=|\pi(S)|\le b$. Its flag is on the list by (1). The inverse image of $U$ normalizes $P$ without normalizing $K$, contradicting the test on $F(P)$. Therefore $K=Q$ and the guessed flag is unique.

Certify both flags independently and run the fixed-flag comparison. Every actual comparison carries the ordinary groups, hence the cores and their flags, to each other. Determinant equations are imposed in that comparison, with the two adapted basis changes included. An empty coset gives zero. Otherwise its cardinality equals the computed homogeneous stabilizer order. No choice of a transporter, auxiliary subgroup, monomial order or flag from the bounded-index list is guessed. There is exactly one completed branch even in the zero case on the promise. This proves Theorem 2. $\square$

## 5. A family with growing submodule heads

The dependence on the class in Proposition 4 cannot in general be dropped. Here is an example inside rational tensor stabilizers that also illustrates the subgroup freedom of Theorem 2. For integers $2\le r\le m$ consider the unital algebra
$$
     R=k\langle x,y\rangle/(x^m,xy,y^2,yx^r).
$$
Its basis consists of $1,x,\ldots,x^{m-1}$ and $y,yx,\ldots,yx^{r-1}$, by deletion of words containing a forbidden subword. The positive words span its radical $J$, since this ideal is nilpotent with field quotient. The powers $J^i$ are spanned by surviving words of length at least $i$. Fix $l\ge2$, use the space $V=R^l$ of columns, and mark right multiplication by $x$ and by $y$ as named endomorphisms, tensors in $V\otimes V^*$. The rational stabilizer is $H=\mathrm{GL}_l(R)$ acting from the left, since the two maps generate all right multiplications. Its $p$-core is
$$
                         Q=1+\mathrm{Mat}_l(J) .
$$
Indeed reduction to $\mathrm{GL}_l(k)$ is onto with this $p$-group kernel, and the quotient has trivial $p$-core by the fixed-vector argument on its natural irreducible module.

Take $A$ to consist of scalar matrices $(1+j)I_l$ with $j\in J$, acting by left multiplication on each coordinate. These matrices need not be central. Both $A$ and $Q$ have augmentation flags $(J^i)^l$ of width at most $2l$. The Lie algebra for $A$ is generated in degree one by left multiplication by $x,y$ on the word grading. Their iterated brackets produce $yx^i$ up to sign for $1\le i<r$. Brackets between two words containing $y$ vanish, and a further bracket with $x$ after $yx^{r-1}$ vanishes. Hence the class is precisely $r$. Meanwhile
$$
                    W=\langle y,yx,\ldots,yx^{r-1}\rangle_k^l
$$
is fixed pointwise by $Q$, so $\dim W/J_Q W=lr$. Thus even at constant width the linear dependence on $c$ in the estimate is necessary up to logarithmic factors. The example concerns the size of submodule heads, with no algorithmic lower bound intended.

One may let $r$ grow as $\lfloor(\log_2 m)^{2/5}\rfloor$ for large $m$. Theorem 2 applies although no constant bounds all the submodule heads. In fact $Q$ itself can have class at least $m-1$, since in its graded action the brackets of $xE_{11}$ repeatedly with $xE_{12}$ give $x^i E_{12}$ through degree $m-1$. The corresponding lower bound on group class follows from Section 3. Sylow $p$-subgroups are nonnormal since those of $\mathrm{GL}_l(k)$ are nontrivial with trivial core. Independent copies on different named spaces give unbounded $[H:Q]_p$ as well. This example uses endomorphism systems. The comparison theorems themselves include single three-tensors on their stated promises.

