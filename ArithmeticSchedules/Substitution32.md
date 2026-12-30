# Exact Shannon schedules cut out by arbitrary real algebraic forms

## Statement

Let $S$ be a semilinear additive submonoid of $\mathbb N^d$ containing zero. Impose on its nonzero points any finite list of tests
$$
             f_j(a)\ge 0 \quad\text{or}\quad f_j(a)>0
$$
with homogeneous linear forms having arbitrary **real algebraic coefficients**. Keep zero. One may then merge coordinates by summing over the fibers of a map to a finite set of visible colors. Call the resulting monoid $M$.

**Theorem.** For each integer $C\ge2$ there are nonempty finite connected graphs $G_i$ indexed by the visible colors and a common integer $K\ge2$ such that for every visible schedule $b$, writing $n=\sum b_i$ and $X=\boxtimes_i G_i^{\boxtimes b_i}$, one has
$$
 \Theta(X)=K^n,\qquad (1-C^{-n})K^n\le\alpha(X)\le K^n,
 \qquad \alpha(X)=K^n\iff b\in M .
$$
The empty product is one vertex. In particular every interval of directions with real algebraic endpoints, with either endpoint included or excluded, is realizable at **every prescribed length**. For example one obtains exactly $b\ge\lceil\sqrt[3]{2}\,a\rceil$. This includes the primitive schedules arbitrarily close to the irrational boundary.

This is a partial answer to [Shah, Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17). We use the [finite permutation transfer, §1](../ExactScheduleRealization/ShahExactTiles31.md) with [simultaneous reading and semilinear constraints](../ExactScheduleRealization/SimultaneousReading.md). The new ingredient is a signed integer recurrence along successively shorter cyclic rows. The selected real embedding expands under the recurrence while all other embeddings contract faster than the row lengths. Bounded differences of successive carries allow arbitrary signs in the matrix.

## Transfer conventions

Recall the specific conclusions needed. There are finitely many labels refining visible colors and finitely many permutation names. One may impose restrictions on the ordered labels at a site and its image, and require specified words in the permutations and inverses to fix sites in specified label classes. An ordinary realization on a nonempty list of colors gives exact attainment for the transfer graphs. These graphs have the capacity, connectivity and approximation guarantees above. Conversely exact attainment at positive length $m$ supplies a finite-dimensional Hilbert space, orthogonal label projections summing to the identity, unitary forward actions satisfying the transition rules and conditional word identities on the indicated subspaces, and a common fixed unit vector. Its squared masses on labels are their counts in a single labeling of the list divided by $m$. Thus all linear tests below refer to the same integer counts. One can additionally impose any semilinear monoid constraint on the hidden counts, with ordinary witnesses on any list satisfying the constraint, by the cited simultaneous reading construction.

Whenever classes are required to correspond bijectively under a permutation, we impose both the forward class rule and the complementary rule. Their subspaces then correspond onto one another by unitarity. We may superimpose finitely many rule systems by refining labels and giving the systems separate permutation names. Ordinary witnesses on a common typed list can be transported to that list independently.

## 1. Arithmetic expansion in one direction

Fix a real algebraic form $f$. Take a real number field $E\subset\mathbb R$ containing its coefficients, of degree $r$. Use an integral basis for its ring of integers. Clearing a positive denominator gives vectors $v_i\in\mathbb Z^r$ such that, with $L$ the real linear extension of evaluation in the selected embedding,
$$
 x_0=\sum_i a_i v_i,\qquad L(x_0)=D f(a),\quad D>0.
$$
In particular $L$ is injective on the integer lattice. In the real embedding space (one real coordinate per real embedding and one complex coordinate per conjugate pair), let $p$ be the inverse image of the vector with 1 in the selected coordinate and zero elsewhere. Thus $L(p)=1$. Here the embedding map on real coordinate vectors is invertible by the nonzero discriminant of the basis.

There is an integer matrix $N$ with $LN=\lambda L$, $Np=\lambda p$, $\lambda>1$, and constants $A>0$, $0<\rho<1/2$ such that for $n=\sum_i a_i$,
$$
 \|N^j x_0-\lambda^j L(x_0)p\|_1\le A n\rho^j\qquad(j\ge0).
$$
Indeed there are lattice vectors arbitrarily close to $q p$ for arbitrarily large positive integers $q$, in the sense of arbitrarily small absolute error. Subdivide the unit cube into small boxes and compare fractional parts of the multiples of $p$. Taking more multiples than boxes gives a positive difference with error tending to zero as the boxes shrink. If these differences remain bounded on a subsequence, some positive multiple lies exactly in the lattice and one can repeat that multiple. Thus some algebraic integer has selected value $\lambda>1$ and all other conjugate coordinates of modulus less than $1/2$. Take $N$ to be multiplication by this integer and choose $\rho$ strictly between the largest remaining modulus and $1/2$ (use zero for the empty maximum). The estimate follows in embedding coordinates and then by a fixed change of basis. No inverse integral matrix is required.

Choose a closed simplicial cone $Q$ with integer generators, containing $p$ in its interior and with $L>0$ on its nonzero points. For example take a small simplex around $p$ in $L=1$ and perturb its vertex rays to rational rays, preserving the strict interior condition. In dimension one take the positive ray for $L$. The lattice points of $Q$ have a finite generating list $B$ of nonzero vectors. Subtract integer parts of coefficients in the chosen generators and include the nonzero lattice remainders from the bounded parallelepiped. Every decomposition of $x\in Q\cap\mathbb Z^r$ into $B$ uses at most $L(x)/\min_{b\in B}L(b)$ terms.

## 2. Linear total space for honest witnesses

Suppose $n>0$ and $L(x_0)>0$. Write $x_j=N^j x_0$. Choose $H>0$ so large that the closed ball of radius $A/H$ around $p$ lies in $Q$. Let $s$ be the first integer $j\ge1$ with
$$
             \lambda^j L(x_0)\ge Hn\rho^j.
$$
Then $x_s\in Q$ and $x_s\ne0$. There is a fixed $B_0\ge1$ such that
$$
              \|x_j\|_1\le B_0 n\rho^j\qquad (0\le j\le s).
$$
Indeed the selected term before stopping is bounded by the threshold for $1\le j<s$. At stopping it overshoots by at most a factor $\lambda/\rho$ when $s>1$. For $j=0$ and for a first-step stop use $L(x_0)\le n\max_i|L(v_i)|$. Apply the estimate of §1. Since $x_s$ is nonzero integral, $2^s\le B_0 n$.

Take a sufficiently large fixed integer $B_1$ and lengths
$$
          t_j=2^{s-j}\lceil B_1 n/2^s\rceil,\qquad 0\le j\le s .
$$
Then $t_j\ge B_1n2^{-j}$ and $\sum_j t_j < 2(B_1+B_0)n$. A row of length $t_0$ contains the $n$ input sites with vectors $v_i$ and zeros elsewhere. At $0<j<s$ use signed coordinate vectors and zeros summing to $x_j$. At $s$ use vectors of $B$ and zeros summing to $x_s$. These lengths suffice by the preceding bounds and the bound on numbers of terms in §1. All these alphabets are fixed. If $L(x_0)=0$, then $x_0=0$ and we use just two rows of lengths $2n,n$, the second entirely zero.

Each row can be ordered so that the sum of every prefix of length $k$ differs from $k x_j/t_j$ by at most a fixed constant in norm. Indeed for multiplicity $m>0$ of a letter, give its copies times $1/m,\ldots,m/m$, and sort all copies by time. At any prefix ending at time $u$, the count of each letter differs from $um$ by at most one, including ties. Hence $|k-ut_j|$ is bounded by alphabet size, proving the assertion.

Write $z_j(i)$ for the vector at index $i$ starting with zero. For $j>0$ there are uniformly bounded integer vectors $g_j(i)$ satisfying cyclically
$$
 g_j(i+1)-g_j(i)=N(z_{j-1}(2i)+z_{j-1}(2i+1))-z_j(i).
 \tag{1}
$$
Take prefix sums of the right side starting at zero. The mean terms cancel exactly because $t_{j-1}=2t_j$ and $x_j=Nx_{j-1}$. The prefix bound controls the remainder, and the full sum vanishes. Thus a single finite carry alphabet works for all inputs.

## 3. Finite rules

On a sufficiently large constant multiple of $n$ sites, distinguish the $n$ input sites with their types. Remaining sites are available for rows or unused. Active sites are initial or later, and independently terminal or continuing, except that initial sites must continue. All input sites are initial. Initial vectors are the specified input vectors and zero at initial padding sites. Other active vectors use the corresponding continuing or terminal alphabets from §2. Unused sites have zero vector.

Use permutations with forward actions $U,V$.

* $U$ preserves activity and both row statuses. Continuing sites alternate between first and second slots. Both slots store the ordered pair of their two vectors. The first slot carries its first vector, the second its second vector, and the transition from first to second preserves the pair.
* Each later site stores a pair of predecessor vectors and a carry $g$ from the fixed finite alphabet. At its $U$ transition impose (1), using that pair, its own vector and the carry at its successor.
* $V$ maps later sites onto first slots, matching the stored pair in both directions. On later sites require $VU=U^2 V$, implemented by the loop in travel order $U,V,U^{-1},U^{-1},V^{-1}$.

All requirements are finite transition or conditional word rules. The rows of §2 realize them by cyclic horizontal successor and by sending each later site to the first of its two predecessors. This partial bijection extends on the complement, and the conditional relation holds also at wraparound. Unused sites may be fixed by $U$. No global ordering of rows is imposed by the rules.

## 4. Soundness for arbitrary operator witnesses

For a vector $h$ write $X_A(h)$ for the sum over labels in class $A$ of the label vector times the squared norm of its projection of $h$. Write $X$ for the sum over all labels. Let $P$ project to later sites and put $T=PV^*$. If $Uh=h$, then $UTh=Th$. Indeed $P$ commutes with $U$, and taking adjoints in $VUP=U^2 VP$ gives
$$
          U^*Th=PV^*U^{-2}h=Th.
$$
For such $h$ we claim
$$
              X(Th)=N X_{\rm continuing}(h).
 \tag{2}
$$
To see this, sum (1) against the squared label masses of $Th$, supported on later sites. The difference of carries sums to zero. In detail, classes with prescribed outgoing carry computed from (1) map under $U$ onto the corresponding incoming carry classes on later sites. Their masses agree because $Th$ is fixed. For each stored pair the later mass of $Th$ equals the first-slot mass of $h$ by $V$. The second-slot mass of $h$ for that pair equals its first-slot mass by $U$. Hence the two predecessor contributions sum to the entire continuing vector, proving (2). This argument needs no commutation between projections at different sites.

It follows that
$$
 L(X(h))=L(X_{\rm terminal}(h))+\lambda^{-1}L(X(Th)).
$$
Every terminal vector has nonnegative $L$. Iterate on the $U$-fixed vectors $T^k h$. The final remainder tends to zero since $T$ is contractive, the alphabet is bounded and $\lambda>1$. Thus $L(X(h))\ge0$ for **every** $U$-fixed $h$. In particular take the initial projection of the common fixed unit vector. This projection commutes with $U$, and simultaneous reading gives $X(h)=x_0/m$ where $m$ is the total expanded length. This proves $f(a)\ge0$.

## 5. Strict signs and assembly

For a strict test use the weak test and split the input types into separately marked sublists, one for each coordinate and choice of sign in $\mathbb Z^r$. Apply the weak test independently to each sublist on disjoint pools of sites. On every nonempty sublist require its indicated signed coordinate of $x_0$ to be strictly positive. This last condition, allowing the empty sublist, is a semilinear monoid constraint. Indeed positive integral linear values are expressed by subtracting a nonnegative slack to give 1. Nonnegative solutions are a finite union of translates by minimal solutions of the homogeneous solution monoid, which itself is generated by minimal nonzero solutions, by Dickson's lemma. Projection preserves semilinearity. Each nonempty sublist then has nonzero $x_0$ so its $L$ value is positive by lattice injectivity. Conversely any strictly positive input needs only one sublist, since some signed coordinate is positive.

More explicitly choose a common integer $R>3$ exceeding all linear space bounds in §2. For every visible color make $R$ position colors. At position one of each visible color the hidden label chooses an input type mapping to that color. The other positions are auxiliary. For each test independently divide the expanded list into pools according to its sublists (a single pool for a weak test). Require each pool to have exactly $R$ times as many sites as its position-one inputs. These are linear constraints on refined counts. Require membership in $S$ on the total input counts and impose the signed coordinate conditions just specified. These constraints together are a semilinear monoid constraint, by closure under linear preimages and intersections, or by equating linear parametrizations using the same nonnegative solution argument. For each pool keep its own two permutations preserving it and its complement, imposing §3 only inside it. Its projection reduces both actions, so the proof of §4 works on that pool. Empty pools require no witnesses.

For an admissible input use one pool per test containing the entire list, leaving all other pools empty. The row constructions for different tests use the same sites with independent labels and permutations. In particular an auxiliary site used for one test remains available for every other test. Conversely the common reading gives one choice of the input counts satisfying every test by §§4–5. Its visible totals are the counts at position one.

Finally take the strong product of the $R$ position graphs for each visible color. This tests exactly repeated position counts, with expanded length $m=Rn$. If the original common capacity was $K_0$, the new one is $K_0^R$, and $C^{-Rn}\le C^{-n}$. Strong products preserve connectedness. This proves the theorem.

The argument establishes exact algebraic linear tests with hidden counts. It does not settle unrestricted realization of additive schedule monoids.
