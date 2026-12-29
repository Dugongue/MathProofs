# Simultaneous degrees and relations of degrees

These are answers to [Ganz, Question 11.6](https://hexagonmath.org/pdf/2612.04005v1#page=49) using [Degrees](Degrees.md). We specify the meaning of compatibility in the second question.

**Theorem.** In each of dimensions six, seven and eight there is a sequence $N_1,N_2,\ldots$ of fixed connected oriented closed smooth aspherical manifolds with the following properties, for every positive $r$.

* For arbitrary computably enumerable sets $A_1,\ldots,A_r$ of integers containing zero there is a single closed connected oriented smooth $M$ with $D(M,N_i)=A_i$ for every $i\le r$. These are unrestricted maps.
* Every computably enumerable relation $\mathcal R\subseteq\mathbb Z^r$, even the empty one, is the exact set of degree tuples of compatible maps from one marked $M$. The compatibility test for fixed $r$ is independent of the relation. It fixes the images of two loops per target and compares the image of just one more loop in a common nilmanifold fiber. It never reads degrees. For relations containing the origin one may additionally allow the all-trivial restrictions.

## 1. Pairwise vanishing

Choose the ordinary base $P$ of the corresponding dimension in [Bases](Bases.md). Fix a class $e$ there. Take distinct positive primes $p_i$ and change the central extension class in **both** bundles of the $i$-th construction to $e_i=p_i e$. The hypotheses on the base persist. To check property 2 even in the presence of torsion, an equality for $p_i e$ implies the corresponding equality for $e$ in rational cohomology. All proofs in Bases use only this rational equality. Let $N_i$ be the resulting target and fix the associated multiplier $K_i$ as in (2) of Degrees. All targets contain the same identified fiber $L_H$.

A source built by the surgeries of [Degrees, Sections 4–5](Degrees.md) for index $i$ has only degree zero into $N_j$ if $j\ne i$. In fact a nonzero contribution from one of its original summands forces a base map $\sigma:P\to P$ of nonzero degree and a spanning fiber image by the finite-index and filtration arguments of Section 3 there. The centralizer argument then gives
$$
 p_j \sigma^*e=s p_i e
$$
for an **integer** $s$, the exponent of the central generator in the image of $D$ or $d$. This is a rational eigenvalue relation for $e$. In dimension two or three the nonzero eigenvalue is $\pm1$ by restriction to the surface and the surface degree bound. In dimension four squaring gives $(s p_i/p_j)^2=\deg\sigma$ and the same conclusion by simplicial volume. Thus $s p_i=\pm p_j$, impossible for distinct primes. This argument uses only the decomposition of the source class, so it holds for arbitrary added circuit equations.

For the first assertion, take a connected sum of the sources for the $r$ sets. For an aspherical target the realizable degrees add by the free product description of fundamental groups and the pinch map. All off-diagonal summands contribute zero.

The assertion about unrestricted maps extends to every dimension at least nine. Start in dimension six, take the product of the common source with the same asymmetric hyperbolic manifold $W$ as in [Bases, Section 4](Bases.md), and take targets $N_i\times W$. The connected sum source still has the required decomposition of its class in group homology by the pinch map. The product argument therefore applies to every target separately.

## 2. One fixed compatibility rule

Fix a computable injection $\iota:\mathbb Z^r\to\mathbb N$, for instance by sign encoding and iterated Cantor pairing. For each $i$ form a source block with arithmetic variables $v_1,\ldots,v_r$, one code variable $w$, and its own input $n$ and bits $t_j$. Impose the Diophantine predicate
$$
 (v_1,\ldots,v_r)\in\mathcal R,\qquad w=\iota(v_1,\ldots,v_r),\qquad
 v_i=K_i n+\sum_{j=1}^{K_i-1} t_j,\qquad t_j\in\{0,1\}.
$$
Here $K_i$ is the fixed multiplier from (2) in Degrees. In the $i$-th block mark the based loops representing $u,b_0,P_w$. Take the connected sum of the blocks, with paths to a common basepoint. Equivalently, mark $r$ maps of a fixed bouquet of three circles into this source.

For based maps $f_i:M\to N_i$ use only the $i$-th marking for $f_i$. Require the first two loops to go to $y,X$ respectively in $\pi_1N_i$. Require the remaining loop images to belong to $H$ and to be equal across $i$ under the fixed identifications. This is a condition on based homotopy classes of bouquet restrictions.

One must justify that the arithmetic is enforced even at degree zero. The two prescribed images have common centralizer in $\Gamma_i$ precisely the subgroup of standard base lifts including the central $d$. Thus all standard main lifts land in that subgroup. The main central element $D$ commutes with the frame and satisfies $D^2=[u,[u,b_0]]$. Its image projects to a torsion element of the torsion-free base group, so lies in $\langle d\rangle$ and equals $d$. Consequently the restriction on the standard lift group is a map of the central extensions with identity on the central generator. The induced base map pulls $e_i$ back to $e_i$ and is an automorphism on the base group by [Bases](Bases.md). Commutation with the lifts now puts all the fiber and arithmetic letters of this block into $H$, regardless of the degree.

The calculation in Degrees applies with $\lambda=b=1$. In particular the integer on wire $w$ is the $Y$ coordinate of $P_w$. Equality of the marked images and injectivity of the code give one common tuple in $\mathcal R$. By pairwise vanishing, the $i$-th degree is exactly its $i$-th coordinate. Conversely, for each tuple choose standard realizations on the respective blocks with $P_w=y^w$, and extend by trivial maps on the other blocks. This proves equality of the degree relation, including when there are no compatible maps. If one allows the extra case of all marked loops going to the identity, all contributions vanish by Section 3 of Degrees and pairwise vanishing, so this adds just the origin.

Without compatibility the choices of maps are independent and the resulting relation is always a Cartesian product. The marked assertion specifies exactly what additional information suffices.