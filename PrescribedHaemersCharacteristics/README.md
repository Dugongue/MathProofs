# Prescribing exactly the bad characteristics at Shannon capacity three

**Theorem.** Given a finite set $F$ of primes, there is an explicit finite simple graph $G$ with
$$
\alpha(G)=\Theta(G)=\vartheta(G)=\xi_f(\overline G)=3
$$
and a constant $\epsilon_F>0$ such that

* over every field of characteristic outside $F$, including characteristic zero, the fractional Haemers bound is three and is attained,
* over every field of characteristic in $F$, the fractional Haemers bound is at least $3+\epsilon_F$.

One common block length suffices in all the good characteristics and for projective rank. The graph can be chosen connected of diameter two and of order
$$
O\left(1+\sum_{p\in F}p^4\log(2p)\right).
$$
The strict lower gap can be bounded below by an effective inverse polynomial in the largest forbidden prime.

The proof uses modular incidences among orthogonal bases with particular care over the fields where the complex coordinates are reduced. For related background on finite-dimensional quantum solutions of inconsistent linear systems see [A complete classification of the existence of finite-dimensional quantum solutions to inconsistent linear constraint systems](https://arxiv.org/abs/2609.16490). The goal here is one graph with exact capacity three, uniform good-field witnesses, and a quantitative obstruction even to asymptotically sharp representations in the prescribed bad characteristics.

## 1. Two lists of bases for one prime

Fix a prime $p$. Put $m=p$ for odd $p$ and $m=4$ for $p=2$. Choose two different primes $\ell_1,\ell_2$ from $\{2,3,5\}$ other than $p$. For each $\ell=\ell_i$ we use a finite list of orthogonal bases of dimension $d=\ell m$. Its distinct rays are the events and each basis is a partition of the identity. There are weights on the distinct bases in $\mathbb F_p$ with
$$
\sum_{\mathcal B}w_{\mathcal B}=1,\qquad
\sum_{\mathcal B\ni L}w_{\mathcal B}=0
\quad\text{for every ray }L. \tag{1}
$$
We require the following additional properties.

1. There are $O(p^3\log(2p))$ bases, each of size $O(p)$.
2. The basis partitions have a model by idempotents in finite dimension over every field whose characteristic does not divide $d$, and by complex orthogonal projections.

Here a model assigns each named event an idempotent, with the sum in each partition equal to identity and both products zero for distinct members of a partition. Repeated rays must get the same idempotent.

We recall the construction of [Modular incidence of complex bases for every modulus](../CyclotomicBasisIncidence/README.md), Sections 1–3. Those sections require $\ell$ prime and invertible modulo the modulus, and $m$ and $m(m-1)/2$ divisible by it. Thus the stated choices work, including $\ell=5$. The parameter group of masks on coordinates $(h,j)\in\mathbb F_\ell\times\{0,\ldots,m-1\}$ consists of
$$
(h,j)\longmapsto\zeta_\ell^{ch+v\cdot u_j},
$$
with the $u_j$ distinct vectors of length $\lceil\log_\ell m\rceil$ over $\mathbb F_\ell$ and $\zeta_\ell$ a primitive root of unity. The basis identities used to prove (1) are of two types.

* A Fourier basis on the two factors multiplied coordinatewise by a mask.
* An exchange of the $\ell$ flat vectors obtained by multiplying a flat vector of phases by all powers of a balanced mask, against its $\ell$ disjoint restrictions to the mask's level sets. Both are extended to full bases by the same complement.

In the exchange every cell has size $m$. Complete its restricted flat vector by multiplying it by the $m-1$ nonconstant Fourier characters in an arbitrary ordering of that cell. These additional rays over all cells are the desired common complement. This choice leaves (1) unchanged since the complement terms cancel in every exchange. All entries before normalization are zero or roots of unity of order dividing $d$. The squared norms are $m$ or $d$.

For any displayed column $v$ the projector $vv^*/(v^*v)$ therefore has entries in $\mathbb Z[\zeta_d,1/d]$. Equal rays give equal matrices there. The partition identities hold in this coefficient ring. In any characteristic not dividing $d$, one may send $\zeta_d$ to a primitive $d$-th root in a finite algebraic extension of the prime field. The cyclotomic polynomial vanishes there by the factorization of $x^d-1$ and separability. Apply the map entrywise, then restrict scalars to the prime field using multiplication matrices. No involution on the residue field is required. This proves both properties, with dimension at most $d\varphi(d)$ over a prime field, and extension of scalars then works over any field of that characteristic.

In characteristic $p$ a model would give $I=0$ by summing all partition identities with the weights in (1). We will use the same obstruction with rank errors.


## 2. Selector and small partitions

Use two selector events $P,Q$ forming a binary list. Append $Q$ to each basis list from $\ell_1$ and $P$ to each basis list from $\ell_2$. Keep the names of rays separate between the two constructions. If one construction admits a model, activate it by taking its own selector to be identity and the other selector zero, and setting the inactive rays to zero. In every characteristic different from $p$ at least one construction is available, because $d_1,d_2$ have no common prime divisor other than $p$.

For each enlarged list $(X_1,\ldots,X_s)$ introduce suffix events $S_i$ and complements $T_i$ for $i<s$. Set $S_s=X_s$ and use the lists
$$
(S_1),\qquad(S_i,T_i),\qquad(X_i,S_{i+1},T_i)\quad(1\le i<s).
$$
Repeated names refer to the same event. Genuine augmented partitions extend by suffix sums. Conversely even just the list sums imply $\sum_iX_i=I$ by telescoping. If the new list sums have error ranks at most $e'$ relative to one common target matrix $D$, then
$$
\operatorname{rank}\left(\sum_iX_i-D\right)\le(2s-1)e'. \tag{2}
$$
Indeed subtracting a binary sum from the corresponding ternary sum gives the recursion for the suffix, and $S_1$ is prescribed by the singleton. All lists now have size at most three. We will need only the sum implication in this direction.

## 3. The graph and a quantitative palette estimate

Use the three-color construction of Sections 2–3 of [the ratio-three proof](../HaemersThreeAttainment/README.md). The graph $X$ has a palette triangle and two complementary pairs of binary vertices per event, on palettes $A,B$ and $A,C$. Each binary vertex sits in a triangular prism matched to the palette, with its forbidden color as its own matching neighbor. Opposite binary choices on the two palettes are joined across pairs to identify the $A$ events. A singleton pins the positive event to $A$, a binary list identifies an event with the opposite choice for the other, and a ternary list $(U,V,W)$ uses a triangle on the $A,B$ copy of $U$, the $A,C$ copy of $V$ and a new vertex adjacent to both negative copies of $W$.

Let $H$ have a triangle of vertices $(x,1),(x,2),(x,3)$ for each vertex $x$ of $X$, and join equal colors on edges of $X$. Set $G_p=\overline H$. A type $(n,l)$ representation of $H$ consists of rank-$l$ idempotents annihilating each other in both orders on edges. The infimum of $n/l$ gives $\mathcal H_f(G_p;k)$ by factoring fitting matrices through their images. Equivalently factor a fitting matrix in block rows and columns and multiply corresponding column and row blocks in that order. For complex orthogonal projections the infimum is $\xi_f(H)$.

A genuine partition model gives a three-color model on $X$ by the formulas of the cited proof. The palette is scalar, binary vertices use an idempotent and its complement, and the third vertex in a list triangle gets the three events in order $W,U,V$. Each prism uses its two proper extensions on the respective complementary spaces. Assign to $(x,i)$ the cyclic direct sum of the three events at $x$ starting with color $i$. This gives ratio three exactly, retaining orthogonality in the complex case. The triangles force the lower bound three.

For the converse take any representation of $H$ with $n=3l+e$. Each triangle of colors at a vertex of $X$ now has sum differing from identity by rank $e$. We claim there is an absolute effective constant $C\ge1$ and matrices for all named events with list sums equal to a common matrix $D$ up to rank $Ce$, with
$$
6\operatorname{rank}D\ge n-Ce . \tag{3}
$$

Here is the detailed error principle. Work modulo comparisons of rank at most a constant times $e$. Addition and chaining of comparisons add the constants, and multiplication on either side by any matrix does not increase the bound. Thus any fixed sequence of ring identities using the color sums and conflict products incurs an absolute effective cost. The following identities concern only the palette and one event or one list at a time.

1. Adjacent color partitions commute modulo this error. For adjacent partitions $R_i,S_i$ and $i\ne j$, $R_iS_aR_j=0$ for $a=i,j$, hence it is negligible also for the third $a$ by summing. Here and below negligible means rank at most a fixed multiple of $e$. Summing over outer indices gives commutation. On a triangle, expanding the product of the three sums leaves the six permutation products modulo negligible terms. Each fixed color sums to identity across the triangle by the same expansion.
2. In a prism let $(a,b,c)$ and $(x,y,z)$ be the triples at fixed colors on the two triangles with matching positions. They are partitions modulo the error by step 1. Since matching positions commute, $ayc=a(I-x-z)c$ modulo error is negligible, and likewise $cya$. Along with commutation of $y,b$ this gives commutation of $y$ with all three. Thus the binary vertices commute with the palette modulo absolute error.
3. Choose a palette permutation product $D$ of maximum rank. Step 1 gives (3) by subadditivity, and $D^2$ agrees with $D$ modulo negligible error. Left multiplication by $D$ fixes the palette to this permutation modulo error, killing the other palette events. Relabel the colors accordingly. The binary vertices commute with $D$ by step 2, so their left multiples obey the same partition identities with unit $D$ modulo the error. Opposite vertices in each binary pair have complementary $A$ events by the triangle sum with the forbidden palette vertex. The cross conflicts force the two positive copies $U,U'$ to agree since $U$ and $U'$ both agree with $UU'$ modulo the error. Use one fixed positive copy per named event.
4. Singletons and binary lists now give the required sums by the palette and complement rules. In a ternary list the third triangle vertex has events $D-U-V,U,V$ after left multiplication by $D$, by step 1. It commutes with $D$ modulo error by the same triangle formulas before compression. Its edges to the negative copies give $(D-U-V)(D-W)$ and $UW,VW$ negligible. Expanding shows $D-U-V$ agrees with $W$, as required.

The number of arithmetic operations in these local derivations is bounded independently of how many lists use an event. Taking the maximum of the propagated bounds proves the claim.


## 4. A strict gap and simultaneous good witnesses

In characteristic $p$ sum the approximate enlarged list equalities from (2) over the first construction with coefficients (1). Every ray cancels and the selector $Q$ remains, giving
$$
\operatorname{rank}(Q-D)\le C e\,(2d_1+1)M_1,
$$
where $M_i$ is the number of distinct bases in construction $i$. Similarly $P-D$ has rank at most $Ce(2d_2+1)M_2$. Since $P+Q-D$ has rank at most $Ce$, subtraction bounds the rank of $D$ by $Ce(1+\sum_i(2d_i+1)M_i)$. Equation (3) implies
$$
n\le Ce\left(7+6\sum_i(2d_i+1)M_i\right).
$$
Thus $e/l$ is bounded below by a positive constant of order at least $1/(p^4\log(2p))$ with an effective absolute factor. This estimate applies to every block size over every field of characteristic $p$.

In the good characteristics all original model dimensions are bounded by $\max_i d_i\varphi(d_i)$. The constructions of Sections 2 and 3 retain the model dimension until cyclic summation, which realizes that dimension as the block length. A common multiple of the finitely many possible lengths therefore works by repetition, including the complex model.

There is an independent triple in $G_p$ from any color triangle. The orthogonal certificate of ratio three gives a Lovász handle by normalizing the projections in the real inner product space of Hermitian matrices and using the normalized identity. Each squared overlap is $1/3$. Hence $3\le\alpha(G_p)\le\Theta(G_p)\le\vartheta(G_p)\le3$. The number of event occurrences after splitting is $O(p^4\log(2p))$, and the constructions of $X,H$ use only constantly many vertices per occurrence.

Finally take the join of the $G_p$ for $p\in F$. For a join the parameter from idempotent representations of the complement is the maximum of the separate values. Restriction gives one direction, and one can equalize ranks by direct sums and then pad the ambient dimensions to the larger one, since there are no cross conditions. This applies to projective rank as well. Thus the common good witnesses and the minimum of the bad gaps give the theorem with the order bound $O(1+\sum_{p\in F}p^4\log(2p))$. For $F$ empty take three independent vertices. Adding a universal vertex preserves all claims by reusing an old projection, and gives diameter two because there are independent vertices. $\square$
