# Projective monodromy and geometric origin over totally real fields

This is a conditional result on [ProofAtlas 27](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). We allow repeated Hodge–Tate weights on the representation to be realized. The regularity test is on smaller representations of individual simple groups. In particular, it can handle arbitrarily large gaps on the two-dimensional generators, even with different gap parities at different real places.

We assume the stated results of OpenAI's December 31 preprints [VIII, Theorem 18.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.pdf) and [XVII, especially Propositions 3.2, 3.4 and 56.1 and Corollary 56.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVII/paper.pdf). We have not verified those preprints. The classical geometric input is [Shin, *Galois representations arising from some compact Shimura varieties*](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p09-p.pdf).

## The criterion

Use coefficients $k=\overline{\mathbb Q}_\ell$. A geometric representation is continuous, defined over a finite extension of $\mathbb Q_\ell$, unramified almost everywhere and de Rham at all places over $\ell$. Use Hodge–Tate label one for the cyclotomic character $\varepsilon$. Say that an irreducible representation **occurs** if it is a subquotient of a Tate twist of one étale cohomology group of a smooth projective variety over the given field.

Let $F$ be totally real and $V$ semisimple geometric with connected algebraic monodromy $G$. Write $\prod J$ for the simply connected cover of $G^{\rm der}$, with simple factors $J$. For each embedding of $F$ project its Hodge–Tate cocharacter to $J_{\rm ad}$ and lift rationally to $J$. On a simple $J$-module all pairwise differences in the resulting list of weights are integers since the center acts by scalars.

**Theorem.** Every irreducible constituent of $V$ occurs if for each factor at least one of the following tests passes.

1. Some nontrivial simple module has spread at most one at each embedding.
2. There is a jointly faithful collection of nontrivial self-dual simple $J$-modules such that each module $U$ passes the following test. At each embedding its weights for the indicated rational cocharacter, counted with multiplicity, are distinct. If $m=\dim U$ is even, require at some embedding a gap of at least two between consecutive entries in positions $i,i+1$ with $i$ odd, numbering from one in decreasing order.

The same holds if these assumptions first hold after a totally real extension. The first test is the eligible case of XVII. The second gives a way to handle ineligible factors without assuming that any linear lift occurs. For example, when all factors have type $A_1$, on each factor it suffices that either every standard gap is at most one or every standard gap is positive. There is no further condition on the highest weights of $V$. The standard module is faithful and alternating, and any gap greater than one passes the extra even-dimensional test. In particular over $\mathbb Q$ with connected monodromy of this derived type there is no weight restriction at all. For the standard representation of a symplectic factor one can likewise use test 2 directly. The argument does not cover arbitrary monodromy or all number fields.

## A sign forced by two tensor squares

Fix a module $U$ in test 2. The projective action $P$ of the absolute Galois group $\Gamma_F$ on $U$ factors through $J_{\rm ad}$. Choose the invariant bilinear form $B$ on $U$. Write $s=1$ for symmetric and $s=-1$ for alternating. For each real conjugation $c_v$, lift its projected element to $J(k)$ and let $A_v$ be its matrix on $U$. Then

$$
                         A_v^2=sI.                                      \tag{1}
$$

Indeed the center acts by signs since it preserves $B$, and $A_v^2=aI$ for $a=\pm1$. Both $\operatorname{Sym}^2 U$ and $\bigwedge^2 U$ descend to $J_{\rm ad}$, so are geometric over $F$. To see this, every algebraic representation of $G$ is a subquotient of sums of tensor words in the faithful module $V$ and its dual. Each simple constituent of these two squares has arithmetic weight zero, since its determinant on the connected semisimple group is trivial and VIII gives purity.

For either square $D$, let $z(D)$ denote the multiplicity of label zero at $v$. Then

$$
                 |\operatorname{tr}(c_v\mid D)|\le z(D).                  \tag{2}
$$

By VIII, Theorem 18.1(ii), the trace is the trace of the element $j$ of the real Weil group on its parameter. At weight zero the nonzero labels occur in opposite pairs exchanged by $j$, contributing zero. The remaining eigenvalues are signs. This reasoning applies also after removing any trivial direct summand.

The sum of the two zero multiplicities is $m$, because the weights on $U$ are distinct and closed under negation. The difference of the two traces, symmetric minus alternating, equals $\operatorname{tr}(A_v^2)=am$. Both inequalities (2) must therefore be equalities with the prescribed signs. In the square containing the invariant line from $B^{-1}$, saturation with a negative sign is impossible by (2) on its complement. This proves (1) at every real place.

## Producing a conjugate self-dual parameter

Set $E=F(\sqrt{-1})$ and fix a real conjugation $c$ of $F$. By XVII, Proposition 3.4, $P|_{\Gamma_E}$ has a geometric linear lift $D$ irreducible over every finite extension. Its Hodge–Tate gaps are exactly those tested above, since its projective action fixes all weight differences. Write $w$ for its arithmetic weight from VIII. The two eigenlines of the Tate module of the elliptic curve $y^2=x^3-x$ over $\mathbb Q(\sqrt{-1})$ are interchanged by $c$, have arithmetic weight one and multiply to $\varepsilon$. Twist $D$ by the power $m-1-w$ of one such line restricted to $E$. Keep the notation $D$ for the result, of weight $m-1$.

Let $A$ be the chosen lift of $c$ on $U$. For $g\in\Gamma_E$, projective equality gives scalars $b(g)$ and $\lambda(g)$ with

$$
 D(cgc)=b(g)A D(g)A^{-1},\qquad D(g)^t B D(g)=\lambda(g)B.
$$

They are characters. Put $\mu=b\lambda$, so $D^c\simeq D^\vee\otimes\mu$. The character $\mu$ is geometric by the pairing, and $\mu^c=\mu$ since $b^c=b^{-1}$ and $\lambda^c=b^2\lambda$. Its labels are all $m-1$ by the reflection rule of VIII applied to $D$ and comparison of the two lists. Thus $\xi=\mu\varepsilon^{1-m}$ has finite image by XVII, Proposition 2.5.

The point is to kill $\xi$ while retaining a CM field. Extend it to $\Gamma_F$ by setting $\xi(c)=1$, possible by invariance and $c^2=1$. For another real conjugation $c_v$ let $g=c_v c$. Write $D(g)=t A_v A$ for some scalar $t$. Then $\lambda(g)=t^2$. Since $cgc=g^{-1}$, (1) gives

$$
 D(cgc)=t^{-1} A^{-1} A_v^{-1}=t^{-1} A A_v
       = t^{-2} A D(g) A^{-1}.
$$

Consequently $\mu(g)=1$, and $\varepsilon(g)=1$ as well. The extension of $\xi$ is trivial on every real conjugation. Its fixed field $F'$ (the field of its kernel) is totally real. Over $E'=F'(\sqrt{-1})$ we have achieved

$$
                D^c\simeq D^\vee\otimes\varepsilon^{m-1}.               \tag{3}
$$

## Passing to projective cohomology

Apply VIII to $D|_{\Gamma_{E'}}$, still irreducible. If $\Sigma$ is its $L$-algebraic cuspidal correspondent, put $\Pi=\Sigma|\det|^{-(m-1)/2}$. By (3) and compatibility with field operations and twists, $\Pi^c\simeq\Pi^\vee$. The archimedean exponents are the distinct integral labels shifted by $-(m-1)/2$ and their negatives. They give cohomological infinity type. Indeed, after ordering the first exponents and subtracting the half-sum of positive roots, one obtains a dominant integral weight. Adjacent differences become the gaps minus one. Hence if $m$ is even the extra gap is precisely Shin's slight regularity condition in §7.1 (reversal preserves the odd positions).

With Shin's normalization in §2.3,

$$
 \mathcal L_m(\Pi_v)=\operatorname{rec}(\Pi_v^\vee)|\cdot|^{-(m-1)/2}
                    =\operatorname{rec}(\Sigma_v^\vee).
$$

Thus Shin's Theorem 7.5, VIII and Chebotarev identify $R_\ell(\Pi)$ with $D^\vee$ over $E'$. Only the unramified comparisons are needed. We spell out why this use of Shin gives occurrence. In the proof of Theorem 7.5, Steps I and II pass to auxiliary CM extensions where Proposition 7.4 applies. The restrictions agree after semisimplification by the unramified comparison, as in (7.7). Cuspidality persists here by VIII and irreducibility on every open subgroup. In Proposition 7.4, (7.4) and Corollaries 6.8 and 6.10 obtain the representation, up to auxiliary character twists and multiplicity, in the cohomology of compact PEL Shimura varieties. A nonzero multiplicity in a virtual difference also suffices, by taking a constituent in one term. The algebraic coefficient systems are realized up to Tate twist in the cohomology of powers of the universal abelian scheme, as recalled in §7 before Lemma 7.12. These total spaces at neat finite level are smooth projective. The auxiliary algebraic character twists and their inverses occur by XVII, Proposition 3.2. Thus the selected lift occurs after finite extension, including after undoing the initial elliptic twist and taking duals.

Finally, the jointly faithful modules of each factor generate all its simple modules under tensor products, duals and subquotients. On each tensor word a lift of a Galois element differs from the corresponding action of a preimage in the simply connected group by a scalar. Every invariant splitting therefore persists. Tensoring across the factors of test 2 gives all the required lifts up to geometric characters. This is the argument of XVII, Corollary 56.2, with jointly faithful modules in place of the selected fundamental modules. Proposition 56.1 there handles the factors of test 1 and the remaining characters. The operations preserve occurrence by Künneth and Poincaré duality. Finite descent follows by induction and Frobenius reciprocity, viewing a smooth projective variety over a finite extension as a smooth projective scheme over the base, or using Weil restriction and the cohomological inclusion described in XVII, §54. A simple constituent of a finite direct sum occurs in a single term. This proves the criterion.
