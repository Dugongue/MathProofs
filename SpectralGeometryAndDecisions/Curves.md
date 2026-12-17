# Universal order sequences along one orbit of simple curves

## Statement

For $m\in\{1,2,\ldots\}\cup\{\infty\}$ use the convention that no positive integer is divisible by infinity. Call a sequence $(m_n)_{n\ge1}$ admissible when the set of pairs

$$
\{(n,k):n,k\ge1,\ m_n\mid k\}
$$

is computably enumerable. This allows changes from infinity to a finite order as well as subsequent decreases to divisors.

**Theorem, with the projective group input below.** There exist a fixed smooth complex projective surface $S$, a smooth connected very ample curve $C\subset S$ and an oriented nonseparating simple closed curve $\gamma$ in $C$ with the following property. For every admissible sequence and every positive integer $l$ there is a mapping class $T$ in the $l$-th Johnson subgroup of $C$ such that

$$
\operatorname{ord}_{\pi_1 S}(T^n\gamma)=m_n
\quad(n\ge1).
$$

Every one of these elements acts trivially in all finite permutation representations and in all finite-dimensional linear representations over every commutative ring. In particular every finite cover induces only degree-one circles over each of these curves. The universal cover induces circles of degree $m_n$ for finite $m_n$ and lines otherwise. The classes in $H_1(C;\mathbb Z)$ are all the same primitive class.

One can fix a single map at each prescribed depth so that all admissible sequences occur on arithmetic subsequences of that one orbit. The map is a topological mapping class of the underlying curve. There is no assertion that it extends to the surface or is holomorphic. Conversely any orbit of a fixed mapping class under inclusion into a finitely presented fundamental group gives an admissible sequence. Thus the stated condition on orders is exact.

We use X. Peng, [A universal Kähler group](https://hexagonmath.org/pdf/2612.02782v1), Theorem 1.1, as an external preprint input. Its proof of Corollary 1.2 already uses commutation at selected shifts to detect a computably enumerable set. The new requirements here are arbitrary order schedules, invisibility to linear representations, and realization by iterating one mapping class on a simple curve, arbitrarily deep in the Johnson filtration. The group construction and the topological transfer are independent of the verification of the projective input.

## 1. Independent orders with only three generators

Start with letters $b_i,c_j$ for integers $i,j$. Whenever $(n,k)$ is enumerated impose, for every $i-j=n$, the relation

$$
[b_i,c_j]^k=1,\qquad [x,y]=xyx^{-1}y^{-1}.
$$

This is an effective enumeration by dovetailing. Translation of both subscripts preserves the presentation. Adjoin its implementing shift $a$. Eliminating the indexed letters gives a recursively presented group $L$ on $a,b=b_0,c=c_0$. The shift description is an actual semidirect product by the inverse substitutions.

Killing all but $b_n,c_0$ in the base retracts onto their two-letter presentation. The commutator there has order $m_n$. The upper bound is a defining relation when finite. For the lower bound send the letters to the elementary upper unitriangular three-by-three matrices in positions $(1,2)$ and $(2,3)$ over $\mathbb Z/m_n$ for $m_n>1$ finite, or over $\mathbb Z$ for infinite order. Their commutator has just the indicated order. Order one is immediate. Thus

$$
w_n=a^n b a^{-n} c a^n b^{-1}a^{-n}c^{-1}
$$

has exactly the desired order in $L$.

## 2. Making the letters invisible

Each of $a,b,c$ has infinite order by the shift projection or the abelianization of the base. Attach a fresh copy of Higman's four-generator group to each letter, identifying it with a distinguished generator. Amalgam normal form embeds $L$ in the resulting finitely generated recursively presented group $J$. By the calculation in [regular covers](Covers.md) each attached group is perfect and has no nontrivial finite quotient. They generate $J$. Consequently $J$ is perfect and every homomorphism from it to a finite group or to a matrix group over a commutative ring is trivial.

By G. Higman, *Subgroups of finitely presented groups*, Proc. Roy. Soc. London A 262 (1961), 455–475, $J$ embeds in a finitely presented group, hence in the fixed $\pi_1 S$ supplied by Peng. The same $S$ works independently of the orders. This use of containment requires no splitting from $\pi_1 S$ and no algorithm to find the embedding. The images of the three letters remain in a perfect subgroup.

## 3. Fixing the curve before the sequence

A variable embedding in the preceding argument would leave the images of $b,c$ variable. To fix them once and for all, enumerate programs for sets of pairs $(n,k)$ of positive integers. At program $e$ and position $n$ take the gcd of all listed $k$ there, with empty gcd interpreted as infinity. Call this $m_{e,n}$. Its divisibility relation is uniformly computably enumerable by using multiples of successive finite gcds. Every admissible sequence occurs as a row.

Replace the integer index set of Section 1 by the free group $F(x,y)$. Use the left translation action and let $a_e=x^e y x^{-e}$ for $e\ge0$. For $g,h\in F(x,y)$ impose the commutator powers for the pair $b_g,c_h$ with schedule $m_{e,n}$ whenever

$$
h^{-1}g=a_e^n,\qquad n\ge1.
$$

The difference is invariant under left translation, and the displayed words are all distinct by free reduction. There is thus no conflict. The same two-letter retraction proves the assertion for every $w_n$ with $a=a_e$ and with $b,c$ at the identity index. There are now four generators $x,y,b,c$. Attach Higman groups at these four infinite-order generators and embed once as above. This fixes $b,c$ independently of both the desired row and the depth. The universal arithmetic-subsequence version follows by including the single row whose value at $2^e(2n-1)$ is $m_{e,n}$. Its divisibility relation is enumerable.

## 4. Realizing four labeled arcs

Take two smooth connected very ample curves $D,E$ in $S$, meeting transversely at $s\ge4$ points, by large powers and Bertini. The maps on fundamental groups from both curves onto $\pi_1 S$ are surjective by the Lefschetz hyperplane theorem. In the linear system of $D+E$ smooth their union at all nodes to get a smooth connected very ample curve $C$. Explicitly perturb the product section by a general section nonzero at the nodes. The local smoothing replaces each crossing by a cylinder. Away from small disjoint balls at the nodes the nearby curve is ambient isotopic to the two punctured pieces. Within each ball all paths with the same endpoints are homotopic in $S$. These assertions follow from the local transverse equation $uv=0$, its smoothing and compactness off the balls.

Use four of the cylinders, in order, to make a loop out of two disjoint arcs in each punctured curve. In $D$ connect nodes $1$ to $2$ and $3$ to $4$. In $E$ connect $2$ to $3$ and $4$ to $1$. A pair of disjoint arcs exists on either piece since an arc joining distinct boundary components leaves it connected after cutting. Fix paths in $S$ from a common basepoint to each node and compute arc labels by these paths. For this computation cap the ends in the node balls. The product of the four labels gives the class in $S$ up to conjugacy.

We may prescribe the four labels to be $b,c,b^{-1},c^{-1}$, in that order. Indeed push a small disk at one endpoint of the first arc along a closed path in the capped curve missing all the other marked disks. Move it back to its original position and framing at the end. The resulting homeomorphism on the punctured curve fixes its boundaries. In the capped curve the trace of an oriented arc under the isotopy gives the formula

$$
\operatorname{label}(\text{new arc})=
q_{\rm start}^{-1}\operatorname{label}(\text{old arc})q_{\rm end},
$$

where $q$ is the based label of the corresponding endpoint trajectory. The possible $q$ range over the ambient group since loops can avoid the other disks and the capped inclusion is surjective. The other arc has both endpoint trajectories constant. Apply such pushes in turn to the two arcs on each piece. Since entire pairs are moved by homeomorphisms, disjointness is preserved. No disjoint representatives of four preassigned path classes need to be found independently.

Joining across the cylinders now gives a fixed simple curve $\gamma$. A seam circle of the first cylinder intersects it once. Thus it is nonseparating with primitive integral homology class.


## 5. Pushing deep in the filtration

Fix a basepoint on the $E$ piece outside the cylinders. Work with words in framed disk pushes on the $D$ piece, extended by identity to $C$. For these words keep the chosen isotopies, so no well-defined evaluation on the quotient mapping class group is needed. With the usual composition order the inverse trajectory labels multiply homomorphically. Indeed applying two push formulas in succession multiplies the left factors in the composition order and the right factors in reverse order. Independent single-disk pushes give all tuples in $(\pi_1 S)^4$ on the chosen four disks, leaving the remaining endpoint labels trivial.

Let $V=H_1(C;\mathbb Z)$ and $L$ be the span of all seam circles. It is isotropic and primitive of rank $s-1$. The sum of coherently oriented seams is zero, and arcs back and forth across any one cylinder and a fixed last cylinder supply dual cycles for the first $s-1$. Moreover

$$
L^\perp/L\simeq H_1(D;\mathbb Z)\oplus H_1(E;\mathbb Z).
$$

For instance the ordinary handle pairs on both capped surfaces can be chosen off the deleted disks. Cutting along the seams leaves those handles and $s-1$ extra pairs given by the seam circles and their duals. Each push fixes $L$ pointwise and acts trivially after capping, hence trivially on the displayed quotient. It fixes $V/L^\perp$ by the intersection pairing. Thus its difference from the identity lowers the three-step filtration $V,L^\perp,L,0$ by one. All triple commutators act trivially on $V$, since products of three such differences vanish.

Let $P$ be the free group on our chosen pushes, and write $\Gamma_j$ for the lower central series, starting at $j=1$. We have shown that $\Gamma_3 P$ acts by Torelli automorphisms on the based surface group $\pi=\pi_1(C)$. Let $J_l$ denote the kernel of the action on $\pi/\Gamma_{l+1}\pi$. The inclusion $[J_i,J_j]\subseteq J_{i+j}$ follows by commutator calculus. An automorphism in $J_i$ changes each element of $\Gamma_r\pi$ by an element of $\Gamma_{r+i}\pi$, by induction using $[\Gamma_r,\Gamma_s]\subseteq\Gamma_{r+s}$. Thus, on a generator, applying the two automorphisms in either order agrees modulo $\Gamma_{1+i+j}\pi$, as each error is fixed there by the other automorphism and the errors commute there. Consequently $\Gamma_l(\Gamma_3 P)$ acts in $J_l$. Forgetting the basepoint gives the usual outer-action condition.

The inverse trajectory map from $P$ surjects onto the fourfold product of the ambient group. Since $J$ from Section 3 is perfect, $J^4$ lies in the image of $\Gamma_3 P$ and then in that of $\Gamma_l(\Gamma_3 P)$ for every $l$. This follows by taking commutators of lifts at each stage. Choose such words with inverse trajectories $(x,x,x,x)$ and $(y,y,y,y)$ respectively, and call their actions $U,V_0$. Both are fixed at the chosen depth.

Take $T=U^e V_0 U^{-e}$. Each of its four inverse trajectories is $a_e$. After $n$ iterations the two $D$ labels are conjugated by $a_e^n$, and the $E$ labels are unchanged. Their product is exactly the word of Section 1. The order, invisibility and homology claims follow. In fact at each depth all rows are obtained by conjugating one fixed map by powers of a second fixed map.

For the converse, express the action of a fixed mapping class on finitely many generators, choosing any based representative. Iterate, apply the inclusion on generators and enumerate proofs of triviality of positive powers in the finite presentation of the target. This proves admissibility and finishes the theorem.

## 6. A purely topological version

There is also a version without the projective preprint. In Section 3 take the finitely presented overgroup given by Higman embedding. Realize it as the fundamental group of a smooth compact real algebraic four-dimensional hypersurface by Sections 3 and 4 of [the algebraic construction](Spheres.md), which need no recent presentation theorem. Inside this manifold embed two disjoint graphs carrying generators by general position. Thicken each bouquet to an oriented three-dimensional handlebody by choosing two normal directions along the edges and matching balls at vertices. The boundary surfaces surject on the fundamental group since their longitudes generate. Remove four disks on each and join corresponding boundaries by thin tubes along disjoint paths off the surfaces, choosing the two-planes to match at the ends. This produces the same surface decomposition. Use the tubes as the identifications of endpoint markings in the arc calculation, choosing the paths on the second side by concatenating the first-side markings with the tube paths. Sections 4 and 5 then apply without change to this smoothly embedded surface. The holomorphic curve and projectivity assertions use Peng's theorem.
