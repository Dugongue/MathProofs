# Exact profinite fibres of higher-rank lattices

For a lattice in $L_{m,n}=\mathrm{SL}_m(\mathbb R)^n$, $m\ge3$, count the **abstract commensurability classes** of lattices in this same ambient group having a representative with the prescribed profinite completion. Call this number the fibre size. The competitors can be arbitrary lattices, including reducible and uniform ones. We also obtain the same count on weakening isomorphism of completions to isomorphism of open subgroups. We make no assertion about arbitrary finitely generated groups outside the lattice category.

## Principal results

1. Every positive integer $h$ occurs as the exact fibre size of a torsion-free nonuniform lattice in a **simple** group $\mathrm{SL}_m(\mathbb R)$. One can take $m=4h-2$ for $h\ge3$.
2. Fix $q=2^r$, $r\ge2$, and let $C(q)$ count permutations $f$ of $\mathbb F_2^r$ for which $x\mapsto x+f(x)$ is a permutation. In $L_{9,4q}$ a single completion occurs in precisely
$$
(17q^2+19q)C(q)
$$
commensurability classes. Their simply connected rational groups become mutually isomorphic over a common number field of least possible degree $3q/2$. Even the degree of every such field is divisible by $3q/2$.
3. There is a sharp joint growth law. Use totally real multiquadratic coefficient fields of total degree $n$, allowing products and repetitions. Over each use a central simple algebra of degree 9 and index dividing 3, and take its reduced-norm-one group. Count $t$ distinct rational primes below the finite places where any algebra is nonsplit. If $M(n,t)$ is the largest **full** fibre size of these arithmetic lattices in $L_{9,n}$, then uniformly for $n\ge16$ and $t\ge0$,
$$
\log M(n,t)=\tfrac14 n\log n+t\log B(n)+O(n),\qquad
 B(n)=\max_{0\le k\le n}2^k\binom nk.
$$
In particular, at fixed $n$ the exact exponential base in the ramification parameter is $B(n)$.

The proof combines the complete-mapping construction for étale algebras with local Brauer invariants. The local opposition mechanism already occurs in Kammeyer and Kionke, §3.7. The point here is to exhaust the fibres and count the simultaneous choices, including the interaction with varying ground fields. Compare also the congruence rigidity criteria of Baumann and Kammeyer.

## 1. A counting rule that includes all competitors

Take a product $R=\prod_i K_i$ of totally real number fields of total degree $n$. Let $A_i$ be central simple algebras over $K_i$ of degree $m$, split at infinity. Suppose the least common multiple $d$ of their indices is a proper divisor of $m$. Write
$$
\mathcal H=\prod_i\operatorname{Res}_{K_i/\mathbb Q}\mathrm{SL}_1(A_i).
$$
The arithmetic subgroups in this note can be taken as the intersections of rational points with compact open subgroups of the finite adelic group. Each factor is isotropic over its defining field since its matrix size over the underlying division algebra is at least two. Its archimedean rank is at least two, and there is a real factor that is not topologically simply connected. Consequently the congruence kernel is trivial by [Kammeyer and Kionke, Theorem 2.4](https://arxiv.org/pdf/2009.13442). By strong approximation the profinite completion is the chosen compact open subgroup. Borel–Harish-Chandra and the compactness criterion give nonuniform lattices.

Count the following data up to the equivalences given below.

* Take every étale algebra $R'=\prod_j F_j$ isomorphic to $R$ over each $\mathbb Q_p$.
* At each finite place of each $F_j$ assign a Brauer invariant in $\frac1d\mathbb Z/\mathbb Z$. At every rational $p$, within each isomorphism type of local extension of $\mathbb Q_p$, the multiset of invariants **up to individual signs** must agree with the original multiset.
* Require sum zero for each field, with zero invariants at infinity. Divide by field isomorphisms including permutations of isomorphic factors, and by simultaneous negation on each whole field independently.

The resulting count is the fibre size. We give the details, especially the upper bound.

First the fields $F_j$ are totally real. Indeed in a common Galois extension the permutation characters on geometric embeddings agree by Chebotarev, so complex conjugation fixes all embeddings of either algebra. The same argument shows that every companion splits in any finite Galois splitting field of the original. Brauer–Hasse–Noether and equality of period and index over number fields realize precisely the indicated invariant lists by degree-$m$ algebras. Locally the groups are isomorphic because opposite algebras give isomorphic groups by inversion. The isomorphisms assemble to a finite adelic isomorphism by choosing the usual integral identifications at almost all places, where the algebras split over their centers. Thus one compact open can be transported to every group, giving exactly the same completion. It can initially be chosen to have a torsion-free projection at one rational prime by taking a sufficiently small analytic subgroup. More precisely take a product open with this projection. Rational points inject into that local group, so the resulting arithmetic subgroups are torsion-free.

For exhaustiveness, Margulis arithmeticity applied after decomposition into irreducible lattices gives, up to abstract commensurability, a product of arithmetic groups of simply connected absolutely almost simple groups over number fields. Here one uses the standard arithmeticity formulation up to central isogeny and omission of compact real factors. Passing between isogenous models preserves abstract commensurability by the arithmetic subgroup theorem for images under isogenies and passage to torsion-free finite index. Every irreducible block has higher rank. Denote the product after rational restriction of scalars by $\mathcal J$. Its dimension is at least $n(m^2-1)$, with excess exactly the dimension of the omitted compact archimedean groups.

For every prime $p$ an open subgroup of the given completion maps continuously onto a compact open subgroup of $\mathcal J(\mathbb Q_p)$ by strong approximation. Indeed take the common finite-index subgroup on the arithmetic side and use that finite-index subgroups induce open subgroups on completion. If the completions were only commensurable, intersect further with the corresponding open subgroups. No congruence kernel assumption on $\mathcal J$ is needed.

Shrink the source to a product of compact opens, full integral at almost every prime, and shrink the target to its image, still open. The factors at $\ell\ne p$ have finite image, being virtually pro-$\ell$ in a virtually pro-$p$ group. All but finitely many have trivial image since continuity puts their images in a torsion-free open subgroup. Their total image is therefore finite. The $p$-factor has open image. Differentiating this continuous homomorphism of $p$-adic Lie groups gives a surjection
$$
 \operatorname{Lie}\mathcal H_{\mathbb Q_p}\longrightarrow
 \operatorname{Lie}\mathcal J_{\mathbb Q_p}.
$$
Here one uses automatic analyticity and the Lie algebra of the image of a compact group. Dimension forces equality, no omitted compact factors, and a Lie isomorphism at every prime.

There are no complex archimedean places since the noncompact real simple factors are split of type $A_{m-1}$ and a complex group viewed as real is not absolutely simple. The simple ideals of the $p$-adic Lie algebra give exactly the local fields by their centroids. Indeed over an algebraic closure the simple ideals correspond to embeddings of the local fields and the centroid consists of one scalar per embedding. Descent gives the fields with the individual absolutely simple Lie algebras over them. A simple Lie algebra in characteristic zero determines its simply connected semisimple group, via the simply connected cover of the identity component of its automorphism group. Thus all the local forms over their centers are inner. Each global diagram action is trivial by Chebotarev. By the classification of inner type $A$, the global groups arise from central simple algebras determined up to passage to the opposite. This follows as well from twisting the split group by $\mathrm{PGL}_m$, with the diagram involution acting by duality. This proves precisely the field and local sign conditions, and reciprocity forces the global sums.

Finally abstract commensurability identifies the irreducible arithmetic factors up to permutation. To see this, restrict an isomorphism of finite-index subgroups to a finite-index product on the source. In each target factor the projected source factors commute and together have Zariski-dense image by Borel density. Their closures are normal, so exactly one has infinite image by absolute simplicity, with the others central. After passage to torsion-free subgroups the other projections vanish. Each source factor must hit some target and cannot hit two, since the image has finite index in the product whereas a diagonal projection with finite kernels cannot. The kernels of infinite projections are finite by the Margulis normal subgroup theorem. Now [Margulis superrigidity in the form of Theorem 2.7 here](https://arxiv.org/pdf/2009.13442) recovers the fields and groups up to field isomorphism. The stated equivalences are therefore exact, and conversely each gives commensurability. This proves the rule.

## 2. Prescribing an integer in a simple group

Use the single field $\mathbb Q$ and assign the following numerators at distinct primes with common denominator $d$, setting $m=2d$. For $h\ge3$ take $d=2h-1$ and use $h$ copies of 1 and one copy of $h-2$. The sum of absolute values is below $d$. Thus signed reciprocity requires integer sum zero. After fixing the last sign positive by global opposition, exactly one of the first $h$ signs must be positive. The primes are distinguished, giving $h$ possibilities. For $h=2$ take $d=7$ and numerators $1,1,2,2$. Each pair must cancel separately, giving two choices modulo opposition. For $h=1$ take the split group with $m=3$. Section 1 proves the full assertion.

## 3. A family with two independent sources of ambiguity

Let $U=\mathbb F_2^r$, $V=U\oplus\mathbb F_2^2$, $G=V^\vee$. Realize $G$ as the Galois group of a multiquadratic extension $E/\mathbb Q$ by adjoining square roots of distinct primes, each 1 modulo 8 and all its predecessors. Dirichlet supplies the primes, and reciprocity makes every other generator split at each chosen prime. All decomposition groups are cyclic, including at 2 and infinity.

For a complete mapping $f$ of $U$, and a basis $a,b$ of the second summand, form the $q$ planes
$$
 P_x=\langle (x,a),(f(x),b)\rangle
$$
and the product $R_f$ of the fields fixed by $P_x^\perp$. These are pairwise distinct biquadratic fields within each product. Such $f$ exist by multiplication by any element other than 0 and 1 of $\mathbb F_q$.

The étale companions are precisely the $R_f$. In fact the embedding set of the factor associated to a plane has permutation representation containing each character in that plane once. Hence the multiplicity function is $q$ at zero, zero on the other elements of $U$, and one off $U$. It determines local isomorphism since decomposition groups are cyclic, and is necessary by Chebotarev as above. Every companion splits in $E$. Its transitive orbits correspond to subspaces in $V$ by taking annihilators of stabilizers. Each must inject into $V/U$, and all $q$ must be planes by total size. The three nonzero cosets of $U$ then force the complete-mapping description, with no relabeling of the Galois group.

Choose two distinct rational primes split completely in $E$. At each of them prescribe exactly two nonzero invariants among the $4q$ slots, of absolute type $\pm1/3$, and use zero everywhere else. These prescriptions can be realized by placing opposite values in one field at each prime. In the counting rule, the automorphisms of each field act on its four slots at both primes by simultaneous regular translation by the Klein four group. Identify the slots equivariantly at both primes. There is also simultaneous sign reversal per field.

* If both slots at one prime are in one field and both at the other are in another, each pair is opposite. Each has three orbits according to its nonzero difference in the Klein group. This gives $9q(q-1)$.
* If all four are in one field, the signs must be balanced. There are $6^2\cdot6=216$ configurations before quotienting. Sign reversal alone fixes none. Each of three nonidentity translations fixes eight, since at each prime the slot pair is one of two translation orbits and its signs are constant, with the constants opposite across primes. Composing such a translation with sign reversal fixes sixteen, since signs alternate independently in the two pairs. Burnside gives $(216+3(8+16))/8=36$ orbits per field.
* Otherwise there must be two fields each with one slot at each prime, since a singleton in a field violates reciprocity. In each field the signs are opposite and the relative displacement has four possibilities. This gives $16\binom q2$.

The sum is $17q^2+19q$ for each mapping. This proves the exact count.

## 4. Least simultaneous extension

For an extension $K/\mathbb Q$ write $H\le G$ for its absolute Galois image. An isomorphism of our rational groups over $K$ induces an isomorphism of the underlying étale algebras after extension by the Lie centroid. If $[G:H]<q/2$, the intersection of $H$ with $U^\vee$ contains independent $\alpha,\beta$. The number of points fixed by their span is four times the number of $x$ with both $x,f(x)$ in their common kernel. Take an invertible $A$ with $I+A$ invertible and $\beta A=\alpha$, by conjugating multiplication by a field element other than zero and one, using transitivity on independent ordered pairs of dual vectors. For $f(x)=Ax$ zero contributes. Translating the output by a vector of $\beta$-value one removes all solutions. Therefore $[G:H]\ge q/2$ is necessary, and this power of two divides $[K : \mathbb Q]$.

Also $3\mid[K : \mathbb Q]$ is necessary. Otherwise choose a place of $K$ above each selected prime with local degree prime to three, and fix prolongations to an algebraic closure. At either place all the geometric simple factors are individually defined, since the primes split in $E$. The two nonsplit slots remain nonsplit by the local degree formula for Brauer invariants. The size of the intersection of the two nonsplit sets in the **same geometric factor set** is invariant under $K$-isomorphism, which permutes those factors once for both places. On a fixed $R_f$, we may place opposite signs on the same two geometric slots at both chosen places, or use different fields. These choices give intersections of size two and zero. Here the assignments are made over the rational primes using the slot identifications from the chosen prolongations.

Conversely take a hyperplane $W\subset U$ and use the subfield fixed by $W^\perp$ of degree $q/2$. Each orbit remains transitive since its plane misses $W$ except at zero. Its type is the image plane modulo $W$, given by two bits $x\bmod W,f(x)\bmod W$. Both bits and their sum are balanced, so every pair occurs $q/4$ times. This identifies all coefficient algebras after extension. Adjoin also a root of $X^3-p_1p_2$ for the two selected primes $p_1,p_2$. The cubic is Eisenstein at both, so after the first extension, split at these primes, all local degrees there are three. All Brauer invariants disappear and the groups become isomorphic. The total degree is $3q/2$.

## 5. Joint sharp growth

For the upper bound order the support of the original permutation character multiplicities in the character group of a common elementary abelian splitting group. It has at most $n$ members. Take the first nonzero character still present. Record the size $b$ of one contributing subspace containing it and enough additional characters to complete it to a basis, then subtract the indicator and repeat. The remaining trivial orbits are forced. The size lists number at most $2^n$ by compositions, and each subspace uses $\log_2 b-1\le b/4$ additional characters. Thus the number of étale companions is at most $2^n n^{n/4}$. At a marked rational prime with $k$ nonsplit slots, the possible assignments are at most $2^k\binom nk$, even on ignoring all local field restrictions, since there are at most $n$ slots. This proves the upper bound.

For the lower bound write $n$ as a sum of distinct powers $n_i$ of two at least 16, plus fewer than 16 rational slots. In independent character summands of a single extension as in Section 3 construct the complete-mapping families for $q_i=n_i/4$. Distinct choices remain distinct, since their nonzero planes lie in their designated summands. By [Eberhard, Manners and Mrazović](https://arxiv.org/abs/2003.01798),
$$
 C(q)=(e^{-1/2}+o(1))q(q!)^2/q^q.
$$
Stirling and $\sum_i n_i\log(n/n_i)=O(n)$ by geometric summation give $\log\prod_i C(q_i)=\tfrac14 n\log n+O(n)$. These products have no repeated nontrivial fields, so the combined field automorphisms and global signs have order at most $15!\,8^n$.

Choose $t$ distinct primes split completely in the common extension. For $t\ge2$ let the first two have all slots nonsplit and at each remaining prime choose a maximizing $k$ in $B(n)$. At the remaining primes every assignment is possible independently. In each field the first two primes provide at least two signs to choose. Two signs attain every residue modulo three, so we can always complete to reciprocity. These choices yield the same prescribed local data for every companion. After division by automorphisms there remain at least $B(n)^{t-2}/(15!\,8^n)$ classes per companion. Since $B(n)\le3^n$, this loses only $O(n)$ on the logarithmic scale. For $t=1$ use two opposite slots of a single biquadratic field, and for $t=0$ use split groups. The bound follows in all cases.

## References and scope

* H. Kammeyer and S. Kionke, [On the profinite rigidity of lattices in higher rank Lie groups](https://arxiv.org/abs/2009.13442), especially §§2 and 3.7.
* A. Baumann and H. Kammeyer, [Congruence rigidity of algebraic groups](https://arxiv.org/abs/2605.03107), on the corresponding rigidity question for finite adelic points.
* G. A. Margulis, *Discrete Subgroups of Semisimple Lie Groups*, on arithmeticity, superrigidity and normal subgroups.
* V. Platonov and A. Rapinchuk, *Algebraic Groups and Number Theory*, on strong approximation and arithmetic groups.
* R. S. Pierce, *Associative Algebras*, on central simple algebras and the local and global Brauer groups.
* S. Eberhard, F. Manners and R. Mrazović, [An asymptotic for the Hall–Paige conjecture](https://arxiv.org/abs/2003.01798).

These are mathematical arguments for review. All counting uses commensurability classes in the fixed real group. The simultaneous extension degree refers to the rational algebraic groups.
