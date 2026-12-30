# Joint determinant tests for transported matrix algebras

Work over $K=\mathbf F_4$. Write $K^\times$ multiplicatively and use exponents in $\mathbf F_3$. We give an ordinary tensor test for determinant characters of modules over a transported algebra. The natural modules of its simple factors and the multiplicity spaces play different roles. A natural module can disappear from the test by cancellation across many radical layers, even across different measured spaces. A transported linear anti-automorphism gives a second way to remove the rank bound on it.

The input is an ordinary system of based spaces and bounded-order tensors, at two endpoints. A comparison is a simultaneous change of bases taking the first system to the second. The constructions below extend **each** comparison meeting the indicated conditions, and every extended comparison projects to such a comparison. They can be packed into one ordinary three-tensor comparison by [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md), with trivial output characters. We use $L$ for the input length.

## 1. Which parameters need bounds

Let $A$ be a finite dimensional associative unital $K$-algebra acting on based modules $V_s$. Mark multiplication, the unit and all actions. Thus a comparison induces a single algebra isomorphism $\alpha:A\to A'$ and maps $g_s$ with
$$
    g_s(av)=\alpha(a)g_s(v).
$$
For an algebra given as a subspace of endomorphisms with faithful action, evaluation suffices. The marks can also be extracted by a deterministic construction if all original comparisons transport them. We allow arbitrary additional tensor data.

Fix weights $w_s\in\mathbf F_3^k$ and prescribe the vector of characters
$$
                 \chi(g)=\prod_s(\det_K g_s)^{w_s}.
$$
All vector powers and products are componentwise. Put $J=\operatorname{rad} A$ and write
$$
 A/J=\prod_i M_{d_i}(E_i),\qquad e_i=[E_i:K].
$$
Let $m_{sai}$ be the multiplicity of the natural module $E_i^{d_i}$ in $J^a V_s/J^{a+1}V_s$. Group factors by the full data $(d_i,e_i,(m_{sai})_{s,a})$. For one group write $d,e,m_{sa}$ for the common values, $r$ for its number of factors and $Z=\prod_i E_i$ over this group. All groupings are intrinsic. Mismatched data at the endpoints preclude a comparison.

For each group use the following list.

| Role | Rank over $Z$ | Weight |
|---|---:|---:|
| $S$, the common natural module | $d$ | $c=\sum_{s,a}m_{sa}w_s$ |
| $M_{sa}$, a multiplicity module with $m_{sa}>0$ | $m_{sa}$ | $d w_s$ |

Call a role active when its weight is nonzero.

**Theorem.** Prescribing $\chi$ reduces deterministically in polynomial time to an ordinary three-tensor comparison if each active rank is $O(\log L)$ and $r=O(\log L)$ in each group containing an active role. No bound of this kind is needed on $e$, on inactive ranks, or on $r$ in groups with no active roles. Section 3 gives two relaxations. In particular a transported $K$-linear anti-automorphism of the corresponding matrix algebra removes the bound on $d$ for the natural role.

The test generalizes the case of completely vanishing weights in [A common degeneration and a determinant test on balanced cubes, §3](../BalancedCubeDeterminants/Networks.md), and uses the norm construction of [Reading the last determinant with a product of finite fields, §4](FieldProducts.md). We use the constructive finite-algebra decomposition in fixed characteristic cited in [Selecting square-zero markings from a whole orbit, §2](../SquareZeroDeterminants/Selection.md), Rónyai's theorem as given by Ivanyos and Qiao, Theorem 18. Alternatively, provide the decomposition as construction data. In each layer, a basis over $E_i$ of the image of the first diagonal matrix unit, followed by the first-column matrix units, supplies the module coordinates. These bases can be found by linear solves and greedy independence over $E_i$. Construct the radical layers by taking spans, and lift bases of the quotients. The choices of coordinates impose no extra conditions on comparisons.

## 2. A common natural module and the determinant formula

Use inclusions, quotient projections and evaluation to mark $J$, the successive layers, and the sums belonging to each group. The latter are selected by the corresponding central idempotent in $A/J$. These spaces are transported under every comparison. On one group the matrix algebra is $C=M_d(Z)$ and the pieces of the layers have models
$$
                 X_{sa}=S\otimes_Z M_{sa},
      \qquad S=Z^d,\qquad M_{sa}=Z^{m_{sa}} .
$$
Introduce one copy of $S$ for the entire group and mark the natural action of $C$ on it. Mark the action of $Z$ on each multiplicity module and the $K$-bilinear products $S\times M_{sa}\to X_{sa}$ given by the displayed identifications. Omit zero pieces.

Write $\phi:Z\to Z'$ for center transport. The map on $S$ has the form $H=P\phi$ with entrywise $\phi$ and $P\in\operatorname{GL}_d(Z')$. Such a lift always exists. Indeed after transport of the center the isomorphism is inner on each matrix factor. Take any nonzero vector in the image of the first diagonal matrix unit and apply all the images of first-column matrix units to get a conjugating basis. The maps on the $M_{sa}$ are then forced and have the form $Q_{sa}\phi$. To see this, remove $P$ and the entrywise center change on $X_{sa}$. The remaining map commutes with all matrix units, so it acts on the multiplicity index alone. Conversely these maps give all the required products. Replacing $P$ by $zP$ for a central unit $z$ replaces every $Q_{sa}$ by $z^{-1}Q_{sa}$.

Choose bases of the centers and use their repeated copies as $K$-bases for free modules. Write $\delta=\det_K\phi$ in the two chosen bases. This scalar is known without choosing $\phi$. For the nondegenerate trace pairings of the finite étale algebras $Z,Z'$, with Gram matrices $D,D'$, we have
$$
                \delta^2=\det D/\det D'.
$$
Squaring is bijective on $K^\times$. For $Z'$ write $\mathcal N(z)=\prod_i N_{E'_i/K}(z_i)$. Set $\ell=\det_K H$ and $q_{sa}=\det_K(Q_{sa}\phi)$. For $m=m_{sa}>0$ the determinant on $X_{sa}$ in the model coordinates is
$$
\begin{aligned}
 \delta^{dm}\mathcal N(\det P)^m\mathcal N(\det Q_{sa})^d
       &=\delta^{-dm}\ell^m q_{sa}^{\,d}.                    \tag{1}
\end{aligned}
$$
Indeed entrywise field transport contributes $dm$ copies of $\phi$, and the remaining determinant is that of a tensor product over each field, followed by restriction of scalars. In particular the factor $\delta^{-dm}$ compensates for using the center change in both $H$ and $Q_{sa}\phi$.

For each original $V_s$ let $B_s,B'_s$ have columns the chosen model bases lifted through the filtrations at the two endpoints, in corresponding layer order. The determinant in the input bases is the product of (1) over all pieces of $V_s$, multiplied by $\det B'_s/\det B_s$. The maps are triangular with respect to these filtrations. Thus all unknown factors in $\chi$ occur with precisely the weights of Section 1. The opposite central rescalings cancel, so these products are independent of the chosen lifts.

For an active map $R\phi$ on $Z^b$ attach the exterior powers over $Z$ with their wedge products by vectors. Each product is $K$-bilinear and its values span the target, forcing the exterior maps. The total $K$-dimension is at most $re\,2^b$. On the top module $Z$ the comparison is $z\mapsto a\phi(z)$, where $a=\det_{Z'} R$. Take successive products with copies twisted by $z\mapsto z^{4^j}$ for $0\le j<e$. These twists are $K$-linear, and field transport commutes with them. In the resulting map the multiplier is the tuple of norms of the $a_i$. Restrict to the fourth-power fixed subspace, based by the primitive idempotents. This gives $r$ lines permuted with the indicated multipliers. Its top $K$-exterior power has coefficient $\mathcal N(a)$ since signs vanish in $K$. This costs dimension at most $2^r$ for all powers together. Multiplying by the known $\delta^b$ gives the required determinant.

Binary products of based lines, repetitions and markings of vectors impose the prescribed values, with the known scalar factors of (1) and the lifted bases included. Every formula uses only polynomially many spaces and maps in the stated range, and the product relations are ordinary bounded-order tensors. This proves the theorem.

## 3. Moving factors and a linear anti-automorphism

The last $2^r$ step may instead use [Hidden blocks](HiddenBlocks.md) whenever its hypothesis holds on the permutation of the primitive central factors. In particular it suffices for these labels to admit an invariant tree of partitions in which fixing a bounded number of labels fixes each child of the given parent setwise, at every parent. The tree need not be known. For this application use the disjoint union of the nonzero vectors in the $r$ norm lines and their cyclic action by multiplication by a generator of $K^\times$. This is a system of torsors over the moving idempotents. Mark the labels and these vectors using based permutation spaces with diagonal copying and counit, with maps of their basis vectors to the corresponding idempotents and nonzero vectors. Copying and counit force permutations since their nonzero group-like vectors are precisely the basis vectors. Every old comparison lifts uniquely to these permutations. In the chosen line coordinates the sum of the cyclic shifts is exactly the exponent of $\mathcal N(a)$.

Now suppose a group has a transported $K$-linear anti-automorphism $\tau$ of $C$. This means $\alpha\tau=\tau'\alpha$ on that group. No involutivity is required. Write $\nu$ for the resulting automorphism of $Z$. There is a matrix $F\in\operatorname{GL}_d(Z)$ with
$$
             \tau(X)=F^{-1}\nu(X)^{\mathsf T}F .
$$
This follows by removing the center action and the transpose and using the matrix-unit argument of Section 2. It also gives $F$ by linear algebra. Use $F'$ at the second endpoint. Compatibility with $\alpha(X)=P\phi(X)P^{-1}$ implies
$$
        \nu'(P)^{\mathsf T}F'P=\lambda\phi(F),\qquad
        \lambda\in (Z')^\times.                               \tag{2}
$$
Indeed $\phi\nu=\nu'\phi$ and the two matrices in (2) before inserting $\lambda$ implement the same anti-automorphism, hence differ by a central unit.

Attach one free rank-one module over $Z$ as the target of the pairing
$$
                   (x,y)\longmapsto \nu(x)^{\mathsf T} F y
                         \qquad (x,y\in S).
$$
This is $K$-bilinear. Its values span the module and (2) says exactly that its comparison is $\lambda\phi$. The product norm of the determinant is unchanged by $\nu'$, since $\nu'$ is a $K$-algebra automorphism. Taking determinants and product norms gives
$$
      \ell^2=\delta^{2d}\mathcal N(\lambda)^d
            \frac{\mathcal N_Z(\det F)}{\mathcal N(\det F')}. \tag{3}
$$
The numerator uses the analogous norm at the source. In $K^\times$, $\ell=(\ell^2)^2$. Thus only the rank-one module may require the norm construction. If $3\mid d$, even that factor in (3) is one. In this case no bound on $r$ is needed for the natural role. All multiplicity roles also have zero weight then.

Linearity over $K$ is essential to this argument. An ordinary conjugate-linear Hermitian adjoint in place of $\tau$ would change one determinant norm to its inverse in (2).

## 4. A joint ratio on a second copy

Write $\rho_s$ for the action on $V_s$. Define the normal subgroup
$$
 D_A=\ker\left(A^\times\longrightarrow(K^\times)^k,\quad
       u\longmapsto\prod_s\det_K(\rho_s(u))^{w_s}\right).
$$
By the radical filtration the displayed character of $u$ is the product, over groups, of $\mathcal N_Z(\det u_C)^c$, using the residue $u_C\in C^\times$. Changes in different factors may cancel. Assume the bounds on $d,r$ of Section 1 **only where $c\ne0$**. The moving-label alternative for $r$ is available when applicable. This step imposes no bound on multiplicities.

**Relative-copy proposition.** One can impose by polynomial-size ordinary tensors that extra comparisons $\widetilde g_s$ on copies of the modules satisfy
$$
          \widetilde g_s=\rho'_s(u)g_s\quad\text{for one }u\in D_{A'}.
                                                               \tag{4}
$$
All such choices extend. In particular $\chi(\widetilde g)=\chi(g)$. Any further data on the extra spaces can now be imposed on those copies alone.

**Proof.** Take a second vector space $\widetilde A$ based as $A$ with right multiplication $\widetilde A\times A\to\widetilde A$. Its map must be $u\alpha$ for a unit $u$, by evaluating the intertwining equation at the identity in the first slot. The identity of the second copy is **not** marked. Invertible left multiplication in a finite dimensional unital algebra implies that the multiplier is a unit. Mark also $\widetilde A\times V_s\to\widetilde V_s$ by evaluation. This forces (4) for the same $u$ on all copies, so far unrestricted in $A'^\times$.

On the second copy the radical subspace is preserved and each group of matrix factors on the quotient maps to its counterpart. For each group with $c\ne0$ introduce the two natural modules with actions $C\times S\to S$ and $\widetilde C\times S\to\widetilde S$ given by the same matrices. The first map on $S$ can be any lift $H$ of the algebra change. Evaluating the second action at the identity forces the map on $\widetilde S$ to be $u_C H$. Consequently
$$
            \frac{\det_K(u_C H)}{\det_K H}
                    =\mathcal N(\det u_C).
$$
The two center changes, including all basis factors, cancel. Use the two rank-$d$ determinant tests of Section 2, multiply their ratios with weights $c$, and set the result equal to the all-ones vector. This imposes exactly (4). $\square$

For example, transport a product of fields on an auxiliary copy to the target product by $\widetilde g$. Whenever its field ranks and label counts admit the test of [Reading the last determinant with a product of finite fields](FieldProducts.md), one can evaluate the determinant on that copy. If several modules are involved, the tests on the copies need only recover their specified joint character. For arbitrary marks the exact condition is that the ordinary comparison transports their $D_A$-orbit to the target $D_{A'}$-orbit, since $\alpha(D_A)=D_{A'}$.

### A fixed representative for a descent

Suppose the target is the coefficient conjugate and the original comparison is a descent. Compose the comparison with coordinate conjugation to get conjugate-linear involutions $s$ on the direct sum of the modules and $\sigma$ on $A$, with $s\rho(a)s^{-1}=\rho(\sigma(a))$. For a tuple of endomorphisms the orbit condition is equivalent to having a member of the orbit fixed by $s$. The same holds for a family of operator labels $R(z)$ where $s$ is required to act by a prescribed involution $\theta$ on the labels, meaning $sR(z)s^{-1}=R(\theta z)$ on the chosen representative. For instance $\theta$ can be the prescribed conjugate-linear involution of a product of odd-degree fields. The fixed-representative assertion assumes this specified action. The orbit test itself also works with unnamed subalgebras.

Here are details of the argument, extending [Selecting square-zero markings from a whole orbit, §3](../SquareZeroDeterminants/Selection.md). Write $D=D_A$. If the orbit is preserved, some $\rho(u)s$, $u\in D$, has the desired action on the original labels. Set $\beta=\operatorname{Int}(u)\sigma$ on $A$ and $b=u\sigma(u)\in D$. Then $\beta(b)=b$ and $\rho(b)$ commutes with every label. First arrange $b=1$. Write $b=b_o b_2$ as its odd and two-primary parts, both powers of $b$. Take a power $c_o$ of $b_o$ with $c_o^2=b_o^{-1}$. For $z=b_2-1$ nilpotent, find $c_2\in1+zK[z]$ with $c_2\beta(c_2)b_2=1$. Starting at $c_2=1$, if the error is $E\in z^j K[z]$ it is $\beta$-fixed. Multiply $c_2$ by $1+\omega E$ with $\omega+\bar\omega=1$. This raises the error order by at least one, since $\beta$ is involutive on $K[z]$. Now $c_o,c_2\in D$, the latter by unipotence. Replacing $u$ by $c_o c_2 u$ gives $u\sigma(u)=1$ without changing the action on the labels.

Solve $\sigma(v)=vu$ with $v\in A^\times$. On the semisimple quotient solve on exchanged factors by choosing the identity on one and using the equation on the other. On a fixed factor, $\sigma$ is conjugation by a semilinear map $T$ whose field part is an involution extending conjugation on $K$. Its square is scalar fixed by the involution, so rescale by norm surjectivity to make $T^2=1$. Both $T$ and $u_i T$ are involutions. Each has a basis of fixed vectors over the factor field, since $x+Tx$ and $\omega x+\bar\omega Tx$ are fixed and span a space containing $x$, and similarly for $u_iT$. Thus $Tv_i=v_i u_i T$ has an invertible solution. Lift the quotient solution arbitrarily to $a\in A$. The conjugate-linear map $F(x)=\sigma(x)u^{-1}$ squares to one, so $v=\omega a+\bar\omega F(a)$ is fixed by $F$ with the chosen residue and is invertible.

Finally the character of $\sigma(v)$ is the conjugate of the character of $v$ by the module intertwining equations, and also equals that character since $u\in D$. The only fixed element of $K^\times$ is one. Thus $v\in D$ without imposing separate norm conditions on individual residues. From $s\rho(v)=\rho(v)\rho(u)s$ the representative conjugated by $\rho(v)$ has the required action of $s$. The reverse implication follows by conjugating back.

## 5. Examples and a further cancellation

**A large common natural module.** For $A=M_d(K)$ use $V_1=K^d$ and $V_2=K^d\otimes K^2$ with the natural action on the first index. Test $\det g_1\det g_2$ with arbitrary additional tensor data. The natural weight is $1+2=0$. Even if $3\nmid d$, only ranks one and two remain. The first map itself serves as a lift of $\alpha$, and the entire product in model coordinates is the $d$-th power of the determinant on the second multiplicity space.

**A large active natural module.** Let $d$ be any positive multiple of three. On $V=K^d$ take the full matrix algebra and mark the transpose anti-automorphism. Even though the natural weight is one, (3) gives $\det g=1$ for every comparison in identical standard models. The same calculation works with different forms, moving matrix factors and nontrivial field extensions.

**Sharing a large multiplicity.** Take two natural modules $S_1=K^{d_1}, S_2=K^{d_2}$ and $V_i=S_i\otimes T$ with $T=K^m$. Suppose $3\mid m$ and $d_1\equiv d_2\ne0\pmod 3$. On each $V_i$ mark the natural matrix algebra. Also mark the subspace
$$
          \operatorname{Hom}(S_1,S_2)\otimes I_T
                         \subseteq \operatorname{Hom}(V_1,V_2).
$$
All dimensions may grow. Consider $\det g_1/\det g_2$. Treated separately, both multiplicity ranks are active. In model coordinates $g_i=P_i\otimes Q_i$, and the image of the marked subspace has second tensor factor $Q_2 Q_1^{-1}$. Consequently $Q_2$ is a scalar multiple of $Q_1$. Their determinants agree since $3\mid m$. The natural factors contribute powers $m$ and the common multiplicity determinant contributes exponent $d_1-d_2$. The ratio is therefore one, up to the known endpoint basis changes. The argument does not require the original system to mark the individual elements of the rectangular matrix space.

These criteria rely on algebra or orbit data that are supplied or extracted while retaining the required comparisons. They do not furnish such data uniformly for every input.
