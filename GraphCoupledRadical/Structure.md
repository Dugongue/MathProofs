# Connected radical cells at prime-power degree

**Structure theorem.** Let $X$ be a finite simple graph on $n=p^d$ vertices, $p$ prime. Suppose $G=\operatorname{Aut}X$ acts transitively and has exactly one invariant partition $P$ other than equality and the one-part partition. Suppose $P$ consists of the orbits of $R=\operatorname{Rad}G$, and the permutation group induced by $R$ on each cell is primitive. Assume at least one adjacency rectangle between distinct cells is nonconstant.

Then $p=2$. The kernel on $P$ and the radical coincide and have order two. The cells can be identified with
$$
  \Gamma^a,\qquad \Gamma=\mathbb P^1(\mathbb F_q),\qquad
  m=|\Gamma|=q+1=2^e,\qquad q\ge7\ \text{prime},\qquad a\ge2 .
$$
The induced group on cells is primitive with socle $\operatorname{PSL}_2(q)^a$ in product action. The graph has the signed support description in Section 4. In particular every matching rectangle uses an even number of changed positions.

## 1. The radical acts faithfully in every cell

Join two cells when their rectangle is nonconstant. The connected components of this link graph give an invariant coarsening of $P$. There is a link, so uniqueness of $P$ forces connectivity.

For a link $B,C$, the pointwise stabilizer of $B$ in $R$ is normal in $R$. Its action on $C$ is trivial or transitive by primitivity. In the latter case every row of the rectangle is constant, and transitivity of $R$ on $B$ then makes the whole rectangle constant. Thus fixing $B$ pointwise implies fixing $C$ pointwise. Propagation proves the assertion.

Take a minimal nontrivial normal subgroup $V$ of the solvable group $R$. It is elementary abelian, as seen by taking the last nontrivial derived subgroup and then a primary subgroup of elements of prime order together with the identity. On every cell it is transitive by normality and primitivity, and regular since it is abelian and the action is faithful. The cell size divides $n$, so $V$ is a vector space over $\mathbb F_p$.

Fix a vertex $v$ and write $R=V\rtimes H$ with $H=R_v$. Conjugation makes $V$ a faithful irreducible $H$-module. An element of $H$ centralizing $V$ fixes the whole cell of $v$, and a proper nonzero invariant subspace would give imprimitivity by its cosets.

If $H\ne1$, choose a minimal nontrivial normal subgroup $L$ of $H$, elementary abelian of characteristic $r$. Then $V^L=0$ by normality, faithfulness and irreducibility. Thus $r\ne p$, since a $p$-group acting on a nonzero $\mathbb F_p$-space fixes a nonzero vector by orbit counting. Identify each cell with $V$ using an arbitrary origin. The action of $H$ is affine, with the same linear part on every cell. Averaging an $L$-orbit in a cell gives an $L$-fixed point, unique since $V^L=0$. Normality makes it $H$-fixed. Its $R$-stabilizer equals $H$ by order. By conjugating, each point stabilizer in $R$ occurs exactly once in every cell. Equality of $R$-stabilizers is $G$-invariant by normality of $R$ and gives a second nontrivial partition. This contradiction gives $H=1$. Regular primitivity now yields $R=C_p$.

Write $K$ for the kernel on cells. It contains $R$ and normalizes $R$, hence embeds in a product of normalizers of regular cyclic groups of degree $p$. In additive coordinates each normalizer consists of the maps $x\mapsto ax+b$ with $a\ne0$, so $K$ is solvable and $K=R$. The group $Q=G/R$ on cells is primitive by uniqueness of $P$. Its radical is trivial since the preimage of a solvable normal subgroup would be solvable and normal in $G$.

## 2. A central extension that cannot split

By the prime-power classification in [Jones and Sezer, Theorems 1.1 and 6.1 and Sections 5 and 10](https://arxiv.org/pdf/2402.13672), the non-affine primitive group $Q$ has a product action on $\Gamma^a$ with socle $N=T^a$, where $T$ is nonabelian simple in a primitive action of prime-power degree $m=|\Gamma|$. Here $a=1$ is allowed for now. The factors act independently, and $Q$ permutes their positions transitively. Write $H_0$ for a letter stabilizer in $T$.

Let $E$ be the preimage of $N$ and $E_i$ the preimage of the $i$th simple factor. Each acts trivially by conjugation on $R$, since $N$ is perfect and $\operatorname{Aut}(C_p)$ is abelian. Different $E_i$ commute. Their commutators are central in $E$, so the commutator is multiplicative in each variable and factors through the two perfect simple groups. The $E_i$ are conjugate in $G$.

Two facts will exclude most of the classification list.

1. The extension $E_i\to T$ splits over $H_0$. Choose a cell with the stabilized letter in position $i$. The preimage of $H_0$ centralizes $R$, so on this cell it acts by translations. Its action gives a retraction onto $R$.
2. If $H_0$ has no quotient $C_p$, the extensions $E_i\to T$ cannot split over $T$. Otherwise they all split, and $E'= [E,E]$ maps isomorphically onto $T^a$ by commutation and perfectness. The cell stabilizer in $E'$ is a product of copies of $H_0$, so its translation action within the cell is trivial. Thus every $E'$-orbit meets each cell once. These orbits form a second nontrivial $G$-invariant partition, since $E'\trianglelefteq G$.

We will use the elementary transfer observation that a central extension by $C_p$ splitting over a Sylow $p$-subgroup splits globally. Let $J$ be the preimage of that Sylow subgroup in the extension group $F$, with retraction $\rho:J\to C_p$. Choose representatives $t$ of the cosets $Jt$ and write $tg=j(t,g)t'$ with $t'$ the appropriate representative. The product of $\rho(j(t,g))$ over the representatives is a homomorphism from $F$ to $C_p$ by permutation of the cosets. On the central kernel it raises to the power $[F:J]$, coprime to $p$. Its kernel supplies a complement.

## 3. Which simple factors survive

**Alternating groups of natural degree $m\ge5$.** Here $H_0=A_{m-1}$ has no $C_p$ quotient, and neither does $A_{m-2}$. For $m=5$ use $p=5$, and $m=6$ is not a prime power. The sections over the letter stabilizers from Section 2 agree on pairwise intersections because two sections of a central extension differ by a homomorphism to the kernel. Hence the cycles $(1\ 2\ i)$ have consistent lifts. Their cubes and the squares of the products of distinct generators lift to the identity because each relation uses at most four letters and can be checked in a letter stabilizer.

These are the defining relations of [Carmichael's presentation, recalled by Guralnick and coauthors](https://www.ma.huji.ac.il/~alexlub/PAPERS/Remarks%20on%20proficient%20groups.pdf#page=8). For completeness, write $x_i$ for the generators, $t=x_m$, and $D$ for the subgroup on earlier generators. The right cosets represented by $1,t,t^2,t^2x_i$ for $3\le i<m$ are closed under multiplication by the generators. Using $ab=b^2a^2$ for distinct generators, $t$ cycles the first three representatives modulo $D$ and fixes the others, while $x_i$ fixes the first and cycles $t,t^2,t^2x_i$, fixing the rest. Induction starting at $m=3$ bounds the order by $m!/2$. The displayed cycles generate $A_m$, since they generate $A_{m-1}$ inductively and act transitively. Thus the lifted relations give a section, a contradiction.

**Cyclic Sylow groups.** A simple $T$ with cyclic Sylow $p$-subgroup has no nonsplit central extension by $C_p$. Indeed the preimage $J$ of the Sylow group is abelian, generated by a lift of a generator and the central kernel. If it does not split, $J$ is cyclic. Its normalizer acts trivially on the order-$p$ subgroup, so the image in $\operatorname{Aut}(J)$ is a $p$-group. That image is trivial since $J$ is a Sylow subgroup and centralizes itself. Burnside's normal complement theorem gives a normal $p$-complement in the extension group, impossible on projecting to $T$. The transfer observation finishes the argument.

This excludes $\operatorname{PSL}_2(11),M_{11},M_{23}$ in degrees $11,11,23$, respectively, where $H_0$ has order prime to $p$ by [Jones and Sezer, Corollary 6.2](https://arxiv.org/pdf/2402.13672). It also excludes $\operatorname{PSL}_h(s)$ on points or hyperplanes when $m=(s^h-1)/(s-1)$ is a power of an odd prime $p$. Indeed $h$ is prime by their Corollary 6.6, and $s$ has order $h$ modulo $p$ by its proof for $h>2$, or by $p\mid s+1$ for $h=2$. The order formula for $\operatorname{GL}_h(s)$ gives $p$-part $m$, achieved by multiplication in $\mathbb F_{s^h}^{\times}$ on the $h$-dimensional space. This cyclic Sylow group lies in the special linear group and injects into its projective image since $p\nmid s-1$. Thus $H_0$ has order prime to $p$ and Section 2 applies.

**Degree 27 exceptional action.** For $T=\operatorname{PSp}_4(3)$, the [ATLAS entry for $U_4(2)$](https://brauer.maths.qmul.ac.uk/Atlas/v3/clas/U42) gives Schur multiplier of order two. The [index-27 maximal subgroup](https://www.math.rwth-aachen.de/homes/sam/ctbllib/ctbltoc/data/U4%282%29.html) has shape $2^4:A_5$, so has no quotient of order three. The perfect group's universal central extension maps over $T$ into $E_i$, and its central kernel of order two must map trivially into $C_3$. This gives the forbidden section.

**Remaining projective action.** By [Jones and Sezer, Proposition 6.4 and Corollary 6.7](https://arxiv.org/pdf/2402.13672) we must have
$$
   p=2,\qquad T=\operatorname{PSL}_2(q),\qquad m=q+1=2^e .
$$
Here $q\ge7$ by simplicity. It is prime, since for $q=r^f$ an even $f$ would give $q\equiv1\bmod4$, and an odd $f>1$ gives an odd divisor $(r^f+1)/(r+1)>1$ of $m$. In particular $q\equiv3\bmod4$. The stabilizer $H_0$ has odd order $q(q-1)/2$. Thus each $E_i$ is a nonsplit central double extension.

We give the identification of this double extension directly. A Sylow 2-subgroup of $T$ is dihedral of order $q+1$. Indeed on $\mathbb F_{q^2}$ over $\mathbb F_q$ the norm-one scalars have order $q+1$ and determinant one. Frobenius has determinant $-1$ and inverts these scalars by conjugation. Multiply Frobenius by a scalar of norm $-1$ to obtain a determinant-one element squaring to $-I$. Modulo $\{\pm I\}$ these operations give the asserted dihedral group, of full 2-part by $|T|=q(q-1)(q+1)/2$.

All involutions in $T$ are conjugate. Any lift in $\operatorname{SL}_2(q)$ of an involution squares to $-I$, since the only determinant-one matrices squaring to $I$ are $\pm I$. Such lifts have the same irreducible characteristic polynomial $z^2+1$, hence are conjugate in $\operatorname{GL}_2(q)$. Adjust the conjugating determinant using their centralizer $\mathbb F_{q^2}^{\times}$, whose determinant is the surjective norm.

In any central double extension, if involutions lift to involutions, the dihedral Sylow group splits. Lift two generating reflections. Their product still has order $(q+1)/2$, since its half-order power lies over an involution and squares to one. This gives the dihedral presentation, and transfer splits the extension globally. In $E_i$ therefore all involution lifts square to the central involution, just as in $\operatorname{SL}_2(q)$. Take the fiber product of these two extensions over $T$ and divide by the diagonal central involution. In this double extension involutions lift to involutions, so it splits. Pulling a complement back to the fiber product gives a subgroup projecting isomorphically to each original group, because its intersection with the product of the two kernels is exactly the diagonal. This identifies $E_i$ with $\operatorname{SL}_2(q)$ over $T$.

## 4. The signed support table

By commutation and the common kernel, $E$ is the quotient of $\operatorname{SL}_2(q)^a$ by the central sign tuples with an even number of minus signs. Indeed multiplication maps the direct product onto $E$ and its kernel maps trivially to $T^a$, reducing the calculation to the centers.

On tuples of nonzero vectors in $\mathbb F_q^2$, identify two tuples differing by individual scalars whose product is a square. The resulting set has two points over each tuple of projective lines and admits a transitive action of $E$. The common central involution exchanges the two points over every tuple. This is the actual $E$-action on the graph up to identification over the cells. Both actions are transitive since $E$ projects onto $T^a$ and contains the flip. Over one fixed cell the two point stabilizers, one from each action, are complements to the central kernel in the preimage of $H_0^a$. These complements agree by odd order of $H_0^a$. The orbit maps now give the identification.

Choose nonzero vectors $v_z$ representing the lines $z\in\Gamma$ and write $\chi:\mathbb F_q^\times\to\mathbb F_2$ for the square-class bit, zero on squares. Vertices have coordinates $(x,u)$ with $x\in\Gamma^a$ and $u\in\mathbb F_2$ the square-class bit of the product of the scalings from $(v_{x_i})_i$. The two vertices within a cell are joined or not according to one common bit.

For distinct cells $x,y$ let $J=\{i:x_i\ne y_i\}$. Simultaneous flipping preserves the rectangle, so it is empty, full or a matching. The type depends only on $J$ by double transitivity in each position. In a matching the adjacent pairs are exactly those satisfying
$$
    u+w=c_J+\sum_{i\in J}\chi\!\left(\det(v_{x_i},v_{y_i})\right)
    \qquad ((x,u),(y,w)\text{ in the two cells}).
$$
Indeed if $g_i v_z=\lambda_{i,z}v_{g_i z}$ with $g_i\in\operatorname{SL}_2(q)$, the change in the determinant sum is the sum of the square-class bits of the two endpoint scalings in each changed position. Equal positions contribute twice the same bit and cancel. This is precisely the change in $u+w$, so their sum on an adjacent pair is invariant and equals a constant $c_J\in\mathbb F_2$, by transitivity on ordered cell pairs of that support and the common flip. Reversing the endpoints adds $|J|$ modulo two to the determinant sum because $\chi(-1)=1$. Thus every matching support is even. At least one exists, so $a\ge2$. This proves the theorem. $\square$
