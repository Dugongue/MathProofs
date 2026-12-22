# Counting all shortest schemes of a fully specified cubic

The diagonal completion reduction for cubic border rank has a stronger property. Under a finite reducedness hypothesis, it classifies **all** shortest spanning schemes. Even permitting three independent slots introduces no further schemes. The result counts embedded schemes, not ordered expressions as sums of cubes.

Let $Q$ be a complex symmetric $m$ by $m$ matrix with diagonal zero and no zero row. Write

$$
 F=\sum_i x_i^3+3z\,x^t Qx+3z^2w,\qquad
 b=\min_{S,D}\bigl(m-|S|+\operatorname{rank}(Q_{SS}-D)\bigr),
 \qquad r=m+2+b .
$$

Here $S$ ranges over coordinate subsets and $D$ over diagonal matrices on $S$. Suppose every minimizer has $S=[m]$ and the scheme $C$ defined by the size-$(b+1)$ minors of $Q-\operatorname{diag}(d)$ is finite reduced. By [the exact cubic formula](../CubicBorderGap/CubicExact.md), also proved for ordinary and symmetric border rank in [Completion, Theorems 2–3](Completion.md) by taking all local lengths one and using the coordinate-support argument, ordinary and symmetric border rank are $r$.

**Theorem 1.** The functors of degree-$r$ spanning schemes for the symmetric tensor of $F$ in the Segre and Veronese models are both represented by $C$. In particular the incidence has no infinitesimal multiplicities. For each completion $D=\operatorname{diag}(d)$ the corresponding scheme is diagonal. It consists of the $m$ points $[x_i+d_i z]$ and one local component of length $b+2$ at $[z]$. Every such scheme is smoothable.

Use the convention of [Transfer](Transfer.md) for families. A spanning tensor factors as a functional through restriction of sections, locally on the base. Segre sections restrict onto symmetric sections on the small diagonal.

## The canonical scheme

Write $H=Q-D$. Put $E=\mathbb C^m/\ker H$, with coordinate classes $v_i$. In the algebra $A=\mathbb C1\oplus E\oplus\mathbb C s$ take $v_i v_j=H_{ij}s$ and $s(E+\mathbb C s)=0$. In the chart $Z=1$ at $[z]$ use the coordinates

$$
 X_i=v_i-d_i^2s,\qquad W=s.
$$

Uppercase letters denote coordinate functions for the corresponding lowercase basis vectors. Use the functional with values $1$ at $s$, zero on $E$, and $-\sum_i d_i^3$ at the unit. Applying it to $(z+\sum_i x_i X_i+wW)^3$ and adding the $m$ indicated cubes gives $F$ by expansion. The local algebra smooths by successively deforming one orthogonal generator with square $s$ to one with square $s+t v$, as in [the socle pairing construction](../CubicSectionsAndQuadraticFlows/Sections.md). The coordinates generate the algebra and can be lifted in the smoothing, retaining generation near the special fibre by a unit minor.

## Rigidity of the three slots

We give the argument first over algebraically closed fields extending the ground field. We then apply the same argument over local bases. For each ordered pair of distinct slots $a,j$ write $D^{aj}$ for the diagonal supplied by [the common-plane identities](Transfer.md). If $X_{ai},Z_a,W_a$ are the sections in slot $a$, those identities say

$$
 X_{ai}W_j=0,\qquad X_{ai}X_{jl}=Q_{il}Z_a W_j\quad(i\ne l),
$$
$$
 Z_j X_a(y)=\sum_i d_i^{aj}y_i X_{ai}X_{ji}
 \qquad (y\in\ker(Q-D^{aj})).
 \tag{1}
$$

Here $X_a(y)=\sum y_i X_{ai}$. Every such kernel has full coordinate support. Otherwise the restricted principal matrix on its support would give a deletion of cost at most $b$. We allow all six completions initially to differ.

Work in the local ring at a support point, trivializing the three bundles. If some $W_j$ is a unit, the other two slots have all $X$ and $Z$ zero by the first identities and a nonzero off-diagonal entry. Thus all three slots are the pure $w$ point. This would be an isolated reduced point of the scheme over a field. Its weight must be zero by the $W_1 W_2 W_3$ entry, since elsewhere their product vanishes as proved below. This is impossible because removing a point of zero weight contradicts the lower bound for spanning length. That bound follows also from the common-plane argument of Transfer by using a larger kernel if the length is smaller.

Suppose instead some $X_{ai}$ is a unit. In both other slots all $W$ and all coordinates $X_l$ for $l\ne i$ vanish. By (1) and full support, $Z_j=d_i^{aj}X_{ji}$, so $X_{ji}$ is a unit as well. Reversing the roles gives the same description of the first slot. Thus the scheme here lies in a single specified point section, with each $X_i$ normalized to one.

The remaining support has all $Z$ units and all $X,W$ in the maximal ideal. Set $Z=1$ in every slot. The off-diagonal equations give a common $W$ across the slots, killed by every $X_{ai}$. Also $W^2=0$ by a nonzero off-diagonal entry. For three distinct slots $a,j,k$, multiply (1) by $X_{ki}$ and take $y_i=1$ in the kernel. Off-diagonal terms on the right vanish. Since $Qy=D^{aj}y$ and $Q_{ii}=0$, this gives

$$
 (1-d_i^{aj}X_{ji})X_{ai}X_{ki}=-d_i^{aj}W.
$$

The parenthesis is a unit acting trivially on $W$. Hence the matrix of products between slots $a,k$ is $(Q-D^{aj})W$. In particular all products of three $X$ in distinct slots vanish here.

The $Z_1 Z_2 W_3$ entry now forces the functional on this remaining part to take $W$ to one. Each $X_{1i}X_{2i}X_{3i}$ entry forces the corresponding isolated point to occur with weight one. Thus for fixed $j$ the two possible $D^{aj}$ coincide by reading the $Z_j$ coordinate of these points. Call this diagonal $D_j$. The remaining part has length $b+2$.

For $y\in\ker(Q-D_j)$, (1) shows that $X_a(y)$ is a multiple of $W$ whenever $a\ne j$. Multiplying by the coordinates of slot $j$ gives $(Q-D_k)y=0$ for the remaining slot $k$. Thus all kernels coincide. Full coordinate support forces $D_1=D_2=D_3=D$.

In the local component choose a complement to $\ker H$ with basis $y_1,\ldots,y_b$. For any fixed slot $a$, the unit, $W$, and the $X_a(y_l)$ form a basis. Indeed reduce first modulo the maximal ideal, then multiply by entries from a second slot and use rank $b$, and finally use the nonvanishing of $W$. For any two slots the difference $X_{ai}-X_{ji}$ has zero residue and kills every $X$ from the third slot, so belongs to the span of $W$. Its functional value is zero since the $X_{ai}Z_j Z_k$ entries all vanish on the tensor and the isolated points contribute $d_i^2$ independently of the slot. Thus the three coordinate lists coincide. Now $v_i=X_{ai}+d_i^2 W$ satisfies all relations of the canonical scheme by (1) and the product equations. This proves the field assertion.

## Relative conclusion

Let the base be local. The geometric closed fibre is now known to be canonical, so the relative part of Transfer, Theorem 2 applies, with the same $D$ in every ordering. The local computations with units above hold at the closed fibre even in the total scheme. They impose containment in the point sections or the canonical local scheme as follows. At a point over $[z]$ the product equations hold with $H$ and the same list of $b+2$ basis elements spans and is independent on the local component after base change to a henselian local ring. Indeed over the henselization the finite algebra splits according to the closed points, which are rational over the residue field by the canonical description. The ranks follow from flatness, and the basis assertion follows by reduction. For a difference $X_{ai}-X_{ji}$ the coefficient of the unit vanishes by multiplying by $W$, even over this base. The rest of the basis and functional argument therefore applies without change. The point sections are full by rank one. Equality descends by faithful flatness of henselization.

Thus near every base point the family is the canonical one for a single completion. More explicitly the equality over the local ring spreads to an open neighborhood by finite presentation of the closed subschemes (or the equalizer of the two Hilbert-scheme maps). The choices agree on overlaps by fibrewise uniqueness. These locally constant choices are exactly maps to the finite reduced scheme $C$. This proves Theorem 1. $\square$

## The complexity consequences

**Theorem 2.** A polynomial-time construction sends a Boolean NAND circuit to a single fully specified concise cubic over a fixed finite rational coefficient alphabet and a threshold $r$. It has the following properties.

* The complex symmetric and ordinary border ranks are both exactly $r$ on satisfiable circuits and both strictly larger otherwise.
* The degree-$r$ spanning functor in either model is the disjoint union of one reduced point per accepting input. All these points are rational and the corresponding schemes are smoothable. Their isolated points determine the accepting input.
* Even given the exact value of both border ranks and one shortest scheme, deciding whether a second shortest scheme exists is NP-hard. Counting shortest schemes on this promise is #P-hard under a single counting query with subtraction of one.

**Proof.** Use [the reduced Boolean construction](Gorenstein.md), writing $b_0$ for its rank target, and take $r=m+2+b_0$. The matrices have no zero rows. Indeed an old row sees some other old row of its block since the other four underlying vectors span three-space and the pairing is nondegenerate. Each probe meets some block with nonzero coefficient and $v\ne0$. The cubic is concise since in a directional derivative one reads the $z$ direction from $zw$, the $x_i$ directions from $x_i^2$ and the last direction from $z^2$.

The completion cost is at least $b_0$ by the block floors. Equality holds precisely for an accepting input, and then there are no minimizing deletions. The exact border-rank formula gives the first assertion. The same common-plane lower bound excludes a spanning scheme of degree $r$ in the negative case. Indeed its plane would have dimension at least $m-b_0$, giving a completion with deletions of cost at most $b_0$. In the affirmative case apply Theorem 1. The isolated point coordinates read the diagonal, including the block choices that encode inputs. Thus the count at the supplied threshold is parsimonious.

For the promise version replace a circuit $C(x)$ by the circuit accepting $(0,0)$ and all $(1,x)$ with $C(x)=1$, with the second entry of the first pair the all-zero word. This has exactly one plus the original number of accepting inputs. The distinguished input gives the known shortest scheme by rational formulas from the block choices. A pivot basis and multiplication table for the local algebra and the coordinates of all points have polynomial bit size by ordinary rational elimination and minor bounds. Counting accepting inputs of Boolean circuits is #P-complete by the verifier characterization, since the verifier on a fixed instance compiles to a Boolean circuit with its witness as input. This proves the claims. $\square$

The initial NP-hardness conclusion itself has prior proofs, including [Ganz, Theorem 10.1](https://hexagonmath.org/pdf/2612.05202v1#page=65) and the free-diagonal reduction. The extra conclusions here concern the entire incidence on a **single** cubic, including the promise that one already knows the value and a witness. None of the shortest schemes produced here is a reduced Waring decomposition.
