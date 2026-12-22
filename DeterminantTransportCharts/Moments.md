# Extracting residual determinant characters from polynomial transporter equations

Fix a finite field $k=\mathbb F_q$. For two ordered trilinear forms on equal formats, a transporter is a triple $g=(g_1,g_2,g_3)$ with
$$
 T_1(g_1x,g_2y,g_3z)=T_0(x,y,z).
$$
Put $\delta(g)=(\det g_i)_i$. The goal is one ordinary three-tensor isomorphism comparison testing a prescribed triple $\tau$, in particular $(1,1,1)$ for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135). All maps must come from a single transporter.

We give a computable integer $b$ on raw inputs with a deterministic same-field many-one reduction costing
$$
 2^{O(b)}\operatorname{poly}(N)
$$
for dense length $N$. The input to the reduction does not include a permutation group, matched invariant subspaces or a witness. It derives a common algebra by linearizing the polynomial equations for transport in both directions and closing under composition. The algorithm solves a finite system of character equations to choose which simple **actions** need exterior powers. Their ranks over their own endomorphism fields, not dimensions of isotypic components, set the cost. In particular $b=O(\log(N+2))$ suffices for polynomial time. We give no uniform logarithmic bound.

## 1. A two-object algebra of approximate transports

Fix constants $d\ge1$ and $l\ge\max(d,3)$. For each source or target object $i=0,1$ form $V_i$ as the direct sum of the three modes, a unit line, and all ordered tensor words of lengths through $d$ on modes and their duals (include the dual letters themselves). For each ordered pair $i,j$ write down polynomial equations for transport $i\to j$ in the entries of three matrices and their formal inverses, including both inverse identities and the trilinear test on basis elements. Optionally impose the reverse trilinear test and field equations $x^q-x=0$ as well. Take all monomial multiples of individual equations of total degree at most $l$ and their linear span. More strongly one may close under multiplying any already obtained polynomial of degree below $l$ by a variable, iterating linear span until stable. Every resulting equation vanishes on genuine transporters.

Take the vector space of linear functionals on degree-at-most-$l$ polynomials annihilating this span. Apply each functional entrywise to the formal block matrix of the direct sum action $V_i\to V_j$, using inverse transpose for a dual and the constant 1 on the unit line. This gives a computable linear space in each corner of $\operatorname{End}_k(V_0\oplus V_1)$. Evaluations at solutions belong to these spaces. Generate the unital associative algebra $A$ of the four corners together with the object projections $e_0,e_1$, by ordinary linear span and multiplication. No linearized solution is assumed to be a genuine transporter. The construction is polynomial by dimension bounds. In particular every element preserves the separation of word types.

## 2. Finding a common reference without finding an isomorphism

Compute the radical $J$ and a quotient map
$$
 A\longrightarrow A/J\simeq\prod_s M_{r_s}(K_s)
$$
with $K_s$ finite extensions of $k$, by the fixed-characteristic algebra algorithm in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). In each factor compare the ranks of the two complementary object idempotents. Unequal ranks certify nonexistence of any transporter: a transporter and its inverse exchange the objects by an invertible off-diagonal element of $A$. In this case output a fixed negative instance.

Otherwise compute a unit carrying $e_0$ to $e_1$ by conjugation. First do so in the quotient by matching bases of the images and kernels, then lift that unit by any preimage. If the conjugated idempotent $e$ now differs from $e_1$ by a radical element, the additional left multiplier
$$
 e_1e+(1-e_1)(1-e)
$$
intertwines $e,e_1$ and is one modulo $J$, hence invertible. Denote the resulting isomorphism from $V_0$ to $V_1$ by $P$ and its inverse corner by $P^{-1}$. It respects word types but need not preserve the trilinear form, tensor products or the unit vector.

Let $B=e_0Ae_0$. Its radical $I=e_0Je_0$ is nilpotent with semisimple quotient, and
$$
 B/I=\prod_s M_{a_s}(K_s),\qquad a_s=r_s/2.
$$
Zero factors are omitted. For a genuine transporter let $G$ be the total word action and $U=P^{-1}G\in B^\times$. For each simple factor put
$$
 t_s=N_{K_s/k}(\det_{K_s}\bar U_s).
$$
These are unknown values belonging to $k^\times$.

## 3. Determinant equations and the cost test

For each word $w$, including the empty word, filter its source summand $V_{0,w}$ by the powers of $I$. In its associated graded record the multiplicity $m_{ws}$ of the natural $K_s^{a_s}$ column module for each factor. Use quotient matrix units acting on each layer: the first diagonal unit has image dimension $m[K_s:k]$ for $m$ copies. Summing these multiplicities over layers gives the indicated numbers. The actions on the quotients are independent of lifts of the units. Write $p_w=\det_k P_w$, in the tensor product bases and dual bases induced from the input. Multiplication along this filtration gives
$$
 \det_k G_w=p_w\prod_s t_s^{m_{ws}}. \tag{1}
$$
Indeed the determinant over $k$ of a $K_s$-linear action is the norm of its determinant, as follows by splitting $K_s$ over an algebraic closure. Every simple factor occurs somewhere: otherwise a lift of its central idempotent lowers the whole filtration, hence is nilpotent on the faithful module $V_0$, impossible in the quotient.

Let $M$ be the three rows of $m$ corresponding to the original modes. Write $p=(p_1,p_2,p_3)$ for the corresponding constants. For a word $w$, compute $c_{wi}$ by summing over occurrences of mode $i$ the product of the dimensions of all other letters, with a minus sign for a dual occurrence. Thus $\det G_w=\prod_i\delta_i(g)^{c_{wi}}$. These formulas use no division in the exponent group. We may assume positive mode sizes as zero dimensions give zero tensors and free determinants in positive dimensions.

Use additive logarithms in $D=\mathbb Z/(q-1)$ via a fixed generator of $k^\times$ (the trivial group is harmless), denoting the logarithm by brackets. Put $u_s=[t_s]$. Equations (1) give
$$
 (m-cM)u=c[p]-[p_w]_w,\qquad [\delta(g)]=[p]+Mu. \tag{2}
$$

Let $H\subseteq D^3$ be a known subgroup of genuine source automorphism charges. Always include the scalar charges $(n_1x,n_2y,-n_3(x+y))$ for input dimensions $n_i$, by scaling the modes with product one. One may enlarge $H$ by any explicitly verified source automorphisms. Write $L=m-cM$. Define $b$ as the smallest nonnegative integer for which
$$
 M\{v: Lv=0,\ v_s=0\text{ whenever }a_s\le b\}\ \subseteq H . \tag{3}
$$
This is a polynomial-time calculation by Smith form, or by testing the constantly many output triples with linear congruences. Some $b$ works, at worst the largest $a_s$. If (2) is inconsistent reject.

The criterion has an exact elimination interpretation. Conditional on fixing the small coordinates $u_s$ with $a_s\le b$, the affine model (2) determines the charge modulo $H$ precisely when (3) holds, for any feasible fixing. Differences of solutions give necessity and sufficiency **for the affine model**. Other constraints on genuine transporters can only help.

## 4. A single ordinary comparison

Retain the original trilinear comparison in a diagram of named spaces and maps. Force each word map by tensor product maps and the evaluation duality pairing to a marked line. To expose $U$ use another copy of the source summands on the target side and link by $P^{-1}$ on the target, identity on the source. Then its comparison is $U$. Expose the radical filtrations by inclusions and quotient maps. For each required factor choose a layer where it occurs and take one copy of its natural column module. In matrix unit coordinates this means fixing one basis vector of the multiplicity space and including that whole column module into the layer. Every possible $U$ preserves this copy and acts on it by exactly $\bar U_s$. The coordinates are computed using the first-column matrix units on a $K_s$-basis of the first diagonal image.

For $a_s\le b$ enforce the exterior powers of this copy over $K_s$ by the wedge maps of a degree-one vector against each preceding degree, with degree zero fixed. Mark the field structure by fixing a $k$-basis and including the scalar action on the modules. These are bilinear maps over $k$. Their values span the next exterior power, so all induced actions are forced, including the determinant on the top line. The sum of dimensions over $K_s$ is $2^{a_s}$. Powering this line multiplier to $(|K_s|-1)/(q-1)$ by a binary multiplication chain gives $t_s$, which lies in $k$ and is read by inclusion of a $k$-line in the final field copy. This uses polynomially many operations in the extension degree. All of these constructions lift every genuine comparison.

For every larger factor introduce just a free invertible $k$-line with multiplier representing an existential guess for $t_s$. Impose (2) and
$$
 [p]+Mu-[\tau]\in H
$$
on the whole list of lines. For clarity, a sum of logarithms is a product of multipliers forced by a bilinear multiplication map on three lines. A constant multiplier is imposed by marking a source unit and its required target value. Use nonnegative exponents reduced modulo $q-1$. To express membership in $H$, give one free scalar line to each generator of $H$ and multiply by the generator's three entries in the exponent group. Thus these constraints are ordinary diagram isomorphism requirements, with no logarithms of unknown maps computed by the reduction.

If a transporter of charge $\tau$ exists, its true values satisfy all constraints. Conversely a diagram comparison gives a genuine transporter $g$ and guessed values satisfying (2). The genuine values satisfy (2) as well and agree with every exposed small coordinate. By (3) the two charges differ in $H$. Therefore $[\delta(g)]-[\tau]\in H$. Precomposition by an actual source automorphism corrects this discrepancy, giving the required transporter. In particular a spurious large-factor value cannot produce a false positive.

To pack the diagram, use distinct linked copies for every argument and output occurrence and take their direct sum. Force the summands by the diagonal action of the algebra $k^t$ with one coordinate per summand, multiplication, first primitive idempotent and forward shift. These fix all idempotents. One block linear map encodes the identity links, another the individual linear maps and a block bilinear map encodes the bilinear maps on disjoint argument and output copies. Vector marks can likewise use disjoint copies. This uses constantly many tensors of order at most three, including the trilinear test. Apply [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) to obtain one ordinary TI instance of polynomial size in the diagram. This proves the cost bound.

## 5. Consequences and scope

At $b=0$ the only oracle problem needed, after the arithmetic tests, is ordinary feasibility on the original pair. If (2) is consistent and its charge agrees with the target modulo $H$, every ordinary witness can be corrected. Otherwise reject. With bounded $b$ one can ask separately for every triple to recover the entire coset over the fixed field.

For example, a factor of arbitrary matrix size may have mode multiplicities divisible by $q-1$ and thus need no determinant observation. More generally its column of $M$ may already lie in $H$. The word equations can be used in combination rather than making independent decisions at each mode. This comparison does not assume that the unit group of the computed algebra preserves the original tensor.

The finite-algebra calculation and the exterior line technique are related to [three adjoint algebras and simultaneous tensor determinants](../SpecialLinearTensorTransport/Operators.md). Here the two-object algebra instead comes directly from transport equations and need only contain genuine actions. This changes the use of units: the reference $P$ contributes affine constants and is never used as a true transporter. The remaining exponential parameter has not been bounded for general inputs.
