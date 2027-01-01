# Testing polynomially many lines of an abelian Sylow subgroup

A Sylow subgroup may have exponentially many conjugacy classes of subgroups of order $p$, even under its normalizer. We give a full-group certificate for the large abelian case using only $O(n^2)$ selected subgroups of order $p$ and one initial family of polynomial size. A small invariant spanning set in the dual of a permutation module provides the selections. The proof uses the classification of finite simple groups. It is an informal proof.

## 1. Statement

Let $G$ be the automorphism group of a colored graph or fixed-arity relation table on $n$ points, of input length $N$. Use the marker procedures of [Markers, Section 1](../CanonicalLabelCertificates/Markers.md), including their algorithmic dependencies. A marker at $U\le G$ is a polynomial-size auxiliary colored graph, with original points distinguished as a set, constructed equivariantly from $U$ and the input. A relabeling taking $U$ to $U'$ must extend to a comparison of their markers. Fix a polynomial list of rules. Availability means that individualizing some bounded number of vertices gives a successful refinement history with threshold $d$, where $\log(d+2)=O(\sqrt{\log(N+2)})$.

For a common available rule one obtains all actual comparisons of the inputs extending to marker comparisons, as a polynomial list of cosets on the original points. In particular all comparisons conjugating one indicated subgroup to the other are present. The self-comparison gives a subgroup $L(U)$ satisfying
$$
                      N_G(U)\le L(U)\le G.
$$
We only need containment tests on these sets, and emptiness tests between inputs.

Fix a prime $p\le n$. Let $S$ be an abelian Sylow $p$-subgroup of $G$ and $V=S[p]$ its vector space of elements killed by $p$. Call a subgroup of order $p$ a line. Fix an equivariant polynomial-time family $\mathcal F(S)$ of polynomially many subgroups of $S$ generated from $S$, independent of its generating list. The initial condition is that at least one member has an available marker.

**Theorem.** There is an absolute constant $c$ with the following property. Suppose $|V|>(n+2)^c$, the initial condition holds and every line in $V$ has an available marker. Then the full group $G$ has an unambiguous polynomial-time certificate. The verifier tests availability on only the initial family and $O(n^2)$ further lines. On arbitrary inputs each accepted table is the full group and there is at most one such table. In particular one can weaken the line hypothesis to availability just at the lines selected deterministically on the true table. This weaker test may depend on the labeling.

Comparison on pairs satisfying the stated promise belongs to $\mathrm{UP}\cap\mathrm{coUP}$. For the combined case of arbitrary abelian $S$ of rank at least two with every line available, impose the initial condition only above the cutoff. Then comparison is in $\mathrm{FewP}\cap\mathrm{coFewP}$ for $d=O(\log(N+2))$ and has quasipolynomial ambiguity on both sides for polylogarithmic $d$. For $p=2$ the polynomial ambiguity bound holds throughout the allowed threshold range. These latter assertions use the small case of [Lines](../GraphSymmetryClosure/Lines.md).

The initial family may include $S,V$, and the point stabilizers in $V$. It can also contain every line moving at most $k$ orbits of $V$, for any fixed $k$. For each choice of at most $k$ orbits take the kernel on their complement. On each chosen orbit the induced action of $V$ is regular since it is abelian and transitive. The kernel embeds in the product of these actions, so has size at most $n^k$ and can be enumerated. Thus the initial condition need not require an available marker at $S$.

## 2. Verifier

Guess just the canonical table of $B\le G$, checking its generators and its canonical encoding. Use the deterministic permutation-group routines of [Lines, Section 1](../GraphSymmetryClosure/Lines.md) and [Ye, Chapter 2](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper/chapters/02-choices.tex) to find a Sylow $p$-subgroup $S$ in $B$. Require that it is abelian and $|V|>(n+2)^c$. Compute $V$ using the kernel on the second copy in the graph of the power homomorphism $s\mapsto s^p$. Coordinates for $V$ come from its faithful embedding into the product of its point-orbit actions. Each factor is elementary abelian of size at most $n$, so bases and coordinates there can be found by enumeration and ordinary linear algebra.

Check the initial condition and require all self-input comparisons between all ordered pairs from $\mathcal F(S)$ with common available rules to belong to $B$. It suffices to check representatives and generators. Every element of $N_G(S)$ transports an available member to another such member by the same rule. Thus $N_G(S)\le B$. In particular $S$ is Sylow in $G$, since in any strictly larger $p$-group containing $S$ its normalizer would strictly contain $S$.

Compute the image $C$ on $V$ of the Sylow normalizer $N_B(S)=N_G(S)$. It has order prime to $p$ since $S$ centralizes $V$. For each point orbit $\Delta$ of $V$, let $K_\Delta$ be the kernel on it. Form
$$
           \Lambda=\bigcup_\Delta (V/K_\Delta)^*\ \subseteq V^*.
$$
Each quotient has size $|\Delta|$, whence $|\Lambda|\le n$. This $C$-invariant set spans the dual because the kernels intersect trivially. Evaluation embeds $V$ equivariantly in $\mathbb F_p^\Lambda$. There is a $C$-equivariant linear retraction to $V$ by averaging any retraction over the group of order prime to $p$. Find one deterministically by solving the linear equations for a left inverse commuting with the given generator actions. The images of the coordinate basis vectors form a $C$-invariant spanning set $W\subseteq V$ of size at most $n$.

Use the following list of lines.

1. Take all $p+1$ lines in one chosen plane in $V$.
2. For every nonzero difference $w-w'$ with $w,w'\in W$, take its line.
3. Decompose $V$ as a direct sum of irreducible $C$-modules and take one line in each summand.

For the last step compute the unital matrix algebra generated by $C$ by linear span and multiplication. It is semisimple by Maschke's theorem. Compute its product of matrix algebras and the inverse images of matrix units using [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic in polynomial time since $p\le n$. In each matrix block choose an extension-field basis in the image of the first diagonal unit on $V$, using the corner field action. For each such vector the span over the extension field of its translates by the first column units is one simple summand. The matrix unit relations give their direct sum as required.

For each listed line $U$ require availability and $L(U)\le B$ for an available rule. Make all choices by fixed deterministic routines. In particular these choices need no equivariance. The proof below shows that any passing $B$ equals $G$, for any such choices.

## 3. Generating the full group

Write $R=O_{p'}(G)$, the largest normal subgroup of order prime to $p$. The first set of lines forces $R\le B$. Indeed, for every prime $\ell$ dividing $|R|$ the chosen plane $D$ normalizes some Sylow $\ell$-subgroup $Q$ of $R$, since the number of these divides $|R|$ and is prime to $p$. On $Q/\Phi(Q)$, with $\Phi$ the Frattini subgroup, the fixed spaces of the lines in $D$ span. This follows after extension to a splitting field by simultaneous diagonalization, as every character of $D$ has a line in its kernel. Ranks of the relevant fixed spaces and their sum are unchanged by extension. Each fixed coset for a line has a fixed representative by orbit counting on the coset of size prime to $p$. Thus the $C_Q(U)$ for lines $U$ in $D$ generate $Q$ by the Frattini property. Each lies in $B$. Containing one such Sylow for every $\ell$ suffices.

Set $X=G/R$, $H=B/R$ and identify $S$ and its subgroups with their images. Then $H$ contains $N_X(S)$ and every $N_X(U)$ for a tested line $U$. Indeed, for $J=S$ or $J=U$ a lift of a normalizing element takes $J$ to another Sylow $p$-subgroup of $RJ$. Correct the lift by conjugation inside $RJ$, using an element of $R$ since $RJ=JR$. Consequently $C$ is exactly the image of $N_X(S)$ on $V$.

Use the abelian Sylow structure theorem of Walter for $p=2$ and Kimmerle and Sandling for odd $p$ [as stated in Theorems 1.24 and 1.26](https://d-nb.info/1130148572/34#page=24). The subgroup generated by the $p$-elements has the form
$$
       M=O^{p'}(X)=A\times T_1\times\cdots\times T_s,
       \qquad S=A\times P_1\times\cdots\times P_s,
$$
where $A$ is an abelian $p$-group and each $T_i$ is a nonabelian finite simple group with a nontrivial abelian Sylow $p$-subgroup $P_i$. The Frattini argument gives $X=M N_X(S)$. We need only show $M\le H$.

Put $V_i=P_i[p]$ and $E_i=N_{T_i}(P_i)$. Then $E_i$ fixes every other factor and $V_i^{E_i}=0$. For the latter, suppose a nonidentity $a\in V_i$ is fixed by $E_i$. All conjugates of $a$ in $P_i$ equal $a$. Indeed if $gag^{-1}\in P_i$ then $gP_ig^{-1}$ and $P_i$ are Sylow in the centralizer of $gag^{-1}$ by commutativity, so a correction in that centralizer puts $g$ in $E_i$. Consider transfer to $P_i$, the product over representatives $r$ of right cosets $P_i r$ of $r g r_g^{-1}$, where $r_g$ represents $P_i r g$. This is a homomorphism by cancellation and commutativity. At $g=a$ the length-$p$ cycles contribute identity, and each fixed coset contributes $a$. Hence the value is $a^{[T_i:P_i]}\ne1$, contradicting perfectness.

* If $s=0$, then $M\le S$.
* If $s\ge2$, for each $i$ take an element of $E_i$ acting nontrivially on $V_i$ and write $x$ for its image in $C$. Some $w\in W$ is moved because $W$ spans. Then $xw-w$ is a nonzero vector of $V_i$ and its line is tested because $xw\in W$. Every $T_j$ for $j\ne i$ centralizes this line and lies in $H$. Varying $i$ gives the assertion.
* If $s=1$ and $A\ne1$, then $E_1$ is normal in $N_X(S)$, since $T_1=M'$ and $P_1=T_1\cap S$. Its fixed space in $V$ is $A[p]\ne0$. In the chosen decomposition into irreducible $C$-modules its fixed space is the direct sum of the fixed spaces in each summand. Normality makes each of these either zero or the whole summand. Thus some line of the third list lies in $A[p]$ and centralizes $M$, giving $M\le H$.

## 4. The remaining simple factor

Suppose $s=1$ and $A=1$. Then $M=T_1=T$ is simple. Its minimum faithful permutation degree is at most $n$. Indeed $T$ is a section of a group of degree $n$. Among subgroups of a fixed covering subgroup that surject onto $T$, choose one of smallest order. A stabilizer of a moved point in this subgroup is proper and so has proper image. That image has index at most $n$ and the corresponding coset action is faithful by simplicity.

We record why, for nonalternating $T$, abelian Sylow $p$-subgroups have order bounded by a fixed power of $n+2$. Use the classification of finite simple groups. Sporadics and finitely many exceptions are absorbed in the constant. For exceptional Lie type and classical groups of natural dimension below ten, group orders are polynomial in the field parameter $q$ and minimum permutation degrees are at least $q^{1/2}$ outside a finite set, by the [order and minimum degree tables compiled by Grizzard](https://sites.lafayette.edu/grizzarr/files/2017/10/table.pdf) and their cited sources.

For classical groups of natural dimension $m\ge10$, set $h=\lfloor m/2\rfloor-1$. The simple group contains the image of $\mathrm{SL}_h(q)$ acting on a block, or on a pair of totally singular dual blocks by the natural and contragredient representations, trivially elsewhere. In the unitary case take the matrices over $\mathbb F_q$ in a hyperbolic basis. The Witt index suffices also in minus type. The image lies in the derived group by perfectness, and quotienting by scalars preserves the elementary unipotent subgroups. Thus $p$ cannot be the defining prime, since the upper unitriangular group contains noncommuting elementary transvections. Also $n\ge q^{h-1}-1$. Indeed the elementary abelian last-column translations of size $q^{h-1}$ have their nontrivial complex characters permuted transitively by $\mathrm{SL}_{h-1}(q)$, using the trace pairing. A faithful complex permutation representation contains at least one and hence all of these characters on restriction.

Now $T$ is a section of $\mathrm{GL}_m(q^2)$. Set $e=\operatorname{ord}_p(q^2)$ and $b=\lfloor m/e\rfloor$. With subscripts denoting $p$-parts, lifting the exponent gives
$$
   |T|_p\le\prod_{j=1}^m(q^{2j}-1)_p
          =(q^{2e}-1)_p^b (b!)_p\le q^{2m}2^m .
$$
For $p=2$ use $q^2\equiv1\bmod 8$. The factorial estimate follows from the sum of the floors of $b/p^j$ over $j\ge1$, or from $(b!)_p\le p^{b/(p-1)}\le2^b$. As $h-1\ge m/4$, this proves the required polynomial bound.

Choose $c\ge4$ large enough to cover these bounds. In the large branch the only remaining possibility is $T=\operatorname{Alt}(m)$. Here $p=2$ would force $m\le5$, since $(1234)(56)$ and $(13)(56)$ generate a dihedral group of order eight. For odd $p$ we have $m<p^2$, since $p$ disjoint $p$-cycles and a cyclic shift of their blocks yield a nonabelian $p$-subgroup of $\operatorname{Alt}(p^2)$. Thus $S$ is generated by $r=\lfloor m/p\rfloor$ disjoint $p$-cycles. The size threshold gives $r>c$ since $p\le n$, so in particular $p\ge5$.

For each cycle a nonidentity square multiplier on its support is even, normalizes the cycle and fixes all other supports pointwise. It gives an element $x\in C$ with image of $x-1$ exactly the corresponding coordinate line. A moved member of $W$ yields this line in the second list. Consequently $H$ contains the alternating group on the complement of each cycle support. Every three-cycle avoids at least one support since $r\ge4$, proving $T\le H$.

This finishes all cases. We have $H=X$, hence $B=G$.

## 5. Word counts and comparison

On the large promise the canonical table of $G$ passes, since all required markers exist and all comparisons tested on one input belong to $G$. It is the only possible word by Sections 3 and 4. For two large inputs use the two tables and compare all pairs of initial family members across the two inputs for every common available rule. Any isomorphism can be adjusted by an automorphism of the target to carry the selected Sylow subgroups to each other. Equivariance then provides a successful pair. The deterministic test therefore gives exactly one word for the correct decision, including in the negative case.

Below or at the cutoff enumerate $V$ to obtain all lines and apply [Lines, Sections 1–6](../GraphSymmetryClosure/Lines.md). Each procedure forces its own Sylow subgroup to be Sylow in the true group before applying a size bound, so no input can pass both branches. On a mixed pair the different sizes relative to the same cutoff preclude an isomorphism. On two small inputs use the comparison in Lines. This proves the combined bounds by multiplication of word counts.

The verifier never lists the simple factors of an unknown group or guesses a decomposition of its normal subgroups. The result removes the line-count restriction for abelian Sylow subgroups under the indicated marker hypotheses. Availability on arbitrary graphs remains open.

