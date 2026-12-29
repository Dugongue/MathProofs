# A catalogue of intermediate determinant problems and their reductions

The basic question asks whether special-linear tensor isomorphism reduces to ordinary tensor isomorphism. See [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). This collection treats explicit tensors and deterministic polynomial-time many-one reductions. A candidate class means the downward closure of its indicated problem under these reductions. Unless specified otherwise the field is $\mathbf F_3$.

Write $P_j$ for requiring determinant one on the first $j$ of the three independently acting maps. Thus $P_0$ is ordinary TI and $P_3$ is special-linear TI. The problem $X\wedge Y$ has two independent input instances, both of which must pass. For comparisons on a common tensor system, a joint determinant profile records values attained on the **same** comparison. Its nonempty values form a coset of the automorphism image.

**What the orders mean.** All forward reductions act on actual tensor or code instances. Two different restrictions occur in the converse theorems.

* Affine processing keeps only the determinant profiles. A reduction mixes independent copies of them, their directions and fixed offsets. The individual notes say when a disjunction is allowed.
* Visible lifts preserve every allowed comparison on the original vector spaces through specified subquotients of the new ones. The strongest flag result allows unrelated lifts in polynomially many branches.

Neither restriction is imposed on arbitrary many-one reductions. Even a proof of incomparability in one of these models does not establish different unrestricted degrees. The two models test different strategies and are not interchanged below.

## 1. A concrete list inside each gap

For every $j=0,1,2$ include $j$ unrestricted sign tests. On a further role require one determinant sign on a symmetric space with an unordered decomposition into nonsingular orthogonal blocks. Any other coupled tensor data of bounded order are allowed. In the following table the form has zero radical. Put $l=\lceil\log_2(N+2)\rceil$ for input length $N$. A row gives upper bounds on one block and on the sum of all block dimensions of that color.

| Color | Individual | Total | $P_0$ to $P_1$ | $P_1$ to $P_2$ | $P_2$ to $P_3$ |
|---|---|---|---|---|---|
| 1 | $l^2$ | $l^{25}$ | L01 | M01 | H01 |
| 2 | $l^3$ | $l^{24}$ | L02 | M02 | H02 |
| 3 | $l^4$ | $l^{23}$ | L03 | M03 | H03 |
| 4 | $l^5$ | $l^{22}$ | L04 | M04 | H04 |
| 5 | $l^6$ | $l^{21}$ | L05 | M05 | H05 |
| 6 | $l^7$ | $l^{20}$ | L06 | M06 | H06 |
| 7 | $l^8$ | $l^{19}$ | L07 | M07 | H07 |
| 8 | $l^9$ | $l^{18}$ | L08 | M08 | H08 |
| 9 | $l^{10}$ | $l^{17}$ | L09 | M09 | H09 |
| 10 | $l^{11}$ | $l^{16}$ | L10 | M10 | H10 |
| 11 | $l^{12}$ | $l^{15}$ | L11 | M11 | H11 |
| 12 | $l^{13}$ | $l^{14}$ | L12 | M12 | H12 |

In each column take **every nonempty subset** of the twelve rows. Permit precisely the selected colors with their separate bounds, allowing any of them to be empty on an instance. Require just one sign on the whole additional role. Thus there are 4,095 nonempty palettes in each gap. The labels in this table are local to this catalogue.

For example the colors $\{1,4,9\}$ reduce to $\{1,4,8,9\}$ by leaving color 8 empty. The latter and $\{1,4,9,12\}$ cannot simulate one another by the visible-lift rule. In general the exact order there is subset inclusion because no two distinct rows dominate one another in both columns of dimensions. All 924 six-color choices are pairwise incomparable in each gap in that model. None of the nonempty choices lies at an endpoint in that model. There is no special bound of twelve. Increasing the exponent ranges gives arbitrarily large examples.

Read *Two independent widths for oriented flags over the ternary field* for the full order with radical and total bounds, and *Removing coherent lifts from the order on oriented flags* for the stronger converse. They also give transfers involving coisotropic flags and local algebra quotients. A logarithmic radical can be removed, logarithmic block size reduces to permutable lines, and a color with total size below the radical allowance can be absorbed. These simplifications explain why the displayed list starts strictly above logarithmic individual widths and uses crossed bounds.

## 2. Between one and two simultaneous signs

There is a second description that works directly with signs. Take independent tensor comparisons. In each slot add one linear image of its relative signs to two total bits. Allow corrections by a fixed list of linear images of its source automorphism signs. Test whether the two totals can vanish together. Require the offset maps jointly to span both bits.

*A classification of two determinant conditions by matrix pencils* gives all fifteen affine types over $\mathbf F_3$. The following table records how the fifteen compare to two reference tests. Here $A_{2,1}$ means that the automorphism image on two signs contains a prescribed line, and $J_2=P_1\wedge P_1$ uses independent pairs.

| Shift data | $(|D|,|A|)$ | Receives $A_{2,1}$ | Receives $J_2$ |
|---|---|---|---|
| None | $(0,0),(1,0),(1,1)$ | No | No |
| None | $(2,0),(2,1),(3,0),(3,1)$ | Yes | No |
| None | $(2,2),(3,2),(3,3)$ | Yes | Yes |
| Zero shift offset | $(3,0),(3,1)$ | Yes | No |
| Zero shift offset | $(3,2),(3,3)$ | Yes | Yes |
| Active shift | $(3,3)$ | Yes | Yes |

A line counted in $D$ can occur as the full correction from varying a single vector. It lies in $A$ if one can obtain a nonzero relative value on it too. The first comparison column follows from *When a prescribed automorphism value fits into a correction problem*. The second follows by placing the two active lines of $J_2$. The entries marked No are affine prohibitions only. The table includes familiar benchmarks, in particular $J_2$ and the whole $P_2$ test. A further family at odd primes is ordered by inclusion of homogeneous polynomial ideals up to one common change of variables.

## 3. Between two and three simultaneous signs

The upper interval behaves differently even at the fixed tensor field $\mathbf F_3$. Read *Four subspaces and arbitrarily large intervals of determinant comparisons* and *Comparing the four-subspace family with every plain arrangement*. For any finite subset $S$ of $\{2,3,\ldots\}$ choose height one at the degrees in $S$ and zero elsewhere, denoting the resulting problem by $C_S$. Then
$$
 P_2\le P_2\wedge P_1=C_\varnothing
 \le C_S\le C_{S\cup T}\le M\le P_3 .
$$
The equality means equivalence of degrees. Here $M$ uses two planes and one line in neither plane. Arbitrary positive heights are allowed too. Index sets in this section are independent of the palette indices in Section 1.

| Earlier candidate | Relation with positive $C_S$ |
| --- | --- |
| Independent $P_2$ and $P_1$ | Reduces to every $C_S$ |
| Tilted line U1 | Both reduce to $M$, neither receives the other by affine mixing |
| Cross-mode correction U2 | Neither receives the other by affine mixing |
| Two planes U3 | Both reduce to $M$, neither receives the other by affine mixing |
| Three through seven planes U4–U10 | Each receives all $C_S$ via $M$ |
| Three-coordinate automorphism line $A_{3,1}$ | Incomparable by affine processing of the stated profiles |

The degree labels in $S$ specify four subspaces on a common comparison, through the axes, a diagonal and the graph of multiplication by a field element. These are determinant data on named spaces over $\mathbf F_3$. The extension degree is used in the binary linear relations among signs. For nonempty $S$, any affine round trip through another comparison must retain at least one slot of dimension at least $2\max S$. This excludes equivalence by that method with every fixed list of raw three-bit slots, regardless of the number of independent slots. In contrast, the actual forward construction into the three-sign problem is always available.

## 4. Additional comparisons and collapses

**Automorphism coverage.** Requiring all values on a $c$-plane inside an $r$-coordinate profile has exact single-probe cost
$$
 c(r-c)+\frac{c(c+1)}2+(r-c)
$$
in retained coordinates. For a self-comparison drop the last summand. Over the binary signs, requiring a whole line of relative values in the plane is incomparable with $P_2$ in the affine model, yet it reduces to $P_1\wedge P_2$ and hence all $C_S$. Requiring a line in a two-coordinate automorphism image reduces to requiring that image to be the whole plane at $p=2$. The same affine reduction is impossible at odd primes. See *Subspace coverage in determinant profiles*.

**Composite characters.** At $p^e$ exactly dividing $q-1$, a requirement to attain every value in $p^j C_{p^e}$, $0\le j<e$, combines an offset test modulo $p^j$ and a motion test modulo $p^{j+1}$. At different primes such requirements combine independently. See *Demanding determinant values and determinant motion together*. The companion *Affine determinant probes at prime powers* shows why fixed nonadaptive comparisons and adaptive decisions must be distinguished. For three coordinates modulo $p^e$ the exact nonadaptive count is $p^{2(e-1)}(p^2+p+1)$ to a sufficiently large single cyclic test, while adaptive complexity is $\Theta(ep^2)$ in the specified model.

**Signed codes and movable slices.** Let $C$ now denote a single marked permutation sign on a code comparison. For each $j=0,1,2$,
$$
 P_j\le P_j\wedge C\le F_j(0,\pi)\le P_{j+1}.
$$
For the middle arrow include the original code as a marked subspace of its coordinate permutation space. Mark color classes and retain the coordinate algebra to force permutations. On a marked union, name the span of its axes with the standard dot product and decomposition into lines. Its determinant in the supplied orders is exactly the permutation sign. The other $j$ tests remain independent. This also embeds the signed code problems into the flag order with unrestricted total dimension and block width at least one.

*Signed code equivalence from high-rank movable slices* and *A signed code comparison for matrix lists with a small residual span* collapse several initially different comparisons to this code problem. These include commuting rank-one perturbations of the identity, connected families with low-rank differences, and arbitrary-rank rectangular lists with a residual dimension of order at most $\sqrt{\log N}$ in the stated quotient. They preserve the entire attainable permutation-sign set. Larger residual dimension can also be treated when a polynomial-size family of frames is supplied and transported by all comparisons.

All proofs are mathematical arguments. The catalogue does not certify novelty or solve the unrestricted endpoint question.
