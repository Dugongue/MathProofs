[Proof guide](README.md)

# Universal schemes with every proper pencil fixed

## The result

Let $`K`$ be any field. Order the outputs $`f_1,\ldots,f_b`$ of an algebraic branching program of size $`s`$, with $`b\ge1`$, on variables $`x_1,\ldots,x_n`$. Write $`J_j=(f_1,\ldots,f_j)`$, including $`J_0=0`$. There is an affine-linear closed embedding into triples of square matrices

```math
 x\longmapsto (A,B,C),\qquad r=O(s+1),
```

of side $`r`$ with the following properties.

1. Every triple is concise. The matrix $`A`$ is upper unitriangular and $`C`$ is constant. The determinant of $`aA+dB+cC`$ as a ternary form is fixed. For **every** fixed proper subspace of the coefficient space of $`(a,d,c)`$, the restricted matrix family is equivalent to the restriction of one constant triple by left and right matrices of determinant one polynomial in $`x`$. This holds after every field extension. The changes may depend on the subspace, and use no reparametrization of it.
2. The full family is contained in a chain of $`b+1`$ possible orbits under simultaneous invertible left and right operations. There are nested reduced orbit closures whose scheme-theoretic inverse images are exactly the ideals $`J_0,\ldots,J_b`$. The orbit closures are smooth along the part of each closure met by the family.
3. The reduced border rank and border cactus rank cones at threshold $`r`$ both pull back to $`J_b`$. Both ambient varieties are smooth at every solution. Both geometric ranks are $`r`$ on the common zero set and $`r+1`$ elsewhere.
4. For the family, the functor of embedded finite locally free Segre schemes of length $`r`$ spanning the tensor is represented by the solution scheme itself. The abstract spanning scheme over this base is constant. It is nonreduced even over an algebraic closure.

Consequently every finite nested chain of closed subschemes of affine space occurs by slicing these orbit closures with a single affine space. Indeed, give their increasing ideals finite lists of generators and concatenate the lists, retaining earlier equations at each stage. Each polynomial has a finite path presentation, by making separate paths for its monomials. The side bound concerns the size of such a presentation. For one affine scheme specified by an arbitrary division-free circuit one may instead introduce a variable for each gate, adjoining its defining linear or quadratic equation and requiring the designated outputs to vanish. Elimination in gate order gives inverse coordinate ring maps. The equations then have a path presentation linear in the circuit description, counting wires and inputs. This last step changes the embedding of the scheme.

The orbit action fixes the three slice labels throughout. A pencil here means the restriction in the three-dimensional factor, with the two matrix factors unchanged. The comparison is with a fixed model, even for systems with no rational solution.

## The construction

The branching program is an acyclic directed graph, with affine-linear edge labels, one source, and $`b`$ output vertices, allowing repetitions. The polynomial at a vertex is the sum of the products of labels along paths from the source to that vertex. The empty path has weight one. Count vertices, edges, names of variables and outputs, and written label terms in $`s`$.

Take consecutive blocks $`S,U,T`$ of sizes $`2,u,m`$, with $`m=b+1`$. The first basis vector $`e`$ of $`S`$ is a fresh source, joined by a unit edge to the old source. The second basis vector is isolated. Put the original graph in $`U`$ in topological order, and include in $`U`$ a private isolated edge labelled $`x_i`$ for each variable. Pad $`U`$ with isolated vertices so $`u\ge2`$. The vertices of $`T`$ are isolated. Write $`W`$ for the strictly upper triangular matrix of edge labels, summing parallel labels. Put

```math
 A=I-W,\qquad L=A^{-1}=I+W+\cdots+W^{r-1},
 \qquad C=P=\operatorname{diag}(I_2,0,0).
```

Thus $`LP=P`$. The private entries give an affine-linear left inverse to the parameter map. Let $`N_j`$ denote the size $`j`$ nilpotent shift with ones on the superdiagonal. Set

```math
 D_S=N_2,\qquad D_T=I_m+N_m,\qquad
 D_U=\text{a companion matrix of } z^u-z+1,\qquad
 D=\operatorname{diag}(D_S,D_U,D_T).
```

The three characteristic polynomials are pairwise coprime in all characteristics. Each block is cyclic, hence so is $`D`$ by the Chinese remainder theorem. Let $`H`$ be supported on $`U\times T`$, with column one zero and column $`j+1`$ the standard vector at output vertex $`j`$. Define

```math
 B=AD+H.
```

All entries are affine-linear. In $`X=LB=D+LH`$ the extra block in position $`S,T`$ is $`eF`$ for $`F=(0,f_1,\ldots,f_b)`$, by path multiplication. The only other extra block is in position $`U,T`$.

Take $`M`$ supported on these same two blocks, solving

```math
 D_i M_{iT}-M_{iT}D_T=-(LH)_{iT}\qquad (i=S,U).
```

These linear operators are invertible over $`K`$. Indeed an intertwiner is killed on the left by the characteristic polynomial of $`D_T`$ evaluated at $`D_i`$, an invertible matrix by coprimality. In particular $`M_{ST}=eF D_T^{-1}`$. All entries are polynomial. Put $`R=I+M`$, so $`R^{-1}=I-M`$. Since any product of two such off-diagonal blocks vanishes, the simultaneous operations $`Z\mapsto R^{-1}LZR`$ give

```math
 (I,D,P+E),\qquad E_{ST}=e g,\qquad
 g=F D_T^{-1},\quad g_1=0,
```

with all other blocks of $`E`$ zero. These changes have determinant one on both sides. The first $`j+1`$ coordinates of $`g`$ generate $`J_j`$ because $`D_T^{-1}`$ is upper unitriangular. The three normalized matrices are independent, as one sees first from the nonscalar $`T`$ block of $`D`$ and then from $`P`$. The identity gives full matrix flattening ranks. Block triangularity gives the fixed determinant form.

## Every proper restriction

It suffices to work on a plane over any extension field. Only the $`S,T`$ block needs to be cleared. Write $`l=a+c`$, $`h=a+d`$. On this plane the diagonal blocks at $`S,T`$ are

```math
 L_S=l I_2+d N_2,\qquad L_T=h I_m+d N_m .
```

Use $`E`$ below for its $`2`$ by $`m`$ block. We seek constant-in-the-pencil matrices $`V,Z`$ with polynomial parameter entries satisfying

```math
 L_S V+ Z L_T=cE=(l-h+d)E.
```

Right and left block shears with off-diagonal blocks $`-V,-Z`$ then remove the error. Their cross term is zero since the lower left block is zero.

If $`l,h`$ are independent, write $`d=\alpha l+\beta h`$. The operator on pairs $`(V,Z)`$ giving the two coefficients is the identity plus

```math
 (V,Z)\longmapsto(\alpha Q,\beta Q),\qquad Q=N_2 V+Z N_m.
```

On the next iteration $`Q`$ becomes $`\alpha N_2 Q+\beta Q N_m`$. Left and right multiplication commute and are nilpotent, so this operator is nilpotent by the binomial formula. The finite geometric inverse gives a solution.

If $`l=\lambda h`$ with $`h`$ nonzero on the plane, $`h,d`$ are independent since $`l,h,d`$ are coordinates on the full space. The equations become

```math
 \lambda V+Z=(\lambda-1)E,\qquad N_2 V+Z N_m=E.
```

When $`\lambda=0`$ take $`Z=-E`$ and choose the second row of $`V`$ to give $`N_2V=E+E N_m`$. When $`\lambda\ne0`$ take $`V`$ supported in its first row with

```math
 \lambda V N_m=(\lambda-1)E N_m-E
```

and use the first equation for $`Z`$. The right side has first column zero, which is precisely the condition for this row shift to be solvable. Finally, if $`h=0`$, take $`V=E`$ and $`Z N_m=E`$. Here $`N_2E=0`$. This exhausts all planes. Both shears have determinant one. Any smaller linear subspace is contained in a plane.

## Orbit closures and their exact ideals

Use the open chart where $`A`$ is invertible and $`X=A^{-1}B`$ is cyclic. Its coordinates are $`(A,X,Y)`$ with $`Y=A^{-1}C`$. After normalization the action on $`(X,Y)`$ is simultaneous conjugation. At $`X=D`$ the remaining group is the unit group of $`K[D]`$, since any commuting matrix is determined by its value on a cyclic vector. By coprimality the units on the three blocks are independent. On $`S`$ they send $`e`$ to a nonzero scalar multiple of itself, and the right action on $`g`$ is by invertible polynomials in $`N_m`$.

Identify rows with $`K[t]/t^m`$ by sending the first standard row to $`1`$ and right multiplication by $`N_m`$ to multiplication by $`t`$. Nonzero rows are classified under these units by their first nonzero position. For $`0\le j\le b`$ let $`V_j`$ be the subspace with the first $`j+1`$ coordinates zero. For $`j<b`$ the complement $`V_j\setminus V_{j+1}`$ is one orbit of rows, dense in $`V_j`$ geometrically. For $`j=b`$ take the zero row. Use these representatives in $`(I,D,P+E)`$ to define the successive full orbits, and take reduced geometric closures.

Here is a local description that also proves smoothness and determines the scheme structures. At a cyclic matrix $`X`$, choose a fixed vector $`v`$ such that the frame $`[v,Xv,\ldots,X^{r-1}v]`$ is invertible on a neighborhood. On this open set matrices with characteristic polynomial that of $`D`$ are parametrized by the invertible frames with first column $`v`$. In one direction use the indicated frame and in the other conjugate the fixed companion matrix by it. These maps are regular inverses by Cayley–Hamilton. Using a fixed cyclic frame at $`D`$ identifies $`X`$ regularly with $`D`$. In the corresponding coordinates for $`Y`$, each orbit closure on this chart is the product of the free invertible $`A`$, the frame space and the affine space $`P+eV_j`$ in the indicated block notation. Indeed the orbit itself gives the dense row stratum, and any other identification differs by the centralizer, preserving each stratum. The characteristic polynomial is fixed on the closure within the chart. The product description thus gives the reduced closure and is smooth. These charts cover the relevant points geometrically.

The entire affine family already has a polynomial normalization to $`X=D`$. Pulling back the row equations gives $`J_j`$ scheme-theoretically. More explicitly, a parameter-dependent group operation and its inverse preserve membership in a reduced invariant closed subvariety over every base algebra, because the group times that subvariety is geometrically reduced over the algebraic closure and the action preserves its points. Thus the normalization computes the same pullback ideals. For descent one may choose a cyclic vector for $`D`$ over $`K`$ itself and use the chart above. Local equations defined there over $`K`$ can be cleared of denominators on that open set, with an additional factor of its defining function to vanish on the complement. Alternatively the chart computation gives equality of ideal sheaves by faithful flatness over $`K`$.

## Border ranks on the cyclic chart

All geometric closures below are reduced. Border cactus rank uses the closure of spans of finite Segre schemes. On the chart just used, both rank cones at threshold $`r`$ are defined scheme-theoretically by $`[X,Y]=0`$.

For necessity over an algebraic closure, restrict each of the three coordinate line bundles to a finite Segre scheme with coordinate algebra $`D'`$ of dimension at most $`r`$. They are trivial since the algebra is a product of Artinian local rings. A point of the affine span is a functional on the image of the restriction of linear forms, extended to a functional $`\eta`$ on $`D'`$. Its entries are $`\eta(u_i a v_j),\eta(u_i d v_j),\eta(u_i c v_j)`$ for the three first-factor sections $`a,d,c`$ and the matrix-factor sections $`u_i,v_j`$. The first matrix factors through $`D'`$. If invertible, the length is $`r`$, both lists are bases, $`a`$ is a unit, and the normalized matrices represent multiplication by $`d/a,c/a`$ in the $`v_j`$ basis. They commute. This passes to closure on the open chart, and the same factorization bounds every slice rank by the spanning length, even before taking limits.

For sufficiency, a commuting $`Y`$ is a polynomial of degree below $`r`$ in the cyclic $`X`$. Keep that polynomial and vary $`X`$ to a simple-spectrum matrix along a line. The discriminant is nonzero at the chosen endpoint over the algebraic closure. Simultaneous diagonalization on a dense open subset gives border rank at most $`r`$ at the original point. The commutation scheme on the cyclic chart is smooth. Indeed over each cyclic-frame open the $`r`$ coefficients of that polynomial are recovered from $`Yv`$ by the inverse frame. The equalities $`YX^iv=X^iYv`$ prove the inverse description over arbitrary rings there. Hence the commuting equations define the reduced cones on the chart. The argument works over every characteristic.

In the displayed normal form the only commutator block is $`-e g D_T=-e F`$. This gives the exact ideal $`J_b`$ for both cones over $`K`$ and after extension. Outside the solution set the extra row in the third slice adds at most one to geometric border rank by adding a single simple tensor to a degeneration. The commutator excludes the smaller threshold for both cones. On the solution set the invertible first slice gives the matching lower bound.

## The unique spanning scheme over the entire base

For clarity the incidence functor used here takes a commutative $`K`$-algebra $`R_0`$, a parameter in $`R_0^n`$, and a closed finite locally free subscheme of the relative Segre of length $`r`$ for which the given tensor belongs to its scheme-theoretic linear span. One may require the tensor functional on linear forms to factor locally through restriction to the scheme. In this setting the same answer results if one only asks for annihilation of the kernel of restriction after every base change, as shown next.

Localize $`R_0`$ at any prime. The coordinate algebra $`D'`$ of the scheme is now semilocal, so each invertible module is free of rank one. Indeed one can choose generators in all residue fields simultaneously by the Chinese remainder theorem and apply Nakayama's lemma. To justify the span convention even for the kernel condition, note that annihilating a kernel over a ring need not persist after passing to its residue field. Accordingly in the kernel formulation require the condition after **every** base change. In particular the first slice is invertible on the residue field, so the preceding field argument gives bases $`u_i,v_j`$ and a unit $`a`$ there. They lift to bases and a unit locally. Restriction of the linear forms is then surjective, since the $`u_i a v_j`$ span $`D'`$ (expand $`1`$ in the $`v_j`$ basis). Thus a functional $`\eta`$ exists, and either convention now gives the same condition.

Normalize the triple to $`(I,D,P+E)`$ over the base. The same multiplication calculation shows $`E=0`$ since commutation forces $`F=0`$. Conversely suppose $`F=0`$. Put

```math
 \chi(z)=z^2(z^u-z+1)(z-1)^m,\qquad
 \mathcal A=R_0[z]/(\chi).
```

Via a fixed cyclic vector identify the matrix module with $`\mathcal A`$, with $`D`$ multiplication by $`z`$. Let $`p(z)`$ represent the projector $`P`$ by the Chinese remainder theorem. In any spanning scheme as above the element $`d/a`$ induces $`D`$, and the powers through degree $`r-1`$ are a basis of $`D'`$. Indeed applying them to the algebra element corresponding to the cyclic vector gives a basis, so multiplication by that element is surjective and it is a unit. Cayley–Hamilton now identifies $`D'`$ canonically with $`\mathcal A`$ by $`z\mapsto d/a`$, and $`c/a=p(z)`$.

Here are the remaining two projective maps, including existence and uniqueness. Take $`v_j`$ to be the images of the standard basis under the fixed module identification. They form a basis. Any other such intertwining basis differs by multiplication by one unit of $`\mathcal A`$, which has no effect on projective coordinates. Let $`\eta_0`$ extract the coefficient of $`z^{r-1}`$ in the standard remainder. Its multiplication pairing is perfect, since the Gram matrix in powers of $`z`$ has zeros before the antidiagonal and ones on it. Choose $`u_i`$ dual to $`v_j`$ for this pairing. With first coordinates $`(1,z,p(z))`$ this gives the required tensor by the multiplication formula. The resulting map is a closed immersion since the first projection already embeds the finite scheme in the affine chart with coordinate $`z`$ and graph coordinate $`p(z)`$, and the scheme is proper over the base. Conversely any functional giving the identity first slice, after absorbing $`a`$ in the trivialization, has perfect multiplication pairing. Such a functional is $`\eta_0`$ multiplied in its argument by a unit, by perfection. Its dual basis changes by a common unit as well. Thus the embedded scheme is unique. All descriptions glue by uniqueness and commute with base change. The parameter ring representing the incidence functor is exactly $`K[x]/J_b`$.

## Why the nonreduced witness matters

There is a contrasting rigidity statement for a split diagonal model $`(I,D_0,P_0)`$ with distinct diagonal entries $`\lambda_i`$ of $`D_0`$ and diagonal entries $`\mu_i`$ of $`P_0`$. Suppose every pencil of $`(I,X,Y)`$ is strictly equivalent to the corresponding pencil of this model. The first two slices let us set $`X=D_0`$ by conjugation. On the plane $`a+\lambda_i d+\mu_i c=0`$ the model has a common right kernel. The matrix $`D_0-\lambda_i I`$ forces this kernel in the new pencil to be the $`i`$th coordinate line. Consequently $`(Y-\mu_i I)e_i=0`$ for every $`i`$. This proves full equivalence. In the universal pencil construction the two distinguished Jordan blocks permit off-diagonal errors which all the separate pencil operations can remove.

## Related work

The commutator method originates in Strassen, [Rank and optimal computation of generic tensors](https://doi.org/10.1016/0024-3795%2883%2980041-X). For other matrix approaches see [Landsberg and Michałek](https://arxiv.org/abs/1504.03732), [Koiran](https://arxiv.org/abs/2006.02374) and [Jelisiejew, Landsberg and Pal](https://arxiv.org/abs/2205.05713). Related scheme universality in different formats appears in Ganz on [unit tensor orbit closures](https://hexagonmath.org/2612.02199v1), [five slices](https://hexagonmath.org/2612.05634v1) and [cubic border rank](https://hexagonmath.org/2612.06199v1). The fixed restrictions above refer to matrix pencils. They impose no equivalence between the full triples at different strata.
