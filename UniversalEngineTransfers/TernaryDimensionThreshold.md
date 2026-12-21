# A ternary intersection relation lowers the universal dimension from two to one

Let $k$ be infinite and finitely generated over its prime field.

**Theorem.** One smooth cubic hypersurface $Y/k$ has its full scheme $F$ of largest planes a finite disjoint union of projective lines, and realizes **every** projective scheme of dimension at most one as the entire solution scheme of a conjunction of
$$
                       \dim(U\cap V\cap W)=f+1
$$
on those planes. Here $f$ is the vector dimension of the common intersection of all largest geometric planes. The determinantal rank stratum above is closed on $F^3$. Repetitions in a triple are allowed. No planes are named as constants.

For a fixed finite language of closed relations of arity at most $a$, the minimum dimension of a projective variable space realizing all projective schemes of dimension at most $d$ exactly is therefore
$$
 \begin{array}{c|c}
  a & \text{minimum dimension}\\ \hline
  2 & \max(2,d)\\
  a\ge3 & \max(1,d).
 \end{array}
$$
The first row is [the binary threshold theorem](BinaryDimensionThreshold.md). For $d\ge2$ the second row follows from [bounded dimension universality](BoundedDimensionUniversality.md) and the projective-space lower bound there. A fixed zero-dimensional projective variable space cannot work even for finite schemes. Over an algebraic closure take $K[t]/(t^N)$ with $N$ larger than the nilpotence index of the radical of that space. Every variable sends the maximal ideal at its image point into $(t^2)$, since a nonzero linear term would survive to power $N-1$. No product of these maps is a closed embedding. This leaves the claimed ternary realization.

## 1. Encoding a curve with lines

Take a quadratic presentation of $X$ with $\dim X\le1$ in at least three homogeneous positions $z_i$, using coordinates in which no two vanish simultaneously on $X$. The finite-avoidance argument of [bounded dimension universality, Section 1](BoundedDimensionUniversality.md) gives this, including for nonreduced schemes. A single coordinate vanishes at only finitely many geometric points.

For each pair use a projective ratio $[z_i:z_j]$ on a line. Require the usual multiplicative cocycle equations on triples of distinct indices, by homogeneous cross multiplication. More explicitly for $[a:b]$ on $i,j$, $[c:d]$ on $j,l$ and $[e:g]$ on $i,l$, require $acg=bde$. Reverse orientations by swapping entries.

At a residue field say $i$ dominates $j$ when the $i$ entry in their pair is nonzero. The cocycle makes this total relation transitive, since $a,c$ nonzero and $e=0$ imply $g=0$. Thus we have pivot opens where the same index $i$ dominates every other index. Normalize $z_i=1$ and read the $z_j$ from their pairs with $i$. The cocycle gives cross-consistency on all pairs and the charts agree over rings. When the decoded point belongs to $X$, every ratio is uniquely determined since its two coordinates cannot both vanish.

Use the multiplicative group $\Gamma$, constants $c,\eta$ and binary quadratics of [bounded dimension universality, Section 2](BoundedDimensionUniversality.md). For each equation, after clearing a scalar denominator, write
$$
      Q=\sum_{l=1}^m r_l,\qquad
      r_l=\lambda_l(z_j+t_l z_{k'})(z_j+c t_l z_{k'}),
               \qquad \lambda_l,t_l\in\Gamma ,
$$
allowing the pair to vary with $l$. Choose these factors nonzero at every point of $X$ where any original coordinate vanishes. At this finite set no two coordinates vanish, so only finitely many choices of $t_l$ are excluded. Three distinct parameter values still span the binary quadratics. This gives the asserted decomposition by the sums-of-units argument there.

Choose a shift $h$ of the same product form, so that
$$
                       B_l=h+\sum_{a=1}^l r_a,\qquad 0\le l\le m
$$
are all nonzero at this finite set. First choose the product nonvanishing there, then choose the multiplier from $\Gamma$ avoiding finitely many values.

## 2. Arithmetic on the pivot charts

For each $i$ take line variables for
$$
                     [h:z_i^2],\quad [r_l:z_i^2],
                         \quad [B_l:z_i^2].
$$
Use the first as the initial sum and require the final sum to equal it. Every one of these pairs is everywhere defined on $X$ by Section 1.

At each $i$ require the value variable for $r_l$ to be the product expression in $z_j/z_i,z_{k'}/z_i$ from Section 1. This is a ternary homogeneous relation. For inputs $[a:b],[u:v]$ and output $[e:g]$ it is
$$
                  e b^2v^2 = g\lambda_l(av+t_l ub)(av+c t_l ub).
$$
If an input index is $i$, use the fixed point $[1:1]$ imposed by a unary condition. The shift uses the same template. Impose the usual homogenized addition relation on each successive pair of sums and the intervening term. In affine coordinates it says that the new sum is the old sum plus the term. All templates are finite in number since scaling a line variable by any element of $\Gamma$ uses chains of the graphs of a finite set of generators and their inverses. Scale the second input by $t_l$ and the output by $\lambda_l^{-1}$ to use a fixed product template.

For the same numerator $D$ at indices $i,u$ impose also the ternary consistency
$$
          [a:b]=[D:z_i^2],\quad [s:t]=[D:z_u^2],\quad
          [v:w]=[z_i:z_u]
                    \quad\Longrightarrow\quad a t v^2=s b w^2 .
$$
These are equations on the assigned pairs. All the indicated conditions hold on $X$ by polynomial identities, including where some denominator vanishes.

On a pivot chart at $i$ all original ratio inputs with denominator $z_i$ are finite. The product and addition templates then force their unique finite outputs scheme-theoretically. Equality of the initial and final sums gives $Q=0$. Hence the decoded point lies on $X$. All original pairs are now determined. For any other index the consistency equation with the pivot determines each remaining pair, since the intended pair has no common zero. This proves an isomorphism of the entire solution scheme with $X$, with no auxiliary choices.

## 3. A cubic for ternary relations

We detail the change to [Unlabelled plane graphs](UnlabelledPlaneGraphs.md) needed to realize any such fixed finite language on lines.

Use the bipartite graph of types there for unary and binary relations. For each ternary relation give each of its three positions a new private copy of the argument type, with a binary identity edge to the original type. The copies are on the side opposite the original types. Declare one triple of these copies carrying the original ternary relation. No pair of them is an ordinary edge. Use the rigid graph of singleton types and type-recognition conditions of Sections 2–3 there. Enlarge each singleton to a line with the original membership condition on its incident binary edges. We now have lines as types, ordinary binary edges, and specified triples of distinct types.

As in [Intrinsic incidence, Sections 1–2](IntrinsicIncidence.md), take high enough Veronese embeddings of the types in $\mathbb P(M_i)$ that all relations are given by multilinear forms on their factors. Keep the binary edge blocks from that construction. For each specified triple $i,j,l$ with relation given by
$$
                     B:M_i\otimes M_j\otimes M_l\to D
$$
add a private block $(M_i\otimes M_j\otimes M_l)\oplus D$. In this block the assigned space for $[x]$ of type $i$ is the graph of $B$ on $kx\otimes M_j\otimes M_l$. At $[y]$ of type $j$ and $[z]$ of type $l$ use the subspaces
$$
                  M_i\otimes ky\otimes M_l,\qquad
                  M_i\otimes M_j\otimes kz
$$
with zero $D$ component. All other types contribute zero in this block.

Their common subspace is at most a line. It is a line exactly on $B(x\otimes y\otimes z)=0$, with precisely that ideal for the rank test. In local bases starting with $x,y,z$, the common tensor must be a multiple of the first tensor basis vector. To see the determinantal assertion, use the two differences between the first input vector and the others. At each tensor coordinate the resulting equations eliminate all free entries there by unit pivots if at least one of the three subspaces lacks the coordinate. At the single common coordinate they eliminate all but one entry. Substituting into the $D$ equations leaves exactly the column $B(x\otimes y\otimes z)$, so the rank-drop minors generate its entries.

For every pair of types occurring in a specified triple add a private two-dimensional fixed space shared by just those two types. Also give each individual type at least two private fixed coordinates and equalize all assigned dimensions by private padding. Every assigned space is still given by linear equations whose coefficients are linear in the type coordinates. The tensor blocks use column wedge equations in the specified tensor factor and a constant graph equation multiplied by the type coordinates, exactly as for the binary blocks.

Consequently [Intrinsic incidence, Sections 3–4](IntrinsicIncidence.md) realizes these assigned spaces on the entire scheme of largest planes of a smooth cubic. The private row blocks there are disjoint between distinct types. The universal common intersection is its coefficient space of dimension $f$, witnessed by two nonadjacent singleton types in one of the rigid cycles.

## 4. One relation and no constants

Use the ternary test with entries $(U,V,V)$ for an ordinary edge. Its rank stratum agrees with the binary test scheme-theoretically, since equality with the repeated vector eliminates the duplicate input by unit pivots. Two planes of one type have at least two excess common coordinates by their private padding. The same is true for any two types occurring together in a specified triple by their extra shared block. Hence neither case creates an unintended binary edge. All other pairs give exactly the original binary edges by their tensor blocks. The rigid graph argument thus continues to force every type.

For three distinct types the only possible excess common space comes from their specified triple, giving exactly its relation by Section 3. This proves correctness on all the required tests. It also proves closedness on the whole product. On three identical types or on two types sharing the two-dimensional padding, with one repeated, the exact test is empty. On the remaining pieces with just two types, pairwise excess between distinct types is at most one, so triple excess is at most one. The same bound holds on three distinct types. On each of these open and closed pieces the rank stratum is therefore closed. This completes the proof. $\square$
