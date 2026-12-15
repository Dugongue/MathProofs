# Three arbitrary modules reduce to one free tensor

Let $R$ be a finite commutative local ring with maximal ideal $\mathfrak m$ and residue field $k$ of order $q$. Given two elements

$$
t\in M_1\otimes_R M_2\otimes_R M_3,\qquad
t'\in M'_1\otimes_R M'_2\otimes_R M'_3,
$$

a witness is a triple of module isomorphisms sending $t$ to $t'$. The modes are ordered. We count triples, including those acting identically on the particular tensor.

**Theorem.** One ordinary free three-tensor comparison over the same ring suffices for decision, witness recovery and exact counting, with polynomial bit overhead. The local ring may be fixed, given by its tables, or given as $\mathbb Z/p^e\mathbb Z$ with $p,e$ supplied and the full bit length of $p^e$ charged to the input. Section 5 extends the single comparison to nonzero finite commutative rings given by tables. Modules are given by explicit presentations and tensors by lifts to generators. For prime-power rings with matching generator counts, the sum of the three output dimensions is $O((1+\sum_i d_i)^2)$, where $d_i=\dim_k M_i/\mathfrak m M_i$.

In the terminology of [Grochow, Qiao, Stange and Sun](https://arxiv.org/abs/2611.00735), this gives $\mathsf{3TI}_R=\mathsf{3FTI}_R$ for each fixed nonzero finite commutative ring, using Section 5 for products. The converse inclusion uses free modules as particular modules. The reduction leaves the complexity of the free problem itself open.

The main difficulty is that passing to scalar forms on dual modules can lose the tensor. Over $\mathbb Z/p^2\mathbb Z$ even the nonzero generating tensor of three copies of $R/pR$ evaluates to zero on every triple of functionals. We keep a free lift of the tensor, encode its ambiguity by three independent matrix blocks, then remove submodule constraints one at a time. The second step generalizes the [one-module construction](Free.md) by retaining every other constraint throughout cancellation.

## 1. Encoding the ambiguity of a lift

Write $V_i=R^{d_i}$ and choose minimal surjections $V_i\to M_i$ with kernels $K_i$. Choose primed data in the same way. Reject if corresponding $d_i$ differ. The covers induce isomorphisms modulo $\mathfrak m$, since lifts of a basis generate by Nakayama's lemma. Every isomorphism $M_i\to M'_i$ lifts to exactly $|K'_i|^{d_i}$ isomorphisms $A_i:V_i\to V'_i$. Each basis image can be lifted independently, and every resulting matrix is invertible modulo $\mathfrak m$, hence invertible. It carries $K_i$ onto $K'_i$.

Choose any lift $T$ of $t$ to $V_1\otimes V_2\otimes V_3$. The kernel of the tensor quotient map is

$$
J=\sum_{i=1}^3 K_i\otimes V_j\otimes V_\ell,
\qquad \{i,j,\ell\}=\{1,2,3\}.
$$

Here and below put each tensor factor in its original position. The formula follows by imposing the three lists of relations successively, or by the universal property of the tensor product. The two other factors are free, so each individual summand embeds. Their sum can have overlaps.

For each position put $U_i=V_j\otimes V_\ell$, $Z_i=U_i^*$ and $W_i=V_i\oplus Z_i$. Let $E_i\in Z_i\otimes U_i$ correspond to the identity on $U_i$. Form the free tensor

$$
Y=T+E_1+E_2+E_3\in W_1\otimes W_2\otimes W_3.
$$

In each $W_i$ mark the two labelled submodules $V_i$ and $K_i\oplus Z_i$. A marked witness must carry each label onto its primed counterpart. This forces and is forced by block matrices

$$
F_i=\begin{pmatrix}A_i&B_i\\0&D_i\end{pmatrix},
\qquad A_iK_i=K'_i,\qquad B_i:Z_i\to K'_i,
$$

with invertible diagonal blocks. Indeed the intersection of the two marks is $K_i$.

Projecting the tensor equality to the component with just one $Z'_i$ forces

$$
D_i=((A_j\otimes A_\ell)^{-1})^*.
$$

This is the natural transformation rule for the identity tensor. No term has two auxiliary factors. The remaining component is precisely

$$
T'-(A_1\otimes A_2\otimes A_3)T
=\sum_i(B_i\otimes A_j\otimes A_\ell)E_i.
$$

For fixed $A_i$ each term on the right identifies its space of $B_i$ bijectively with $K'_i\otimes U'_i$, since $U_i$ is free and $A_j\otimes A_\ell$ is invertible. Thus the right side ranges over exactly $J'$. This proves both directions of the reduction to marked tensors. Every original witness has exactly

$$
P_0=\left(\prod_i |K'_i|^{d_i}\right)
\frac{\prod_i |K'_i|^{d_jd_\ell}}{|J'|}
$$

marked witnesses above it. The denominator counts the image of the sum, so overlaps introduce no overcount. Solving a linear system constructs the $B_i$. In the other direction, take the upper left blocks and descend.

## 2. Removing one mark without losing the others

Consider a free tensor on $A,B,C$ of ranks $a,b,c$ with arbitrary finite lists of labelled submodules in each mode. We remove one label $H\le C$. Let $h_1,\ldots,h_d$ be minimal generators of $H$, obtained by lifting a basis of $H/\mathfrak mH$. Reject unequal minimal generator counts on the two sides. A zero label can simply be discarded.

Contract at $x\in C^*$ to get a matrix $S(x):B^*\to A$. With the third isomorphism $F:C\to C'$ fixed, write $g=(F^{-1})^*:C^*\to (C')^*$. The other matrices $P:A\to A'$ and $Q:B\to B'$ must satisfy

$$
P S(x)=S'(g x)(Q^{-1})^*
$$

for every $x$. This is a strict isomorphism of diagrams with arrows indexed by a basis of $C^*$.

To keep track of the labels precisely, write the diagram spaces as $L=B^*$ and $A$. A morphism is a pair $(u:L\to L',v:A\to A')$ commuting with the arrows. Require $v$ to send each marked submodule of $A$ into the corresponding one of $A'$. For each mark $H_B\le L^*=B$ require $u^* H'_B\subseteq H_B$. These conditions are linear and closed under composition. Requiring the inverse to be a morphism gives exactly the desired two-sided label equalities. All marks still on $C$ other than the selected one are imposed directly on $F$.

Use the one-row family $D(x)=(x(h_1),\ldots,x(h_d))$ with all row and column marks zero. There is a strict isomorphism $D\simeq D'\circ g$ exactly when $FH=H'$. Indeed the two lists represent generators of $H$ and $F^{-1}H'$ under the free bidual identification. Equivalent lists generate the same module. Conversely two minimal lists for that module are related by an invertible matrix because their images are bases modulo its own $\mathfrak m$-multiple.

The endomorphisms of $D$ have a scalar $s$ on the row and a matrix $V$ on the column with $D(x)V=sD(x)$. Minimality gives $V\equiv sI\bmod\mathfrak m$. Thus the nonunits form an ideal and reduction of $s$ gives residue field $k$. An idempotent is therefore zero or one. The same holds for $D'\circ g$.

Put $m=1+\min(a,\lfloor b/d\rfloor)$ and replace $S$ by the single array with family

$$
S\oplus D^{\oplus m}.
$$

Extend all row and column marks by zero on the added coordinates. Delete the selected label on $C$. Carry out the corresponding operation on the primed side.

**Why every new witness preserves the deleted mark.** Write $E=D'\circ g$ and $S_g'=S'\circ g$. Suppose $D$ and $E$ are inequivalent. Any composite $D\to E\to D$ is a nonunit. Otherwise it yields a split embedding, whose nonzero idempotent on $E$ must be the identity. In an isomorphism $S\oplus D^m\to S_g'\oplus E^m$ followed by its inverse, the contribution from $E^m$ to the $D^m$ diagonal block thus has all entries in the nonunit ideal of $\operatorname{End}(D)$. The contribution through $S_g'$ is the identity minus that matrix, hence invertible. Indeed on both diagram spaces it is the identity modulo $\mathfrak m$, and the marks on $D^m$ are zero. Consequently $D^m$ splits into $S_g'$. Reducing both spaces modulo $\mathfrak m$ forces $m\le a$ and $md\le b$, contrary to the choice of $m$.

**Recovering the smaller comparison.** Identify $E$ with $D$ using the generator calculation. For an isomorphism $U:X\oplus D\to X'\oplus D$ with inverse $V$, use the lower right block as a pivot. If $U_{22}$ is a nonunit, postcompose by the lower triangular shear having identity diagonal and lower left entry $V_{21}$. The new pivot is

$$
U_{22}+V_{21}U_{12}=1+(1-V_{22})U_{22},
$$

a unit. Block elimination now gives the isomorphism $U_{11}-U_{12}U_{22}^{-1}U_{21}$ using the updated blocks. All operations are diagram morphisms respecting the remaining labels. Repetition cancels the $m$ copies. The converse extends any witness by direct sum.

## 3. Counting through a deletion

Use marked diagram Hom groups throughout, with the parameter $x$ fixed. Write $X_i=S\oplus D^i$. The residue of composition gives a bilinear pairing

$$
\operatorname{Hom}(X_i,D)\times\operatorname{Hom}(D,X_i)\longrightarrow k.
$$

It factors through the two modules modulo their own $\mathfrak m$-multiples. Let $r_i$ be its rank. A map $u:D\to X_i$ has a retraction exactly when its functional on the first factor is nonzero, since an invertible composite can be normalized to the identity. Hence the number of split embeddings is $|\operatorname{Hom}(D,X_i)|(1-q^{-r_i})$.

Every such embedding splits off a copy of $D$ in the marked category. Indeed the retraction supplies an idempotent on both spaces. Its image and kernel are finite projectives over a local ring, hence free. The row marks split under the idempotent and the column marks split under its dual, because both the idempotent and its complement preserve them. The summand identified with $D$ has zero marks by the morphism conditions on the embedding and retraction. The complement is isomorphic to $X_{i-1}$ by the pivot cancellation above. Therefore automorphisms act transitively on the split embeddings. Fixing the standard embedding leaves an arbitrary automorphism of $X_{i-1}$ and an arbitrary block $X_{i-1}\to D$. This gives the count multiplier

$$
P_H=\frac{|\operatorname{Aut} X_m|}{|\operatorname{Aut} S|}
=\prod_{i=1}^m |\operatorname{Hom}(D,X_i)|(1-q^{-r_i})
\,|\operatorname{Hom}(X_{i-1},D)|.
$$

For each fixed successful $F$, strict isomorphisms form a torsor under the source automorphism group. The successful $F$ are exactly the same before and after deletion, so this ratio also holds for the total counts without fixing $F$.

## 4. Assembly and costs

Apply the deletion six times, permuting the roles of the spaces as needed. For a final free count $C_{\rm free}$ the answer is

$$
C_{\rm free}/(P_0\prod_H P_H).
$$

Recover witnesses by reversing the deletions and then the construction in Section 1. Any early rejection can be represented by a fixed free no-instance, zero versus one in rank one. A zero free dimension gives the empty tensor, whose count is the product of the free group orders. For rank $r$ this order is $|\mathfrak m|^{r^2}\prod_{j=0}^{r-1}(q^r-q^j)$ by reduction modulo $\mathfrak m$.

The initial free ranks are $d_i+d_jd_\ell$. Each deletion gives ranks $a+m,b+md,c$, at most $2a+1,2b+d,c$. Over $\mathbb Z/p^e\mathbb Z$, $d\le c$ by Smith form. In general $d\le c\log_2 |R|$ by the order of $H$. Six steps therefore give the asserted size bounds.

All required submodule computations use linear equations, images and kernels. For table rings one may present the additive group by one generator for each element and all addition relations. Multiplication by fixed elements is then an explicit additive map. Enumerate nonunits to find $\mathfrak m$, compute module quotients and discard redundant generators by membership modulo $\mathfrak m$. For prime-power rings use modular equations directly. [Smith reduction with multipliers](https://doi.org/10.1137/0208040) computes generators, orders, lifts and projections. For Hom conditions introduce coefficients witnessing membership of each image in its specified submodule, then project the solution group to the actual maps before counting. Pairing ranks can be read from matrices on generating lists over $k$. All sizes have polynomial bit length.

## 5. Combining local factors into a single comparison

For a nonzero finite commutative ring given by tables, recursively split by nontrivial idempotents until each factor is local. Such idempotents can be found by enumeration, and a finite commutative ring is a product of local rings. Tensor products and witnesses separate componentwise, so the counts multiply. The local reductions may produce free arrays of different dimensions. In each mode take the largest of these dimensions and one, padding smaller arrays by zero slices.

To justify one padding step, permute the modes to put the new slice in the row direction. Work over one local factor. With the third isomorphism fixed as in Section 2, the new matrix family is the direct sum of the old family $X$ and the diagram $D_0$ with column space zero, row space $R$ and all arrows zero. Its endomorphism ring is $R$ and it is unchanged by any parameter substitution. Thus the same parameter isomorphisms succeed by the one-copy pivot cancellation of Section 2. A witness is recovered by that cancellation. The split-embedding argument of Section 3 applies verbatim with $D_0$ in place of $D$, since it needs only the local endomorphism ring with residue field $k$ and cancellation. In particular the count multiplier for one padding step is

$$
|\operatorname{Hom}(D_0,X\oplus D_0)|(1-q^{-r})
\,|\operatorname{Hom}(X,D_0)|,
$$

where $r$ is the composition pairing rank for $X\oplus D_0$ and $D_0$. This works even when an original dimension is zero. There are polynomially many padding steps.

Combine the resulting coefficients by the Chinese remainder theorem. The free modules now have matching ranks across all factors, so every tuple of local invertible matrices comes from a unique invertible matrix over the original ring. The single free count divided by all local reduction and padding multipliers gives the original count. Projecting a free witness to the factors, reversing their reductions and recombining the module maps recovers an original witness.


## 6. Prescribing all three output determinants

The same reduction can use one special-linear comparison. More generally choose any three units of the output ring as target determinants. After the free reduction pad once more in every mode by one zero slice. Compute the extra padding multipliers locally as in Section 5. Write $P$ for the product of all lift, deletion and padding multipliers, including these last steps, and $C$ for the original witness count.

The padded unrestricted count is $PC$. On the target array, independently scaling the final coordinate of each mode fixes the tensor. Postcomposition by these three invertible diagonal matrices gives a bijection between any two prescribed determinant fibers. Thus each fiber has size

$$
PC/|R^\times|^3.
$$

Consequently one prescribed count suffices to recover $C$, and every witness in that fiber can still be decoded. One can also extend an original witness and then normalize its three determinants by these same scalings. The unit count follows by multiplying the local values $|R|-|\mathfrak m|$ for the respective local rings. This changes the total dimension by three. The determinant constraints here concern only the resulting free comparison. No determinant on a general presented module has been assumed.
