# Normalizers of transitive nilpotent groups with restricted nonabelian factors

All logarithms are binary. Write $\widehat\Gamma_t$ for groups all of whose composition factors embed in $S_t$, including the cyclic factors. Write $\mathcal C_h(t)$ for groups with a normal solvable subgroup of Fitting height at most $h$ and quotient in $\widehat\Gamma_t$. A series of length $h$ of nilpotent layers normal in the ambient group suffices for the solvable subgroup. We take $t\ge5$.

**Theorem 1.** Let $L\le\operatorname{Sym}(n)$, $n\ge1$, normalize a transitive nilpotent group $N\le\operatorname{Sym}(n)$. Assume only that the **nonabelian** composition factors of $L$ embed in $S_t$. Then
$$
         L\in\mathcal C_2(w),\qquad
         w=\left\lceil\max\{5,3t\log t,(\log n)^2\}\right\rceil .
$$
In particular this applies if $L$ contains such an $N$ as a normal subgroup. There is no separate bound on the primes dividing the solvable factors. For use with permutation group algorithms the two lower layers can be taken from the upper Fitting series.

## 1. A linear bound in arbitrary characteristic

**Lemma 2.** Let $B$ be a finite linear group of degree $d\ge1$ such that its nonabelian composition factors embed in $S_t$. Put
$$
                      u=\left\lceil\max\{5,3t\log t,d^2\}\right\rceil .
$$
Then $B\in\mathcal C_1(u)$ when its natural module is irreducible over an algebraically closed field. More generally over a field of characteristic $p>0$ there is a normal $p$-subgroup $V$ with $B/V\in\mathcal C_1(u)$.

**Proof.** First let the action over the algebraically closed field $k$ be irreducible and linearly primitive. We use the structure argument in [Linear, Section 2](Linear.md) with no coprime hypothesis. In this case it is immaterial which simple factors come from any designated subgroup. Write $Z=Z(B)$ for the scalar center and $R=B/Z$. Let $A$ be the product of all abelian minimal normal subgroups of $R$, and $A^*$ its preimage in $B$.

For any normal subgroup of $B$, the translates of a simple submodule span the natural module, by irreducibility. Thus restriction to it is semisimple. The isotypic components are permuted by $B$ and primitivity permits only one, so abelian normal subgroups act by scalars. Consequently $Z(A^*)=Z$, and commutation gives a nondegenerate pairing of the abelian group $A$ with itself in $k^\times$.


In positive characteristic $p$, nondegeneracy excludes $p$-torsion in $A$, which would pair trivially. Every character is realized by pairing with some member of $A$, by injectivity and counting characters. In particular the simultaneous conjugation eigenvectors given by lifts of the different elements of $A$ to $A^*$ have distinct characters. They are linearly independent in the matrix algebra, so $|A|\le d^2$. A lift of an element centralizing $A$ defines a character on $A$ by taking scalar commutators. Correcting by a member of $A^*$ yields
$$
                     C_R(A)=A\times (C_B(A^*)/Z).
$$

Write $T_1,\ldots,T_s$ for the individual simple factors in the product of all nonabelian minimal normal subgroups of $R$. The preimages of distinct factors commute, since commutation with the other preimage gives a scalar character of a perfect simple group. Restricting to the preimage of their product gives equivalent irreducible constituents by primitivity. Pull one constituent back to the external product of these preimages. It is a tensor product of simple modules, since restriction to each factor is homogeneous and the commuting factors act on the multiplicity space. This follows successively from the translate argument and Schur's lemma. Each factor contributes dimension at least two, since otherwise its preimage would act by scalars. Hence $s\le\log d$.

The common centralizer of $A$ and all $T_i$ in $R$ is exactly $A$. Indeed $A$ centralizes each $T_i$ by distinct minimal normality. The intersection of $C_B(A^*)/Z$ with the common centralizer of all $T_i$ is a normal subgroup of $R$. It meets $A$ trivially and cannot contain a nonabelian minimal normal subgroup centralizing itself. Thus this intersection is trivial.

Consequently $R/A$ embeds into the product of $\operatorname{Aut}(A)$ and $\operatorname{Aut}(\prod_i T_i)$. The first group acts faithfully on at most $d^2$ points. For the second group the permutation of simple factors uses at most $\log d$ letters. The kernel embeds into the product of the groups $\operatorname{Aut}(T_i)$, each admitting a faithful action on at most $3t\log t$ letters by [Ye, last lemma of Chapter 2](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Thus $R/A\in\widehat\Gamma_u$. The kernel $A^*$ in $B$ is nilpotent of class at most two because its commutators are central. This proves the primitive case.


In the irreducible imprimitive case take a system of summands of smallest dimension permuted by $B$. The action on the summands is transitive. A summand stabilizer induces an irreducible primitive group there since a proper invariant subspace or a finer permuted system transports over the other summands. This group has the same restriction on nonabelian composition factors by passage to sections. Apply the primitive case on each summand. Inside the kernel of the permutation of summands, intersect the preimages of the Fitting subgroups of the local groups. This intersection is normal in $B$ since the Fitting subgroups are characteristic in the local groups. It is nilpotent by the embedding into their product. The quotient of the permutation kernel by the intersection embeds into the product of the local groups modulo their Fitting subgroups, hence is in $\widehat\Gamma_u$. The permutation image lies in $S_d$. This proves the first assertion.

For the second assertion pass to an algebraic closure and take a composition series of the natural module. The kernel $V$ of the action on all the simple factors is a finite group of unitriangular matrices in an adapted basis, so a $p$-group. The quotient embeds into the product of the irreducible images just treated, hence belongs to $\mathcal C_1(u)$ by subgroup and product closure. $\square$

## 2. The transitive nilpotent action

**Proof of Theorem 1.** Follow the normalizer filtration of [Normalizer, Section 1](../GraphOrbitDescent/Normalizer.md). The degree-one case is trivial. A point stabilizer in $N$ splits as the product of its Sylow intersections, by taking powers. Thus the domain identifies with the product of the prime coordinates, where the $p$-coordinate is the orbit set of the product of all Sylow subgroups of $N$ at primes other than $p$. These orbit relations are $L$-invariant. On that coordinate $L$ induces a group $D$ normalizing a transitive $p$-group $P$.

At each step on a coordinate of initial size $b$ take the subgroup of the center of the current transitive $p$-group killed by $p$. It is characteristic, nontrivial when the degree exceeds one, and acts freely since a central element fixing one point fixes every point. Pass to the faithful induced action on its orbits and continue to one point. If the successive elementary abelian dimensions are $a_i$, then $\prod_i p^{a_i}=b$. The coordinate group $D$ acts by conjugation on these groups. The joint kernel of these linear actions is a $p$-group. Indeed an element of this kernel fixing the parent blocks of one step acts by translations on their children, since it centralizes a regular elementary abelian action there. Passing down the chain gives only $p$-group factors.


Each linear image in degree $a_i\le \log n$ over $\mathbb F_p$ satisfies Lemma 2. Lift and intersect the preimages of its normal $p$-subgroups given there. This gives a normal $p$-subgroup of $D$, since the preceding kernel is itself a $p$-group. The quotient belongs to $\mathcal C_1(w)$ by the product and subgroup properties. Doing this on every prime coordinate gives a normal nilpotent subgroup of $L$ by intersection of the preimages. Indeed $L$ embeds in the product of its coordinate actions. The remaining quotient still belongs to $\mathcal C_1(w)$, proving $L\in\mathcal C_2(w)$. $\square$

Only the resulting class containment is needed by the algorithms. The first two terms of the upper Fitting series supply valid layers by maximality of the Fitting subgroup, and are computable on permutation quotients as in [String, Theorem 1](../GraphOrbitDescent/String.md). In the applications to a transitive component this uses no recognition of a minimal linear system of summands.

