# Undirected index coding at the original width and three-pair network spectra

We use three papers by Joshua Nunley.

* [Threshold](https://hexagonmath.org/pdf/2612.05480v2) denotes *The threshold of two for index coding and fractional Haemers bounds*.
* [Spectra](https://hexagonmath.org/pdf/2612.05482v2) denotes *Prime spectra of nonlinear index codes at rate three*.
* [Networks](https://hexagonmath.org/pdf/2612.05512v1) denotes *Feasible block lengths in three-pair undirected networks*.

The objective of prescribing whole width sets across alphabets comes from [Ganz, *Finite attainment and prime spectra in index coding*, sections 16–19](https://hexagonmath.org/pdf/2612.03101v1). We relate two undirected problems. On the network side the variable is the number of uses at a fixed demand. On the index-coding side it is the width of every message at broadcast rate three.

## Theorem 1. A field threshold independent of width

In single-unicast index coding each receiver demands its own message and knows the messages of its out-neighbors. Interferers are the other messages it does not know. Take a nonempty directed instance $G$ on $n$ vertices with $d$ ordered interference pairs and let $R$ be the undirected graph of Spectra, Proposition 18. It has $200n+8d$ vertices, at most four interferers per receiver and an interfering triangle.

If the field has more than $6n+3$ elements, a linear code on $G$ of width $s$ and length $3s+h$, $h\ge0$, gives a linear code on $R$ of **the same width** and length $3s+3h$. In particular linear attainment at three is equivalent on the two graphs at each width over such fields.

**Proof.** We use the fit construction of Threshold, section 6. A fit assigns each vertex a column space and a row space of dimension $s$ in the broadcast space and its dual. They pair perfectly at the same vertex, and each receiver's rows kill all its interferers' columns. Such a fit gives a linear code by adding the column encodings. Conversely decoding forces each column map to be injective with image disjoint from the sum of the interfering images. A left inverse killing that sum exists.

Put $a=s+h$. As in Threshold, section 6.2, enlarge the broadcast space by two $h$-blocks to a space $E$ of dimension $3a$. For each request let $B$ be the original demand column space enlarged by the first block and $P$ its decoder kernel enlarged by the second block. Then $E=P\oplus B$, with dimensions $2a,a$ respectively.

For an isomorphism $\phi:E\to E^*$ write $L^*=\phi(L)$ for subspaces in this argument. Require perfect pairing of $P^*,P$, let $D_0=\operatorname{ann}(P^*)$ and let $A$ be the projection of $B$ to $P$ along $D_0$. Require $\dim A=a$ and perfect pairing of $B^*$ with each of $A,D_0,B$. Also require perfect pairing of each original column space with its own image.

For a finite field of order $q$ choose a uniformly random linear map $\phi$ before requiring invertibility. A random square matrix is singular with probability at most $1/(q-1)$ by exposing its columns and summing the dependence probabilities. This bounds the failure probability of invertibility on $E$. For a fixed request first expose $\phi|_P$. Its restrictions as functionals on $P$ form a uniform square matrix. Independently, their restrictions to $B$ give a uniform $2a$ by $a$ matrix. Full column rank follows already from invertibility in the first $a$ rows. It ensures $B\cap D_0=0$ and hence the dimension assertion. After these tests, $A,D_0$ are fixed and $\phi|_B$ is still uniform. Each of the three required pairings is marginally a uniform square matrix. The additional original-column test is marginally uniform before any conditioning. A union bound gives total failure at most $(1+6n)/(q-1)<1$. Over infinite fields the generic argument of Threshold, section 6.2 applies.

It remains to choose the private matrices for each request. In the coordinates of the table in Threshold, section 6.2, the normalized demand row has form $(I,0,K)$ with $K,I+K$ invertible. The table uses $R_1=tI$ and $R_2=-t^{-1}K$. Replace these by $T$ and $-T^{-1}K$ where $T$ commutes with $K$ and

$$
T,\quad T-I,\quad T+K,\quad T^2+K
$$

are invertible. Indeed all edge cancellations in that table use commuting blocks and $R_1R_2=-K$. Its private diagonal tests for each arm are invertibility of $R+K,R(R-I),R^2+K,R(R+K)$. The second arm has $R_2-I=-T^{-1}(K+T)$, $R_2+K=(I-T^{-1})K$ and $R_2^2+K=T^{-2}K(K+T^2)$, proving these tests.

For each distinct irreducible factor $f$ of the minimal polynomial of $K$ choose an element $t_f$ in $F[x]/(f)$ avoiding zero, one, $-x$ and the at most two roots of $t_f^2=-x$. The residue field has more than five elements. Choose a polynomial $g$ with these residues by the Chinese remainder theorem and take $T=g(K)$. Each tested polynomial is coprime to the minimal polynomial and hence invertible on evaluation. This removes any dependence on the number of eigenvalues.

Restricting the private pairs to $s$ dual basis vectors and splitting incidences as in Threshold, section 6.3 now gives the claimed fit over $F$. For the reverse implication at equality use Spectra, Proposition 18(1) over finite fields. Over infinite fields use the same reverse argument with ranks of column sums in place of entropies. Indeed in a three-width fit the normalized column ranks satisfy the unit increments and total bound in that argument. The conclusion that each old demand adds one to the span of its interferers gives the required left inverses directly. ∎

## Theorem 2. Exact transfer of network lengths to undirected widths

Take any unit network of Networks, section 1, on $v$ vertices. It has sources $S_i$, two relay layers $V,W$ and sinks $T_i$ for three pairs. Its successive binary edge arrays $R_{vi},M_{vw},C_{wi}$ balance at each relay and give equal source and sink degrees within each pair. Write $S$ for its feasible binary lengths, including zero, at the demands given by those degrees, allowing arbitrary fixed-schedule interactive protocols.

There is an undirected index instance $H$ on $O(v)$ vertices with at most four interferers per receiver, limiting broadcast rate three, and a threshold $B=O(v)$ such that for every alphabet size $b\ge2$ with all prime factors greater than $B$, width $t\ge1$ attains broadcast length $3t$ exactly when

$$
t\,v_p(b)\in 3S=\{3m:m\in S\}\quad\text{for every prime }p\mid b.
$$

Here $v_p$ denotes the prime exponent. At prime bases this equivalence also holds for linear codes. In all these bases length $3t+3$ always suffices. The necessity holds at every alphabet size without any prime restriction.

**Proof.** Networks, Theorem 4 identifies feasible lengths $m$ with nonnegative integral tables $x_{viw}$ whose sums over $w,i,v$ equal $mR_{vi},mM_{vw},mC_{wi}$ respectively. An entry touching a zero margin can be discarded. There are at most three entries per middle edge, and at most three middle edges at any relay by balance.

Encode the table by matrix equations on a space of dimension $d$. Require three pairwise orthogonal idempotents summing to the identity and of equal rank. Orthogonality means both products vanish. Equal ranks of idempotents $P,Q$ can be required by maps $A=QAP,B=PBQ$ with $BA=P,AB=Q$, expressing inverse isomorphisms on images. Thus $d=3m$. For each positive margin use fresh pairwise orthogonal idempotents indexed by its entries summing to the first of the three fixed idempotents. Require equal ranks for copies of each entry. Empty sums are zero. These tests use only addition, multiplication, identity and auxiliary wires, with zero defined by $Z+Z=Z$.

Taking dimensions gives exactly the required table. Conversely each positive margin separately partitions the first fixed image into coordinate subspaces of the prescribed dimensions. Extend the projections by zero and match equal-dimensional images by isomorphisms. These choices do not require projections from different margins to commute. Thus the positive solution dimensions are exactly the positive members of $3S$ over every field. The system has linear size because each positive margin has at most three entries.

Apply Spectra, Theorem 6 to this system, obtaining $G$. Its construction has linearly many vertices and interference pairs, since each gate and wire adds boundedly many tests of bounded arity. Its linear upper bounds at prime bases follow from Spectra, Lemma 10, Corollary 13 and Lemma 14. Every positive solution dimension is at least three, so the small-dimension exception is immaterial. Put $B=6|V(G)|+3$ and take the undirected graph of Theorem 1.

If $H$ attains three, Spectra, Proposition 18(1) transfers the code back at the same message cardinality $b^t$. Theorem 6 there forces every prime exponent into the solution dimensions. Conversely, when the stated conditions hold, use the exact prime-field codes on $G$ at widths $t v_p(b)$ and pass to $H$ at those very widths by Theorem 1. Taking their product gives a code using $b^{3t}$ values. Even without the dimension conditions, at primes above $B$ the linear codes with one extra symbol on $G$ give three extra symbols on $H$, so the product uses at most $b^{3t}\prod_{p\mid b}p^3\le b^{3t+3}$ values.

The interfering triangle forces at least $3t$ symbols. The limiting rate is three even at small bases. For instance a code over any fixed large prime at width $s$ can accommodate base-$b$ words of width $\lfloor s\log_b p\rfloor$ by injection, using at most $\lceil(3s+3)\log_b p\rceil$ symbols. Taking the limit and using subadditivity proves the assertion. ∎

## Theorem 3. Sharp order for prescribing finite generators

For an additive submonoid $S\subseteq\mathbb N_0$ define its cost to be the least order of an undirected rate-three index instance with at most four interferers per receiver for which the successful widths, adjoining zero, are exactly $3S$ at every sufficiently large prime, simultaneously for arbitrary codes and prime-field linear codes. Over monoids generated by subsets of $[1,M]$ the worst cost is

$$
\Theta(M/\log(2+M)).
$$

The same bound holds restricting to cofinite monoids. In the upper bound the excluded primes can all be taken below $O(M/\log(2+M))$.

**Proof.** Networks, Theorem 3 gives unit networks of the indicated order. Theorem 2 gives both upper bounds. For the lower bound let $k=\lfloor M/2\rfloor$ and include $k,k+1$ among the generators. Choose any subset of $[k+2,2k-1]$ in addition. All resulting monoids are cofinite by the two consecutive generators and distinct because a sum of two positive members is at least $2k$. Thus there are $2^{k-2}$ possibilities for large $M$.

A graph can realize at most one such monoid because any two sufficiently large prime ranges intersect. Graphs of order at most $n$ with the degree restriction have at most $\exp(O(n\log(2+n)))$ labeled descriptions by listing the at most four missing neighbors of each vertex. The count gives the matching lower bound. ∎

## Theorem 4. A single prime per input length for Boolean windows

For each three-CNF with $c$ clauses and $r$ designated bits there is an undirected rate-three index instance of order $O(c+r+1)$ with at most four interferers per receiver such that, at every prime above a fixed absolute multiple of $c+r+1$, its positive successful widths are exactly

$$
\{3(2^r+i):0\le i<2^r,\ i\text{ has a satisfying extension}\}
\ \cup\ \{3j:j\ge 2^{r+1}\}.
$$

In particular, recognition on these widths by polynomial-order families at a common sufficiently large prime of polynomial magnitude per input length contains all of NP/poly. This holds even requiring linear encoders.

**Proof.** Use the network in Networks, Theorem 1 and apply Theorem 2 here. For a family of polynomial-size verifier circuits introduce existential gate variables with clauses imposing the truth tables of binary AND, OR and unary NOT, and require the output bit. These clauses have size at most three and can be padded by repetitions. The order and prime cutoff are bounded by a common polynomial in the input length for that family. A prime between that bound and twice it exists by Bertrand's postulate and is independent of the particular input bits. ∎
