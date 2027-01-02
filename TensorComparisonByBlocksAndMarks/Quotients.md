# Permuting labels modulo invariant translations

Let a permutation group $H$ on a polynomial-size domain be given by generators. It permutes coordinates of $V=(\mathbb Z/m)^n$ and normalizes a given submodule $N\le V$. The task is to find the entire coset
$$
                     \{g\in H: gx-y\in N\}.
$$
Include auxiliary points in the permutation representation when projection to the coordinates is unfaithful. The modulus can be given in binary. We also allow any polynomial number of such systems at once with independent moduli and simultaneous permutations. For the combined system take the product of all the modules and of their translation subgroups, keeping the same acting group.

**Theorem.** There is a polynomial-time solution when each individual orbit has size at most $W=2^{O((\log L)^{1/3})}$, for input length $L$. The same holds with arbitrarily many repeated pieces in the direct and wreath product form of Section 3 below. Generators for the full resulting subgroup and one representative are obtained in the original permutation representation.

The distinction between an invariant subgroup and an arbitrary list of permitted changes is substantial. For instance, on $2r$ coordinates the subgroup requiring the sum on odd positions to be zero is generally not invariant under independent swaps of the $r$ consecutive pairs. A vector supported on the second position can leave it after just one swap. Encoding subset selection via this constraint would not establish hardness of the problem above.

## 1. Coprime coordinates give ordinary colors

Assume $\gcd(m,|H|)=1$, with no orbit bound here. Put $A=\mathbb Z/m$, $U=N^\perp$ under the dot product. Compute generators $f_i$ of $\operatorname{Hom}_{A[H]}(V,U)$ by solving the linear congruences for the image and commutation with generators. Then
$$
                          \sum_i f_i(V)=U.
$$
Indeed $V$ is projective as an $A[H]$-module. Lift a map first by freeness over $A$ and then average over $H$, using its invertible order. This is an existence argument. If the displayed sum were proper, take a simple quotient $D$ of its cokernel in $U$. The simple $D$ occurs as a composition factor of $V$ and is killed by a prime $\ell\mid m$. In the Chinese remainder decomposition and successive $\ell$-power filtration of $V$ the relevant layers are copies of $V/\ell V$. By Maschke's theorem this last module is semisimple. Hence there is a surjection $V\to D$. Projectivity lifts it along $U\to D$, a contradiction.

Color position $j$ by the tuple of dot products of $x$ with $f_i(e_j)$. This coloring is equivariant and separates the classes modulo $N$, since $U^\perp=N$ by Smith form. Thus only ordinary string comparison remains. For coordinates encoded by roots of unity of exponent dividing $m$, with $N$ specified in exponent coordinates, evaluate these colors as power products. No choice of a common primitive root is required for this step. The modulus-one case is empty.

## 2. Small orbits at arbitrary precision

Use ordinary string transport on domains of size $W^{O(1)}$. It is polynomial here by [Babai](https://arxiv.org/abs/1512.03547), the [correction](https://people.cs.uchicago.edu/~laci/update.html) and [Helfgott, Bajpai and Dona](https://arxiv.org/abs/1710.04574). On a union of invariant domains work one domain at a time, lifting the coset and restricting the **current** group after each step. Test successive individualizations to recover representatives and generators, and take preimages by working on the simultaneous action with the original points, as in [the small-domain lemma](../GraphPinsAndAmbiguity/History.md). This preserves all correlations.

Split off the powers of primes $\ell\le W$ by trial division. Every remaining prime is coprime to the group order because the faithful representation has individual orbits of size at most $W$. Use Section 1 on the remainder. For a primary part $\ell^a$, suppose a representative surviving through precision $j$ has been pulled out, $0\le j<a$. Thus $y-x\in N+\ell^j V$ and the current source subgroup $K$ stabilizes $x$ modulo that subgroup. Define
$$
 J=\{v\bmod\ell : \ell^j v\in N+\ell^{j+1}V\}.
$$
For each generator $g$ of $K$ choose $c_g$ modulo $\ell$ with $\ell^j c_g\equiv gx-x$ modulo $N+\ell^{j+1}V$, and choose $d$ likewise for $y-x$. These are congruence solves. The classes of $c_g$ modulo $J$ form a cocycle by subtraction.

In the permutation action on pairs $(i,a')$, with $a'\in\mathbb F_\ell$, lift $g$ by sending the pair to $(gi,a'+(c_g)_{gi})$. Include all translations from generators of $J$. The resulting group projects onto $K$ and has translation kernel exactly $J$ by the cocycle law, retaining the original points as well. Transport the graph of zero to the graph of $d$. Its projection is precisely the next coset. Every individual orbit has length at most $W\ell\le W^2$. Repeat for all digits. No group acting on a fiber of size $\ell^a$ is needed.

## 3. Repeated pieces of unbounded multiplicity

Suppose a direct product presentation is given. There is one part with small individual orbits as above and any number of independent parts of the form $A\wr S_r$ on $r$ identical pieces. On a piece $A$ has small individual orbits. Group generators, identifications of the pieces and their actions on all coordinates are explicit. Each coordinate belongs to one part and, in a repeated part, to one piece. An abelian group of coordinates in a piece may be a product of different moduli. **The translations $N$ may couple all the parts.** Subgroup, quotient and preimage calculations in the resulting finite abelian groups use integer linear equations and Smith form. All ranks and bit lengths are polynomial.

For the first part let $T_0$ be the projection of $N$. For each repeated part with $r\ge2$, let $V_1$ be its one-piece module, $T$ the projection of $N$ to one piece and
$$
 L_1=\{a:(a,-a,0,\ldots)\in N\},\qquad
 M_1=\{a:(a,0,\ldots)\in N\},
$$
with zero in all other parts. Then $M_1\subseteq L_1\subseteq T$ and $(A-1)T\subseteq M_1$ by independent action on one piece. In particular $L_1$ is $A$-invariant. Every two entries of a vector of $N$ within that part differ by an element of $L_1$, by subtracting a transposition. Absorb one-copy parts into the first part.

First require matching the piece types, where a type is an $A$-orbit modulo $T$. Section 2 finds these types, including transporters. Reject unequal multiplicities and pull back the target by an arbitrary type matching. Any solution now preserves the type partition on the source. Independently for each type with $s$ copies relax the translation subgroup on those copies to
$$
                            \operatorname{diag} T+L_1^s .
$$
Together with $T_0$ these form a product $N'\supseteq N$. The type-preserving product acts trivially on $N'/N$. Indeed an internal action changes its entry by $M_1$, and a transposition changes two entries by a balanced pair from $L_1$. On the first part any change to $T_0$ is in $N$ by applying the independent first action to a lift in $N$ and subtracting.

### Solving one type

The problem on this type requires one common discrepancy in $T/L_1$ for all the pieces. For each possible target image of the first piece choose one internal comparison modulo $T$ by Section 2. Let $t\in T$ be target minus moved source for this comparison. Require this same discrepancy modulo $L_1$ everywhere else. This is a bipartite matching test with edges and internal maps supplied by comparisons modulo $L_1$ after subtracting $t$ on the target.

To see why the arbitrary first comparison suffices, the possible changes of discrepancy form the image of the stabilizer of the first class modulo $T$ under $a\mapsto ax_1-x_1\bmod L_1$. This is a homomorphism because $A$ fixes $T/L_1$. Its image is unchanged by replacing $x_1$ by any element of its type, by conjugation and $(A-1)T\subseteq L_1$. Consequently every pair in this type allows exactly the same subgroup of changes, independently. A genuine matching can be adjusted to the chosen first comparison.

For generators use self-comparison. Take one lift per feasible first image. In the subgroup fixing the first piece take lifts of generators of its internal stabilizer modulo $T$. All lift by the same common-change argument with the other pieces matched to themselves. In the remaining kernel the first map is the identity and the common discrepancy is zero modulo $L_1$. Generate by the other internal stabilizers modulo $L_1$ and swaps of equivalent pieces using one comparison and its inverse. Cancellation on the first image and map proves generation.

### Restoring the original equations

Solve the first part modulo $T_0$ by Section 2. Pull out a representative of the product solution. On its source subgroup $K'$ the map $g\mapsto gx-x\bmod N$ takes values in $N'/N$ and is a homomorphism by triviality of the action there. Impose the required value $y-x\bmod N$ with $y$ now pulled back. Solve the abelian equations in generator images for one word and a lattice of all zero relations. The kernel is generated normally by the relator words from the lattice basis and all generator commutators, by abelianizing the free group. Compute this normal closure by adding missing conjugates, testing permutation membership and compressing generators. Each strict increase doubles the order or better. This yields the entire transporter in polynomial time.

The method works after any preliminary ordinary coloring: in the repeated parts first group pieces by their colored comparison type and identify each type with a common model. The remaining independent products then have the required form. In particular one may first remove a coprime part by Section 1 using the full acting group, before processing the other moduli.
