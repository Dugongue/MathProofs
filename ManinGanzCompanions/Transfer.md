# Transferring both equality and equality in all finite images

*Research draft for independent verification. This extends the [finitely generated automorphism group construction](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md), here called the group paper. The group lemmas below can be read separately from the proposed K3 realization.*

## 1. Statement

Let $D$ be a product of finitely many free groups of finite rank, and let $J\le D$ be any subgroup specified by finitely many generators. Write $\overline J$ for its closure in the profinite topology on $D$, taken inside $D$. Thus $g\in\overline J$ means that the image of $g$ belongs to the image of $J$ in **every** finite quotient of $D$.

**Transfer theorem.** There is a finitely generated torsion-free group $H$ and a computable assignment of words $g\mapsto A_g$ in fixed generators of $H$ such that
$$
\begin{aligned}
 A_g\text{ and }A_h\text{ are conjugate in }H
 &\iff h^{-1}g\in J,\\
 A_g\text{ and }A_h\text{ are conjugate in }\widehat H
 &\iff h^{-1}g\in\overline J.
\end{aligned}
$$
Here $\widehat H$ denotes the profinite completion. Equivalently, the second test asks for conjugacy in every finite quotient of $H$. The group $H$ embeds undistorted in a finite product of free groups and the embedding induces an injection on profinite completions. Its word problem is linear-time on generator words, and nonconjugacy in the completion is computably enumerable on **all** pairs of such words.

Using the K3 construction, $H$ is the full geometric automorphism group of one smooth simply connected projective variety of Kodaira dimension zero. All automorphisms are rational and the $A_g$ are of infinite order and birationally conjugate over $\mathbb Q$. The variety depends on the fixed pair $(D,J)$.

**Word version.** For any finitely presented group $G$ one can transfer equality of words in $G$ and equality in $\widehat G$ by the same assignment. On **one fixed projective variety**, conjugacy of words in its automorphisms in the profinite completion is undecidable even against a fixed reference, while actual conjugacy is universal among computably enumerable equivalence relations even within that reference's single profinite conjugacy class.

The proof needs to preserve failures of finite tests as well as successes. Three steps ensure this. A finite cyclic version of paired substitution preserves finite quotients, a finite permutation action detects separation from any prescribed subgroup, and a second finite action detects the endpoint difference of a putative conjugator.

## 2. A finite version of paired substitution

Recall the substitution in [§1 of the group paper](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md). It embeds a group $P$ presented on finitely many paired letters $p_i,p_i'$ into a two-generator group $Q$ defined by substituting words into the relators of $P$. In the free group on $x,z$ use
$$
 X=x^{-1},\qquad Y=z^{-1}Xz,\qquad B=XY,\qquad b_j=X^j B X^{-j}.
$$
For $j\ge0$ the involution $\psi(x)=z^{-1}x^{-1}z,\ \psi(z)=z^{-1}$ satisfies
$$
 \psi(b_j)=P_j b_j^{-1}P_j^{-1},\qquad
 P_j=b_0^{-1}\cdots b_{j-1}^{-1}.
$$
Allocate successive disjoint blocks of four increasing powers of two to the pairs. For the second and fourth powers $r,s$ of a block, substitute $W_i=[b_r,b_s]$ for $p_i$ and $\psi(W_i)$ for $p_i'$, with $[U,V]=UVU^{-1}V^{-1}$. The countable permutation construction of the group paper proves injectivity for arbitrary relators.

**Lemma.** Given any finite quotient $F$ of $P$, there is a finite permutation image of $Q$ whose restriction to $P$ has exactly the kernel of $P\to F$. In particular $\widehat P\to\widehat Q$ is injective.

**Proof.** Use four copies $\Omega$ of the regular $F$-set. Each element of $F$ acts as a commutator of two involutions each fixing precisely half the number of cycles of that element. In fact if its order is $m$, all cycles have size $m$ and their number $c$ is divisible by four. Pair them into $c/2$ sets of size $2m$ identified with $\mathbb Z/(2m)$, on which the element acts by translation by two. The reflections
$$
 U(k)=a-k,\qquad V(k)=a-1-k
$$
give that commutator. Use $a=0$ on half the pairs and $a=1$ on the others. Each reflection then has $c/2$ fixed points. This number depends on $m$, so by itself it does not ensure the conjugacies between involutions required for different letters.

To equalize the cycle types, adjoin a second set of $|\Omega|$ points on which $F$ acts trivially. On this extra set take the two involutions equal, each with $|\Omega|-c/2$ fixed points and $c/4$ transpositions. Their commutator is trivial there. On the combined set $\Omega'$ each involution now has exactly $|\Omega|$ fixed points, independently of the element of $F$ being represented. All are conjugate. Here and below the $F$-action on $\Omega'$ is the same for every letter.

Allocate one more power of two $T$ after all the blocks. Use cyclic levels $n\in\mathbb Z/M$ for $M>2T$ and take
$$
 X(v,n)=(v,n+1),\qquad B(v,n)=(f_{-n}(v),n),\qquad Y=X^{-1}B
$$
on $\Omega'\times\mathbb Z/M$. The permutations $f_j$ are trivial except at the allocated powers. At level zero choose $f_r,f_s$ to give the desired commutator for $p_i$. Prescribe $P_r,P_s$ there to conjugate their inverses to the two involutions for $p_i'$. This is possible in order, since the first and third powers in the block each supply one freely adjustable factor of the corresponding prefix. No later adjustment changes those prefixes.

At level $n$ the permutation $b_j$ acts by $f_{j-n}$. For $n\ne0$ the two entries for $r,s$ cannot both be nontrivial. The positive difference $s-r$ determines the ordered pair of powers by its two-adic valuation. Congruence of such signed differences modulo $M$ forces equality since $M>2T$. This argument still applies with the extra power included. Hence both substituted letters act trivially at every nonzero level.

Finally choose $f_T$ so that $f_{M-1}\cdots f_1 f_0=1$. This makes $Y^M$ the identity on level zero and hence everywhere, and it leaves all prescribed prefixes unchanged. Consequently $Y$ and $X$ are conjugate, via the bijection $z$ taking $Y^n(v,0)$ to $X^n(v,0)$ for $0\le n<M$. Thus $Y=z^{-1}Xz$ as required. The substituted relators hold on every level. The restriction to $P$ is faithful on its prescribed quotient $F$ on level zero and trivial elsewhere. This proves the lemma.

## 3. Encoding arbitrary finitely generated subgroups

For each rank-$r$ factor of $D$ take the free product of $r+1$ groups of order two with generators $c_0,\ldots,c_r$, using a separate alphabet per factor. Its even subgroup is freely generated by the $c_0c_i$ for $1\le i\le r$ by the index-two Schreier basis. Let $D_0$ be the direct product of the resulting groups. Thus $D$ embeds in $D_0$ with finite index.

The following presentation uses only relations $w=\iota(w)$, where $\iota$ exchanges partners. For each individual $c$ take a pair $b,b'$ and write $c=b'b^{-1}$. Impose the relation for $w=c$, so $c^2=1$ and $\iota(c)=c$ in the quotient. To make distinct factors commute, for each $c$ and each generator $e$ in any other factor impose the relation for $w=b^{-1}eb$. Since $b'=cb$, this says precisely that $c$ commutes with $e$. Eliminating the partners leaves the product $D_0$ and a free factor on the unprimed letters $b$.

Add another pair $v,v'$ and put $\tau=v'v^{-1}$. For each specified generator $m$ of $J$, viewed as a word on the $c$ letters, use $w=v^{-1}mv$. Since $m$ is already fixed by $\iota$, these relations say exactly that $\tau$ centralizes $J$. The resulting group $P$ is thus the free product of a free group on the unprimed $b,v$ and the HNN extension
$$
 \langle D_0,\tau\mid [\tau,m]=1\ (m\in J)\rangle .
$$
For $g\in D$ put $t_g=g\tau g^{-1}$. Britton's lemma gives
$$
 t_g=t_h\text{ in }P\quad\Longleftrightarrow\quad h^{-1}g\in J .
$$

**Finite images.** The same statement in $\widehat P$ holds with $\overline J$ on the right. For one direction, in every finite image of $P$ the image of $\tau$ commutes with the image of $J$, and thus with the image of $\overline J$ by restriction to $D$.

Conversely suppose a finite image of $D$ separates $h^{-1}g$ from $J$. Intersect the finitely many $D_0$-conjugates of its kernel to obtain a finite-index normal subgroup of $D_0$ contained in that kernel. Thus there is a finite image $U$ of $D_0$ in which the separation still holds. Let $J'$ be the image of $J$ in $U$. In the finite semidirect product
$$
 (\mathbb Z/2)^{U/J'}\rtimes U
$$
let $U$ act by permuting left cosets. Send $D_0$ into the second factor and $\tau$ to the indicator of the identity coset in the first. Send the spare free generators to the identity. This is a homomorphism since $J'$ fixes the indicated coset. The images of $t_g,t_h$ are the distinct indicators of their cosets, as desired.

Apply §2 to the paired presentation of $P$. The substituted relators have exactly the allowed form $\psi(B_j)^{-1}B_j$ up to inversion or conjugation, where $B_j$ is the substitution into the corresponding $w$. The words $B_j$ belong to the kernel of $\chi$ on $\langle X,Y\rangle$ given by $\chi(X)=1,\chi(Y)=-1$, since this holds for both substituted letters of every pair. Thus $Q$ is one of the permitted two-generator groups of the group paper. Choose words for the images of $t_g t_1^{-1}$ in $Q$, using the empty word for $g=1$. Multiplication on the right by this constant keeps all the equality tests unchanged. By injectivity both in the discrete groups and in their completions, these words reproduce exactly the two tests of §1.

## 4. A finite quotient that detects conjugacy

We recall the relevant group data from [§§3–4 of the group paper](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md). Identify the free group on $x,z$ with $K=F(d,d')$ via $x\mapsto d'd,\ z\mapsto d$ and write $Q=K/N$. Write $u_g\in K$ for the words from §3 in this basis. Use
$$
 L=F(x,y,z),\quad q_0\colon L\to K,\quad (x,y,z)\mapsto(d,d',1)
$$
with section $\sigma$ on $x,y$. The unpinned solution group $H$ has two projections $\ell_-,\ell_+$ to $L$ with joint image exactly
$$
 \{(l_-,l_+)\mid q_0(l_-)N=q_0(l_+)N\}.
$$
It has a diagonal section $\Delta\colon K\to H$ with both projections $\sigma$. Let $\beta,\gamma$ be supported only at the respective extra vertices with input $z$. Set
$$
 \alpha(u)=\beta\Delta(u)\gamma\Delta(u)^{-1},\qquad A_g=\alpha(u_g).
$$
All these are words in fixed generators by the group paper. The centralizer of $z$ in $L$ is $\langle z\rangle$, so conjugating $\alpha(u)$ to $\alpha(v)$ forces $q_0(\ell_-)=1$ and $q_0(\ell_+)=vu^{-1}$ for the conjugator. Conversely if $vu^{-1}\in N$, a solution with inputs $1,\sigma(vu^{-1})$ conjugates them. Thus actual conjugacy is exactly equality in $Q$.

For **arbitrary** $u,v\in K$ we claim
$$
 \alpha(u)\sim_{\widehat H}\alpha(v)
 \quad\Longleftrightarrow\quad u=v\text{ in }\widehat Q.
$$
Suppose the right side holds. Given any finite quotient $\pi$ of $H$, use the finite image $\pi\Delta$ of $K$. Quotienting that image by the image of $N$ gives a finite image of $Q$. Thus some $n\in N$ satisfies $\pi\Delta(nu)=\pi\Delta(v)$. Now $\alpha(nu)$ is conjugate to $\alpha(u)$ and has the same image as $\alpha(v)$. Conjugacy in every finite quotient implies conjugacy in the completion by compactness, since finitely many quotient conditions can be satisfied simultaneously in their joint finite image.

For the reverse implication let $B$ be any finite quotient of $Q$. Map $L$ to
$$
 (\mathbb Z/2)^B\rtimes B
$$
by sending $x,y$ to the respective images of $d,d'$ and $z$ to the indicator of the identity, with $B$ acting by left translation. Apply this map to both extra projections of $H$. In the resulting finite image the two translation entries of **every** element are equal by the joint endpoint condition. The image of $\alpha(u)$ has two indicators, at $1$ and at the image of $u$. Conjugation translates both by the same element of $B$, since the indicator group is abelian. To reach the pair for $\alpha(v)$ the first indicator forces this common translation to be the identity. Thus $u,v$ agree in $B$. This proves the claim and the transfer equivalences.

The same tests work for conjugacy of the generated cyclic subgroups, interpreted as closed procyclic subgroups in the completion. In the detecting finite images the subgroups have order two and conjugacy must match the unique nontrivial elements. In the discrete group a reversal of generators is excluded by the exponent of $z$ in the first extra input.

## 5. Which finite quotients suffice?

In general a subgroup of a residually finite group need not inherit its full profinite topology. Here it does. In each step constructing $H$ we pass from a group $H_0$ to
$$
 H_1=\{(h,l)\in H_0\times L\mid f(h)=q_*(l)\}
$$
where $f\colon H_0\to K$ and $q_*\colon L\to K$ have homomorphic sections $\delta,s$ respectively. The simultaneous diagonal solution gives $\delta$ at every stage. There are homomorphisms
$$
 i(h)=(h,sf(h)),\qquad j(l)=(\delta q_*(l),l).
$$
Every element factors as $i(h)j((sf(h))^{-1}l)$. This gives finite generation and the linear word-length bound of the group paper.

For a finite quotient $\pi$ of $H_1$, take on $H_0$ the joint finite image of $\pi i$ and $\pi jsf$. Take on $L$ the finite image of $\pi j$. The factorization proves that the kernel of the resulting product map restricted to $H_1$ lies in $\ker\pi$. Thus every finite quotient factors through the subgroup image in a product of finite quotients of its factors. Iterating back to the initial free group $K$ proves the asserted injection on completions. If one keeps additional coordinates for the intermediate operations of the geometric construction, the conclusion is unchanged.

Enumerate finite groups by multiplication tables and all possible generator images of each of the finitely many free factors. For each product image, generate the finite subgroup given by the fixed generators of $H$ and test conjugacy **in that subgroup**. The preceding factorization shows that this detects every failure of conjugacy in $\widehat H$. This yields the upper bound on arbitrary pairs of words without requiring a finite presentation of $H$. Ordinary equality of words takes linear time by reducing the fixed number of free coordinates.

The geometric claims now use the full solution-group realization of the group paper, unchanged because the only input to the chain is a finite list of permitted relators. The elements $\alpha(u)$ have infinite order by their first projection. On the product before blowups, one can conjugate them by acting only on the last triple of K3 surfaces, which gives birational conjugacy over $\mathbb Q$. Thus these group comparisons are comparisons in the full projective automorphism group. They concern all abstract finite quotients of that group. Reduction of the underlying projective variety modulo integers is a different test, for which the converse in §4 is not asserted.

## 6. One model with two different undecidability phenomena

For a finite presentation $G=F/R$ on a finite free basis take $D=F\times F$ and let $J$ consist of pairs with equal images in $G$. A finite generating list consists of the diagonal generators and the relators in the first factor. On inputs $(u,1)$ the coset criterion is equality of the represented elements of $G$.

The closure criterion is exactly equality in $\widehat G$. Indeed a distinguishing finite quotient of $G$ gives a product quotient separating from the diagonal. Conversely if $w$ dies in every finite quotient of $G$, then in any finite image of the first $F$ its image lies in the image of $R$, by quotienting by that image. Hence $(w,1)$ is in the closure of $J$. This proves the word version with both directions.

For the simultaneous application choose the direct product
$$
 G=G_{\rm hidden}\times G_{\rm finite}.
$$
Take $G_{\rm hidden}$ finitely presented with universal word equality, c.e.-complete identity class and no nontrivial finite quotients, as constructed in [§2 of the group paper](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md). Take $G_{\rm finite}$ to be the finitely presented group with undecidable membership in the kernel of its map to its profinite completion from [Slobodskoi's construction, Bridson–Wilton, Theorem 2.1](https://arxiv.org/pdf/1401.2273#page=5). The direct product is finitely presented by adding finitely many commutation relations. Use this **one** presentation in the transfer.

* Words in the first factor give universal actual conjugacy and a c.e.-complete comparison with the identity-word reference. All these automorphisms are conjugate in the profinite completion.
* Words in the second factor give an undecidable comparison in the profinite completion with the very same reference. By §5 this comparison is co-c.e., so it cannot also be c.e. No completeness assertion about this second comparison is needed.

Consequently no recursive function of input length bounds the order of the smallest finite quotient detecting profinite nonconjugacy on the second family **among the explicit product images in §5, measuring order of the ambient finite product**. Otherwise one could exhaust all bounded products in that enumeration and decide the second comparison. The two lower bounds distinguish the difficulty of finding a finite obstruction from the difficulty that remains even when no finite obstruction exists.
