# Universal equivalence relations in affine isomorphism

*Research draft. A proposed answer to the last part of [Ganz, Question 9.15](https://hexagonmath.org/pdf/2612.00860v1#page=139).*

A complete test for membership in one isomorphism class gives little control over the other classes. For instance, collapsing one computably enumerable complete set to one class and leaving all other classes singletons gives a relation with only one undecidable class. It cannot represent even two disjoint copies of itself by a computable reduction, since the preimage of a singleton under a computable map is decidable.

Here we make the **whole partition** universal. The trick is to use different quotient maps to the *same group*. The kernels remember the inputs, while their images in first homology are identical. We choose this common subspace to exclude all unwanted symmetries at once.

## 1. Result

A ceer is a computably enumerable equivalence relation on the natural numbers. A reduction of $E$ to $F$ is a total computable $f$ such that $i\,E\,j$ if and only if $f(i)\,F\,f(j)$. A ceer is universal if every ceer reduces to it.

**Theorem.** One can choose the finite presentation in [Ganz, Theorem 9.1 and §9.1](https://hexagonmath.org/pdf/2612.00860v1#page=129) once so that the following holds. For every ceer $E$ there is a computable sequence of words $v_i$ with

$$
 i\,E\,j \iff (Y_{v_i})_R \simeq_R (Y_{v_j})_R
          \iff (U_{v_i})_R \simeq_R (U_{v_j})_R
$$

for **every** nonzero commutative $\mathbb Q$-algebra $R$. Here the $Y$ are geometrically integral affine varieties with a single fixed normalization $X$, and the $U$ are smooth quasi-affine opens of $X$. All are defined over $\mathbb Q$. Only one of the two points used in the construction moves.

Using the log compactification result of [Argüz and Bousseau, Theorem 3.10(i)](https://arxiv.org/abs/2608.10918), the same equivalence holds for the smooth affine $V$ of Ganz, Theorem 9.1(3), even with

$$
 (V_{v_i})_R \times_R \mathbb A_R^a \simeq_R
 (V_{v_j})_R \times_R \mathbb A_R^a
$$

for any $a\ge 0$. These $V$ have one fixed dimension, are mutually birational over $\mathbb Q$, and have diffeomorphic complex manifolds.

Over $\mathbb Q$, $\overline{\mathbb Q}$ and $\mathbb C$ the isomorphism relations on **all words** in these families are therefore universal ceers. The dimension, presentation, lattice, ambient variety and word alphabet are independent of $E$. We assert existence of a choice within the construction. We do not require that every presentation with a complete word problem work.

## 2. Encoding equality by kernels

Fix a universal ceer $T$. For example, enumerate all c.e. binary relations, take their equivalence closures in disjoint numbered columns and code pairs by natural numbers. Finite paths witness membership. Each ceer reduces by selecting its column.

We need a finitely presented group $G$ of positive first Betti number and computable words $h_n$ in its commutator subgroup with

$$
 h_i=h_j\text{ in }G \iff i\,T\,j .
$$

Universal group word problems are classical, see [Nies and Sorbi, Theorem 2.5, citing Miller](https://arxiv.org/pdf/1609.03371#page=4). Here is a direct variant of the shift construction of Ganz §9.1 that also controls homology.

Take generators $a_k,b_k$ for $k\in\mathbb Z$, with relations

$$
 [a_k,b_{k+i}]=[a_k,b_{k+j}]\qquad(k\in\mathbb Z,\ i\,T\,j).
$$

The commutators with $k=0$ distinguish the classes. Indeed, map $a_0$ to a free letter $a$, all other $a_k$ and the negative-indexed $b_k$ to $1$, and $b_i$ for $i\ge0$ to a free letter $c_{[i]_T}$ for its class. All relations hold and distinct classes give distinct reduced commutators. This separating map need not be computable.

Simultaneous shift is an automorphism. Form the semidirect product by the infinite cyclic shift $s$. It is recursively presented on $a_0,b_0,s$ by substituting the shift conjugates in the relations. By [Higman's embedding theorem](https://www.jstor.org/pss/2414348) it embeds in a finitely presented group $K$. Fix words for the three images. Take $G=K\ast \langle z\rangle$ with a new infinite cyclic factor and $h_n=[a_0,s^nb_0s^{-n}]$ in these words.

Now set $Q=G\ast \langle t\rangle$ with another infinite cyclic factor. Its ordinary word problem is c.e.-complete since $h_i h_j^{-1}=1$ tests $T$, which includes a column collapsing a c.e.-complete set together with a distinguished element. Choose a finite presentation on $r\ge4$ generators, padding with at least one generator set equal to $1$. Drop freely trivial relators. Write $\pi:L=F_r\to Q$ for the presentation map, with kernel $N$. Let $w_n$ be the word obtained by a fixed substitution of generator lifts into $t h_n^{-1}$, and put

$$
 e_n:Q\to G,\qquad e_n|_G=\mathrm{id},\quad e_n(t)=h_n,\qquad
 N_n=\ker(e_n\pi)=\langle\!\langle N,w_n\rangle\!\rangle_L .
$$

The last equality follows by eliminating $t$. In particular

$$
 N_i=N_j \iff h_i=h_j \iff i\,T\,j .
$$

Indeed $e_j\pi(w_i)=h_j h_i^{-1}$. Moreover, in the positive case $w_i^{-1}w_j\in N$, a stronger fact needed for the geometric realization.

All $N_n$ have the **same** image span $S$ in $H_1(L,\mathbb Q)$. It is the kernel of the induced map to $H_1(G,\mathbb Q)$ by abelianization of the quotient. The maps coincide there because the $h_n$ are commutators. The padded generator and $z$ ensure $0<\dim S<r$.

## 3. Excluding the normalizer

Use exactly the cyclic cover from Ganz §9.1. In $\mathrm{PSL}_2(\mathbb Z)$ let

$$
 A=\begin{pmatrix}1&2\\0&1\end{pmatrix},\qquad
 B=\begin{pmatrix}1&0\\2&1\end{pmatrix},\qquad m=r-1\ge3 .
$$

They freely generate the level-two subgroup $\Gamma$. Identify $L$ with the kernel of $\Gamma\to\mathbb Z/m$ sending $A$ to $1$ and $B$ to $0$. Its basis is $A^m$ and $B_i=A^iBA^{-i}$ for $0\le i<m$. The same matrices give a faithful lift to $\mathrm{SL}_2(\mathbb Z)$. In this section we work projectively. Write $D$ for the normalizer of $L$ in $\mathrm{PSL}_2(\mathbb C)$. The quotient $D/L$ is finite by Ganz, Lemma 9.5.

**Lemma.** No nonidentity element of $D/L$ acts by a scalar on $H_1(L,\mathbb Q)$.

**Proof.** Suppose that the action of $u\in D$ is scalar, necessarily $\epsilon=\pm1$. Under inclusion into $\Gamma$ the homology class of $uA^mu^{-1}$ must be $(\epsilon m,0)$ in the basis $A,B$.

The three cusp orbits of $\Gamma$ have representatives $\infty,0,1$ and respective stabilizers generated by $A,B,AB^{-1}$. Indeed the double cosets modulo the stabilizer of $\infty$ in the modular group reduce modulo two to the three points of the projective line over the two-element field. At each representative the stabilizer in $\Gamma$ is generated by the conjugate of translation by two, up to inversion. Thus the three possible homology directions of parabolics are $(1,0),(0,1),(1,-1)$. It follows that $u\infty$ belongs to the $\Gamma$-orbit of $\infty$. This equals its $L$-orbit since $\Gamma=L\langle A\rangle$. Multiplying $u$ on the left by an element of $L$ we can assume it fixes $\infty$.

Write $u(x)=cx+b$. Conjugation sends translation by $2m$ to translation by $2mc$, so $c=\epsilon$. Since $uBu^{-1}$ has homology $(0,\epsilon)$ in $\Gamma$, it is $\Gamma$-conjugate to $B^\epsilon$. In particular its fixed point $b$ is rational. Its trace-two representative is

$$
 \begin{pmatrix}1+2\epsilon b&-2\epsilon b^2\\
 2\epsilon&1-2\epsilon b\end{pmatrix}.
$$

The upper-right entry is even integral, so $b^2$ is integral and $b$ is integral. The cusp $b$ belongs to the orbit of $0$, forcing $b=2k$ by reduction modulo two. Hence $uB_i u^{-1}=B_{k+\epsilon i}^{\epsilon}$. The classes of the $B_i$ are periodic modulo $m$ and independent within a period. Scalar action forces $k+\epsilon i\equiv i\bmod m$ for every $i$. Taking $i=0,1$ gives $m\mid k$ and $\epsilon=1$ since $m\ge3$. Thus $u\in L$. $\square$

**Choice of presentation.** There is a rational subspace of dimension $\dim S$ with trivial stabilizer in $D/L$. For each nonidentity element the invariant subspaces form a proper closed subset of the Grassmannian. Otherwise it would preserve every line, by intersecting all subspaces of this dimension through the line, and hence act by a scalar. A finite union of these subsets misses a rational point by the dense affine chart of the Grassmannian.

Every rational subspace intersects the integral lattice in a saturated direct summand. Extending bases shows that $\mathrm{GL}_r(\mathbb Z)$ is transitive on rational subspaces of this dimension. Nielsen moves lift these basis changes to automorphisms of $L$. Consequently we can replace $\pi$ by $\pi\alpha^{-1}$ and the relators and lifts by their images under one fixed automorphism $\alpha$ so that $S$ has trivial stabilizer. Freely reduce the new relators. All choices involve only fixed finite words, which can be included in the reduction. The geometric basis $A^m,B_i$ stays fixed.

We have proved the key implication

$$
 u\in D,\quad uN_i u^{-1}=N_j
 \quad\Longrightarrow\quad uS=S
 \quad\Longrightarrow\quad u\in L
 \quad\Longrightarrow\quad N_i=N_j .
$$

The last step uses normality in $L$. The finite-index argument for comparison with a fixed reference in Ganz, Lemma 9.5, used an inclusion of subgroups. Here the two kernels need not be comparable.

## 4. From kernels to orbits of pairs

Let $s_1,\ldots,s_r$ denote the geometric basis of $L$, and $R_1,\ldots,R_\ell$ the resulting relators. Put

$$
 H=\{(x,y)\in L^2:\pi x=\pi y\},\qquad
 H_n=\langle H,(w_n,1)\rangle
     =\{(x,y)\in L^2:e_n\pi x=e_n\pi y\}.
$$

Indeed the diagonal conjugates of $(R_j,1)$ generate $N\times 1$. Adjoining $(w_n,1)$ gives $N_n\times 1$ by the same argument, and $(x,y)=(xy^{-1},1)(y,y)$. In particular each $H_n$ is flip invariant, projects onto both factors and intersects $L\times 1$ in $N_n\times 1$.

Write $c_1,\ldots,c_d$ for the pairs $(s_k,s_k),(R_j,1)$ generating $H$. Set $g=d+1$ and use the handlebody quotient $\lambda:\pi_1\Sigma_g\to F_g$ for the closed orientable surface of genus $g$. Let $\tau_n:F_g\to L^2$ have tuple

$$
 (c_1,\ldots,c_d,(w_n,1)).
$$

The two coordinates of $\tau_n\lambda$, lifted to $\mathrm{SL}_2(\mathbb Z)$, give an unordered pair $P_n$ on the affine character variety

$$
 X=\operatorname{Hom}(\pi_1\Sigma_g,\mathrm{SL}_2)/\!/\mathrm{SL}_2 .
$$

We use the facts in [Ganz §9.2](https://hexagonmath.org/pdf/2612.00860v1#page=132). The variety $X$ is geometrically integral and normal of dimension $6g-6$. The two characters are smooth rational points since the coordinate images are Zariski dense. If the characters agreed, a conjugator would centralize every $s_k$ and thus be scalar, impossible on a nontrivial $R_j$. The second character is independent of $n$.

**Orbit criterion.** If $i\,T\,j$, an automorphism of $X$ defined over $\mathbb Q$ sends $P_i$ to $P_j$. Conversely, even a complex algebraic automorphism doing so forces $i\,T\,j$.

For the forward direction, $(w_i^{-1}w_j,1)\in H$. Write it as a word $W$ in the $c_k$. Right multiply the last free generator by $W$ in the first $d$ generators, keeping those fixed. The resulting automorphism $\theta$ satisfies $\tau_i\theta=\tau_j$. The handlebody group realizes its outer class, so precomposition on surface characters gives the desired rational automorphism. The inner ambiguity disappears on characters.

Conversely, [Marché and Simon](https://archive.numdam.org/articles/10.5802/ahl.82/) give one common surface-group automorphism and a sign twist. Irreducible representations with equal characters are conjugate. Projectivizing removes the signs, and the common precomposition leaves the joint image unchanged. Thus up to a flip we have

$$
 (u,v) H_i (u,v)^{-1}=H_j
 \qquad (u,v\in\mathrm{PSL}_2(\mathbb C)).
$$

The flip can be dropped by symmetry of the fibre products. Full projections imply $u,v\in D$. Intersecting with the first factor gives $uN_i u^{-1}=N_j$. Section 3 forces equality of kernels, so §2 gives $i\,T\,j$. This proves the criterion.

## 5. Forgetting the pair and retaining the classification

Use the three constructions of [Ganz, Lemmas 9.8–9.11 and §9.4](https://hexagonmath.org/pdf/2612.00860v1#page=134) for the words $w_n$. Here are the details relevant to pairwise comparison. Write $P_n=\{p_n,q\}$ and $C=\mathbb Q[X]$.

* **Affine with fixed normalization.** Take the spectrum of the subalgebra of $C$ satisfying $f(p_n)=f(q)$. The normalization recovers $X$, and the unique double fibre recovers the pair. Indeed the subalgebra has codimension one and contains the ideal of the pair, off which the map is an isomorphism. An isomorphism therefore lifts to the normalization and carries the pairs to one another. The converse follows by restriction of functions.
* **Smooth quasi-affine.** Take $U_{w_n}=X_{\rm sm}\setminus P_n$. Normality and codimension at least two recover $X$ as the affinization, so an isomorphism extends and carries the missing smooth points to one another. Again the converse is immediate.
* **Smooth affine.** Choose a row $f_n$ of length $b$ generating the reduced ideal of $X_{\rm sing}\cup P_n$. Multiply fixed generators of the singular ideal by generators of each point ideal obtained by subtracting its coordinates from ambient coordinates, taking all triple products. These three ideals are pairwise comaximal, and $b$ is fixed. Set

$$
 V_{w_n}=\{(x,y,z)\in X\times\mathbb A^b\times\mathbb A^b:
                        f_n(x)y=1\}.
$$

The projection to $U_{w_n}$ is a Zariski locally trivial affine-space bundle of rank $2b-1$. It follows that all these varieties are smooth, geometrically integral and birational to $X\times\mathbb A^{2b-1}$. An ambient automorphism matching the pairs identifies the two ideals. After pullback the two rows $f,f'$ therefore satisfy $f'=fM$ and $f=f'N$ for matrices over $C$. The common equation $fy+f'z=1$ transforms into either model by the shear $y\mapsto y+Mz$ or $z\mapsto z+Ny$ and an exchange of blocks. This works over $\mathbb Q$ in the positive case.

For the reverse implication only, use the log compactification theorem cited in §1. Ganz, Lemma 9.11 gives nonnegative logarithmic Kodaira dimension for each complex $U_{w_n}$. In brief, on a log resolution the reduced boundary added over the deleted codimension-two locus contributes exceptional coefficients $1+a_E\ge0$ relative to a log canonical compactification with rationally trivial log canonical divisor.

An isomorphism of the affine models, including after product with $\mathbb A^a$, must descend to the bases. Indeed its composite with the target projection is smooth surjective. If it varies on a source fibre, in a trivialization it has nonzero derivative along some constant fibre direction at a point. Choose a smooth local algebraic slice of dimension $\dim X-1$ through the point whose tangent maps to a complement of this derivative line, using local parameters. Translation of this slice along the direction gives a dominant generically finite morphism from the slice times $\mathbb A^1$ to the target base. This contradicts monotonicity of logarithmic Kodaira dimension, as in Ganz, Lemma 9.10. Thus the composite factors through the source base by local sections. The inverse factors likewise. The quasi-affine case now applies.

**Topology.** The connected smooth manifold $X_{\rm sm}(\mathbb C)$ admits diffeomorphisms moving $p_i$ to $p_j$ while fixing $q$, by moving along a path disjoint from $q$ with compactly supported local flows. Thus the open bases are diffeomorphic. On each base the row $f$ has the smooth right inverse $s=f^{\ast}/(ff^{\ast})$, with star denoting conjugate transpose. Translation by $s$ identifies the first affine block with $\ker f$. Since $\ker f\oplus\mathbb C$ is smoothly trivial by this splitting, the extra block makes the total space diffeomorphic to the base times $\mathbb C^{2b-1}$. This topological observation needs no compactification result.

## 6. Uniformity

All positive isomorphism witnesses above exist over $\mathbb Q$. Conversely an isomorphism over a nonzero commutative $\mathbb Q$-algebra specializes at a maximal ideal. The resulting isomorphism and inverse descend to a finitely generated subfield of the residue field, which embeds in $\mathbb C$. Thus no extra identifications arise. This argument only concerns the indicated families and needs no effective presentation of the base ring.

Trace coordinates of the pairs are computable from the words. The equations and open presentations are computable as in Ganz §§9.2–9.4. For $E$ select the column map $i\mapsto n(i)$ of §2 and take $v_i=w_{n(i)}$. No test of $E$ or choice of an isomorphism is needed to produce the objects. Over $\mathbb Q$ and $\overline{\mathbb Q}$ the upper bound follows by enumerating inverse maps on finite affine refinements and checking the identities. Over $\mathbb C$ an isomorphism between these rational models specializes to one over $\overline{\mathbb Q}$ by spreading out the inverse pair. This proves the theorem.

The construction leaves open the smooth projective question over $\mathbb Q$, the surface question and the optimal affine dimension. Its conclusion concerns the complexity of the entire isomorphism relation in fixed dimension.

## 7. A target for smooth projective varieties

The group $H$ itself gives a smaller list of requirements for an attack on the first part of Question 9.15. The following is a **sufficient condition**. We do not construct the required action.

Let $Z/\mathbb Q$ be smooth, geometrically integral and projective with nef canonical class and $o\in Z(\mathbb Q)$. Suppose the stabilizer of $o$ in $\operatorname{Aut}(Z_{\mathbb C})$ preserves a rationally specified projective linear subspace

$$
 \mathbb P(M_2\oplus M_2)\subseteq\mathbb P(T_oZ)
$$

of tangent lines, where $M_2$ denotes two-by-two matrices. Suppose its image on this subspace is exactly the projective action

$$
 (x,y)\cdot[C:D]=[xC:yD],\qquad (x,y)\in H\subset L^2
$$

using the faithful matrix lifts of §3, and every such action is induced over $\mathbb Q$. It suffices to lift the $d$ generators over $\mathbb Q$.

**Proposition.** These hypotheses imply universal ceer isomorphism for smooth projective varieties over $\mathbb Q$, already among successive blowups of this one $Z$.

**Proof.** Choose words $l_n\in L$ lifting $h_n\in G\subset Q$. Blow up $o$, then blow up the point $[l_n:I]$ in the first exceptional divisor. An element of $H$ takes $[l_i:I]$ to $[l_j:I]$ precisely when its second coordinate is scalar and its first coordinate is the same scalar times $l_j l_i^{-1}$. Since $L$ contains no nonidentity scalar, the only candidate is $(l_j l_i^{-1},1)$. Membership in $H$ is equivalent to $i\,T\,j$.

It remains to recover the two centers intrinsically. For the remainder of the proof let $n=\dim Z$, let $F$ be the strict transform of the first exceptional divisor, $J$ the second exceptional divisor and $p$ the composite blowdown. The canonical class on the resulting variety is

$$
 p^*K_Z+(n-1)F+2(n-1)J.
$$

Every curve of negative canonical degree lies in $F\cup J$ by nefness. Lines on $J$ have negative canonical degree, as do strict transforms of lines on the first exceptional divisor missing the second center. Hence the closure of their union, taking all negative canonical degree curves, is precisely $F\cup J$. The components are distinguished by Picard numbers two and one, since $F$ is a point blowup of $\mathbb P^{n-1}$ and $n\ge8$. Any isomorphism therefore descends first through the contraction of $J$ and then through the first blowdown. At each step the map to the target below the blowup is constant on the contracted fibre and descends by properness and normality, as does its inverse. The descended automorphism fixes $o$ and its projective differential matches the specified directions. Conversely any such automorphism lifts twice. The orbit calculation proves the assertion, with the c.e. upper bound by enumeration of isomorphisms. $\square$

**An obstruction to a direct construction.** The subgroup $H$ is proper in $L^2$ but Zariski dense in $\mathrm{SL}_2^2$. It contains the diagonal of $L$ and $N\times 1$. The Zariski closure of $N$ is normal in $\mathrm{SL}_2$ by density of $L$, and contains a nonscalar relator, hence is all of $\mathrm{SL}_2$. Together these give the claimed density. Thus cutting out $H$ inside $L^2$ by requiring preservation of finitely many fixed projective subvarieties in algebraic $\mathrm{SL}_2^2$-actions cannot work. Each stabilizer is Zariski closed, so it would contain the full group. A construction along these lines would need a restriction on which local linear actions extend to global automorphisms that escapes this closed-stabilizer argument.
