# One free matrix direction in a shortest decomposition

A single missing direction can exhibit integer undecidability, alternating real quantifiers and an exponentially late infinitesimal obstruction. In each case the tensor already has an explicitly supplied shortest decomposition. The problem is to find another completion under the stated constraints.

## A common chart over rings

Use the matrix chart in [Universality and counting](Geometry.md), before the seven-point extensions. For clarity, the construction over the integers has pivot entry $M_{00}$, unit entries $M_{u0}=M_{0u}=M_{00}$ and equations $M_{h0}=M_{0h}=0$, $M_{hh}=B_h(M)$ for slack labels $h$. Each $B_h$ has zero-one coefficients in the ordinary entries on wires and $u$. The basis consists of the pivot matrix $D$ and the rank-one matrices $H_1,\ldots,H_s$ specified there. The same elimination works over every commutative ring since the eliminated coefficients are one. Use these binary slices as a three-way tensor, putting $r=s+1$.

Prescribe the $s$ matrix directions $H_i$, allowing the remaining matrix generator $M$ to vary and recomputing all first factors. A basis completion requires the pivot of $M$ to be a unit, by expansion in this integral basis. Normalize it to one. The rank-one condition is now exactly $M_{ij}=M_{i0}M_{0j}$ by the pivot minors. Thus the missing directions are naturally the circuit solutions over that ring, including all gate values, by polynomial inverse maps. Every completion gives a decomposition over the ring by the inverse basis change. No shorter decomposition exists over any nonzero ring since reduction modulo a maximal ideal gives first flattening rank $r$. The chart uses **fixed matrix directions**, not fixed three-way summands.

To give a known completion for a system $f_j(x)=0$, add a selector $e^2=e$ and equations $(1-e)x_i=0$ and $e f_j(x)=0$. The default $e=0,x=0$ is known. Call the branch $e=1$ active. Constants are compiled from zero and one using signed binary expansions and repeated doubling. Every resulting tensor is binary. A normalized entry $M_{i0}$ directly displays each input or selector value.

## No finite modulus suffices

Deciding whether there is an active integral completion is computably enumerable complete, by the [Davis–Putnam–Robinson–Matiyasevich theorem as reviewed by Bhatt and Poonen](https://www-math.mit.edu/~poonen/papers/diophantine.pdf). Indeed encode the input polynomial equation and enumerate integer tuples for the upper bound. The same holds for a second normalized completion since integral idempotents are zero or one.

This persists when active completions exist over the reals, rationals and every finite nonzero commutative ring, and even compatibly over all residue rings. Before adding the default, take the disjoint union of the polynomial solution scheme with

$$
 (2y-1)(3y-1)=0.
$$

Use an idempotent branch bit, multiplying each branch's equations by its bit and forcing its unused variables to zero by the complementary bit. Over the integers the second branch is empty. Over the rationals use $1/2$. For powers of two use the inverse of three, and for every odd prime power use the inverse of two. Chinese remaindering gives a compatible system over all moduli. Any finite ring receives its residue ring of characteristic, giving the promised solutions. This establishes existence locally and makes no claim that distinct instances have identical point counts.

## Alternating real choices

For any fixed positive number of alternating blocks ending existentially, consider a real game. The players name arbitrary real values of specified disjoint groups of first-column entries in block order. After the last move the existential player must exhibit an active normalized completion with those entries. On the encoded tensors this game is complete for the corresponding level of the real polynomial hierarchy, in the convention of polynomial-size quantified formulas with quantifier-free Boolean combinations of polynomial tests. The last completion variables merge into the final existential block, proving membership. Invalid construction encodings can simply be rejected.

For hardness, begin with such a formula. Keep each quantified variable as its own input wire. Push negations to tests. An atom $g\ge0$ is witnessed by $g=y^2$, a strict test $g>0$ by $g y^2=1$, and $g\ne0$ by $gy=1$. Reversing signs handles the other inequalities. With independent fresh witnesses combine equation residuals by sum of squares for AND and product for OR. For an unused alternative the witnesses can take arbitrary values. Circuits keep polynomial size. The witnesses and gate values belong to the last existential block. Winning strategies now agree by the chart. In particular for one block the existence of a second allowed real completion is existential-real complete. This game has unrestricted real moves, without a compactness condition.

## Persistence under grouped powers

For any positive grouped power $p$, retain every direction in the product of the supplied basis except the all-default direction. The span of the retained directions is the kernel of the product pivot on $W^{\otimes p}$. Normalize the new direction at that pivot. Setting all row and column indices except the first pair to zero gives a matrix in $W$ with pivot one and rank one, since the corresponding submatrix of the outer product still factors. Conversely tensor any normalized completion with $p-1$ default matrices. Therefore every possible projected first-column tuple is unchanged, over every base ring. All active-branch tests and games above persist under these powers when read on that submatrix. This argument needs no classification of entangled completions.

## A late obstruction

Encode $z_0=x$, $z_{j+1}=z_j^2$ for $0\le j<k$ and $z_k=0$, omitting the selector. There is exactly one normalized completion over any field. Its scheme is $\operatorname{Spec} F[x]/(x^{2^k})$. The tangent direction $x=t$ prolongs through $F[t]/(t^{2^k})$ but admits no prolongation to $F[t]/(t^{2^k+1})$, since the leading coefficient of the $2^k$-th power is one for every lift with that tangent. The chart uses $O(k)$ rows and columns and $r=O(k^2)$ slices. Thus the obstruction order is at least $2^{\Omega(\sqrt r)}$. The same lifting bound holds in the full unordered decomposition scheme at the isolated point realized by the open and closed construction in [Geometry](Geometry.md), since its seven-point extensions with one group per direction still use only $O(k^2)$ slices. This measures the lifting order of a deformation of a decomposition, not the degree of an equation separating a tensor from a border-rank variety.
