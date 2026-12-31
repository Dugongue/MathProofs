# Frobenius phases and simultaneous affine transport

## 1. Results

In [the previous cycle test](../TensorComparisonWithLargeSmithFactors/Cycles.md) an orbit of $j$ large line cycles could require a list of size $h^j$ for a remaining prime-power modulus $h$. Here we remove that list entirely. Only a permutation action on phases survives. These phases are subsets of the original lines, and their action also controls the remaining coefficient equations. There is no assumption on the permutations of the coefficients that involve only discarded lines.

Use the geometric comparison hypotheses of [Compression, Sections 1–2](../TensorComparisonBeyondBoundedIncidence/Compression.md). A sufficient case consists of dense tensor systems with smooth geometric stabilizer schemes and one-dimensional weight spaces of a maximal torus in each named space. Use the corrected Frobenius permutations from that reduction. Include the ordinary colors from Section 4 there. The remaining comparison for each of a polynomial list of distinct primes $s$ has a modulus $h=s^b\le 4m^2$ and two vectors of marks on $m$ positions. Here $m$ is the number of coefficient rows plus the number of lines. The target marks minus the permuted source marks must belong to $S\bmod h$, where

$$
 C=P_\tau-qI,\qquad A=\binom{B}{C},\qquad
 S=\operatorname{im}_{\mathbb Q}A\cap\mathbb Z^m.
$$

The field has size $q$, $s\nmid q$, the corrected permutation of lines is $\tau$, $(P_\tau v)_i=v_{\tau i}$, and $B$ has the signed incidence rows of the coefficients. Each row has an ordered slot list, with repetitions allowed.

For each $s$ fix a polynomially bounded power $w=s^f\ge m$, chosen by a fixed rule. A line cycle of length $k$ is **active** if $a=v_s(q^k-1)>f$. In every active cycle use the classes of positions modulo

$$
                       d_k=\operatorname{ord}_{s^{a-f}}(q).
$$

Call these classes phases. No order-finding hypothesis is required. The modulus divides $q^k-1$ and the least acceptable exponent can be found by testing $1,\ldots,k$. The classes are independent of the origin used on a cycle.

**Theorem 1.** Use the support group of either input, with ordinary colors. For each remaining prime $s$ suppose that fixing some ordered tuple of at most $t$ original positions, for a fixed constant $t$, leaves an induced permutation group on the active phases of order prime to $s$. The empty tuple is allowed. Then the full comparison count is polynomial-time Turing reducible to GI and complete finite-field factorization. It suffices that the test hold on the graph group after the constraints of Lemma 2, with the tuple taken from that graph. There is no bound on the number of phases, their orbit sizes, or the number of active cycles beyond the size of the input.

For odd $s$ it suffices to test the group permuting the active cycles as sets. Indeed, writing $k=s^r k_0$ with $s\nmid k_0$, one has $v_s(q^{k_0}-1)=a-r$ for an active cycle. The order modulo $s$ divides $k_0$ and the binomial expansion gives the valuation after each $s$-th power. Since $s^r\le m\le w$, $d_k$ divides $k_0$. The kernel over cycle permutations thus acts by rotations of orders prime to $s$. The same holds for $s=2$ when $q\equiv1\bmod 4$. For $s=2$, $q\equiv3\bmod 4$ the stated phase test applies without modification.

The following consequence uses no group generators in its hypothesis. Fix the field and a constant $c>0$. For a cycle of length $k$ define $b_k$ to be the smallest divisor of $k$ strictly greater than $c\log_2 N$, with $b_k=\infty$ when there is none. Here $N$ is the input length. Allow at most $b_k$ cycles of that length per named space. Then Theorem 1 applies. In particular each length up to $c\log_2 N$ is unrestricted, and **each prime length $k$ may occur $k$ times per space**, even when the length is arbitrarily large.

Indeed choose $w$ by rounding up a polynomial so that it dominates $m q^{c\log_2 N}$ and the $2$-parts of $q^k-1$ for $k\le m$ if $q$ is odd. These $2$-parts are $O_q(m)$ by factoring successive differences of squares. For odd $s$ write $e=\operatorname{ord}_s(q)$. If $s\mid q^k-1$, then $e\mid k$, $e\le s-1$ and $s^a\le (q^e-1)m$ by the binomial expansion. Thus every active length satisfies $e>c\log_2 N$, so $b_k\le e<s$. The action on active cycles lies in a product of symmetric groups of degrees less than $s$, as required.

As in [Corrections, Section 4](../TensorComparisonWithLargeSmithFactors/Corrections.md), the reduction handles GL, SL and simultaneous determinant prescriptions, with a unique transcript for the field arithmetic, deterministic for polynomially bounded characteristic. On the fixed-field domain just stated, both GL and SL are GI-hard by [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md), using split lines. Increase $c$ if necessary to include length one at the finitely many small sizes. Thus either two-sided unambiguous polynomial-time placement on that domain is equivalent to the placement of GI, and to total unambiguous counting with zero on domain test failure. No placement of unrestricted GI is assumed in the graph construction.

## 2. Remove the short phases by taking a local part of the inverse

**Lemma 2.** Without any group hypothesis there is a polynomial-size graph with designated terminal cycles for each $s$, all built over one copy of the support. Over a graph map their translations give one offset vector indexed by a set $\Omega_s$, modulo $hw$. The residual condition at $s$ is exactly that a graph map can be chosen with this vector in an explicitly computed invariant subgroup $K_s$ of $(\mathbb Z/(hw))^{\Omega_s}$. Every group induced on $\Omega_s$ is precisely the corresponding image on active phases, up to a faithful change of permutation representation. All auxiliary choices can be made simultaneously for the primes.

**Proof.** Work in $\Lambda=\mathbb Z_{(s)}$, the rationals with denominators prime to $s$. The localized saturation consists of the pairs

$$
                   X=BC^{-1}Y,\qquad X,Y\text{ integral at }s.
$$

It has the same reduction modulo $h$ as $S$, by clearing denominators and inverting them modulo $h$. On a line cycle of length $k$ the inverse is

$$
           C^{-1}=-\frac{\sum_{j=0}^{k-1}q^{k-1-j}P_\tau^j}{q^k-1}.
$$

Construct $L$ by setting the inverse to zero on inactive cycles and, on each active cycle, replacing every exponent $k-1-j$ in the numerator by its least residue modulo $d_k$. Then

$$
                    M=w(C^{-1}-L)
$$

has entries in $\Lambda$. On an inactive cycle the factor $w$ clears the $s$-part of the denominator. On an active cycle the numerator difference is divisible by $s^{a-f}$. These matrices are preserved by all support identifications. In particular the choice of first point on a cycle never enters an equation.

Let $P$ have as columns the indicator vectors of the phases on the line set, with zeros on inactive lines. Then $L=P\ell P^{\mathsf T}$ for an explicitly known rational matrix $\ell$. This is an identity over $\mathbb Q$ because within a cycle the modified entry depends only on the two phases. In the matrix $BP$, collapse all equal rows. Denote its matrix of distinct rows by $B_0$, and write $BP=JB_0$ with $J$ the row replication map. Include the zero row if it occurs. Use as $\Omega_s$ the disjoint union of the phases and the distinct rows of $B_0$. All these positions can be added as forced vertices, by membership in the phases and by the collection of coefficient rows represented by each distinct row. The permutation of the phases determines the permutation of the distinct rows by their vectors. Thus $\Omega_s$ has the stated action.

Use the subgroup

$$
 K_s=\{(u,z)\in\Lambda^{\Omega_s}:u=wB_0\ell z\}\bmod hw .
$$

It can be calculated by clearing denominators and taking the integral saturated kernel, using [Smith and Hermite algorithms](https://doi.org/10.1137/0208040). All matrices have polynomial bit length. In particular the powers of $q$ in the inverse have exponents at most the number of lines.

For a proposed difference $(x,y)$ of marks modulo $h$, impose on offsets modulo $hw$ the conditions

$$
        X=x,\quad Y=y\pmod h,\qquad
        z=P^{\mathsf T}Y,\qquad Ju=wX-BMY\pmod{hw}.           \tag{1}
$$

The terminal vector is $(u,z)$. A pair in the localized saturation gives (1) with the terminal vector in $K_s$, since

$$
           wBC^{-1}Y=BMY+wJB_0\ell P^{\mathsf T}Y.
$$

Conversely lift the terminal vector to an exact $(u_0,z_0)$ in the defining lattice. Lift $X,Y$ arbitrarily to $\Lambda$. Adjust one coordinate of $Y$ per phase by a multiple of $hw$ to get $P^{\mathsf T}Y=z_0$ exactly. This works because phases are disjoint. Now put

$$
                    X_0=(Ju_0+BMY)/w.
$$

It belongs to $\Lambda$ and is congruent to $X$ modulo $h$ by (1). The displayed inverse identity gives $X_0=BC^{-1}Y$ exactly. The choice of one coordinate per phase is used only for this existence proof.

For the graph implementation use directed cycles over the positions of the variables, marking the projected residue cycles at the input points and leaving the terminal cycles unmarked. Use the graph of reduction, scalar multiplication and the ternary addition table on cyclic coordinates as in [Compression, Section 6](../TensorComparisonBeyondBoundedIncidence/Compression.md). Their preservation is exactly the corresponding linear equation on translating offsets. Compute $MY$ by an ordered sum at each line, following its directed cycle starting at that line, and apply $B$ by the given slot order. Reduce entries in $\Lambda$ modulo $hw$ using their unit denominators. For each phase sum impose the same sum once for each choice of starting member of the phase, following the directed cycle and retaining just the members of the phase. These polynomially many ordered constraints are permuted by all support maps and impose exactly the required sum. Position, role, modulus and stage identify intermediate cycles, with fixed arity tables encoded as colored incidences. In particular no order of all coefficient rows incident with one line has been used. Separate copies for the primes share the support. This proves the lemma. $\square$

## 3. Affine correction on many primes at once

Use GI to find one graph identification and generators of the full source graph group. These operations follow by successive point individualization and orbit representatives. If no identification exists the comparison count is zero. Write $H$ for the graph group and $V_s=(\mathbb Z/(hw))^{\Omega_s}$ for the terminal module. Use

$$
               E_s=V_s/K_s,\qquad
               c_s(g)=\text{terminal offset of }g\bmod K_s .
$$

The row permutation $\rho_s(g)$ is visible on the graph vertices $\Omega_s$. Write $g$ also for its linear action. Translation composition gives

$$
              c_s(gu)=c_s(g)+g c_s(u).
$$

If $f$ is the chosen identification, the target for $c_s(g)$ is $b_s=-\rho_s(f)^{-1}c_s(f)$, transporting terminal coordinates back to the source. We require $c_s(g)=b_s$ for all $s$ simultaneously so that $fg$ has all terminal offsets in the required subgroups.

**Lemma 3.** Suppose that for each $s$ a tuple $\alpha_s$ of bounded length on the original graph has $|\rho_s(H_{\alpha_s})|$ prime to $s$. Here $H_{\alpha_s}$ fixes the tuple pointwise. Then a polynomial-time GI procedure finds the whole simultaneous coset or proves it empty. The assertion holds for any such explicit quotient modules and offsets on a graph. No group order hypothesis is needed on $\ker\rho_s$.

**Proof.** Throughout a comparison keep the full group of graph maps, with additional colors when specified. Keep the original graph vertices distinguished as a set. All extra vertices used to encode colors will be forced by these vertices, so the group can always be represented faithfully on the same original domain. At a restriction use the new representative $f$ and its pulled-back targets as above. Equivalently, replacing $f$ by $fu$ changes $b_s$ to $u^{-1}(b_s-c_s(u))$. Each anchor hypothesis persists on subgroups. A bounded-length anchor can be found by trying all such tuples and computing stabilizers and image orders by [permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

For the current group $H$, put

$$
        N_s=\ker \rho_s,\qquad L_s=c_s(N_s),\qquad Q_s=E_s/L_s.
$$

On $N_s$ the displacement $c_s$ is a homomorphism. Its image is generated by the images of subgroup generators. It is invariant under $H$ since $c_s(gng^{-1})=g c_s(n)$ for $n\in N_s$. The affine action $g*x=gx+c_s(g)$ on $Q_s$ now factors through $\rho_s(H)$.

### An affine injection at one anchor

Fix $s$, let $\alpha=\alpha_s$ and set $D=hw$. We claim there are polynomially many jointly injective affine maps from $Q_s$ to $V_s$ that intertwine the affine action of $H_\alpha$ with the ordinary permutation action. The affine action has a fixed point $a$ since one can average the orbit list of zero over $\rho_s(H_\alpha)$, dividing by its order in $\mathbb Z/D$. Find $a$ instead by solving the fixed point congruences for generators. The shift $x\mapsto x-a$ makes this action linear.

For clarity, if $Q$ is any quotient of $V=(\mathbb Z/D)^\Omega$ by an invariant subgroup and $U$ is the induced permutation group on $\Omega$ of order prime to $s$, there are jointly injective $U$-linear maps $Q\to V$. Use the dual $Q^*=\operatorname{Hom}(Q,\mathbb Z/D)$, a submodule of $V^*$, and note that duality is perfect on finite modules killed by $D$ by cyclic decomposition. Let $M=Q^*$. Every simple constituent of $M/sM$ occurs in $V^*/sV^*$, since one can intersect the filtration by powers of $s$ on $V^*$ with $M$ and project to $M/sM$. Each layer on $V^*$ is a copy of its first layer. Over $\mathbb F_s$ every invariant subspace has an invariant complement by averaging a linear projection over $U$. Therefore the images of all $U$-maps $V^*/sV^*\to M/sM$ span the target, including every repeated copy of a simple constituent. Lift each map linearly using freeness of $V^*$ and average the lift over $U$. Its reduction is unchanged by averaging. Thus the images of all $U$-linear maps $V^*\to M$ generate $M$ modulo $sM$, hence generate $M$ by iteration since $D$ is a power of $s$. Additive generators of the module of these maps suffice. They are obtained by solving linear congruences on the images of basis vectors with equivariance imposed on group generators. Their duals are the jointly injective maps claimed. No elements of a large group have to be enumerated.

Applying this to $Q_s$, and composing with $x\mapsto x-a$, gives a single injective list $F_\alpha:Q_s\to V_s^j$ for polynomial $j$. To use its colors without fixing an actual tuple image, take the entire $H$-orbit of $\alpha$. For each tuple $\beta=g\alpha$ define

$$
                  F_\beta(x)=g F_\alpha(g^{-1}*x).
$$

This is independent of the transporter $g$ by stabilizer equivariance. It satisfies $F_{u\beta}(u*x)=uF_\beta(x)$ for every $u\in H$. Place the list of colors $F_\beta(0)_i$ on the source records $(\beta,i)$ for $i\in\Omega_s$. On the target use $F_\beta(b_s+L_s)_i$ on the records transported by $f$. Here $0$ denotes the zero class in $Q_s$. Thus $fg$ respects the new colors exactly when

$$
                             c_s(g)-b_s\in L_s.             \tag{2}
$$

Injectivity at even one anchor proves sufficiency of the color tests, and the intertwining identity proves necessity. The records are polynomially many ordered tuples on the original domain, encoded by rooted colored incidences. Each new vertex is forced by its defining tuple and role.

### Stability and simultaneous exact transport

Apply these graph refinements for all primes at once. Invoke GI to recover the new coset, or stop on emptiness. If its group is smaller, repeat with the new group, recomputing the kernels, images and targets. Every strict decrease reduces the order at least by a factor of two. The original group is a permutation group of polynomial degree, so there are polynomially many rounds. Old colors can be retained, and every anchor orbit is still on the original domain.

At a nonempty round without a group decrease, (2) holds for **every** $g$ in the group of that round, since a nonempty subcoset of full size is the entire coset. Keep the representative from the start of that round. Taking $g=1$ and then arbitrary $g$ yields

$$
                      b_s\in L_s,\qquad c_s(H)=L_s
$$

for all $s$. The equality uses $c_s(N_s)=L_s$. Thus each zero orbit under the affine action is a full subgroup of $s$-power order. This is the step that allows the remaining constraints for different primes to be imposed without a product of lists.

Process these primes one at a time. Suppose the current source group is $J\le H$ of index prime to the next $s$. This is true initially and will follow inductively because each preceding restriction had index a power of its own prime. Since $N_s$ is normal,

$$
             [N_s:N_s\cap J]=[N_sJ:J]\ \mid\ [H:J].
$$

The image under $c_s$ of $N_s\cap J$ is therefore all of $L_s$, as this image has index both a power of $s$ and prime to $s$. After updating the representative the new target still lies in $L_s$ by invariance and $c_s(H)=L_s$. A product of generator powers from $N_s\cap J$ reaches that target by linear congruences. Use it to update the representative. The new homogeneous group is the stabilizer of zero in $J$, of index exactly $|L_s|$ by the orbit computation.

To generate this stabilizer put $K=N_s\cap J$. Correct every generator of $J$ by left multiplication with a member of $K$ whose displacement cancels its own. The corrected generators still project onto $J/K$. Include generators of $\ker(c_s|_K)$. These are obtained by normal closure in $K$ of generator commutators and products of generator powers from a basis of the full lattice of relations on the displacement images. Indeed after killing the commutators every word reduces to an exponent vector, and the relation lattice is precisely the kernel test on that vector. Polynomial-time membership, normal closure and generator reduction use the same permutation algorithms. This proves exact generation and the index induction. After the last prime the resulting coset is the entire required transporter. $\square$

Projecting it to the support gives exactly the feasible permutations by Lemma 2. Restore determinant prescriptions and convert to rational counts by [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md). This proves Theorem 1. The tuple hypothesis in that theorem is a sufficient condition. The argument does not assert that every high-cycle action has such a tuple.

## 4. Almost all sufficiently large prime characteristics, uniformly in the extension degree

The preceding reductions give a uniform result without any restriction on the lengths, multiplicities or permutation actions of the cycles. Here $n$ is the number of lines, summed across the named spaces. It need not bound the number of coefficient rows. In this section the only geometric promise is the one at the beginning of Section 1.

**Theorem 4.** Fix $\delta>0$ and $C>1+\delta$. For each $n$, among primes

$$
                       n^{1+\delta}\le p\le n^C
$$

at most $O_{\delta,C}(n^{1+\delta/2})$ need to be excluded. For every other such $p$, **all** fields $\mathbb F_{p^u}$, with no upper bound on $u$, and all systems with $n$ lines admit the counting reduction to GI, deterministically in polynomial time with this oracle. The test for the retained domain is deterministic polynomial time. In particular almost every prime in every dyadic interval $[Y,2Y]$ contained in this range is retained, uniformly in $Y$ as $n$ grows.

There is a version for all sizes at once. Fix $0<\epsilon<1$ and $B_1>0$. Apart from an $O_{\epsilon,B_1}((\log Y)^{-B_1})$ fraction of the primes $p$ in $[Y,2Y]$, the reduction works over **every** extension of $p$ and **every** line count $n\le p^{1-\epsilon}$. In this version allow complete finite-field factorization in addition to GI, with the unique transcripts of Section 1. No constant in the algorithm depends on $Y$. The density statement concerns the range of applicability of a uniform algorithm, without advice distinguishing the primes.

### A sufficient uniform test

Only $s\le n$ need be considered. The action on all phases factors through the line action, and for $s>n$ its order is automatically prime to $s$. For $s\ne p$ write

$$
        H_s(p)=
        \begin{cases}
            s^{v_s(p^{s-1}-1)} & s\text{ odd},\\
            2^{v_2(p^2-1)} & s=2.
        \end{cases}
$$

For each $s\le n$ with $s\ne p$, if $H_s(p)$ is polynomially bounded in input length, so are the $s$-parts of every $q^k-1$ with $k\le n$. Indeed for $s$ odd, if $s\mid p^{uk}-1$, the order of $p$ modulo $s$ divides both $uk$ and $s-1$. The binomial valuation formula in Section 1 gives

$$
                    s^{v_s(p^{uk}-1)}\le H_s(p)\,uk .
$$

For $s=2$ use $p^2$ and the same bound for even $uk$, and the factor $p-1$ for odd $uk$. Since $u\le\log_2 q$, this is a polynomial loss. Round the chosen polynomial bound times $un$ up to a power of $s$ as cutoff, also covering $m$. Thus there are no active cycles at these primes. The tests use only integer powers of polynomial bit length and valuations at the listed small primes. In particular the arithmetic test can be performed on the given input regardless of density.

### Products of exceptional primes

Take an integer $t>2/\delta$. For the first assertion require $H_s(p)\le n^D$ for all $s\le n$ different from $p$, with a fixed integer $D>Ct$. At a given $s$, put $T$ equal to the smallest power of $s$ larger than $n^D$. Every prime failing this particular test is a root modulo $T$ of $x^{s-1}=1$ for odd $s$, or of $x^2=1$ at $s=2$. The former has at most $s-1$ roots since each nonzero residue modulo $s$ has a unique lift at each step by the unit derivative. The latter has at most four roots by factoring $(x-1)(x+1)$ and using that one factor for odd $x$ has valuation exactly one.

The roots in either case form a multiplicative group. If $b$ different primes fail, all products of $t$ of those primes with repetition are roots again. Distinct multisets give distinct positive integers by unique factorization, and they are less than $T$ because they are at most $n^{Ct}$. Therefore

$$
                       \binom{b+t-1}{t}\le 2s,
              \qquad b\le (2s\,t!)^{1/t}.
$$

Summing over $s\le n$ gives $O_t(n^{1+1/t})$ excluded primes. The [prime number theorem](https://www.math.lsu.edu/~mahlburg/teaching/handouts/2014-7230/Selberg-ElemPNT1949.pdf) gives $\asymp Y/\log Y$ primes in $[Y,2Y]$, proving the first assertion.

For the second assertion take an integer $t$ with $(1-\epsilon)(1+1/t)<1$ and an integer $D>\max(3t+1,B_1+4)$. Require

$$
                   H_s(p)\le (s+\lceil\log_2 p\rceil)^D
                    \qquad (s\le n,\ s\ne p).
$$

We bound the union of failures for all $n\le p^{1-\epsilon}$. For each $s\le (2Y)^{1-\epsilon}$ use the smallest power $T$ of $s$ exceeding $(s+\log_2 Y)^D$. Every failure again gives a root modulo $T$. For $s>Y^{1/3}$ we have $T>(2Y)^t$ for all sufficiently large $Y$, so the product argument excludes in total $O_t(Y^{(1-\epsilon)(1+1/t)})$ primes in this range. For $s\le Y^{1/3}$ simply count integers in the specified residue classes. Their total is at most

$$
     \sum_{2\le s\le Y^{1/3}}2s
           \left(\frac{Y}{(s+\log_2 Y)^D}+1\right)
       =O_D\left(Y(\log Y)^{2-D}+Y^{2/3}\right),
$$

where the sum may include composites to bound it from above. For the first term split at $\log_2 Y$ and compare the tail with the integral of $x^{1-D}$. Division by the prime count proves the second assertion. $\square$

For example, in the first range there is a deterministic polynomial-time choice of a prime in any interval $[Y,2Y]$ as above for sufficiently large $n$, by testing integers in increasing order, using even trial division for primality, and applying the displayed tests. This observation concerns choosing a family of fields for the theorem. No reduction between tensors over different characteristics is needed or asserted. The result leaves open the case of all systems over an arbitrary single fixed field.

## 5. Small moves only on the active cycles

**Corollary 5.** The group tests of [Moving sets, Theorem 1](Fibers.md) suffice when they are made on the induced permutation group on **active line cycles alone**, separately at each prime. In particular let $Q$ be the image of the support group on these cycles. For fixed $t$, let $D$ be generated by all elements of $Q$ moving at most $t$ of them. It suffices that the nonabelian composition factors of $Q/D$ have bounded orders. There is no bound on what lifts of these moves do on inactive cycles, or on how many inactive cycles occur in the same coefficient rows. This test may be used for some primes and Theorem 1 here for others.

**Proof.** Compute one ordinary support identification and the support group. Use Lemma 2. Its terminal test is the reduction modulo $hw$ of the saturated rational column image of

$$
                  A_*=\begin{pmatrix} w B_0\ell\\ I\end{pmatrix}
$$

on phase columns. The phases in each active cycle form a directed cycle by the induced successor, allowing a singleton. The rotation kernel over $Q$ in the induced group on these columns is abelian. Their grouping by original cycle is forced by membership. The action on the distinct coefficient templates is determined by the phase permutation. The rational matrix is therefore equivariant, has polynomial bit length, and can be cleared of denominators without changing the saturated image.

Apply the local difference construction in [Moving sets, Sections 2–4](Fibers.md) to $A_*$, using as column sets the unions of the phases in the selected cycles. At a tuple the action on the selected columns is an extension by rotations of an action with bounded nonabelian factor orders. Include also the unions for pairs of tuples. For each chosen set impose the difference equations on the terminal offsets themselves, identifying the external cycles of the local construction with the corresponding unmarked terminal cycles. The proof there uses just a rational matrix with equivariance for these local equations. We get a relaxation $R_*\supseteq K_s$. The group generated by moves supported on the selected phase sets acts trivially on $R_*/K_s$. For lifts of two moves of active cycles, the commutator is supported on the phases of the union of their two selected sets, since off that union both act by rotations. Consequently the linear action on $R_*/K_s$ has bounded nonabelian factor orders by the quotient argument there. This reasoning is unchanged if the selected sets come from tuple stabilizers as in the second test of Moving sets.

Now obtain a graph transporter including these relaxed tests. First impose all the conditions of Lemma 3 at primes using the coprime test, retaining the entire resulting coset on the graph domain. Then impose the remaining conditions on $R_*/K_s$ by the bounded-factor affine calculation of [Moving sets, Section 4](Fibers.md). The displacements for these calculations are the actual terminal offsets modulo $K_s$, with the pulled-back target used in Section 3 here. Earlier restrictions preserve the bound on the orders of the nonabelian factors of the linear images by intersection with a composition series. Finally project to the original support. Projecting sooner could discard the terminal offsets, which a support permutation need not determine. $\square$
