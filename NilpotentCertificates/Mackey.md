# Replacing fusion by a list of normalizers

The [one-vertex criterion](../OneVertexKernels/Extension.md) uses a conjugacy condition on each nonabelian Sylow subgroup. We replace it by normalizer tests on a list constructed inside the proposed group. The list follows chains of maximal subgroups, continuing only at steps with nonzero cyclic norm. In particular the list can be short even when the proposed group has a quotient $C_p\wr C_p$.

## The list and the theorem

For a finite $p$-group $S$ write

$$
 V(S)=S/\Phi(S),\qquad \Phi(S)=S^p[S,S].
$$

For a maximal subgroup $T<S$ let $J$ be the action by conjugation of an element of $S\setminus T$ on $V(T)$. Since $T$ is normal of index $p$, we have $J^p=1$. Use the norm

$$
             N_{S,T}=1+J+\cdots+J^{p-1}=(J-1)^{p-1}.
$$

It is independent of the generator of $S/T$. Start at $S$ and descend to all maximal subgroups $T$ with $N_{S,T}\ne0$, repeating the rule at each new group. Denote the set of all groups reached **below** the root by $\mathcal L(S)$. Repeated subgroups may be merged. The trivial group never occurs, and an abelian root gives the empty list.

**Theorem 1.** Let $1\ne H\le K$ be nilpotent, with $K$ a finite permutation group acting faithfully on $\Omega$. For each prime $p$ dividing $|H|$ put $P=H_p$ and $B=H_{p'}$, so $H=P\times B$. Then $K=H$ if and only if all three conditions hold.

1. $N_K(H)=H$.
2. For every such prime and every $A\in\mathcal L(P)$,
   $N_K(AB)\le H$.
3. For one representative $x$ of each $H$-orbit, $C_K(H_x)\le H$.

In condition 2 one may instead use the weaker $N_K(A)\cap C_K(B)\le H$. At a single prime only $N_K(A)\le H$ is needed. If $H$ is a $p$-group and transitive on each color and $K$ preserves each color setwise, condition 3 may be omitted.

There is no size bound in this equivalence. We prove polynomial list bounds below. A short list alone does not guarantee easy normalizer calculations in an unknown graph group.

## Transfer on a chain

We recall the double coset argument explicitly. Background for the cyclic norm and the relation to control of transfer is given by [Díaz, Glesser, Park and Stancu, Section 3](https://arxiv.org/pdf/1002.4343#page=7) and the [projected transfer proof](../OneVertexKernels/Transfer.md).

For $A\le S$ in a finite $p$-group let

$$
                     v_A^S:V(S)\longrightarrow V(A)
$$

be transfer. Choose representatives $t_i$ of the left cosets $t_i A$ and write $x t_i=t_{x i}a_i(x)$. Send $x$ to the sum of the classes of $a_i(x)$ in $V(A)$. Multiplying the equations and reindexing proves additivity. Changing representatives adds terms that cancel in the sum. The map factors through $V(S)$. For $A\le T\le S$,

$$
                       v_A^S=v_A^T v_T^S,
$$

as is seen by multiplying representatives of $S/T$ by representatives of $T/A$ and summing first over the latter. Dualizing gives corestriction on homomorphisms into the additive group of $\mathbb F_p$. The coset formula also defines transfer from an arbitrary finite group to the elementary abelian quotient of a $p$-subgroup.

For a maximal $T<S$, an element $x\in T$ maps to $N_{S,T}(x\Phi(T))$ by taking successive powers of a generator modulo $T$ for the representatives. An element $x\notin T$ maps to the class of $x^p$ by taking its own successive powers.

Filter $V(S)$ by the subspaces

$$
      F_i(S)=\operatorname{span}\{x\Phi(S):x^{p^i}=1\},\qquad i\ge0.
$$

This starts at $F_0(S)=0$. Every group homomorphism between $p$-groups respects this filtration on the induced linear maps. Transfer respects it as well by the maximal-step formulas and transitivity. In particular, when $N_{S,T}=0$,

$$
                  v_T^S(F_i(S))\subseteq F_{i-1}(T)
                  \qquad(i\ge1).
$$

For elements inside $T$ this is zero, and for elements outside $T$ it follows by taking $p$th powers. Consequently, for any proper $A<S$ outside $\mathcal L(S)$, $v_A^S$ strictly lowers the filtration. Indeed any chain through maximal subgroups to $A$ contains a zero-norm step. The filtration need not be computed.

## The normalizer witness

**Lemma.** Let $S$ be a Sylow $p$-subgroup of a finite group $G$, and suppose $D=N_G(S)$ is nilpotent. If

$$
                  N_G(A)\le D\qquad(A\in\mathcal L(S)),
$$

then $G$ has a normal $p$-complement. In fact it is enough to rule out elements of $p$-power order in $N_G(A)\setminus S$ for those $A$.

**Proof.** Compose transfer from $G$ to $V(S)$ with restriction to $S$ to get an endomorphism $R$ of $V(S)$. Group the cosets of $G/S$ by $S$-orbits. For a representative $gS$ of such an orbit set

$$
                    A_g=S\cap gSg^{-1}.
$$

Taking representatives of the form $t_i g$ with $t_i$ representing $S/A_g$ gives the Mackey formula

$$
        R=\sum_{g\in S\backslash G/S} c_g\,v_{A_g}^S ,
        \qquad c_g:V(A_g)\longrightarrow V(S)
        \text{ induced by }u\longmapsto g^{-1}ug .
$$

Here the sum uses one representative per double coset. For $g\in D$ each summand is the identity. Indeed the $p'$-part of $D$ centralizes $S$ and inner automorphisms of $S$ act trivially on $V(S)$. These summands together give $[D:S]I$, with scalar prime to $p$.

If $g\notin D$, then $A_g$ is proper in $gSg^{-1}$. The normalizer property of finite $p$-groups gives

$$
                 N_{gSg^{-1}}(A_g)> A_g .
$$

An element of this difference is outside $S$ by the defining intersection. It is a $p$-element, so is outside $D$, whose unique Sylow $p$-subgroup is $S$. This is the promised witness if $A_g$ belongs to the list.

Under the hypotheses, every remaining summand strictly lowers the filtration. Hence $R$ is invertible. Postcomposing transfer with $R^{-1}$ extends the natural map $S\to V(S)$ to $G$. Thus $(G'G^p)\cap S=\Phi(S)$, and [Tate's transfer theorem, Theorem 3.2(ii) and (iv) in Reid](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2D8C914CDC4E50919BF771D35D779620/S1446788714000834a.pdf/the-number-of-profinite-groups-with-a-specified-sylow-subgroup.pdf#page=6) with intermediate group $S$ gives a normal $p$-complement, as in [the transfer argument](../OneVertexKernels/Fusion.md#single-prime-alternatives). This proves the lemma.

### Proof of Theorem 1

Necessity at equality is immediate. For sufficiency suppose $H<K$ and choose $M$ minimal strictly above $H$. Call a prime surviving if $P=H_p$ is not normal in $M$. Some prime survives by condition 1. For each surviving prime $N_M(P)=H$ by maximality. Then $P$ is Sylow in $M$, since its normalizer in a strictly larger $p$-subgroup would be strictly larger than $P$.

If at least two primes survive, [the two-prime fusion argument](../OneVertexKernels/Fusion.md#normal-complements-for-two-or-more-primes) gives a normal $p$-complement in $M$ for every surviving $p$. Indeed a second surviving Sylow subgroup centralizes each subgroup of $P$, and Sylow conjugacy inside that centralizer realizes every induced normalizer automorphism by an element of $H$.

If only $p$ survives, $B$ is normal in $M$. For any listed $A$, every element of $N_M(A)$ normalizes $AB$, so the lemma applies to $G=M$, $S=P$ and $D=H$. To see why the weaker version also works, set $G=C_M(B)$. This normal subgroup contains $P$, so it cannot lie in $H$, where $P$ would be its characteristic Sylow $p$-subgroup. Hence $M=HG$. Apply the lemma in $G$ with $D=H\cap G=P\times Z(B)$. Its normal $p$-complement $T$ is characteristic in $G$ and therefore normal in $M$. Since $G=TP$ and $B$ centralizes $G$, $TB$ is a normal $p'$-subgroup of $M$ and $M=TBP$. This gives the same conclusion.

These normal complements are precisely the input to [Sections 1–3 of the extension proof](../OneVertexKernels/Extension.md#1-choose-a-minimal-extension). Explicitly, intersect them to obtain $M=N\rtimes H_\sigma$ for the surviving primes $\sigma$, with $N\cap H=H_{\sigma'}$. That proof produces a nonzero elementary abelian section $N/H_{\sigma'}$ and, at some vertex $x$, a centralizing lift in $C_M(H_x)\setminus H$. It applies also when the characteristic of the section divides $|H_{\sigma'}|$. This contradicts condition 3.

For a single prime in $|H|$, a normal $p$-complement in $M$ acts trivially if each color is one $H$-orbit. Indeed its orbits within each color have common size dividing a power of $p$, and this size is prime to $p$. Faithfulness then forces $M=H$. This proves the stated omission.

## Two ways to shorten the tests

### Characters already known to extend

In the lemma, let $E\le V(S)^*$ be a subspace whose characters are known to extend to $G$. It can be zero. Set $U=E^\perp\le V(S)$. Stop a branch at $A$ **without** requiring its normalizer test if

$$
                              v_A^S(U)=0 .
$$

All further transfers on the branch also kill $U$. To prove sufficiency, if the restrictions of characters of $G$ did not span $V(S)^*$, take a nonzero vector $z$ annihilating all these restrictions. Then $z\in U$ and $R(z)=0$, since every coordinate of transfer from $G$ is such a character. For the least $i$ with $z\in F_i(S)$ the double coset argument gives

$$
                      R(z)\equiv [D:S]z\pmod{F_{i-1}(S)},
$$

a contradiction. Indeed the newly skipped summands vanish on $z$ and the original skipped summands lower the filtration. All characters therefore extend, which suffices by Tate's theorem.

In particular one can stop everywhere if the sum of the images of all maximal-subgroup corestrictions lies in $E$. This follows by duality and transitivity. For applications on the original group, restrictions of [graph-defined homomorphisms](../OneVertexKernels/Verification.md#seeing-the-frattini-quotient) into the additive prime field can supply $E$. A homomorphism on the proposed group alone has no such guarantee. Cumulative transfer matrices are computed by multiplying the maximal-step matrices given above.

### Testing on projected groups

Fix a prime $p$ and homomorphisms $\rho_i$ of $K$ to finite groups satisfying

$$
                         \bigcap_i\ker(\rho_i|_P)\le\Phi(P).
$$

Write $S_i=\rho_i(P)$. In Theorem 1 one may replace condition 2 at this prime by the following tests. For each $A\in\mathcal L(S_i)$ put $\widehat A=(\rho_i|_P)^{-1}(A)$ and require

$$
                            N_K(\widehat A B)\le H .
$$

Here the possible shortening by characters uses characters extending on the projected group itself.

To prove this, only the case in which $p$ alone survives in $M$ needs checking. Let $G_i=\rho_i(M)$. The group $S_i$ is Sylow in $G_i$. Moreover $N_{G_i}(S_i)=\rho_i(H)$, which is nilpotent. In fact for **any** $A\le S_i$ the group $\widehat A$ is Sylow in the preimage of $A$ in $M$, by the Sylow order formula for the projection. A lift of an element of $N_{G_i}(A)$ conjugates $\widehat A$ to another such Sylow subgroup. Adjust it on the left by an element of that preimage to normalize $\widehat A$. This changes its projection only by left multiplication by a member of $A$. For $A=S_i$ this proves the normalizer equality. For listed $A$, the adjusted lift normalizes $\widehat A B$ since $B$ is normal in $M$. The required test therefore implies $N_{G_i}(A)\le \rho_i(H)$.

The lemma gives a normal $p$-complement in each $G_i$, hence a homomorphism $G_i\to S_i$ restricting to the identity on $S_i$. Compose with the projections and take their product. The image of $M$ is a $p$-group, hence equals the image of its Sylow subgroup $P$. On $P$ the kernel lies in $\Phi(P)$, so the product map followed by the induced map to $V(P)$ extends the Frattini quotient. Tate's theorem again gives the needed normal complement. This includes the [no-wreath projection criterion](../OneVertexKernels/Transfer.md) when all the projected lists are empty.

## Finding the nonzero norm steps

One can try all maximal subgroups using the hyperplanes of $V(S)$. Here is another method that permits large generator numbers. Write $\gamma_1(S)=S$ and $\gamma_{j+1}(S)=[\gamma_j(S),S]$. Use the elementary abelian quotient

$$
                Z_S=\gamma_p(S)/\bigl(\gamma_{p+1}(S)\gamma_p(S)^p\bigr).
$$

**Lemma.** All maximal $T<S$ with nonzero norm can be found in time polynomial in the permutation degree and $|Z_S|$. There are at most $3|Z_S|$ such subgroups. Each satisfies $\gamma_p(T)<\gamma_p(S)$.

**Proof.** First recall why a nonzero norm gives a surjection

$$
                     S\longrightarrow W=C_p\wr C_p
$$

taking $T$ onto the base, with $T$ precisely its preimage. Choose $\lambda\in V(T)^*$ with $\lambda(J-1)^{p-1}\ne0$. Then the forms $\lambda J^i$ for $0\le i<p$ are independent. Indeed the forms $\lambda(J-1)^i$ are independent by multiplying a putative relation by a power of $J-1$ isolating its least nonzero coefficient, and the two lists are related by a triangular change of basis. Map $T$ onto the base using the $p$ forms as coordinates. For $g\in S\setminus T$ inducing $J$, conjugation by $g$ acts by a cyclic shift. The image of $g^p$ is constant of value $\lambda(g^p\Phi(T))$. Send $g$ to the shift with a base vector whose coordinate sum is this value. Its $p$th power is the required constant vector. These relations give a homomorphism by the normal form $t g^j$ for $0\le j<p$, and it is onto. Conversely the shift has nonzero norm on the base of $W$, so any preimage of the base under a surjection has nonzero norm. This is the [cyclic-module criterion](../OneVertexKernels/Transfer.md#testing-a-local-group).

Write $C$ for the base of $W$ and $J_0$ for its shift. For $j\ge2$,

$$
                        \gamma_j(W)=(J_0-1)^{j-1}C.
$$

This follows successively by commuting with the shift. Hence $\gamma_p(W)$ has order $p$, and $\gamma_{p+1}(W)=1$. Since the image of $T$ is abelian, $\gamma_p(T)$ maps to one, proving the strict decrease.

For every nonzero linear functional $\theta$ on $Z_S$ take the span of the forms on $V(S)$

$$
                x\longmapsto\theta([u,x]),\qquad u\in\gamma_{p-1}(S).
$$

The quotient in the definition makes these commutators central of exponent dividing $p$, so they are additive in each variable and it suffices to take generators for $u$. One of the functionals $\theta$ comes from any given surjection to $W$ by identifying $\gamma_p(W)$ with $\mathbb F_p$.

* For odd $p$, $\gamma_{p-1}(W)$ is inside the abelian base and does not centralize the shift. Thus for this $\theta$ the span has dimension one and its kernel in $S$ is $T$.
* For $p=2$, $W$ is dihedral of order eight. Its commutator pairing on $W/\Phi(W)$ is a nondegenerate alternating pairing of dimension two. Indeed its center equals $\Phi(W)$ and has order two. Thus for this $\theta$ the span has dimension two and contains a form with kernel $T$.

For odd $p$ keep kernels from spans of dimension one. At two keep the three kernels from each span of dimension two. Check the actual norm in each case and discard duplicates. These steps prove the list bound. The computations of $\gamma_j$, $Z_S$, Frattini quotients and matrices use only [ordinary permutation group and elementary section operations](../NilpotentGroupRecognition/Graded.md#2-central-layers-and-their-affine-actions). In particular to compute the denominator of $Z_S$ one can adjoin generator $p$th powers to $\gamma_{p+1}(S)$, since the intervening quotient is abelian. This proves the lemma.

### A polynomial bound for the whole list

Suppose every subgroup of $\gamma_p(S)$ is generated by at most a fixed $b$ elements. Then $\mathcal L(S)$ and its construction have polynomial size and time in the degree $n$, uniformly in $p$. Indeed $|Z_T|\le p^b$ at every node $T$. For an order bound put $Q=\gamma_p(S)$ and take a maximal abelian normal subgroup $A$ of $Q$. It is self-centralizing in $Q$. Otherwise $C_Q(A)/A$ is nontrivial and normal in $Q/A$, and contains a subgroup of order $p$ central there. Its preimage would be a larger abelian normal subgroup. Thus $|Q:A|\le|\operatorname{Aut}(A)|\le |A|^b$. Also $|A|\le n^b$ since the exponent of a permutation $p$-group in degree $n$ is at most $n$. Consequently $|Q|\le n^{b(b+1)}$. Each step decreases the order of the current $\gamma_p$ by at least a factor $p$. Depth at most $b(b+1)\log_p n$ and branching at most $3p^b$ give a polynomial bound.

A directly checkable sufficient hypothesis is that $Q$ has bounded nilpotence class and bounded generator number. If both are at most $b$, each $\gamma_j(Q)/\gamma_{j+1}(Q)$ is abelian generated by at most $b^j$ elements, using simple commutators on generators. Intersecting a subgroup with this series bounds its generator number by $\sum_{j=1}^b b^j$, since subgroups of an abelian $p$-group need no more generators than the whole group. This includes cyclic $Q$ of unbounded order, with no bound on the generator number of $S$.

More generally one may set fixed polynomial budgets on the number of distinct nodes visited and on $\min(|V(T)|,|Z_T|)$ at each. Reject upon exceeding a budget. The two enumeration methods above implement this rule without enumerating the ambient groups.

## When a single level suffices

Suppose either that $S$ has nilpotence class at most $p$, or that its class is at most $2p-2$ and $\gamma_p(S)$ has exponent dividing $p$. Then in the normalizer lemma one needs to test only the first level of $\mathcal L(S)$.

Indeed let $S>T>A$ be two successive maximal steps and take $x^{p^i}=1$ in $S$, $i\ge1$. If $x\notin T$, the first transfer already reduces the order bound. For $x\in T$ its norm class in $V(T)$ is represented by

$$
                     y=[x,g,\ldots,g]\in\gamma_p(S)
$$

with $p-1$ copies of $g\in S\setminus T$, using $[x,g]=x^{-1}g^{-1}xg$ and $J$ induced by $x\mapsto g^{-1}xg$. This follows by applying $J-1$ repeatedly. In the first class range the weight-$p$ commutator is multiplicative in its first argument, so $y^{p^i}=1$. For this multiplicativity one can successively commute a product with $g$, at weight $j$ working modulo $\gamma_{j+1}(S)$. At weight $p$ the error vanishes. In the second range the order bound on $y$ follows from the exponent assumption.

If $y\notin A$, the second transfer sends it to the class of $y^p$. If $y\in A$, the second norm is represented by a commutator in $\gamma_{2p-1}(S)=1$. Thus the composite always lowers the filtration strictly. Every subgroup of index at least $p^2$ can therefore be skipped in the proof of the lemma.

For example $C_p\wr C_p$ itself has class $p$. This argument permits its presence and only asks the normalizer questions at index $p$. For $p=2$ it covers all groups of class two.

### Commuting factors

If $S$ is supplied as a product of pairwise commuting subgroups $S_i$, the first level can be found by applying the first-level procedure separately to these subgroups. Indeed in any surjection onto $W=C_p\wr C_p$ one factor maps onto $W$ and all others map into its center, contained in the base. To see this, $W/\Phi(W)$ has dimension two, given by coordinate sum and shift. The commutator modulo $\gamma_3(W)$ gives a nonzero alternating pairing on that space, since $\Phi(W)=\gamma_2(W)$ and $\gamma_2(W)/\gamma_3(W)$ has order $p$. Pairwise orthogonal subspaces spanning this plane include the entire plane as one of the subspaces. That factor maps onto $W$ by Frattini generation. The claim about the center follows as any nonzero shift acts nontrivially on the base.

Accordingly take each listed maximal subgroup of $S_i$ with the product of all remaining factors, retaining only maximal subgroups of $S$ with nonzero norm. This requires no uniqueness of factorization. It suffices that the indicated factors commute and generate $S$.

## A depth bound for every fixed nilpotence class

A bound on class alone suffices for a constant depth cutoff, even when the exponent is unbounded. We give a coarse explicit bound to avoid assuming a regularity property of the group.

For fixed $p$ put $a(1)=0$ and

$$
                a(c)=2a(c-1)+\lfloor\log_p c\rfloor\qquad(c\ge2).
$$

If a finite $p$-group $R$ of class at most $c$ is generated by elements of order at most $p^i$, its exponent divides $p^{i+a(c)}$. To see this, use induction on $c$, the abelian case being immediate. For any generator $x$ and any $y\in R$, the subgroup generated by $x$ and $x^y=y^{-1}xy$ has class at most $c-1$. Indeed its commutator subgroup is in $\gamma_3(R)$ because the two generators coincide modulo $\gamma_2(R)$, and its subsequent lower central terms stay at least one step deeper. By induction $[x,y]$ has order at most $p^{i+a(c-1)}$. These commutators generate $R'$ as $x,y$ vary. For instance the subgroup they generate contains $x^{-1}x^y$ for every $y$, and the conjugate $(x^z)^{-1}x^{yz}$ is again a product of two such differences or their inverses. Applying induction to $R'$ gives exponent dividing $p^{i+2a(c-1)}$.

Set $m=p^{i+a(c)}$. In the [Hall–Petresco formula, Lemma 3.3](https://arxiv.org/pdf/1906.08513#page=21) expressing $u^m v^m$ as $(uv)^m$ times correction factors, each correction is an element of $\gamma_j(R)$ raised to $\binom m j$, for $2\le j\le\min(c,m)$. Since

$$
          v_p\left(\binom m j\right)\ge v_p(m)-v_p(j)
                      \ge i+2a(c-1),
$$

every correction vanishes. Thus the $m$th power map is a homomorphism and kills the generators, proving the assertion.

Take a chain of maximal steps from $S$ of class at most $c$. Track an element representing its successive transfers, starting at $x$ of order at most $p^i$. At each step we may either take the $p$th power if the element is outside the next subgroup, or replace it by a commutator with $p-1$ additional entries as in the preceding proof if inside. Each commutator step increases the lower central weight in $S$ by at least $p-1$. It increases the base-$p$ logarithm of the order by at most $a(c)$, since the result lies in the normal closure in $S$ of the current element, generated by its conjugates. Each power step decreases that logarithm by one unless the element is already trivial.

Thus for a nonidentity final representative there are at most $\lfloor(c-1)/(p-1)\rfloor$ commutator steps. At any depth greater than

$$
                   (1+a(c))\left\lfloor\frac{c-1}{p-1}\right\rfloor
$$

the final order is at most $p^{i-1}$ for $i\ge1$. Transfer strictly lowers the filtration there. The normalizer test may stop at the displayed depth. The trivial group needs no such bound. For a nontrivial subgroup of a permutation group in degree $n$, the class is at most $\log_2(n!)$, so even this coarse bound has polynomial bit length.

## Total recognition languages

Use graphs with optional vertex colors, and any fixed polynomial-time invariant refinement. Fix positive integers $b,d,k$. On the full group $H$ impose the following requirements.

1. $H$ is nontrivial nilpotent. In total at most $k$ of its vertex orbits occur in pairs of distinct orbits of the same color with sizes comparable by divisibility, counting equality.
2. On each color the image $S$ of each Sylow $p$-subgroup has at most $d$ generators.
3. For each such $S$ the norm list is empty, or $p\le b$ and the list has depth at most $b$ after stopping at level one whenever either single-level class condition holds. Use also the depth bound for class $c$ above, taking the actual class of $S$ and the smaller applicable stopping depth.

**Theorem 2.** This language belongs to $\mathsf{UP}$. The rejection guarantee includes every graph with nonnilpotent full automorphism group.

Guess the [canonical table](../OneVertexKernels/Verification.md#convention-for-total-languages) of $H$, verify its group conditions and check all three requirements. Use the actions on the colors as the projections. Together they are faithful. The first levels use at most $p^d$ hyperplane trials per root. When the list is nonempty $p$ must be bounded, and the subgroup at depth $j\le b$ has index $p^j$ in its root. Its generator number is at most $p^j d$ by Schreier generators. Thus constructing the necessary list and checking that there is no required further step costs polynomial time. The class and exponent tests use lower central series and generator powers in the relevant abelian term. In the second class condition that term is abelian because $[\gamma_p(S),\gamma_p(S)]\le\gamma_{2p}(S)=1$.

For $H$ and each subgroup $\widehat A B$ of the projected test apply the [graded comparison](../NilpotentGroupRecognition/Graded.md) on the graph against itself with this subgroup on both sides. Require the returned group of graph maps to be contained in $H$. It contains the normalizer in the full graph group. At equality the test always succeeds.

Here are the budgets. Every tested subgroup has index at most $b^b$ in $H$. Its Sylow factors are unchanged except at the tested prime, where the index is bounded by $b^b$. On **any** color, the corresponding images have index at most that bound in the original images and have at most $b^b d$ generators by Schreier. On each orbit the local Sylow actions of the graded comparison are further images. With the trivial initial flags, the product of projective group orders there is at most the orbit size to power $(b^b d)^2$, since each prime in the product divides the orbit size.

Each old orbit splits into at most $b^b$ new orbits. On splitting by $\widehat A B$, the ratio of an old orbit size to a constituent orbit size is a power of the tested prime. Indeed the subgroup contains the other Sylow factors, and point stabilizers split into their primary parts. Thus orbits of equal new size in the same color can come from distinct old orbits only if those old sizes were comparable. The multiplicity is at most $b^b\max(1,k)$, sufficient for the factorial bound.

Finally use the [bounded comparable orbit test](../OneVertexKernels/Bounded.md) at each prime $q\le n$, requiring every returned subgroup to be contained in $H$. To see why this suffices in place of condition 3, the normal complements above give exactly the input to [the centralizing lift construction](../OneVertexKernels/Extension.md#2-a-section-and-its-centralizing-lifts). In a proper extension it provides a $q$-subgroup outside $H$ in the sense of noncontainment, normalized by $H$ and centralizing $H_q$, with elementary abelian image on the set of $H_q$-orbits. The cited test covers that subgroup. Hence no proper table passes. For the true table all groups calculated inside the graph group lie in $H$, and the canonical table is unique. This proves Theorem 2.

In particular, if each color is transitive, the comparable-orbit count is zero. More generally, for any fixed bounds on local generator numbers and local nilpotence class the theorem applies under requirement 1. Indeed primes larger than the class give empty lists and the remaining primes and required depths are bounded in terms of the class alone. This allows local wreath quotients, unbounded exponents and unbounded global generator numbers.

### Bounding orbit counts separately on each color

One may replace the total bound in requirement 1 by the condition that in each color at most $k$ orbits participate in such pairs. In particular each color can have up to $k$ orbits of arbitrary sizes, or more when few are comparable. The same $\mathsf{UP}$ conclusion holds. The preceding multiplicity estimate is then immediate. In the final step apply [the combination theorem](Combination.md#the-combination-theorem) at each $q$ to the lists from the bounded comparable orbit test on the individual colors, using the translation groups in that test. Each listed group there is a $q$-group, since it acts by translations on the blocks of Sylow orbits with kernel inside a product of equivariant permutation groups of transitive $q$-sets. Each such equivariant group acts freely, so its order divides the size of the set. For colors of size smaller than $q$ use the trivial group. Every true witness restricts to covered elements on all colors simultaneously, and the combination theorem therefore returns a subgroup of the graph group containing it. This gives the required containment test, also for arbitrarily many colors with repeated orbit sizes.

### A version with individual budgets

One can instead impose the polynomial list budgets above, the graded budgets separately on $H$ and on all tested subgroups, and the same bound on comparable orbits. These are deterministic conditions on the true table. The same proof gives a total language in $\mathsf{UP}$. For this version one may use the original group as the only projection, with no global bound on generator number. One may also use a fixed polynomial-time choice of commuting factors, checking commutation and generation and imposing the enumeration budgets on those factors when computing a first level.

For example take the direct product of a dihedral group of order eight and $m$ independent cyclic groups of order two, acting on a separately colored four-cycle and $m$ separately colored isolated edges, one color per component. This is the full graph group. The generator number tends to infinity and the whole group has a dihedral wreath quotient. Its commutator subgroup has order two, so the commutator method tries at most three maximal subgroups. All colors have size at most four, so the graded budgets are uniform. Taking direct products of arbitrarily many separately colored four-cycles instead also works by the commuting-factor calculation, using the subgroups supported on the individual components. In this last family even the rank of the commutator subgroup is unbounded.
