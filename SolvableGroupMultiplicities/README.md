# Canonization of solvable groups by multiplicities outside the Frattini subgroup

Let $G$ be a finite solvable group given by its Cayley table, $n=|G|$. We give a deterministic canonization with a multiplicity-sensitive exponent. The parameter counts repeated copies of one simple module at one elementary abelian layer, after removing the part of that layer already in the Frattini subgroup. It allows the primes, dimensions of the simples, numbers of distinct simples, and the number and total ranks of the layers to grow.

The construction uses projective presentations to encode the extension class and the entire coefficient module by a single subspace. It works even when the elementary abelian layer is neither complemented nor contained in the Frattini subgroup.

## 1. Statement

Take an isomorphism-invariant series
$$
 G=G_0\ge G_1\ge\cdots\ge G_t=1
$$
normal throughout, with nontrivial elementary abelian factors. One deterministic choice is to use the derived series and refine each abelian section by its primary subgroups in increasing prime order and the successive power subgroups in each primary part. Use the preimages of those steps, retaining all later primary parts until their turn. Other polynomial-time invariant choices are permitted.

At layer $i$ write
$$
 Q=G/G_i,\qquad Y=G/G_{i+1},\qquad V=G_i/G_{i+1},\qquad
 M=V/(V\cap\Phi(Y)).
$$
Here $V$ is elementary abelian of characteristic $p=p_i$, viewed by conjugation as a left module for $A=\mathbb F_p Q$. The Frattini subgroup $\Phi(Y)$ is the intersection of maximal proper subgroups of $Y$. The module $M$ is semisimple as verified below. We may use just the two-step flag $0\le M$, or any flag of submodules of $M$ determined equivariantly from the **whole group** in polynomial time. In the latter case the comparison at this stage is required to preserve that flag. Every actual group isomorphism satisfies these requirements.

For each successive flag quotient and each simple $S$ there let $d$ be the multiplicity of $S$ in that quotient and $u=|\operatorname{End}_A(S)|$. Retain a pair $(u,d)$ for each positive multiplicity, separately for all layers and steps. Put
$$
 b=\max(\{1\}\cup\{d\}),\qquad
 \mathcal B=\prod_{(u,d)}\prod_{j=1}^d\frac{u^j-1}{u-1}.
$$
An empty product is one. The factors in $\mathcal B$ are counts of complete flags.

**Theorem 1.** A canonical group table, an isomorphism to it and generators of the full automorphism group can be obtained deterministically in time
$$
 \mathcal B\, n^{O(1)}
 \ \le\ n^{(b-1)/2+O(1)} .
$$
The polynomial exponent is absolute for the stated default series and flags, with the cost of any additional intrinsic flag rule added separately. Thus bounded multiplicity gives polynomial time without a bounded order or bounded exponent assumption on the group. With no multiplicity restrictions the formula gives $n^{(\log_2 n)/2+O(1)}$.

We first prove the result for fully flagged input and then remove auxiliary flags. We use [the projective relation module for Frattini kernels](../FrattiniKernelOrbits/README.md) and [canonization under solvable linear actions](../SolvableLinearActions/README.md). The argument below explains how to keep a polynomial common multiple of the relevant element orders even through a long sequence of different characteristics.

## 2. A projective presentation with an extra summand

Fix $Q,p$ for one layer and use the notation $A$ above. Put $J=\operatorname{rad} A$. Let $I$ be the augmentation ideal. Choose a projective cover
$$
 \rho:P\longrightarrow I,\qquad R=\ker\rho\subseteq JP .
$$
We recall the relevant facts about this construction from [Frattini kernel orbits, Sections 2 and 5](../FrattiniKernelOrbits/README.md). Write $P_0$ for the free $A$-module with basis $e_x$ for $1\ne x\in Q$, setting $e_1=0$, with map $\delta(e_x)=x-1$. Its kernel has $\mathbb F_p$-basis $r(x,y)=x e_y-e_{xy}+e_x$ for $x,y\ne1$. A normalized extension cocycle on $Q$ with coefficients in $V$ is the list of values on these elements of an $A$-map from $\ker\delta$ to $V$. The coboundaries are the restrictions of maps on $P_0$. Indeed the cocycle identity is precisely linearity under multiplication by $z$ in
$$
 z r(x,y)=r(zx,y)-r(z,xy)+r(z,x).
$$

Choose maps $h:P_0\to P$ and $j:P\to P_0$ above $I$ with $hj=1$ by projectivity and the cover property. Then $\ker\delta=jR\oplus\ker h$. By subtracting a coboundary the extension is represented by a map $f:R\to V$ with table
$$
 (v,x)(v',y)=(v+xv'+f h r(x,y),xy).
$$
In fact the part of the original kernel map on $\ker h$ extends by $1-jh$ on $P_0$. The operations use polynomial-size linear equations on the given group table.

For a movement $\sigma$ of the based quotient $Q$ let $\sigma_*$ be its induced automorphism of $A$. A map called semilinear below is $\mathbb F_p$-linear and sends $a z$ to $\sigma_*(a)$ times the image of $z$. Choose a semilinear lift $T:P\to P$ with $\rho T=\sigma_*\rho$. It exists by projectivity with twisted scalars and is invertible by its action on $P/JP$. For two representatives $f:R\to V$, $f':R\to V'$ an extension isomorphism inducing $\sigma$ and an invertible semilinear $\beta:V\to V'$ exists exactly when
$$
 \beta f-f'T
 \quad\text{extends to a semilinear map on }P. \tag{1}
$$
Indeed the free lift $\tau_0$ on $P_0$ carries $e_x$ to $e_{\sigma x}$. Comparing the two tables requires the discrepancy $\beta f h-f'h\tau_0$ on $\ker\delta$ to extend over $P_0$. The difference $h\tau_0-T h$ maps into $R$. Subtracting its contribution and using $h,j$ gives (1). Conversely a map extending the discrepancy on the free presentation supplies the additive correction on each chosen section lift, by comparing the multiplication formula. All such comparisons with fixed inducing pair differ by a crossed homomorphism $Q\to V'$ in the transported coordinates.

We also have
$$
 V\cap\Phi(Y)=JV+\operatorname{im} f. \tag{2}
$$
To see this, a maximal subgroup missing part of $V$ supplements it and cuts out on $V$ a simple quotient on which the extension splits. Conversely a split simple quotient produces a maximal subgroup by lifting a complement. For a map to a simple module, splitting is equivalent to vanishing on $\operatorname{im}f$, since any map from $P$ to the simple module kills $R\subseteq JP$. Intersecting the kernels gives (2) by semisimplicity modulo $J$. This gives both the intrinsic meaning of $M$ and its effective construction.

Take another projective cover $W\to M$, identifying $W/JW$ with $M$. Choose any lift $w:W\to V$ of this map through $V\to M$. By (2) the map
$$
 \lambda:R\oplus W\longrightarrow V,\qquad
 \lambda(r,z)=f(r)+w(z)
$$
is onto. Indeed its cokernel equals its product by $J$ and hence vanishes by nilpotence. In addition
$$
 \ker\lambda\subseteq R\oplus JW.
$$
The second projective summand is needed only for the quotient in (2).

Projective covers and the simple modules with their endomorphism fields can be found by the polynomial matrix-algebra decomposition of [filtered arrow species, Lemma 2](../FilteredArrowSpecies/README.md). Explicitly, decompose $A/J$ into matrix factors, lift a first diagonal idempotent $e$ of each and take the multiplicity of $Ae$ prescribed by the head of the module being covered. Map generators by compatible idempotent lifts of the head generators. This induces an isomorphism on heads and is surjective by nilpotence. No search through arbitrary module structures on $V$ is used.

## 3. One subspace for the full extension

Assume the quotient $Q$ has a fixed allowed group $H$ of automorphisms. For each simple type in $M$ take a complete flag of its multiplicity space refining the given intrinsic flag on that type. Equivalently for a representative simple $S$ take a complete flag in $\operatorname{Hom}_A(S,M)$ over its finite endomorphism field refining the images from the intrinsic flag. The equivalence follows from semisimplicity of $M$ and the correspondence between submodules of an isotypic sum and subspaces of its multiplicity space. Choices are independent for different types. A change of representative simple acts on this Hom space by a common nonzero field scalar once an identification is fixed, so comparisons of flags are well defined.

For now these complete flags are marked. A quotient movement may permute the simple types. Include the list of dimensions on each type at each intrinsic flag step as a profile to be aligned first. In aligned coordinates use the same model of $M$ with standard coordinate flags on every simple multiplicity space, and the same $W$. Let the reduced $H$ preserve this profile. The initial dimension steps are retained even when complete flags are used.

Act on $P\oplus W$ by all semilinear matrices
$$
 g=\begin{pmatrix}T&B\\D&U\end{pmatrix},
 \qquad \rho T=\sigma_*\rho,\quad B(W)\subseteq R,\quad \sigma\in H ,
$$
where $U$ induces an isomorphism on $W/JW$ preserving the marked flags with the corresponding permutation of types. Include $\sigma$ in the group data. All these matrices are invertible, since their head is block lower triangular with invertible diagonal. They form a group $\Gamma$ by composition, preserving $R\oplus W$ as the kernel of $(\rho,0)$. The induced action on the $W$-head from this kernel is the one prescribed by $U$, since $D(R)\subseteq JW$.

**Lemma 2.** For aligned profiles and marked flags, equivalence of the extensions is exactly the $\Gamma$-orbit of
$$
 L=\ker\lambda\ \subseteq\ R\oplus W.
$$
Every inducing pair $(\sigma,\beta)$ of a permitted extension isomorphism is realized by a transporter.

*Proof.* Given an inducing pair, choose a cover lift $T$ as before and a semilinear map $U:W\to W$ lifting the induced movement of $M$. This lift exists by projectivity. By (1) choose an extension $d:P\to V'$ of $\beta f-f'T$. Lift $d$ through $\lambda'$ by projectivity to a semilinear map $P\to R\oplus W$, with components $A_1,D$. Replace $T$ by $T+A_1$. The new first column on $R$ now satisfies
$$
 f'(T+A_1)+w'D=\beta f .
$$
The discrepancy $\beta w-w'U$ on $W$ has zero projection to the head quotient $M'$. Lift it through $\lambda'$ to a pair $B,A_2$ landing in $R\oplus W$. Necessarily $A_2$ lands in $JW$ by projection to $M'$. Replace $U$ by $U+A_2$. These changes give an allowed matrix satisfying $\lambda' g=\beta\lambda$ on $R\oplus W$, as required.

Conversely a transporter induces an invertible semilinear $\beta$ on the quotients. Its movement on $M$ is that of $U$ by projection. On $R$ the equation $\beta f-f'T=w'D$ holds and the right side extends over $P$. Thus (1) gives the required isomorphism, with explicit correction by a linear solve. $\square$


## 4. Polynomial time for a marked layer

Suppose $H$ is solvable and supplied by permutation generators on $Q$, with a common positive multiple $e_H$ of all its element orders. Assume we know such a multiple of polynomial magnitude. We explain the group algorithm for the current layer, including the bound passed forward.

First normalize the multiplicity profile under $H$. Its action on the simple types is obtained by twisting the computed simple modules and matching them by intertwining equations. A nonzero homomorphism between simple modules is an isomorphism. Encode the dimension lists by binary digits in separate fixed positions over $\mathbb F_p$ acted on by these permutations. The values of the digits zero and one are distinct for every $p$. Use the affine vector procedure of [solvable linear actions, Theorem 2](../SolvableLinearActions/README.md) on these permutation arrays, keeping the original faithful permutation action. Retain the whole profile stabilizer and transport the pending extension data by the winner. Identifications with standard flags now amount to choosing bases adapted to the actual complete flags.

For clarity we describe generators of $\Gamma$. For each residual generator $\sigma$ choose a lift $T$ and a lift $U$ of a compatible flag isomorphism of $M$. The latter can be formed on the simple copies by the same intertwiner on each corresponding copy, with positions matched in the adapted bases. Lift through $W\to M$ by projectivity. Take the off-diagonal blocks zero for these generators.

For $\sigma=1$ the induced maps on the two heads are of the form
$$
 \begin{pmatrix}1&0\\d&u_0\end{pmatrix}.
$$
Here $d$ is an arbitrary module map $P/JP\to W/JW$, and $u_0$ is a product of upper triangular groups over the simple endomorphism fields in the adapted multiplicity bases. All such choices lift by projectivity. Use generators of the additive group of possible $d$, and standard elementary upper triangular and diagonal generators for $u_0$. Enumerating nonzero field elements for the diagonal groups is polynomial in $n$, since for each active type the endomorphism field has order at most $|S|\le |V|$.

The kernel over both the identity quotient movement and the identity on the heads consists of $1+c$, where $c$ has first component landing in $R$, with total image in $J(P\oplus W)$. These corrections form a $p$-group. Take lifts of bases of their underlying map spaces filtered by requiring total image in $J^j(P\oplus W)$ for $j\ge1$, adding the identity. Products of corrections of level $j$ differ from addition by a term at level at least $2j$, so these generate by successive cancellation. This proves both completeness of the lists and solvability of $\Gamma$.

For this layer write
$$
 t_V=\prod_{S\ {\rm active}} (|\operatorname{End}_A(S)|-1)
$$
with each distinct type counted just once, taking the empty product to be one. The kernel of $\Gamma\to H$ is a $p$-group extended by diagonal scalar choices in the following precise sense. Its quotient by a normal $p$-subgroup embeds into the product of diagonal scalar groups, one for each position of each multiplicity flag. Thus its prime-to-$p$ element orders divide $t_V$. Repeated copies of a field need only the same scalar exponent. We have $t_V\le |V|$, since $|S|\ge|\operatorname{End}_A(S)|$ for each simple and the active simples occur in $M$.

Use the faithful $\mathbb F_p$-action of $\Gamma$ on $P\oplus W$ together with the permutation module on $Q$. For the order bound in [solvable matrix generators, Theorem 1](../SolvableMatrixGenerators/README.md) take the prime-to-$p$ part of $e_H t_V$. The cited result gives deterministic subspace canonization with witnesses and full stabilizers in polynomial time in this integer, $p$ and the matrix data. Apply it to $L$ in $R\oplus W$. On the canonical target take $V=(R\oplus W)/L$ in fixed coordinates, with $f,w$ induced by the summands. The formula of Section 2 gives its canonical extension table. The quotient flag on $M$ is the one from $W/JW$ since the target is transported from a genuine presentation. Include the fixed profile, flag breaks and previous marked data. Lemma 2 proves that this is a complete canonical record for the marked step.

Lift the stabilizer generators to extension isomorphisms by Lemma 2 and (1). Adjoin a basis of crossed homomorphisms $Q\to V$, since the maps inducing identity on both parts have form
$$
 (v,x)\longmapsto(v+c(x),x),\qquad c(xy)=c(x)+x c(y).
$$
These are linear equations. This supplies the entire automorphism group $H'$ of the new marked object by Lemma 2. It is solvable as an extension by an abelian group of an image of a subgroup of $\Gamma$.

### The order bound for repeated lifting

An element in the kernel of $H'\to H$ acts on the cosets of $V$ by affine transformations $v\mapsto\beta v+c(x)$, one for each $x\in Q$. Its prime-to-$p$ order part divides $t_V$ by the inducing-pair result and the crossed homomorphism kernel. Its $p$-part has order dividing $|V|$. Indeed raise the element to its prime-to-$p$ order part. On each coset the resulting $p$-element is represented by an augmented unipotent matrix of dimension $1+\dim_{\mathbb F_p}V$. Raising to $p^{\dim V}$ kills it since $p^{\dim V}\ge1+\dim V$. The coset actions together are faithful on this kernel. Consequently a common order multiple for $H'$ is
$$
 e_{H'}= e_H\, |V|\, t_V\le e_H |V|^2 .
$$
This is a bound on a common multiple, not merely on individual orders. It works when the next characteristic differs from $p$.

## 5. The tower and removal of auxiliary flags

Start at $G/G_0=1$ with trivial group and $e_H=1$. Process the marked layers by Section 4. At each step retain all preceding quotient identifications. A marked comparison on a later quotient induces one on every earlier quotient, and the full group retained at the preceding step allows precisely those earlier choices. Different witnesses to the same intermediate record differ by its automorphism group. Use deterministic generators on canonical targets, for instance by computing each local target stabilizer a second time on the normalized data. This only repeats the current normalization and does not rerun the whole tower.

All common order multiples remain at most $n^2$ because $\prod_i |G_i/G_{i+1}|=n$. Every current table has at most $n$ elements. The group algebras, modules and map spaces used above have dimensions polynomial in $n$. The number of layers is at most $\log_2 n$. Generator lists on the normalized quotients can be shortened by membership as table permutations. The total cost for one fully flagged input is therefore polynomial with an absolute exponent.

It remains to count the trials for a general input. At each layer and each intrinsic flag step choose independently an arbitrary complete flag refining that quotient on every simple multiplicity space. A complete flag of a $d$-dimensional space over a field of order $u$ can be enumerated by choosing the first line, then recursively a flag in the quotient. Its count is
$$
 \prod_{j=1}^d(1+u+\cdots+u^{j-1}).
$$
For a refinement of an existing flag the independent flags on its successive quotients lift by inverse images to exactly the required refinements. These choices can be generated with polynomial work per flag by writing the first nonzero coordinate of a line as one and enumerating the remaining entries. There are exactly $\mathcal B$ trials for the whole group.

Take the least complete canonical marked record and use its group table as output. Every isomorphism carries the intrinsic series and intrinsic flag rules along, and bijects the sets of additional flag choices, so the output is canonical. Every isomorphism to the selected table pulls its marks back to one trial. The winning trials with their marked target stabilizers therefore give all transporter cosets. Translate by one winner to obtain the full unmarked automorphism group. All witnesses and group operations are available on the actual tables.

Finally,
$$
 \mathcal B
 \le \prod_{(u,d)} 2^d u^{d(d-1)/2}
 \le n\, n^{(b-1)/2}.
$$
Indeed $u\ge2$ and $\prod u^d\le n$ since the relevant simple modules have at least $u$ elements and the semisimple layers are quotients of the corresponding $V$. Also $b\le\max(1,\log_2 n)$. This proves Theorem 1. $\square$

## 6. Examples and scope

For a $p$-group one may take the lower exponent-$p$ central series starting at $G$. The first layer is the Frattini quotient and all remaining layers lie in the Frattini subgroup of their current extension. With the trivial intrinsic flag the only charge is for a complete flag of the generator space. Intrinsic flags on that space can replace this by separate smaller charges.

For a different example let $p$ be a prime and let $G$ be the semidirect product of the direct sum of one copy of each nontrivial one-dimensional character over $\mathbb F_p$ of a cyclic group of order $p-1$, by that cyclic group. Its derived subgroup is the whole displayed module because every character is nontrivial. This elementary abelian layer has growing dimension but multiplicity one in each type. The cyclic quotient has a series of prime-order sections and all these also have multiplicity at most one. Thus the default series and flags give $\mathcal B=1$. The proof does not need a semidirect product presentation of the input.

The exponent above concerns the size of a group supplied by its full table. It does not imply the same running time in the bit length of a succinct presentation.
