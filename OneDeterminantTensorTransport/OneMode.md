# One determinant on one mode is enough

**Informal theorem.** Fix a finite field $k$ of order $q>2$ and put $m=q-1$. Prescribed simultaneous determinants for ordinary three-tensor transport are equivalent under deterministic polynomial-time Turing reductions to the following decision problem on an explicit family of matrix pencils. Ask for determinant one **only on the space indexing the matrices**, with both other changes of basis unrestricted.

In that family the label dimension is divisible by $m$, the tensors are concise, and the ordered subspaces used below are recoverable intrinsically. After removing repeated elementary summands the data consist of an identity and operators with every product of three nonidentity generators zero. The requested label determinant can even be restricted to a promise that it has prime-power order on every transporter. In the hard direction the number of decision queries is bounded solely in terms of $q$.

This is a reduction between decision problems. It supplies no ordinary TI oracle for the one-mode determinant condition.

## 1. Encoding a product of determinants

Represent the input as a bilinear map $A:X\times Y\to Z$. The transporter equation is
$$
 hA(x,y)=B(fx,gy).
$$
If the input was expressed with three natural tensor actions, dualize the first two modes and negate their exponents accordingly. Fix any integer weights $a,b,c$. We construct two ordinary matrix pencils for which the set of determinants on the label space equals exactly
$$
 \{(\det f)^a(\det g)^b(\det h)^c:(f,g,h)\text{ transports }A\text{ to }B\}.
$$
No solution is required in advance.

Let $M=k\oplus Y\oplus Z$ and use the following endomorphisms of $M$, each zero on the unmentioned summands.
$$
 L_x:Y\to Z,\quad u\mapsto A(x,u),\qquad
 J_y:k\to Y,\quad u\mapsto uy,\qquad
 K_z:k\to Z,\quad u\mapsto uz.
$$
The only possibly nonzero products among these generators are
$$
 L_xJ_y=K_{A(x,y)}.
$$
The map $z\mapsto K_z$ is injective, including when the original tensor is degenerate.

Take positive integers $r_X,r_Y,r_Z$ in $[1,m]$ representing $a,b,c$ modulo $m$. Choose $r_0\in[1,m]$ so that the dimension of
$$
 V=k^{\oplus r_0}\oplus X^{\oplus r_X}\oplus Y^{\oplus r_Y}\oplus Z^{\oplus r_Z}
$$
is divisible by $m$. Use only the first copy of each type for the data pencil
$$
 D_A(v)=sI_M+L_x+J_y+K_z
$$
where $s,x,y,z$ are its four first-copy coordinates. Require a label map to preserve each summand separately and the graph of the identity from the first copy of each type to every other copy of that type. These are subspaces of $V$. Consequently such a label map is exactly a repetition of $\lambda,F,G,H$ on the four types, with $\lambda\in k^\times$. Section 2 removes these requirements as external markings.

If $P D_A(v) Q^{-1}=D_B(\phi v)$, the identity slice gives $P=\lambda Q$. Thus conjugation by $Q$ takes each generator to its target counterpart at the normalized label
$$
 f=\lambda^{-1} F,\qquad g=\lambda^{-1}G,\qquad h=\lambda^{-1} H .
$$
Preservation of $L_xJ_y=K_{A(x,y)}$ implies $B(fx,gy)=hA(x,y)$. Conversely given any such transporter, take $Q=\operatorname{diag}(1,g,h)$ and $P=\lambda Q$. These realize all the required conjugations for $F=\lambda f,G=\lambda g,H=\lambda h$. In particular every input transporter works. Finally
$$
 \det\phi=\lambda^{\dim V}(\det f)^{r_X}(\det g)^{r_Y}(\det h)^{r_Z}
 =(\det f)^a(\det g)^b(\det h)^c .
$$
This is where the extra scalar copies are needed. Without the divisibility condition a free scalar could change the answer.

## 2. Removing the markings without changing any label determinant

Assume positive mode dimensions, the zero-dimensional cases being immediate. List the distinct subspaces just specified as $U_1,\ldots,U_s$ in fixed order. Each is proper. For any proper subspace $U$ use a pencil
$$
 E_U(v):k\to V/U,\qquad t\mapsto t(v\bmod U).
$$
Take the direct sum in the matrix input and output spaces with common label $v$,
$$
 T_A(v)= D_A(v)\ \oplus\ \bigoplus_{i=1}^s E_{U_i}(v)^{\oplus i(\dim M+1)}.
$$
Do the same for $B$. All label restrictions are now removed.

Here is the cancellation argument. For fixed label coordinates a pencil is a representation of the quiver with two vertices and $\dim V$ parallel arrows. An endomorphism of $E_U$ is scalar on the input, and the images of the arrows span the output, forcing that same scalar on the output. It is indecomposable, and two such pencils are isomorphic exactly for identical kernels $U$. Finite-dimensional representations have unique indecomposable multiplicities. For completeness, existence follows by splitting until indecomposable. An endomorphism of an indecomposable is invertible or nilpotent by the stabilized kernel-image decomposition. Its endomorphism ring is local, since for a nonunit $a$ every $ba$ is a nonunit, hence nilpotent, and $1-ba$ is invertible. Comparing two decompositions, the identity of a summand is the sum of its composites through the summands on the other side. At least one composite is a unit by locality, so the corresponding projection gives an isomorphism onto that summand by indecomposability. Replacing the latter by the former preserves the direct sum since this projection is invertible. Pass to the quotient and continue.

The data part contributes at most $\dim M$ copies of any elementary type. Consequently the intervals $[i(\dim M+1),i(\dim M+1)+\dim M]$ distinguish all the marked types. Under a label change the arrows are recombined invertibly, so the kernels move along the label map and the multiplicities are preserved. Every transporter must therefore match each marked subspace. Cancelling the specified multiplicities now gives precisely the data comparison for that same label map. Conversely a data comparison respecting the marks extends by the induced quotient maps on the elementary summands. Any mixing of isomorphic copies is harmless since only the label determinant is measured.

These subspaces can also be read by linear algebra over finite algebras. Compute the algebra of simultaneous endomorphisms of the arrows. Split into primitive idempotents using a semisimple section and diagonal matrix units. A primitive corner modulo its radical is a division ring, so the corresponding summand is indecomposable. Recognize elementary summands by one-dimensional input and spanning output images, and read off their kernels. For the algorithms see [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495) for finite-field structure calculations. Alternatively, intrinsic matching already follows from the preceding uniqueness argument without computing a decomposition.

There is no unused label direction, since the individual summands among the $U_i$ have trivial common intersection. The data part has an identity slice. Each elementary part has trivial common input kernel and spanning image on the output. Taking the direct sum preserves these two facts, so the resulting three-tensor is concise. All dimensions are polynomial in the original input, with only a field-dependent constant number of distinct marks.

## 3. Why scalar queries suffice and how many are needed

Identify multiplicative determinants with $K=(\mathbb Z/m)^3$ as in [the determinant calculation](Charges.md). The actual set of triples is empty or a translate $y_0+H$ of the determinant subgroup of the automorphisms. For any desired triple $y$, first postcompose the target by explicit diagonal maps with determinant logs $-y$, in the chosen convention. The new set is the old one translated by $-y$. For a character $\chi:K\to\mathbb Z/m$, its coefficients give the weights of Section 1.

If the translated set contains zero, every character image contains zero. Conversely if it is nonempty and excludes zero, some prime-primary cyclic quotient of $K/H$ detects $y_0-y$. Embed that cyclic quotient into $\mathbb Z/m$ and compose with the quotient map. The resulting character has prime-power order, and its image on the translated set omits zero. The empty set also fails every test. This proves the reduction by asking the one-mode question for all prime-power characters. Each resulting label determinant belongs to the corresponding prime-power subgroup of $k^\times$.

There is no need to distinguish generators of the same cyclic character subgroup, as unit powers give the same zero test. In fact one may use just the primitive rows modulo each $\ell^e\Vert m$, up to unit multiple, embedded by multiplication by $m/\ell^e$. Every nonzero row over that prime-power ring is a scalar multiple of a primitive one by dividing out the common $\ell$-power. Failure of the multiple implies failure of the primitive test. Thus it suffices to ask
$$
 \sum_{\ell^e\Vert m} \ell^{2(e-1)}(\ell^2+\ell+1)
$$
queries per prescribed triple. Indeed the number of primitive triples is $\ell^{3e}-\ell^{3(e-1)}$, and the unit action is free with orbit size $\ell^e-\ell^{e-1}$.

Conversely a one-mode query is a disjunction of at most $m^2$ simultaneous prescribed-triple queries on that tensor. Each prescribed query is one ordinary special-linear decision after a diagonal target change. This proves equivalence for fixed fields. For $q=2$ the determinant condition disappears.

## 4. Exact optimality for a specified method

The preceding number of characters is minimal for the following task. Choose a fixed list of characters on $K$, learn the entire projected subset under each, and decide whether **an arbitrary affine subgroup** of $K$ contains zero. The same worst-case lower bound holds for adaptive choices. The statement concerns all affine subgroups as abstract inputs.

Run the method on the full group $K$. For each maximal cyclic subgroup of the dual of a primary part generated by a primitive character $\chi$ of order $\ell^e$, compare the full group to a coset of $\ker\chi$ on which $\chi$ has a nonzero value of order $\ell$. For any queried character $\psi$, its projected coset is the full $\psi(K)$ exactly when the translating element belongs to $\ker\chi+\ker\psi$. Equivalently all characters in $\langle\chi\rangle\cap\langle\psi\rangle$ vanish on that element, by finite group duality. If the intersection is proper in $\langle\chi\rangle$, every such character is divisible by $\ell$ within that group, so it does vanish. Therefore the transcript can differ only when the primary component of $\psi$ generates $\langle\chi\rangle$.

If queries are restricted to prime-power order, each query covers just one such subgroup at most. This proves the sum bound for that restriction. For arbitrary characters, a single query covers at most one subgroup per prime, and the exact optimum is instead the **maximum** of the displayed summands. For sufficiency combine the primitive rows across primes by the Chinese remainder theorem, repeating rows as needed to equalize list lengths. Each primary projection is read from the joint cyclic image. Even a joint zero test suffices since the image of an affine subgroup is the product of its primary projections. These arguments also apply to the corresponding yes/no queries.

No lower bound on unrestricted TI reductions follows. The affine comparison class used for optimality could contain cosets absent from a particular tensor family. The next note supplies a realization in an explicit regime.
