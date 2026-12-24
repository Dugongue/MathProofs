# Exact visibility on every subspace with all stacks maximal

**Theorem 4.** In a coefficient space $`Z`$ over an algebraically closed field, specify finitely many distinct label subspaces $`D`$ of dimension at least three. Put an independent finite quiver of fixed dimensions at each. There is one split affine-linear family of matrices in which the following hold simultaneously.

* Every nonzero direction is onto, every observation stack has maximal possible rank, and all independent pencils are equivalent.
* For **each** $`H\subseteq Z`$, the data seen on $`H`$ are exactly the factors indexed by $`D\subseteq H`$. Even after arbitrary invertible mixing on $`H`$, equivalence is precisely independent isomorphism of these factors. Degeneration is precisely their componentwise degeneration.
* Reduced reference orbit closures pull back to the exact sum of the extended visible orbit ideals. For finite unions one gets the ideal of the union of the corresponding products before substitution. Near corresponding points, the singularities agree with those of the product of visible closures up to smooth factors.

Comparisons of input data are at the same $`H`$. In fact the auxiliary systems identify which $`H`$ of dimension at least three was used. Observations on different $`H`$ need not be isomorphic even if they see the same labels.

We construct an inner system with **fixed** coefficients and apply [Theorem 3](Envelope.md). Transpose at the end to use surjective matrices. No choice after seeing $`H`$ enters the family.

## Encoding a quiver

Use separate source and sink spaces of the dimension at each vertex tied by an identity. For $`e:u\to v`$ add a new source and sink of the dimension at $`u`$, tie the old source of $`u`$ and the new source both to the new sink, and put the arrow from the new source to the old sink of $`v`$. All positions are distinct even for loops and parallel arrows. Use a diagonal matrix $`X`$ with a different scalar on every space, even across labels. Use $`Y`$ with the indicated ties and arrows and zeros elsewhere. Auxiliary isolated vertices may be added to avoid zero sizes.

The class of $`X`$ is closed by its squarefree annihilating polynomial and upper bounds for the ranks of the spectral idempotents, whose sum of ranks is fixed. Locally projected coordinate bases give regular conjugating sections. The remaining changes on $`Y`$ are independent vertex changes. On the open of invertible ties, moving bases on each tie tree splits off general linear factors, leaving the original quiver. These chart descriptions apply to orbit closures by density and products, so isomorphism, ideals and local products transfer.

Choose three linear forms on $`Z`$ independent on each $`D`$. On $`D`$ let them be the first three coordinates. If the pair acts on $`S`$, put $`U=S\oplus S`$ and take the stack $`A:S\to D^*\otimes U`$ with arrows
```math
 A_1(v)=(v,0),\quad A_2(v)=(0,v),\quad A_3(v)=(Xv,Yv),\quad A_i=0\quad(i>3).
```
The first two together are an isomorphism from $`S^2`$ to $`U`$. Undoing this isomorphism separates a free frame and leaves exactly the pair problem.

## A relation of exact support

Set $`P_D=(D^*\otimes U)/A(S)`$ and write $`N_D:U\to D\otimes P_D`$ for the map $`u\mapsto(\xi\mapsto[\xi\otimes u])`$. Every nonzero $`N_D(u)`$ is injective as a map on $`D^*`$: no nonzero stacked $`A(v)`$ is a simple tensor by the first two inclusions. Thus its coefficient support, the image in $`D`$ by contracting the second factor, is all of $`D`$. The contractions in the other direction of all these relations span $`P_D`$.

Let $`P=\bigoplus P_D`$ and let $`W`$ be the annihilator in $`Z^*\otimes P^*`$ of $`R=\bigoplus R_D`$ with $`R_D=N_D(U)`$, using $`D\subseteq Z`$. The inner system $`Q`$ evaluates $`W`$ on $`Z`$ with target $`P^*`$. On restricting to $`H`$ the annihilator of the stack image becomes
```math
 R_H=R\cap(H\otimes P)=\bigoplus_{D\subseteq H}R_D .
```
Projection to each target summand proves the equality. In particular the extra columns on directions outside each label are free.

For fixed affine coordinates, work per label. Extend its coordinate forms by lifts to $`Z`$ and add a basis of the annihilator of $`D`$. In $`P_D`$ eliminate the first half of slot one by subtracting $`A(v)`$ for its value $`v`$. Write $`N_i:U\to P_D`$ for the quotient inclusions. Only $`N_1`$ depends on the pair and does so affinely. The condition for a column $`(w_i)`$ is $`\sum N_i^*w_i=0`$. Solve for the slot-two part of $`w_2`$ since $`N_2`$ is a coordinate inclusion. The coefficients of the slot-three part of $`w_1`$ in this solution display the transposed pair, giving an affine left inverse. The other directions supply unconstrained columns.

When $`D`$ is invisible the restricted stack of this block is a polynomially trivial surjection. Indeed choose $`\xi\in H^\perp`$ nonzero on $`D`$. The concatenation of $`A`$ with the inclusion $`u\mapsto \xi|_D\otimes u`$ has a constant full-rank minor. If one of the first two coordinates of $`\xi|_D`$ is nonzero, take a minor from the first two slots, whose combined columns are independent there. Otherwise use the first half of the first slot and one later nonzero slot. Complete by constant coordinate columns. In the quotient this gives a polynomial free complement to evaluation of $`N_D`$ at $`\xi`$. One can correct arbitrary lifts of observed columns along $`\xi`$, keeping the residual kernel variables free. This gives a polynomial frame and inverse, also over nonreduced coefficient rings.

## Recovering the factors

With fixed coefficients, choose a minimal visible $`E`$ under inclusion. Then $`R_H\cap(E\otimes P)=R_E`$. Its contractions recover $`P_E`$. Quotient by $`P_E`$, project $`R_H`$, and repeat. All these ranks are constant on the model family and on each corresponding orbit. In each successive chart on the reduced closure the larger minors vanish by density and the needed lower ranks hold on opens. Thus all recovered spaces and local frames are regular near the model points. For an individual recovered relation space choose a domain frame, contract to its target and take the kernel of the quotient $`D^*\otimes U\to P_D`$. This recovers $`A(S)`$ and then the pair and quiver.

For precision, an injection $`L\to M^d`$ together with a quotient map $`M^d\to K`$ having that kernel is locally a free choice of a quotient frame over the injections and a kernel frame over the surjections. Pivot minors give both trivializations. Corresponding orbits have identical inverse images and so do their reduced closures. Passing from the observed stack to its image similarly discards only a surjection frame on the rank chart. These arguments give smooth factors and equality of ideals under the changes of presentation. For background see [reflection functors](https://klein.mit.edu/~etingof/reprbook.pdf).

All recovery on the inner models uses the prescribed, fixed $`E`$ and constant-rank operations commuting with base change, including nonreduced tests. Equations of the recovered product closure therefore hold on the scheme inverse image of the observed closure. Conversely independent changes lift to the frames and the hidden factors are unrestricted, so vanishing on the visible product orbits gives vanishing on their reduced closures. This proves the two ideal inclusions, also for finite unions.

## Why the local product survives nested labels

For two distinct labels consider $`g:P_D\to P_E`$ with $`(1\otimes g)R_D\subseteq R_E`$. If $`E\not\subset D`$, exact support forces zero, since contracting $`R_D`$ spans $`P_D`$. If $`E\subsetneq D`$, the induced map $`f:U_D\to U_E`$ must satisfy
```math
 f A_D(z)= A_E(z)\psi \qquad(z\in E)
```
for some $`\psi:S_D\to S_E`$. Indeed on generators $`g`$ sends $`[\xi\otimes u]`$ to $`[\xi|_E\otimes f(u)]`$, so this is exactly descent through the source relations. The common three forms imply $`f=\operatorname{diag}(\psi,\psi)`$ and $`\psi X_D=X_E\psi`$. Disjoint spectra force zero.

Straighten the recovered $`P_E`$ for a minimal $`E`$ and split $`P=P_E\oplus P'`$. Write $`R'`$ for the projected remaining relations. All lifts with kernel $`R_E`$ are graphs from $`R'`$ to $`(H\otimes P_E)/R_E`$. On the actual orbit the possible graphs are precisely the image of
```math
 \operatorname{Hom}(P',P_E)\longrightarrow
 \operatorname{Hom}\big(R',(H\otimes P_E)/R_E\big),
 \quad L\longmapsto (1\otimes L)|_{R'}\bmod R_E .
```
These are exactly the target splitting changes. By the preceding cross-map calculation the kernel consists only of free choices on unused target directions, with constant dimension. The image is therefore a vector bundle near the models on the product of the two reduced closures, by the same rank chart argument. Its total space is closed in these graph coordinates and the part over the product of the orbits is dense. Iteration gives the asserted smooth product. For an empty visible list the stack is a fixed surjection up to equivalence.

Apply Theorem 3 to $`Q`$. It preserves this strict problem under full coefficient mixing on every $`H`$ of dimension at least three. The remaining observations are constant on their open line and pencil orbits. This proves Theorem 4. In this argument the possibly varying ranks of the **inner** stacks never appear as ranks of the final stacks.
