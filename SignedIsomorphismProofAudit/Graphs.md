# Semisymmetric graphs and the comparison projection

Reviewed texts are *Uncolored semisymmetric graphs with a tensor comparison quotient*, §§2–8, and *Semisymmetric graphs preserving automorphisms modulo a 2-group*, §§1–4.

## Where the graph argument uses its hypotheses

Take a prime field $k$, a bilinear map $b:X\times Y\to U$ with zero input annihilators and values spanning $U$, and $Z=U\oplus H$ with $H\ne0$. Let $L=X\oplus\mathcal M$, $P=Y\oplus T$, where $\mathcal M\le\operatorname{Hom}(T,Z)$ contains all maps into $U$ and restricts onto all maps on every subspace of dimension at most three. In the two constructions $\dim T\ge3$ and $m=\dim L>n=\dim P$. Use a common slot order for comparisons. The binary version assumes $\dim X\ge\dim Y$ after a common transpose if needed.

The sides have coordinates $(l,g,u,z)$ and $(r,j,v,w)$ with $g\in P^*$, $j\in L^*$, $u,v\in Z$ and $z,w\in k$. For $l=(x,M)$, $r=(y,t)$ the equations are

$$
u+v=\beta(l,r)=b(x,y)+Mt,\qquad z+w=g(r)+j(l).
$$

**Established geometry.** Every opposite input gives exactly one neighbor, so both degrees are $|k|^{m+n}$. Write the full pairing as $F(s,t)$ and the outputs as $a,b'$. Input shifts $s\mapsto s+c$, $t\mapsto t+d$ are corrected by adding $F(s,d)+e$ and $F(c,t)+F(c,d)-e$ to the respective outputs. These translations compose with a central output correction and carry the zero edge uniquely to any edge. The group has class at most two. Every output occurs by taking a nonzero evaluation direction and adjusting a functional. After shifting opposite inputs to zero, a three-edge path exists by realizing the negative sum of the two outputs as a pairing. Distinct outputs over one identical input have no common neighbor. Bipartiteness now gives diameter four.

For incidence matrix $A$, take output characters in $AA^*$. A nonzero last coefficient gives a nondegenerate pairing by the two dual variables. Character orthogonality gives eigenvalue $|k|^{m+n}$. For zero last coefficient the left radical contains the whole dual variable, and the block is that same scalar times the matrix of equality modulo the radical. Its nonzero eigenvalue is strictly larger. Thus the spectral projection is subtraction of the mean on each last-scalar fibre. Its off-diagonal support identifies those fibres, also on the opposite side. After collapse, equal neighborhoods identify precisely the redundant dual coordinates by conciseness. Their class sizes $|k|^n$ and $|k|^m$ differ. No automorphism exchanges the sides. This proves edge transitivity without vertex transitivity for the full uncolored graph.

## Why the comparison is linear after translation

Comparing two dual indices on one star with a common opposite neighbor forces the scalar permutation to have constant finite differences. Over a prime field it is affine, and adjacency propagates its slope. Subtracting the equation at index zero gives
$(G(g)-G(0))(Y(r)-Y(0))=\lambda g(r)$
for the dual-index permutation $G$ and neighbor permutation $Y$. The differences fill the dual, proving star affinity. Over a general extension field additivity alone would not imply field linearity.

For a right coordinate $\phi(r,v)$ affine on every star, prescribe the two values of $\beta(l,r_i)$ independently when the evaluation components of $r_1,r_2$ are independent. Star affinity then gives
$\phi(r_1+r_2,v_1+v_2)=\phi(r_1,v_1)+\phi(r_2,v_2)-\phi(0,0)$.
Subtracting the zero-value identity gives a common additive part in $v$. An independent third direction connects proportional nonzero directions. At fixed $v$ the difference from $v=0$ is affine in $r$ and constant on an affinely spanning set, so the conclusion extends to zero evaluation components.

Fix the zero edge by translation. The right map has form $(Br+Jv,Cv)$ by preservation of the zero star. Star directions determine the left first coordinate $Al$ by conciseness and affinity on the opposite zero star. Hence
$C\beta(l,r)=\beta'(Al,Br+J\beta(l,r))$.
Subtracting the identities for $l,s$ from that for $l+s$ when $\beta(s,r)=0$ forces $\beta'(As,J\beta(l,r))=0$. For two independent pure evaluation directions the images are full and the two kernels span $L$ by simultaneous prescription. Thus $J=0$. The left output follows at $r=0$.

The nonsurjective right arguments are exactly $Y$. Their common left annihilator is $\mathcal M$ and their joint image spans $U$. Passing to these spaces gives a comparison of $b$. Extending on auxiliary summands by identity, transporting evaluation maps and acting contragrediently on duals gives a section respecting composition. The kernel is defined on automorphisms. Nonempty comparison fibres are torsors.

## Binary refinement and the scope of the kernel claim

The free construction takes all evaluation maps and leaves independent general linear symmetries. The binary refinement takes seven directions. For edges of the complement of the tree with arms of lengths 1, 2 and 3, pair the five complementary coordinates with separate five-dimensional blocks $D_e$. In $T^*\otimes D$, $D=\bigoplus D_e$, quotient by the span of these paired tensors to obtain $H^*$. The only rank-five nonzero relations are individual pairs of bases, since a sum on distinct blocks has support the sum of distinct five-spaces. Their one-dimensional intersections recover the coordinate lines. The tree has trivial symmetry and binary lines have no scalar freedom. Fixing the relations then fixes every block basis.

Consequently the space of maps $t\mapsto[t\otimes d]$ has trivial stabilizer under the two changes of coordinates. Each nonzero map has rank seven since there are no rank-one relations. The annihilator of this map space $\mathcal M$ under the natural pairing therefore restricts surjectively even on six directions, since an obstruction would have rank at most six.

The remaining linear kernel consists of shears $T\to Y$ and $H\to U$ with forced action on evaluation maps. Below it are base translations of class at most two and an elementary abelian kernel over the base. Indeed the binary scalar permutations are translations, and the star identity forces the dual permutations over fixed base vertices to be translations too. If $\delta$ is the dimension of the compatible translation space, the kernel order is

$$
2^{\delta+m+n+\dim Z+7\dim Y+\dim H\dim U}.
$$

Derived length is at most $1+2+1=4$. For a surjection with normal 2-group kernel, the preimage of the quotient's 2-core is a normal 2-group, proving the asserted identification after dividing both sides by their 2-cores. Solvable radicals follow by the same extension argument. This does not identify the kernel with the entire 2-core unless the tensor group has trivial 2-core.

**Separate consequences.** In the free construction doubling a matrix space excludes rank-one nonzero elements. Thus each nonzero first input injects the second space into the tensor-product quotient. The corresponding scalar forms have constant rank, giving the same character-block spectra for matched dimensions. Cancellation of doubling uses Krull–Schmidt on the two-vertex quiver representation with one arrow per matched basis element, after fixing the induced parameter comparison. Cancellation gives existence, not equality of automorphism counts. No cospectrality assertion for the rigid refinement is needed.

The binary group is a 2-group exactly when the tensor group is. Transferring an SPP test additionally invokes the defining-characteristic relative theorem since binary block scalars are trivial. Complexity statements refer to the supplied equations. An arbitrary expanded adjacency input carries no such presentation hypothesis. [Recent work on normal edge-transitive bi-Cayley graphs](https://arxiv.org/abs/2611.31759) assumes prime valency and a different group action. It does not establish this projection.

## Degree check for the binary fibre description

The compatible translations correspond to scalar edge functions $f(l,r,u)$ affine in $r$ at fixed $(l,u)$ and affine in $l$ at fixed $(r,v)$ with $v=\beta(l,r)-u$. The two affine expansions uniquely specify their constant and linear translation parameters. Differences along $l$ with $u$ adjusted by $\beta(s,r)$ kill the function in pairs, as do ordinary differences along $r$. For three independent pure evaluation directions choose three left increments whose evaluations vanish off the diagonal and equal arbitrary $c_i\in Z$ on it. Operators from distinct pairs commute. Within each pair the difference of the two ordered products of differences is an invertible translation times the central difference by $c_i$. In expanding the product of the three commutators, two of the rightmost operators of their respective pairs have the same kind. Commuting them to the right kills every term. Thus third central differences vanish. In squarefree coordinates the degree in $u$ is at most two. At fixed $r$, taking coefficients of the affine expansion in $l$ by evaluation at zero and basis vectors bounds their degree in $v$ by two. Substituting back gives degree at most three in $(l,u)$ and affinity in $r$ raises the total bound to four. This explains precisely where the three-direction hypothesis enters.
