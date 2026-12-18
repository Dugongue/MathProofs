# Removing a determinant test in hidden local algebras with scalar-adjoint cores

*Research note with an informal proof*

Fix $k=\mathbb F_q$, $q>2$, and $m=q-1$. We construct a recognizable class of commutative local algebras in arbitrary bases with radical cube zero. On this class oriented and ordinary algebra comparison are both polynomial-time many-one equivalent to unrestricted ordinary tensor isomorphism. Every algebra automorphism has determinant one, while the tensor recovered from the multiplication table has all three pair adjoint algebras scalar. The reverse decision uses only a basis calculation and one ordinary comparison. The recognizable class is a restriction on the **input of the oriented problem**.

## 1. Hiding a matrix action by passing to relations

Start with a nonzero concise tensor $C$ whose three side lengths are divisible by $m$ and whose pair adjoints are scalar. Recall that the $XY$ adjoints solve $T(ux,y,z)=T(x,vy,z)$, with ordinary multiplication at the first end and opposite multiplication at the second. Perform the following step on an edge, written $XY$ with opposite mode $Z$.

First replace $X,Y$ by $m$ row copies each, using the tensor $\sum_{j=1}^m C(x_j,y_j,z)$. This is single-edge amplification. Its $XY$ adjoint algebra is $M_m(k)$ and the others are scalar. Indeed the adjoint equations in each pair of rows for $XY$ are exactly the old equations. On an incident edge involving $Z$, the off-diagonal row blocks vanish by testing different rows and concision, and the diagonal equations have the same map on $Z$.

Now write $X,Y$ for the enlarged spaces and $L\subset X^*\otimes Y^*$ for the span of the slices along $Z$. Replace the form by the trilinear tensor on $X^*,Y^*,R$ defined by evaluation of
$$
 R=\ker(X\otimes Y\longrightarrow Z^*)=L^\perp .
$$
This operation, called castling, is involutive up to the natural dual identifications and computed basis changes. It replaces the product by the quotient $X^*\otimes Y^*\to (X^*\otimes Y^*)/L=R^*$. An invertible comparison with maps $F,G,H$ induces the maps $F^{-\mathsf T},G^{-\mathsf T},(F\otimes G)|_R$. Conversely the first two maps recover the original map on the quotient $Z^*$ and hence $H$. In particular comparison sets are in bijection.

In the row bases, $L$ consists of block diagonal matrices with the same block on every diagonal. No nonzero one has rank one. Thus the new form is concise, including in the two dual modes. Its new $XY$ adjoints satisfy
$$
 (u\otimes1-1\otimes v)(X^*\otimes Y^*)\subseteq L .
$$
On an input supported in equal rows $i,i$, the result is supported on row or column $i$. An element of $L$ with this support vanishes because $m\ge2$. It follows that $u,v$ preserve the individual rows and are scalar there with the same scalar on corresponding rows. Testing different rows makes the scalars equal. For the other two adjoints, an endomorphism of one dual mode must preserve $L$ by its action on that factor alone, and this is sufficient since the map on the quotient is forced. This is exactly the old incident adjoint condition after transposition. Hence all three pair algebras are scalar again.

## 2. What survives in the determinants

Single-edge amplification raises both endpoint determinants to the $m$-th power for repeated maps. Any additional comparison can be normalized to such a map by a row unit. In fact conjugation carries the full $M_m(k)$ row systems to each other. Any two matrix unit systems there are conjugate by taking bases of the first row and transporting through matrix units. A correcting row unit acts on the endpoints by mutually inverse dual matrices repeated as many times as the original endpoint dimensions, both multiples of $m$. Its determinants are one. Thus the two endpoint determinants are one in model bases and the opposite determinant is unchanged.

For castling let $s$ be the determinant of a basis of $R$ followed by lifts of the standard basis of $Z^*$ in $X\otimes Y$, and $s'$ its target analogue. The block determinant on that exact sequence gives the transfer
$$
 (a,b,c)\longmapsto
 \big(a^{-1},b^{-1},(s/s')a^{\dim Y} b^{\dim X}c\big).
$$
All new side lengths stay divisible by $m$. For automorphisms the opposite determinant survives and the other two remain one. Between different inputs the opposite value is multiplied only by a known ratio. Since $R$ has positive dimension, rescale its first basis vector to set $s=1$ in the forward construction.

Apply the step first on $XZ$ and then on $XY$. The first step leaves only the $Y$ determinant, which the second step kills. Every pair of equivalent outputs in these normalized bases therefore has just the determinant triple $(1,1,1)$. The largest side grows by at most a fixed field constant times the fourth power of the initial largest side. The step preserves ordinary comparison in both directions by row normalization and castling.

Recognition reverses the two steps. Undo each castling by taking the annihilator and check concision and the expected pair algebras. Extract the full size-$m$ row action and its first row, as in *Cancelling matrix multiplication in tensor isomorphism with determinant constraints*. One may use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) to find matrix units. Check the recovered scalar pair conditions, dimension divisibility and the entire row identity at each step. At the end reapply the construction, recording the explicit basis maps to the given input. To make these maps, each row extraction already supplies a model-to-input map. Each annihilator step supplies the double-dual identification by solving for the original slice coordinates. Propagate interim basis changes by repeating on rows and restricting tensor products to kernels. Any successful reconstruction certifies membership, and any output passes since row choices are conjugate. For inputs in hidden bases with reconstruction matrices $B_i,B'_i$ from the normalized outputs, every possible comparison has triple $(\det B'_i/\det B_i)_i$.

Ordinary hardness of the starting class follows from two previous constructions. Trim an arbitrary ordinary pair to its concise quotients. Amplify all three edges by $m$, which preserves and reflects ordinary comparison by matrix cancellation and makes all dimensions multiples of $m$. Then use *A decision reduction through tensors with exponentially large symmetry degree*. Its seven-position construction has scalar pair adjoints and its side dimensions are the old dimensions plus a common multiple of $m$. Ordinary comparison is preserved and reflected. Zero and incompatible cases may be handled directly. This argument uses no promise that the original pair had small adjoints.

## 3. Recovering the local presentation from its multiplication table

Apply [the local construction](LocalOrientation.md) to the two-step outputs, with two left and two right indices and the indicated dimension padding. Fix the ordering left, right, extra. For a deterministic convention use a fixed $B$ large enough for $4+m-1$ distinct numbers congruent to $-1$ modulo $m$ in $[B,2B)$ and take the first such numbers. Choose the least admissible $h_t$ above $2B$. Thus all size lists are bounded in terms of $q$. Here we prove that this final layer can also be reversed in hidden bases.

Compute $U=J/J^2$, $W=J^2$, and the product $\beta$. For each candidate size list use the [bounded-degree rank test](MultiplicationLoci.md) of §4 there with threshold $\max d_t$. It recovers every $C_t$ by its rank and the zero vector. Require the dimensions, direct sums and induced products described in §3 of the local construction. In particular recover $C_0=\sum C_t$, $E=\operatorname{ann}_U C_0$, the spaces $D_t$ in $U/E$, and $X,Y$ in $E/C_0$. Recover the concise core $X\times Y\to EE$ and check the size rules. The number of extra indices is forced by the rank list, since the distinct ranks occur exactly on the corresponding nonzero auxiliary spaces below $2B$ in a genuine model. Use the common threshold $2B-1$ if testing the list before its length is known. The minor argument there still applies since $h_t>2B$ and each core side has at least two attachments.

The following linear lifting procedure avoids assuming that arbitrary lifts display the model.

* Choose arbitrary sections of $X,Y$ into $E$ and of the $D_t$ into $U$. For the $D_t$ sections allow corrections in $E/C_0$. Impose zero products of distinct $D_t,D_u$ modulo $EE+UC_0$. This is linear since $EE$ is discarded.
* In a genuine model these constraints determine the corrections modulo $C_0$ uniquely. Projecting the difference of two solutions onto $D_u\otimes L_u$ forces the $L_u$ component of every other correction to vanish. There are at least two attachments to each core side. Thus each corrected section differs from the true one only in $C_0$.
* Now allow $C_0$ corrections on all the $D_t,X,Y$ sections. Impose the zero products required in the model, including internal $D_t$ products. These equations are linear since $C_0 C_0=0$. They are feasible on a true output by the preceding uniqueness. Take the resulting products as bases of the required product blocks and verify independence, spanning and the complete multiplication table. Arbitrary lifts through $J^2$ are harmless.

Failures reject. Success produces an explicit model-to-input basis map. The recovered core is well defined up to the three independent changes of basis because its two input spaces and product space are intrinsic. Apply the recognition of §2 to it. These tests are deterministic polynomial time at fixed field.

## 4. Final decision

On normalized cores all comparisons have triple $(1,1,1)$. The local algebra determinant formula makes every comparison of the resulting normalized algebra models have determinant one as well. Given hidden copies, compose the core reconstruction maps through the local construction, taking the paired auxiliary maps to be identity in the chosen bases. Combine with the model maps of §3. If $B,B'$ are the two resulting algebra basis maps, a comparison of the actual inputs can have only determinant $\det B'/\det B$. Reject a wrong prescribed value. Otherwise compare the recovered starting cores by one ordinary TI instance. Equivalently, for ordinary algebra comparison omit the ratio test. Incompatible candidate shapes reject. A fixed negative ordinary pair implements rejection in a many-one reduction.

The forward reductions above establish ordinary TI hardness even for oriented comparison of these normalized models. The reverse uses only input-dependent frame recovery. It cannot decide an arbitrary oriented input by first applying the two-step construction, because that construction erases the very determinant distinctions of an unrestricted starting pair.
