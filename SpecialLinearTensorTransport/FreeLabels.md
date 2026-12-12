# Free label maps across hidden alternating blocks

Fix a finite field $k=\mathbb F_q$ of characteristic two. Work with a raw trilinear form $T$ on $X,Y,Z$ and simultaneous comparisons $T'(fx,gy,lz)=T(x,y,z)$. The label is $z$ and **no part of its map is supplied**. The result uses the constructive characteristic-two calculation of [Even](Even.md) and [Quadratic](Quadratic.md) to assemble several alternating spaces with coupled label maps. The ordered alternating tuple algorithms of [Sun, Theorem 2.1 and Appendix A](https://arxiv.org/pdf/2611.05920#page=11) also treat prime-power residue rings. Here the label maps are free and the ground ring is a field. This gives a sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 1. Statement

Identify the concise label space with $M=\{T(-,-,z):z\in Z\}\subseteq\operatorname{Bil}(X,Y)$. Compute a subspace $D\subseteq M$ as follows. In the polynomial ring on $M$ put $I_3$ equal to the span of the three-row, three-column minors of the formal matrix of the generic element of $M$. Set
$$
 D=\{\ell\in M^*:\ \ell^4\in M^* I_3\}^{\perp}.
 \tag{1}
$$
Here $M^* I_3$ means the linear span of products. It suffices to check membership among quartics and take fourth roots of the resulting coefficient equations. Thus (1) is computed by polynomial-time linear algebra. Minor expansion shows it is equivariant. Any other computable equivariant choice of $D$ also works below.

The test requires that in some independent row and column bases $D$ is a direct sum of diagonal blocks
$$
 X=\bigoplus_{i=1}^t X_i,\qquad Y=\bigoplus_{i=1}^t Y_i,\qquad
 D=\bigoplus_{i=1}^t D_i,\qquad
 D_i\subseteq \operatorname{Alt}(X_i),
 \qquad c_i=\operatorname{codim}_{\operatorname{Alt}(X_i)}D_i<n_i-2,
 \tag{2}
$$
where $n_i=\dim X_i=\dim Y_i$ and $Y_i$ is identified with $X_i$. Alternating forms are the bilinear forms vanishing on all equal input pairs. No bases, identifications, permutations or block sizes need be supplied. Section 2 gives a polynomial-time test and recovery.

Project $M$ to each ordered block, taking the projection modulo $D_i$ on diagonal blocks. Denote these images by $V_{ij}$, their dimensions by $r_{ij}$, and the simultaneous image by
$$
    L\subseteq\bigoplus_{i,j} V_{ij}.
$$
Thus $M/D\simeq L$. Write $R=\max_{i,j}r_{ij}$ and $c=\max_i c_i$. Define the dimension
$$
 h=\dim_k\left\{ (u_{ij})\in\bigoplus_{i,j}\operatorname{End}(V_{ij}):
                       (\bigoplus u_{ij})L\subseteq L\right\}.
 \tag{3}
$$
For an additional parameter, form a graph on the $t$ blocks. Join $i\ne j$ when the $(i,j)$ projection on $L$ is nonzero and equals the transpose of the $(j,i)$ projection throughout $L$. The definition uses the chosen identifications. Let $d$ count connected components, including isolated vertices. Finally put $P=\prod_n t_n!$ with $t_n$ the number of blocks of size $n$.

**Theorem.** On success of (2), feasibility, witnesses and exact counts separately for all joint determinant triples are obtained in either of the following deterministic bounds, with $N$ the dense input size.

* With ordinary TI decisions the cost is $q^{O(1+R+c)}\operatorname{poly}(N)$.
* Without any oracle the cost is
$$
       P\, q^{h+d+\sum_i c_i^2}\operatorname{poly}(N).
       \tag{4}
$$

In particular the second bound is polynomial for distinct sizes, full alternating blocks and $h+d=O(\log N)$. There is no logarithmic restriction on the projection dimensions in this case. The graph is used only to reduce enumeration. It need not be canonical, and one can take $d=t$ without it. Section 6 exhibits examples with $t,R,\dim L$ all large, $h=d=1$, and analytic rank linear in the two matrix sides.

This differs from pinning the whole quotient of a single approximately alternating space as in [General](General.md). Here the simultaneous image $L$ imposes linear relations across many large projections. We use these relations before solving any quadratic equations. It also differs from the hidden coordinate support calculation in [HiddenSupport](HiddenSupport.md), since a nonzero alternating block has no rank-one elements.

## 2. Recovering the blocks

Compute
$$
 \mathcal A=\{a\in\operatorname{End}(X):a^tD\subseteq D\},
 \qquad
 \mathcal B=\{b\in\operatorname{End}(Y):Db\subseteq D\}.
$$
In a presentation (2) these algebras are exactly the independent scalar matrices on the respective blocks. In fact $D_i$ has zero common radical since all alternating forms killing a given nonzero vector have codimension $n_i-1$. Multiplying an individual supported block shows that the off-diagonal blocks of $a,b$ vanish.

For the diagonal claim suppose $A(x,Bx)=0$ for every $A\in D_i$ and $x\in X_i$. If $B$ is nonscalar take $x,Bx$ independent. Polarizing at $x$ shows that all $x\wedge By+y\wedge Bx$ belong to $D_i^\perp$ in $\bigwedge^2 X_i$. Modulo $kx$ the images span dimension $n_i-2$, contradicting (2). Thus $B$ is scalar. This proves the claim on both sides by alternation.

Test that both algebras are products of copies of $k$, extracting primitive idempotents by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Their images are the candidate blocks. Check that the nonzero block projections of $D$ pair the two sets bijectively, that $D$ is the direct sum of those projections, and that corresponding sizes agree. On each pair solve for $H_i:X_i\to Y_i$ making every projected form $A(-,H_i-)$ alternating. Under (2) the solution space is a line by the argument above, valid even for a singular alternative map. Require a one-dimensional solution space with invertible generator, and check the codimensions. This proves both directions of recognition.

Identify the paired spaces using these generators. Every comparison induces a permutation $\pi$ of the blocks onto their partners preserving sizes and codimensions. In these coordinates its two maps have blocks
$$
            f_i:X_i\longrightarrow X'_{\pi i},\qquad g_i=\lambda_i f_i
            \quad(\lambda_i\in k^\times).
            \tag{5}
$$
Indeed transporting a target identification gives a source solution of the same alternating equations. This proves (5) without assuming a fixed isometry of the two matrix sides.

## 3. What is prescribed in a terminal comparison

For the moment fix $\pi$ and all $\lambda_i$, relabeling the target by $\pi$. Also fix invertible maps
$$
   u_{ij}: V_{ij}\to V'_{ij},\qquad
   v_i: K_i\to K'_i,\qquad K_i=D_i^\perp\subseteq\bigwedge^2 X_i .
$$
Require $(\bigoplus u_{ij})L=L'$. The comparison on the matrix space has to be $A\mapsto f^{-t} A g^{-1}$. Require $u_{ij}$ to be its local quotient maps, and $v_i$ to be induced by $\bigwedge^2 f_i$. Every genuine comparison determines these prescriptions uniquely. Conversely, if the block equations and the condition on $L$ hold, the induced matrix map carries $M$ onto $M'$. Indeed $M$ is the entire inverse image of $L$ in the direct sum of the local preimages, since it contains the kernel $D$.

First impose a relaxed system on the unknowns $f_i$.

* Prescribe $(\bigwedge^2 f_i)w=v_iw$ on a basis of $K_i$. These are ordinary bilinear isometry conditions on named dual spaces, coupled to the primal spaces by the evaluation pairing. They force the transport of $D_i$.
* For $i\ne j$ and basis elements $A\in V_{ij}$ impose
$$
            \lambda_j f_i^t (u_{ij}A) f_j=A.
$$
* For each basis element of $V_{ii}$ choose a lift $A$ to bilinear forms and a lift $A'$ of its prescribed image. Require the quadratic identity
$$
              \lambda_i A'(f_i x,f_i x)= A(x,x).
$$

These are simultaneous named bilinear and quadratic comparisons. [Quadratic, Sections 1 and 3](Quadratic.md) give a deterministic polynomial-time test and witness. The equations omitted in the last bullet are exactly
$$
    \langle \lambda_i f_i^t A' f_i-A,w\rangle=0
        \qquad(w\text{ in the chosen basis of }K_i).
    \tag{6}
$$
Indeed the matrix paired here is already alternating, and (6) places it in $D_i$.

Here are details for imposing (6) constructively, including the case in which the relaxed solution does not extend. Consider the source self group $G$ of the relaxed system, with identity prescriptions throughout. For each chosen source lift $A$ the difference $s_i^t A s_i-A$ is alternating. Its pairings with $w\in K_i$ form an additive homomorphism of $s\in G$, since $\bigwedge^2 s_i$ fixes $w$. Combine all these coordinates into $\Delta$. For a relaxed cross witness $F$, the values of (6) on $Fs$ are their values on $F$ plus $\Delta(s)$ by the same expansion. Thus liftability amounts to canceling one vector in an elementary abelian two-group.

For precision about determinants and counts, use the projection construction of [Quadratic, Section 3](Quadratic.md). Its lifted source group maps onto $G$ with the constant fiber in that section, multiplied over quadratic equations. The radical generators in [Even, Section 4](Even.md) and lifts of the list from [Orthogonal](Orthogonal.md) suffice to span $\Delta(G)$ over $\mathbb F_2$ and to generate all desired simultaneous products of powers of the primal determinants. Indeed these claims follow after quotienting the additive target by the radical image and using the norm-determinant formula on the residue. Project the list to the original vertices. Divide the lifted group order by the fiber to obtain $|G|$.

For the self group the determinant triple to track on a concise tensor is
$$
 \left(\prod_i p_i,\quad \prod_i p_i,\quad
                       \prod_i p_i^{-(n_i-1)}\right),\qquad p_i=\det s_i.
 \tag{7}
$$
This expression is defined also on the relaxed group. On its exact subgroup the third component follows because the quotient $L$ has identity action. The restriction to $D_i$ has determinant $p_i^{-(n_i-1)}$ by the second exterior power formula and the identity action on the quotient dual to $K_i$. For the cross witness after correction, form the actual map on $M$ and use the original input bases to compute all three determinants. This accounts for every choice of splittings, the scalars and block order.

Write $\eta$ for (7). The images of $\Delta$ and $\eta$ are independent by coprimality. For each listed element its powers $1-q$ and $q$ retain just the additive and just the multiplicative component respectively. Thus use prime-field elimination for (6), rejecting on failure. Use products of the second kind of powers to realize the determinant image, enumerated in the constant-size group $(k^\times)^3$. Each resulting triple occurs $|G|/(|\Delta(G)|\,|\eta(G)|)$ times in the terminal task. The label map on a concise tensor is unique once the two matrix-side maps are known.

## 4. Finding the prescriptions without an oracle

Try size-preserving bijections between the two lists of blocks. Reject a trial with incompatible dimensions or codimensions. Form the linear system
$$
             (\bigoplus u_{ij})L\subseteq L'
$$
on the local maps. If $\dim L\ne\dim L'$ reject. If an invertible solution exists then the entire solution space has dimension exactly $h$, by left multiplication of the self system (3) by that solution. Thus reject any other dimension and enumerate the $q^h$ solutions, retaining just the invertible ones.

For a graph edge in Section 1 and a matched pair, choose an element of $L$ giving nonzero transposed blocks $A_{ij}=A_{ji}^t$. The corresponding projected target blocks must satisfy
$$
          u_{ij} A_{ij}=(\lambda_i/\lambda_j)(u_{ji} A_{ji})^t
$$
by the off-diagonal equations. Test proportionality and read the nonzero ratio. Propagating along a spanning forest leaves at most $(q-1)^d$ choices. The terminal test will impose the complete equations. Finally enumerate the maps $v_i$ at cost bounded by $q^{\sum_i c_i^2}$. For each prescription run Section 3 and combine counts by addition, since prescriptions are disjoint. Keep one witness per attained determinant triple. This proves (4).

## 5. Using ordinary TI decisions

For the oracle bound, pin one block match at a time, then one scalar at a time, then one basis image at a time on the $K_i$ and the $V_{ij}$. These are actual conditions on the original comparison.

* Block matches are enforced by the projectors on the matrix sides. After a match the scalar is enforced by intertwining the chosen identification $H_i$ extended by zero with its prescribed scalar multiple on the target.
* A bivector match on $K_i$ prescribes a tensor of order two on the first mode, extended by zero to the other blocks.
* A local map on $V_{ij}$ is induced on a quotient of the label space. After block matching the relevant quotient kernel maps to its partner automatically. Thus to prescribe one basis image, require that a chosen lift be mapped to the designated target lift modulo that kernel.

For an explicit way to impose the last condition use auxiliary spaces for the images $V_{ij}$, arrows from the full label space by projection, and individual vector marks on the images. They can all be put in one auxiliary direct sum with its named projectors, one arrow with all those components, and a list of marked vectors. Similarly the projectors, identifications and bivectors are ordered lists of tensors of order at most two. Package each list as one tensor with one extra index, fixing that index pointwise by a first vector and a forward shift. This gives a constant number of tensors of order at most three with the same finite field. Thus [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) gives an ordinary TI feasibility query. No determinant is required in this query.

For each pin the candidate list has size at most $\max(t,q,q^R,q^c)$. Complete one feasible cross prescription greedily and apply Section 3 for a witness. On the source self problem use the stabilizer chain of the identity pins in this same order. For every possible next image fixing the earlier pins, test feasibility and complete one feasible prescription greedily. Section 3 yields an actual group representative. These representatives and the terminal stabilizer generate the source group by successive coset decomposition. Each orbit size is the number of feasible images at that step. Multiply the sizes by the terminal stabilizer order for the full count. Generate the determinant image from the representatives and terminal answers, recording products for witnesses. Compose with the cross witness, and divide the total order evenly among the resulting determinant triples. This proves the stated oracle bound.

If the original label map has a kernel, check equal kernel dimensions $b$ and use the two algorithms on the concise quotients. In splittings each quotient comparison lifts with an arbitrary invertible kernel map and an arbitrary shear from the quotient to the kernel. Thus multiply the count by $|\mathrm{GL}_b(k)|q^{b\dim M}$. For $b>0$ the label determinant is free and its choices occur equally often for each fixed quotient comparison. Diagonal kernel maps provide witnesses, compensating for all basis determinants.

## 6. A family with large free projections and a small simultaneous system

Take $t\ge5$, let $r=t$, and take $t$ diagonal blocks of distinct sizes $n_i=3r+i$, $1\le i\le t$. Use full alternating spaces there. Add off-diagonal blocks on the edges of a cycle through all vertices, imposing transpose equality on opposite orientations. Use two free vectors $x,y\in k^r$ for all extra labels together.

In one orientation of each edge put a rectangular matrix whose first $3r$ rows and columns contain
$$
                  \operatorname{diag}(z_1 I_3,\ldots,z_r I_3)
$$
and whose other entries vanish. For the first five edges use respectively
$$
               z=x,\quad y,\quad x+y,\quad x+J y,\quad x+J^t y
$$
where $J$ is the single nilpotent shift of size $r$. For any further edges take $z=x$. Apply arbitrary independent changes of the three ambient bases.

Formula (1) recovers exactly the alternating diagonal blocks. Every alternating block is spanned by rank-two elements, so a functional passing the quartic test vanishes there by evaluation. Conversely each coordinate of $x,y$ has its cube among the three-row minors in the first two chosen edges. Thus all those coordinates pass the test. This proves equality and hence (2). All nonzero off-diagonal projections have dimension $r$ and $\dim L=2r$.

The endomorphisms of (3) induce maps on the pair $(x,y)$. The first two projections force the maps to be separate, the third makes them equal to some $A$, and the next two force $A$ to commute with $J$ and $J^t$. The common commutant is just the scalars, since the shift and its transpose generate all matrix units by multiplying the first diagonal projector $I-J^tJ$ or $I-JJ^t$ by powers of the shifts. All projection maps are determined since the projections are onto. Thus $h=1$.

The independent identification choices from Section 2 may rescale opposite blocks, which would obscure literal transpose equality in the graph of Section 1. In using the algorithm one may more generally join a pair whenever its opposite blocks are **proportional by one fixed nonzero scalar throughout $L$**, with nonzero projection. Divide out this known source scalar when reading the ratio in Section 4. This variant is invariant under rescaling the identifications, and yields $d=1$ here in arbitrary recovered coordinates. Equivalently the first identifications can be rescaled successively to achieve literal equality on a spanning tree. This modification costs only linear algebra. The determinant algorithm is polynomial without an oracle on the entire family.

Finally write $n=\sum_i n_i$. With independent uniform inputs on the two matrix sides, annihilation of all diagonal alternating blocks has probability at most
$$
  \prod_i\left(q^{-n_i}+q^{-(n_i-1)}\right)=(1+q)^t q^{-n}.
$$
Indeed conditional on a nonzero first input in a block the possible contractions span a hyperplane there. The negative base-$q$ logarithm bounds the analytic rank from below. The ordinary matrix-space complement contains all rectangles $(i,i+2)$ with indices modulo $t$, as these miss both the cycle edges and the diagonal. Their row and column sets are disjoint within their respective sides. The corresponding annihilation probability is at most
$$
           \prod_i (q^{-n_i}+q^{-n_{i+2}})\le 2^t q^{-3rt}.
$$
Both analytic ranks are therefore linear in $n$. The conclusion uses no small global analytic rank and no bound on the total number of free labels.

## 7. Quadratic form spaces with both polar and square data free

Here is a direct consequence for the space problem of [Grochow, Ivanyos, Qiao and Sun, Section 4](https://arxiv.org/pdf/2610.00874#page=18). In contrast to the tuple case, the change of basis of the forms is unrestricted. The argument processes the two kinds of data separately because a quadratic form is not determined by its polar form in characteristic two.

Let $\mathcal S\subseteq\operatorname{Quad}(X)$ be given in a basis, and let $M$ be its image under polarization. A comparison $f:X\to X'$ sends $Q$ to $Q\circ f^{-1}$ and is required to take $\mathcal S$ onto $\mathcal S'$. The induced label map is uniquely determined. Suppose (1) on $M$ recovers full diagonal alternating blocks under a **common** decomposition of $X$, so $c_i=0$ throughout. This is checked by Section 2 with identical sides, testing that the paired decompositions agree and taking the identity as identification. Use $R,h,P$ as before. Put
$$
 U=\{\ell\in X^*:\ell^2\in\mathcal S\},\qquad W=U^\perp,\qquad
 W_i=\operatorname{pr}_{X_i}W,\qquad w=\max_i\dim W_i .
$$
These are computable using inverse squaring. Let
$$
 h_W=\dim_k\left\{(a_i)\in\bigoplus_i\operatorname{End}(W_i):
                         (\bigoplus a_i)W\subseteq W\right\}.
$$

**Quadratic space theorem.** Feasibility, counts and witnesses separately for both determinants can be computed without an oracle in time
$$
                  P\, q^{h+h_W}\operatorname{poly}(N),
$$
or with ordinary TI decisions in time $q^{O(1+R+w)}\operatorname{poly}(N)$.

To prove this, note that $M$ consists of alternating forms. Its entire diagonal projection is available in $D$, so
$$
                        M=D\oplus E
$$
with $E$ supported off the diagonal, identified with $L$. A comparison of the polar spaces must respect this decomposition by Section 2 and the common variable map. Use $\lambda_i=1$ throughout. Enumerate $\pi$ and the $u_{ij}$ as before. They prescribe the whole comparison $u:E\to E'$. Also enumerate invertible maps $a_i:W_i\to W'_{\pi i}$ carrying $W$ onto $W'$ jointly. This prescription uses at most $q^{h_W}$ trials by precisely the dimension argument of Section 4. Denote the resulting map of $W$ by $a$. Impose $f_i|_{W_i}=a_i$ by vector marks.

For $z\in W$ let $\theta(z)\in M^*$ evaluate at $z$ any lift of a polar form to $\mathcal S$. This is well-defined because the kernel of polarization in $\mathcal S$ consists exactly of the squares of elements of $U$. A linear section in the label gives homogeneous quadratic coordinates for $\theta$ in $z$. Decompose it into $\theta_i(z)\in\bigwedge^2 X_i$ on the full diagonal factors and $\theta_E(z)\in E^*$ on the remainder. In addition to the off-diagonal bilinear comparisons of Section 3, impose
$$
        (\bigwedge^2 f_i)\theta_i(z)=\theta'_{\pi i}(az),
        \qquad
        u^*\theta'_{E'}(az)=\theta_E(z)
        \tag{8}
$$
on a basis of $W$ and all pair sums. The first comparisons are ordinary bilinear comparisons on the named dual vertices, and the second are tests on fully known maps. These are precisely the remaining conditions. Indeed the polar comparison carries $A$ to $f^{-t}Af^{-1}$, so the evaluation identity on all of $M$ separates as (8) on the direct sum. The basis and pair sums imply that identity on all of $W$. Any two proposed matching lifts now differ after pullback by a pure square zero on $W$, hence by the square of an element of $U$. Conversely every genuine comparison respects the pure squares and the evaluation identity. This proves exactness.

The simultaneous bilinear comparison with marks is solved by [Quadratic, Section 3](Quadratic.md). In a terminal self problem all $a_i,u_{ij}$ are identity. The label determinant on the polar image is given by the third entry of (7). The pure square part contributes
$$
                 (\det(f|_{X/W}))^{-2}=(\det f)^{-2},
$$
since $f$ fixes $W$ pointwise and inverse dual action followed by entrywise squaring is the action on the pure squares. Thus only a fixed number of products of primal determinants are needed. For a cross witness read off the actual comparison matrix in the original bases. Counting and translating determinant images proceed as in Sections 3–4.

For the oracle version use the quotient projections from the original labels through polarization to the off-diagonal images. Prescribe the maps on $W_i$ by individual vector images. The ordinary TI test for the quadratic comparison itself uses the enlarged bilinear label of [Frattini](Frattini.md), adjoining all alternating forms to chosen matrix representatives and retaining the projection onto the original labels. Bundle the extra conditions as in Section 5 and run its stabilizer chain, with at most $\max(t,q^R,q^w)$ candidates at each step.

For example use the polar space of Section 6, which consists entirely of alternating forms. Inside the first $r$ coordinates of each $X_i$ use a subspace $W$ given by the simultaneous projections $x,y,x+y,x+Jy,x+J^ty$ and subsequent repetitions of $x$ in the successive vertices. Then $h_W=1$ by the same commutant computation. Lift a basis of $M$ to **arbitrary** quadratic forms and add all squares from $W^\perp$ to obtain $\mathcal S$. Its pure square subspace is exactly the one specified since the lifted polar images are independent. Both $w$ and $R$ equal $r$ and grow unboundedly. The calculation handles all choices of the quadratic lifts in polynomial time without an oracle, including comparisons after arbitrary changes of variable and label bases.

## 8. Replacing the largest projection dimension by a module dimension

The TI bounds allow a smaller parameter even when $h$ or $h_W$ is large. Let $\mathcal B_L$ be the algebra in (3) acting on $L$. It acts faithfully since every projection is onto. Let $b_L$ be the maximum dimension over $k$ of a simple composition factor of this module, or zero for the zero module. Define $b_W$ in the same way for the algebra in $h_W$ acting on $W$. One may replace $R$ by $b_L$ and $w$ by $b_W$ in the two TI bounds. These replacements never increase the parameters. Indeed $L$ embeds into the sum of the projection modules of dimensions at most $R$, and the same argument applies to $W$.

Here are details of the refinement. Compute a composition chain by refining the radical layers of the module. On each layer the semisimple decomposition and matrix units split the module into copies of simple column modules by choosing a basis of the image of the first diagonal idempotent over the corresponding field. All steps are linear algebra after the finite-algebra decomposition.

After fixing a feasible permutation, find any invertible linear comparison $u_0$ of the projection data. It need not extend to a tensor comparison. Indeed the space of solutions of the linear inclusion in Section 4 is $u_0\mathcal B_L$ for any such invertible solution. It is a regular right module because feasibility guarantees an invertible element. Use [Pinned, Section 4](Pinned.md) to find a right generator, necessarily invertible. Every actual comparison on $L$ is then $u_0$ times a unit in $\mathcal B_L$, so the chosen composition chain maps to its specified image under $u_0$. The same procedure applies to $W$ in Section 7.

First determine the maps on the successive quotients by pinning basis images, using at most $q^{b_L}$ or $q^{b_W}$ choices. All these choices are marks on subquotients of the label or variable spaces, imposed using inclusions, projections and vector marks. Next the unknown matrix is block upper triangular with known diagonal blocks in bases adapted to the chains. Pin off-diagonal blocks in increasing distance from the diagonal. For a block $(i,j)$ use the subquotient consisting of blocks $i$ through $j$. Every block on it except $(i,j)$ is already known. Pin the images of the basis members in block $j$ on that subquotient, one at a time. Only their component in block $i$ needs to be chosen, with the same bound on candidates. For several simultaneous subquotients, combine their inclusions and projections by direct sums with named projectors, as in Section 5. In particular a large unipotent part of the label algebra incurs no exponential dependence on its dimension.

A map on $L$ now uniquely prescribes each $u_{ij}$ by surjectivity. A map on $W$ does the same for the $a_i$ on its projections. The self chain uses the same source composition chains throughout, with identity reference after the permutation has been fixed to identity. Thus the stabilizer calculation and the terminal count are unchanged.
