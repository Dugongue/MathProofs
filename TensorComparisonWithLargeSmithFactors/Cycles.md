# Using the Frobenius cycles instead of the coefficient matrix

## 1. Statements

Keep the notation and geometric hypotheses of [Corrections, Section 1](Corrections.md). The following are independent ways to remove the condition on the elementary divisors of $B$. Measure cycle lengths on the **corrected** Frobenius permutations used in the coefficient problem. Every cycle is explicit. Fix constants in all polynomial bounds.

**Theorem 1.** Let $l$ be the longest cycle on lines. If $q^l$ is polynomially bounded in the input length, the rational count is polynomial-time Turing reducible to GI. This holds for every support and every coefficient matrix in this domain. In particular it holds over polynomial-size fields with bounded cycle lengths, and over fixed fields with cycle lengths $O(\log N)$. One pair of graphs suffices for the underlying permutation test. As usual the count and the determinant restrictions can use a transporter and generators.

The length bound is individual. The order of the permutation, a least common multiple, need not be bounded. Below we give a second result allowing fields and cycles of arbitrary size. In particular it has the following consequence.

**Theorem 2.** Over any fixed finite field suppose that, within each named space, each length greater than $c\log_2 N$ occurs on at most $d$ cycles of lines, for fixed $c,d$. Then the same reduction to GI holds, now allowing a preliminary support transporter. There is no restriction on the multiplicities of shorter cycles, on how many lengths occur, or on the permutations of their lines.

Both domains include the split graph encodings of [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md). On each, the GL and SL decisions are therefore each GI-equivalent under polynomial-time Turing reductions, and their two-sided unambiguous polynomial-time placements and that of GI are equivalent to total unambiguous polynomial-time counting with the usual default on test failure. For fixed polynomial bounds one can always include the split fixed-field cases by increasing the constants. We give the arguments for arbitrary fields as well, allowing the unique sorted factorization transcripts of [Compression](../TensorComparisonBeyondBoundedIncidence/Compression.md).

## 2. A lower approximation by the given columns

Let $S=\operatorname{im}_{\mathbb Q}A\cap\mathbb Z^m$, $T_A=S/A\mathbb Z^n$, $A=(B^{\mathsf T},C^{\mathsf T})^{\mathsf T}$, $C=P_\tau-qI$. The map

$$
                  T_A\longrightarrow \mathbb Z^n/C\mathbb Z^n,\qquad
                   [(X,Y)]\longmapsto [Y]
$$

is an equivariant injection. If $Y=Cz$ for integral $z$, the rational preimage under $A$ must be $z$ by invertibility of $C$, so $(X,Y)=Az$. On the right each length-$k$ cycle gives one cyclic factor of order $q^k-1$, by substitution along the cycle. Rotations act on that factor by multiplication by powers of $q$, with either convention on orientation.

Take a remaining prime $s$ with residual modulus $h=s^b$ and choose any polynomially bounded power $w=s^f$, including one. Use offsets $x$ modulo $h$ admitting lifts $X$ and $z$ with

$$
                         Az=wX\bmod hw .                    \tag{1}
$$

This is a relation on offsets for a subgroup $R$ as in [Corrections, Section 3](Corrections.md), using the row orders for $A$, cycles of length $hw$, scalar maps and addition tables. Here $R\le K_h=S\bmod h$. In fact (1) holds exactly on the reductions of the elements $u\in S$ such that $wu\in A\mathbb Z^n$. In one direction take $u=Az/w$, an integer vector congruent to $X$ modulo $h$. The other follows immediately. Since $S\cap h\mathbb Z^m=hS$ we have the equivariant identification

$$
                   K_h/R\simeq wT_A/h(wT_A).                 \tag{2}
$$

This follows by quotienting $T_A$ by the sum of its $w$-torsion and $hT_A$, then applying multiplication by $w$.

For Theorem 1 take $w=\max_k s^{v_s(q^k-1)}$ over the line cycles, with empty maximum one. It is polynomial by hypothesis and kills the $s$-part of $T_A$. Thus (2) is zero. Use these attachments simultaneously on the original support with the residue markings. The field characteristic is polynomially bounded here, so the field steps are deterministic. This proves Theorem 1. In fact only the indicated prime powers need to be small.

## 3. Large cyclic factors with little permutation ambiguity

Obtain a match and the support group $G$ by GI before the residual equations, retaining the ordinary colors. Identify the two supports as in [Corrections, Section 3](Corrections.md). Take $w=s^f\ge mh$ of polynomial size. Call a cycle of length $k$ large for this test if $s^{v_s(q^k-1)}>w$. Only these cycles can contribute to the $s$-part of the ambient group after multiplication by $w$.

**Lemma 3.** Suppose that the group induced by $G$ on the set of large cycles has order prime to $s$, and that for every orbit of $j$ large cycles the quantity $h^j$ is polynomially bounded. When $s=2$ and $q\equiv3\bmod 4$ require also that all large cycles be odd. Then the graph reduction holds for this prime. The test concerns the permutation of cycles, with no restriction on their rotations.

**Proof.** Write $F$ for the $s$-primary part of $\mathbb Z^n/C\mathbb Z^n$. The image of $G$ acting on $wF$ has order prime to $s$. To see this it suffices to examine the subgroup fixing each large cycle setwise. It acts by independent rotations, possibly coupled. A rotation of $s$-power order on a cycle of length $k$ acts by a unit of order dividing $s^{v_s(k)}$ on its cyclic factor of order $s^a$, where $a=v_s(q^k-1)>f$. For odd $s$, such a unit is $1$ modulo $s^{a-v_s(k)}$. Indeed it is $1$ modulo $s$, and taking the $s$-th power of a unit congruent to $1$ modulo $s$ increases the valuation of its difference from $1$ by one until zero modulo $s^a$, by the binomial expansion. Since $s^{v_s(k)}\le m\le w$, the rotation fixes the multiples of $w$. For $s=2$ the same binomial argument works for powers of $q$ when $q\equiv1\bmod4$, and odd cycles have no nontrivial rotations of order a power of two.

Let $T$ now denote the $s$-part of $T_A$. Put $M=wT/h(wT)$, the group in (2), and $L_s=\mathbb F_s$. The $L_s G$-module $M/sM$ is a subquotient of $wF$. Every simple constituent is already present in $wF/s(wF)$. Indeed all the successive layers of the filtration by multiples of $s$ are quotients of that first layer, and one may intersect the filtration with the submodule and project to the quotient. All actions here factor through the same group of order prime to $s$. In particular any subquotient over $L_s$ splits by averaging a linear section over that finite group.

For each orbit of $j$ large cycles (with the orbit understood in the notation) take the free module $V_j$ of rank $j$ over $\mathbb Z/h$ from the **original** orbit summand of $F$ reduced modulo $h$. This is free since $a>f\ge b$. Its action modulo $s$ agrees with that on the first layer of the orbit summand of $wF$ by multiplication by $w$. The action on $V_j$ itself has order prime to $s$ by the rotation argument since $a-v_s(k)\ge b$ by the choice $w\ge mh$.

It follows that the images of the equivariant maps $V_j\to M$ for all these orbits generate $M$. Indeed modulo $s$ the orbit modules together contain every required simple constituent. By semisimplicity the images of their maps span $M/sM$, including all repeated copies since all maps are taken. Lift any such map linearly using freeness and then average over the joint image group on $V_j$ and $M$, whose order is prime to $s$. The averaged lift still gives the prescribed map modulo $s$. Generation modulo $s$ implies generation by iteration, since $s^b M=0$.

No averaging enumeration is required. Compute additive generators of all equivariant maps by linear congruences in the images of the basis vectors, imposing commutation with the given generators of $G$. Their individual images are invariant subgroups of size at most $h^j$. Lemma 3 of Corrections now supplies the graph for (2), with no excess error. $\square$

**Proof of Theorem 2.** For each prime choose $w$ by rounding a sufficiently large fixed polynomial bound up to the next power of $s$, which preserves polynomial size since $s\le 4m^2$. Cover $mh$ and every $q^k-1$ with $k\le c\log_2 N$. For the fixed finite list of primes $s\le \max(2,d)$ coprime to $q$, also cover the $s$-parts of $q^k-1$ for every $k\le m$. These parts are bounded by a constant times $m$. For odd $s$, if $s\mid q^k-1$ then the multiplicative order $e$ of $q$ modulo $s$ divides $k$ and

$$
             v_s(q^k-1)=v_s(q^e-1)+v_s(k/e).
$$

This follows by the binomial expansion used above and the geometric sum for powers coprime to $s$. For $s=2$ and odd $q$ apply the same argument to $q^2$ for even $k$, and use $v_2(q^k-1)=v_2(q-1)$ for odd $k$. The constants here may depend on the fixed field and $d$.

Every remaining large cycle has length above the threshold and $s>d$. The induced action preserves length and space name, so it embeds into a product of symmetric groups of degrees at most $d$, with order prime to $s$. Its orbits have size at most $d$. Lemma 3 applies simultaneously by the independent graphs for the primes. This proves Theorem 2. $\square$

For variable fields the same proof works with a direct test of Lemma 3, or for example when each length within a space occurs at most once and $q\equiv1\bmod4$ or $q$ is even. There are then no permutations between distinct cycles within a length and space. This last example by itself has only abelian line symmetries.

## 4. An upper approximation using row cycles

There is a complementary test that allows large multiplicities and does not require a group order prime to $s$. Define the map on all integral pairs by

$$
          D(X,Y)=C'X-BY,\qquad F'=\operatorname{coker}D.
$$

Here $X$ has a coordinate per coefficient and $Y$ per line. The kernel is $S$, since $C'$ is rationally invertible and $BC=C'B$. This time we do not require $X$ to be in the saturation of the coefficient image. Use the offset subgroup $R'$ of pairs modulo $h$ admitting lifts with $D(X,Y)=0\bmod hw$, where $w$ is any polynomially bounded power of $s$. It has the same local graph construction by ordered slots and successors. Then

$$
             K_h\le R',\qquad R'/K_h\simeq(wF')[h].
$$

Indeed send a lifted pair to $D(X,Y)/h$ modulo the integral image of $D$. The value is well-defined and has the asserted divisibility and annihilator. A zero value permits subtracting $h$ times an integral preimage to obtain an exact kernel pair. Conversely for any class in $(wF')[h]$ choose a representative $wz$. By annihilation, $hwz$ has an integral preimage, giving the asserted surjectivity.

Let a coefficient cycle of $\rho$ be large if the $s$-part of $q^k-1$ for its length $k$ exceeds $w$. Use the graph for $R'$ with marked offsets for this prime. On the resulting projected group of graph maps suppose the action on large coefficient cycles has nonabelian composition factors of bounded order. It suffices to have this property before the graph step. Then the remaining correction to $K_h$ is polynomial-time computable.

To prove this, $F'$ is an equivariant quotient of the row group $\operatorname{coker}C'$. After multiplying by $w$ only the large cycles contribute to its $s$-part. Thus the kernel of the action on the **positions** of those cycles acts trivially on $E=R'/K_h$. The action on these positions still has bounded nonabelian factor orders since the kernel over the cycle permutations consists of rotations. Use the affine correction of [Corrections, Lemma 2](Corrections.md), now on a possibly large module. Apply [Support, Lemma 2](../TensorComparisonBeyondBoundedIncidence/Support.md) with the action on these positions. Explicitly, filter $E$ by successive multiples of $s$. At each step after pulling back the current coset representative, the target difference and the displacements lie in the current term. On the next elementary abelian layer the action kernel on positions maps by the displacement homomorphism onto a known subspace, generated by its generator values. Quotient by this subspace, solve affine vector transport with the bounded-factor image, and correct the lifts by the kernel. The cited lemma gives the generators and the proof that this works on each successive coset. The vector stabilizer input uses [Miyazaki, Theorem 4.1.2(i)](https://www.cs.trincoll.edu/~miyazaki/eugene.pdf#page=59). All primes and the faithful permutation degree there are polynomially bounded.

These upper tests may be combined with lower tests for other primes by sharing the support and imposing every graph condition first. On subsequent subgroups the bounds on orders of nonabelian factors persist. Neither the line nor the row argument asserts a uniform bound on the high-cycle actions for general input.
