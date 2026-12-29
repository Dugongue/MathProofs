# Cyclic tensor symmetry and exact outer automorphism groups

Fix a finite field $k$. All algebras are finite-dimensional unital associative $k$-algebras and all their isomorphisms are $k$-linear. Tensor isomorphism (TI) uses three ordered modes. For a concise tensor $T$ let $H(T)$ be its homogeneous comparison group, $N_i$ the subgroup fixing mode $i$ pointwise and
$$
             R(T)=H(T)/(N_1N_2N_3).
$$
The denominator consists of the inner changes from the three nuclei. See [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/1812.00275) for inner automorphisms of tensors, and [Grochow and Qiao](https://arxiv.org/abs/1907.00309) for the equivalence of tensor and algebra isomorphism. We address the **exact quotient of symmetries** and the ambiguity of a test with just one tensor. Related constructions are the three adjoint algebras in [Special linear tensor transport](../SpecialLinearTensorTransport/Operators.md) and the [matrix factor reduction](../TensorTransportAndGrowth/MatrixFactorTransport.md).

## Results

1. A concise bilinear map $T$ can be encoded in an algebra $A(T)$ with $\operatorname{Out}(A(T))\simeq R(T)$. Comparisons correspond bijectively after quotienting algebra isomorphisms by inner automorphisms and tensor isomorphisms by the product of the three mode kernels. A common dimension bound for the two inputs is used in the construction.
2. Ordinary TI is polynomial-time many-one equivalent to testing whether one trilinear form admits a cyclic permutation of its three modes with invertible linear changes. Even requiring the third power of the comparison to be the identity gives a TI-hard problem.
3. On a positive pair of concise tensors, the constructed form has residual group $R(T)^3$. The test requiring the third power to be inner, with comparisons taken modulo inner changes, has exactly $|R(T)|^2$ accepting words. In particular the reduction keeps track of the multiplicity that prevents a direct proof of unrestricted UP.

All arguments are mathematical. The constructions are polynomial in dense input length, including dimensions. We treat nonzero concise tensors first. For a bilinear map this means both input radicals vanish and the values span the output. Equivalently the trilinear form obtained by pairing the output with its dual is concise in each slot.

## 1. An associative algebra with the desired outer group

Write $T:U\times V\to W$. Introduce three diagonal rings $D_1,D_2,D_3$ by the following identities, imposed for all $u,v$. The superscript $\mathrm{op}$ means opposite multiplication.
$$
\begin{aligned}
D_1&=\{(a,c)\in\operatorname{End}(U)\times\operatorname{End}(W)
          \mid T(au,v)=cT(u,v)\},\\
D_2&=\{(b,d)\in\operatorname{End}(U)^{\mathrm{op}}\times\operatorname{End}(V)
          \mid T(bu,v)=T(u,dv)\},\\
D_3&=\{(e,f)\in\operatorname{End}(V)^{\mathrm{op}}\times\operatorname{End}(W)^{\mathrm{op}}
          \mid T(u,ev)=fT(u,v)\}.
\end{aligned}
$$

Form the upper triangular algebra
$$
                     C(T)=\begin{pmatrix}
                     D_1&U&W\\
                     0&D_2&V\\
                     0&0&D_3
                     \end{pmatrix}.
$$
Adjacent corners act in the displayed slots. In particular $ub=bu$ in vector notation for the right action on $U$, and likewise for the two other right actions. Multiplication $U\times V\to W$ is $T$. The corner actions are faithful by conciseness. The two actions on each off-diagonal space commute. For instance
$$
 T(abu,v)=cT(bu,v)=cT(u,dv)=T(au,dv)=T(bau,v).
$$
The analogous identity on $V$ follows by moving its two actions to $U$ and $W$, and on $W$ by evaluating on the spanning values $T(u,v)$. These commutations and the three defining identities give associativity by checking composable blocks.

An isomorphism preserving the three diagonal idempotents gives a tensor comparison on the three off-diagonal corners. Conversely every tensor comparison extends uniquely by conjugating the paired actions. The identities show that this maps the diagonal rings onto their counterparts, and faithfulness forces the extension. Inner automorphisms preserving all three idempotents are conjugations by block diagonal units, since a unit commuting with the three idempotents is block diagonal. Their restrictions are exactly the product of the three mode kernels. For example units of $D_2$ act by $(b^{-1},d,1)$ and give all comparisons fixing $W$. The other two assertions follow directly from the defining equations.

### Encoding the three idempotents without marks

Choose a common integer $L$ larger than the dimensions of all six diagonal rings in the pair and at least two, of polynomial size. Inflate the three rows and columns by multiplicities
$$
                 r_1=1,\quad r_2=L,\quad r_3=L^2.
$$
In each position use $r_i$ by $r_j$ matrices over the original block with the usual matrix product using the block multiplications. This is $A(T)$. Write $E_{i,ab}$ for the scalar matrix units in diagonal block $i$ and $P_i=\sum_a E_{i,aa}$.

The radical consists of the strictly upper blocks together with the diagonal radicals. Indeed that ideal is nilpotent by triangularity and the quotient is semisimple. Each simple factor in the quotient belonging to corner $i$ has matrix size over its center in $[r_i,r_i L)$, since before inflation its size was at least one and less than $L$. Thus every algebra isomorphism matches the three sums of central idempotents $\bar P_i$ in the radical quotients.

We claim that after a target inner change an arbitrary algebra isomorphism carries all matrix units to the corresponding ones. In each simple factor, the two systems of $r_i$ matrix units on its natural space are conjugate. Their first idempotents have the same rank by equality of the ranks within each system, and a basis in the first summand can be transported to every other summand by the matrix units. Perform these conjugations in the quotient and lift the resulting unit, which is possible by nilpotence. The images $F_{i,ab}$ now agree with $E'_{i,ab}$ modulo the target radical. The element
$$
                      z=\sum_{i,a} E'_{i,a1}F_{i,1a}
$$
is one modulo the radical and satisfies $zF_{i,bc}=E'_{i,bc}z$ by the matrix unit identities. Conjugation by $z$ completes the claim.

The corner at $\sum_i E_{i,11}$ is the original triangular algebra. Restriction identifies matrix-unit-preserving isomorphisms with the diagonal-idempotent-preserving isomorphisms of this corner, since multiplication on the left and right by matrix units recovers every entry. Two such normalized maps differ by an inner automorphism precisely when they differ on the corner by diagonal unit conjugation. In fact the unit must centralize all target matrix units, hence is diagonal with one repeated unit in each diagonal block, and conversely. This proves the bijection of classes and the asserted group isomorphism, with compatibility under composition because entrywise extension respects composition.

## 2. A distinguished short mode

For an algebra $A$ use the tensor of the map
$$
               B(A): A\times A^2\longrightarrow A^2,
               \qquad (x,y)\longmapsto xy,
$$
with componentwise left multiplication on the two copies. This is concise by the identity, and its trilinear form has dimensions $(s,2s,2s)$ for $s=\dim A$.

A comparison $(a,b,c)$ to $B(A')$ satisfies $c L_x=L_{a(x)} b$, with $L_x$ simultaneous left multiplication. Put $u=a(1)$. Then $c=L_u b$, so $u$ is a unit, and
$$
                 b L_x b^{-1}=L_{\phi(x)},\qquad
                 \phi(x)=u^{-1}a(x).
$$
Faithfulness makes $\phi$ a unital algebra isomorphism. Conversely an algebra isomorphism gives a comparison by acting on all entries. The passage to $\phi$ respects composition by the formula for conjugation by $b$.

For self-comparisons fixing the first or second mode this gives the identity automorphism. For those fixing the third, $b=L_{u^{-1}}$ gives conjugation by $u^{-1}$, and every such inner automorphism occurs. If $\phi$ is the identity, first remove the comparison $(L_u,1,L_u)$, interpreting the first map on one copy. What remains fixes the first mode. Thus
$$
                   R(B(A))\simeq \operatorname{Out}(A).
$$
Here and below fixing the output of a bilinear map and fixing its dual slot pointwise are equivalent.

### Separating summands intrinsically

For a trilinear form its centroid consists of triples of endomorphisms giving the same value whichever one of the three is inserted. On $B(A)$ in bilinear notation these equations read
$$
                    h(x)y=xj(y)=l(xy).
$$
Taking $x=1$ gives $j=l=L_{h(1)}$. The equations then give $h(x)=xh(1)=h(1)x$. Thus the centroid is the center of $A$, with the output action dualized in the trilinear version.

On a direct sum of concise forms, the centroid splits componentwise. For instance if the first input is in one summand and the other two in a different summand, moving the operator to the second slot gives zero. Conciseness kills the corresponding off-diagonal block in the first slot. The other slots follow in the same way. Primitive idempotents of the product of the centers therefore specify intrinsic summands, permuted under comparison with dimensions transported according to the role permutation. On $B(A)$ each such idempotent corresponds to a nonzero central factor $A_0$ of $A$, with mode sizes $(s_0,2s_0,2s_0)$, $s_0=\dim A_0$. In particular a unique shortest mode is intrinsic on each summand even when the entire tensor has equal mode dimensions.

## 3. One cyclic comparison

Let $\rho$ move the first mode to the second, the second to the third and the third to the first. Write $B_0=B(A(T))$, $B_1=B(A(T'))$, and $B_2=B_0$, now as trilinear forms. Form
$$
                  Z=B_0\oplus \rho B_1\oplus \rho^2 B_2 .
$$
All these operations are polynomial in the input sizes. In a positive instance the mode dimensions of $Z$ are equal. If they differ we can output a fixed negative instance instead.

A cyclic symmetry consists of three invertible maps from each mode to the next that preserve the form with this rearrangement. Equivalently this is an ordinary comparison to a prescribed cyclic rearrangement of $Z$. Each entire displayed summand is recognizable as the sum of the centroid factors with its designated shortest slot. So a cyclic symmetry induces ordinary comparisons from $B_i$ to $B_{i+1}$ after undoing the slot names, with indices modulo three. Conversely any three such comparisons give a cyclic symmetry. They exist exactly when $T$ and $T'$ are isomorphic. One can take arbitrary first and second comparisons and choose the third to invert their composite. This gives the identity as the third power. The unrestricted cycle test itself reduces to ordinary TI by taking the rearranged form as second input.

For nonconcise inputs first compare formats and contraction ranks, then quotient the contraction kernels in all slots. Comparisons descend and lift as in [Canonical cosets for two commuting unit groups](CommutingUnits.md). The zero case is immediate. A fixed negative instance of equal mode dimensions is the trilinear form $x_1(y_1z_1+y_2z_2)$ in dimension two per mode, by its unequal contraction ranks. A one-dimensional product gives a fixed positive instance.

## 4. Exact number of normalized witnesses

The shortest-slot distinction gives
$$
 H(Z)=\prod_i H(B_i),\qquad R(Z)=\prod_i R(B_i)
$$
with slots renamed. For the second equality each fixed-slot kernel is the product of the corresponding kernels on the summands, and taking the product over all three slots gives all inner changes independently.

On any concise form with equal mode dimensions, guess a cyclic comparison, require it to be the representative modulo inner changes from [the commuting unit groups theorem](CommutingUnits.md), and require its cube to be inner. This is a deterministic polynomial-time check of a proposed word. Cyclic symmetries normalize the product of the three kernels by permuting them, so the last condition depends only on the class. On $Z$, the three comparisons between consecutive summands are taken independently modulo inner changes. The cube is inner exactly when the product of the three classes around the cycle is the identity. This can be checked at one summand because the other products are conjugate to it. There are $|R(T)|$ choices for each of the first two classes, by transport of the source group on a positive pair. The third is forced. The number of accepting words is therefore $|R(T)|^2$. On a negative pair there are none.

In particular the existence problem with the inner-cube requirement is in NP and TI-hard. The reduction does not prove that an arbitrary cyclic symmetry can always be changed to have inner cube. The promise of having one on every positive is guaranteed on the constructed family. Existence and uniqueness are separate issues even there.
