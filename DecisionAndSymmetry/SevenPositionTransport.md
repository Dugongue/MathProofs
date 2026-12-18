# A decision reduction through tensors with exponentially large symmetry degree

*Research note with an informal proof*

Fix a finite field $k$ of order $q$. Compare trilinear forms by independent maps in three labeled modes, with convention $T=T'(F_1,F_2,F_3)$. The determinant set consists of the triples $(\det F_i)_i$ of all such matches.

**Theorem.** An arbitrary nonzero concise tensor $C$ can be encoded in linear side dimension as a concise tensor $T_C$ satisfying all the following properties.

* All three pair adjoint algebras are scalar.
* Its ordinary and determinant-one stabilizers both contain a copy of $\mathrm{SL}_d(k)$ for $d$ linear in the largest output side.
* For any two cores of the same shape, the determinant set between the encoded tensors in model bases is **exactly** the original determinant set.
* On arbitrary independent changes of bases of such models, a deterministic polynomial procedure recovers the core comparison with explicit determinant corrections. It can discard the large symmetry group altogether.

This gives a decision-only bypass of the group-size obstruction on the image. The core can still be an unrestricted concise tensor. Thus the construction also locates the unrestricted difficulty inside a family with scalar adjoints and a large known symmetry subgroup. It does not reduce an arbitrary core to a graph.

## 1. Seven positions

Use cyclic subscripts modulo three. The input spaces are $A_i$ of dimensions $n_i>0$, and $m=\sum_i n_i$. Choose $d\ge3$ least such that $s=2d>2(2+3m)+4$ and $1+d+m$ is divisible by $q-1$. Use a fixed nondegenerate alternating pairing $B$ on $V=k^{2d}$ in standard symplectic coordinates.

Each mode has an anchor $e_i$, a marker $w_i$, a copy of $V$, and the following path spaces. For each start $i$ place copies at positions $j=0,\ldots,6$ in mode $i+j$, using $A_i$ for even $j$ and $A_i^*$ for odd $j$. Write $P_{r,j}$ for the unique space in mode $r$ at position $j$, and $p_{r,j}$ for an argument's coordinate there. Write $a_i,b_i,v_i$ for its anchor, marker and symplectic coordinates. The dimension in mode $i$ is $N_i=2+s+2m+n_i$.

The tensor is the sum of the following terms, with $r$ ranging over the modes:
$$
\begin{aligned}
 &C(p_{1,0},p_{2,0},p_{3,0})+b_1 b_2 b_3+\sum_r b_r a_{r+1} a_{r+2}\\
 &+\sum_r a_{r+2}B(v_r,v_{r+1})
 +\sum_r\sum_{j=0}^5 a_{r+2}\langle p_{r,j},p_{r+1,j+1}\rangle .
\end{aligned}
$$
Brackets evaluate the dual vector on its partner in either order. The marker has two uses. It forces relations among the anchor scalings and contributes the extra determinant factor needed in odd characteristic.

## 2. Finding the quotient without choosing a symmetry

Let $N=\max N_i$. The hyperplane $H_i=\{a_i=0\}$ is exactly the set of vectors of slice rank below $N/2$. Outside it the $V,V$ block has rank $s>N/2$. Inside, the restriction on the two other copies of $V$ is zero and the only contributions involving either copy of $V$ use the opposite anchor. The remaining rank is at most $2+3m$ plus two. This also detects the hyperplane algorithmically. Find a basis vector outside and add multiples of it to every other basis vector until each enters the hyperplane.

Let $K_i$ be the kernel in mode $i$ of the restriction to the three hyperplanes. Concision of $C$ gives
$$
 K_i=V_i\oplus\bigoplus_{j=1}^6 P_{i,j}.
$$
Write $D_i(x,y)=T(x,y,e_{i+2})$ in cyclic order on $H_i,H_{i+1}$. On pairs with at least one argument in $K$, changing the anchor lift only rescales this pairing. It is the sum of the symplectic pairing and the six successor pairings. The following flags in $K_i$ are intrinsic:
$$
 P_{i,1}\ \subset\ P_{i,1}+P_{i,3}\ \subset\ P_{i,1}+P_{i,3}+P_{i,5},
$$
$$
 P_{i,6}\ \subset\ P_{i,6}+P_{i,4}\ \subset\ P_{i,6}+P_{i,4}+P_{i,2}.
$$
Indeed the first terms are respectively the right and left radicals of the incoming and outgoing pairings restricted to $K,K$. To grow an odd term $O$, take those $x\in K_i$ for which $D_{i-1}(-,x)$ on $K_{i-1}$ lies in the space $D_{i+1}(O_{i+1},-)$ on that same mode. This advances the bound by two since incoming position $j-1$ must match a successor of a preceding odd position. Reverse the arrows to grow the even flag. These rules recover the indicated sums directly, in every characteristic. The common two-sided orthogonal in $K_i$ to the two terminal sums in neighboring modes is $V_i$.

In $H_i/K_i$ the annihilator of the next position one under $D_i$ is exactly the marker line. Its unique lift annihilating both neighboring $K$ spaces is the actual marker line: the simultaneous left and right radicals inside $K_i$ intersect trivially. The quotient form on the three $H_i/K_i$ is the direct sum of $C$ and the marker product. Contraction with the other two marker lines recovers its position-zero subspace as a kernel. Thus the tensor on these three subspaces is the desired core. These descriptions also prove concision of the enlarged tensor: a kernel vector must belong to $K_i$ and annihilate both neighboring $K$ spaces.

## 3. Determinants of an arbitrary comparison

First work in model bases. Let $\lambda_i$ be the scalar on the anchor quotient, $\mu_i$ the scalar on the marker, and $P=\prod_i\lambda_i$. Images of anchors have zero marker coordinate by evaluation with two markers. Evaluating the other marker terms therefore gives
$$
 \prod_i\mu_i=1,\qquad \mu_i\lambda_{i+1}\lambda_{i+2}=1,\qquad
 \mu_i=\lambda_i/P .
$$
Let $G_i$ be the induced core maps and $g_i=\det G_i$. These give a genuine comparison of $C$ with $C'$.

On $V_i$ the maps $S_i$ satisfy $\lambda_{i+2}S_i^{\mathsf T} B S_{i+1}=B$. Dividing $S_i$ by $\lambda_i$ leaves three maps whose pairwise pullbacks are all $P^{-1}B$. By transposition and alternation the reversed equations hold too, so the three maps coincide. The common similitude has determinant $P^{-d}$ by the Pfaffian identity. Thus $\det S_i=\lambda_i^{2d}P^{-d}$.

Along the path starting at $i$ let $h_j$ be the determinant on the corresponding flag quotient, taking $h_0=g_i$. Adjacent quotients pair perfectly. Lower odd terms and higher even terms do not affect the matching successor coefficient, because the paired indices must differ by one in the prescribed direction. At position zero any ambiguity of the lift is killed by the next position one. Hence
$$
 h_{j+1}=\lambda_{i+j+2}^{-n_i}h_j^{-1}.
$$
After six steps $h_6=h_0$. Grouping the seven terms by their actual modes, the contribution in mode $r$ is
$$
 (\lambda_r^2/P)^{n_i}\ \begin{cases}g_i&r=i,\\1&r\ne i.\end{cases}
$$
For example the start mode uses $h_0h_3h_6$, and the other two use $h_1h_4$ and $h_2h_5$. Using the same order of summands on both sides introduces no basis sign. Multiplying all paths, the anchor, marker and symplectic terms gives
$$
 \det F_r=g_r(\lambda_r^2/P)^{1+d+m}=g_r.
$$
Conversely every core match extends by using its maps and their inverse duals alternately along each path and the identity everywhere else. This proves equality of the entire determinant sets, including the empty case.

## 4. Hidden bases on the image

All necessary bases can be aligned by linear algebra with constant-size scalar searches. Normalize marker representatives to give product value one. Choose anchor lifts with zero marker coordinates by evaluation against two markers, then rescale them to make the three one-marker two-anchor values one. This is possible for a model: relative to standard markers the three chosen marker multipliers have product one, and the same multipliers on the anchors work.

Choose arbitrary bases in the recovered core, then dual bases successively along each paired path quotient so their pairing matrices are identity. On the symplectic spaces align the three pairings to $B$. Explicitly start with a basis of the first space and use its two neighboring pairings to force the other bases. Under a basis change $L$ on the first, both forced bases change by $B^{-1}L^{-\mathsf T}B$. Hence the remaining pairing is corrected by ordinary alternating-form congruence. Existence follows also by multiplying the three standard symplectic bases by the respective normalized anchor multipliers relative to the model and applying a common similitude of multiplier $P^{-1}$, for example $\operatorname{diag}(P^{-1}I_d,I_d)$. The anchor product can have either sign. Lift the flag bases arbitrarily and concatenate in model order. The coefficient comparisons in §3 only use these normalized pairings and quotient forms, so arbitrary unused coefficients of the lifts cannot affect the determinant calculation.

Write $U_i,U'_i$ for the basis matrices in the two inputs. For prescribed determinants $\delta_i$ compare the recovered cores with demands $\delta_i\det U_i/\det U'_i$. To see sufficiency even when the lifted bases do not display the whole model, compare each aligned basis system with genuine model coordinates using the identity on that tensor. The same calculation in §3 gives identical determinant changes on the full spaces and cores. Any core match in genuine coordinates extends as already proved. This is a promise reduction on hidden copies of the construction. No recognition claim for arbitrary presentations is needed.

## 5. Scalar adjoints

Consider the first two modes, writing their adjoint identity as $T(Lx,y,z)=T(x,My,z)$. Slicing at $z\in V_3$ forces $a_1 L=\alpha a_1$ and $a_2 M=\beta a_2$ by first setting the other argument's anchor to zero and varying its symplectic vector. The same slice forces the symplectic outputs to be $\beta v_1$ and $\alpha v_2$ up to terms in their respective anchor coordinates. The slice $w_3$ has bilinear form $b_1 b_2+a_1 a_2$. Thus $\alpha=\beta$ and the marker outputs are a common scalar times the marker inputs. The slice $e_3$ on anchor and marker forces that scalar to equal $\alpha$, and on anchor and symplectic vector kills both extra symplectic terms.

Subtract the common scalar. The remaining outputs lie in the path spaces. For inputs with zero anchor, testing the first input against $e_2$ and $z$ in position $1,\ldots,6$ kills positions $2,\ldots,6$ of its output under $L$. Testing $e_1$ against the second input and those same slices kills positions $0,\ldots,5$ of its output under $M$. The $e_3$ slice pairs position $j$ with $j+1$, killing the remaining first outputs at $0,1$ and the second output at $6$. The same slice now leaves only position six possible on $Le_1$ and position zero on $Me_2$. Evaluate on both anchors with the third argument at positions five and one respectively to kill these last two terms. This proves the assertion, and cyclic permutation handles the other pairs. Scalar centroid follows as well.

## 6. What the graph must discard

The common symplectic action includes $g\oplus g^{-\mathsf T}$ for $g\in\mathrm{SL}_d(k)$. As proved in *An exponential obstruction to recovering tensor symmetries from graph symmetries*, any permutation group with a subgroup surjecting onto the whole tensor stabilizer needs at least $q^{d-1}$ points. Yet when the input core is the graph encoding of *Graph isomorphism, ordinary tensors and determinant-one tensors on a common class*, §4 followed by its prescribed-determinant graph comparison gives a polynomial decision reduction to a single graph pair. Conversely graph inputs expand directly into this family for both decisions. The obstruction and the decision reduction therefore coexist on the same family.

For general cores this is a transfer theorem. Flattening kernels can first be removed for ordinary decision. For prescribed determinants, a nonzero kernel allows arbitrary determinant on that mode by free kernel scaling, so one must retain the other mode constraints. The equality in §3 concerns all concise cores without any rank or incidence bound.


For precision, over a fixed field this gives a nonadaptive reduction of unrestricted special-linear decision to at most $(q-1)^3$ special-linear decisions on the displayed scalar-adjoint family. Reject unequal corresponding flattening ranks. Use quotient bases followed by kernel bases, with change matrices $B_i,B'_i$. Each mode with zero kernel requires quotient determinant $\det B_i/\det B'_i$. Each positive kernel leaves that determinant free, since an invertible kernel map can have any prescribed determinant. Enumerate the resulting triples and take their disjunction. Two zero forms of equal shape match directly. For each triple on a nonzero quotient, encode by §1 and precompose the target in each mode by a diagonal map of the demanded determinant. A determinant-one comparison to this modified target is exactly a comparison with the original demands. This last change of bases preserves the subgroup obstruction and scalar adjoints. For ordinary TI a single quotient comparison suffices.
