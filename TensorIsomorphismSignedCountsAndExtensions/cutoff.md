# A prime cutoff in solvable groups

Let $G$ be finite solvable with $\log_2|G|\le b$ and $b\ge 2$. Call primes at most $b^2+1$ small and the others large. These terms are local to this proof and the [application](general.md). A small or large group means one supported on the corresponding primes.

**Lemma.** For $N=O_{\rm small}(G)$, the largest normal small subgroup, $G/N$ has a normal large Hall subgroup.

No algorithms for obtaining irreducible representations are required.

## 1. An automorphism preserving a low-dimensional constituent

Let $R$ be an $r$-group acting over an algebraically closed field of characteristic different from $r$. Suppose an automorphism $\tau$ of $R$ of $\ell$-power order, $\ell\ne r$, fixes the isomorphism type of an irreducible representation of degree $d$, where $\ell>d^2+1$. Then $\rho(\tau g)=\rho(g)$.

First work over the complex numbers. Choose an intertwiner $T$ implementing $\tau$. Since $T^{|\tau|}$ is scalar, rescale to have $T^{|\tau|}=1$. We may work over the algebraic numbers. The character of conjugation by $T$ on the endomorphism space is rational. Indeed an automorphism of the algebraic numbers fixing the roots of unity of order $|R|$ fixes the character of $\rho$, so the conjugated representation is equivalent to $\rho$. In this identification the conjugated intertwiner differs from $T$ by a scalar by Schur's lemma. Thus the conjugation character is fixed. Its values also belong to the field of $|\tau|$-th roots of unity. The cyclotomic fields intersect in $\mathbb Q$ by coprimality. A nontrivial eigenvalue in this rational-character cyclic representation would bring all its Galois conjugates with equal multiplicities, at least $\ell-1$ dimensions. Thus the conjugation is trivial, proving the claim.

For characteristic $t\ne r$ take a splitting number field for $R$ containing the character values, with a prime above $t$. The primitive central idempotents
$$
          \frac{\chi(1)}{|R|}\sum_{g\in R}\chi(g^{-1})g
$$
are integral at this prime. Each remains nonzero with the same rank on the regular module, because the image and kernel of an idempotent split the free module over the local discrete valuation ring. Over an algebraic closure of the residue field, semisimplicity and the class-sum basis of the center show there are exactly as many simple blocks as these idempotents. Thus they remain primitive central, with the same block dimensions $\chi(1)^2$. Their permutation by $\tau$ is unchanged. The corresponding complex block is fixed and has degree $d$. In that block $(\tau(g)-g)e_\chi=0$ in the group algebra by the complex assertion. This equality reduces, proving the claim over the given field as well. The argument allows $t=\ell$.

## 2. Irreducible images

Recall why a solvable group $H$ satisfies $C_H(F(H))\le F(H)$ for its Fitting subgroup. Put $F=F(H)$, the product of the normal primary radicals, and $Z=Z(F)$. If $C_H(F)/Z$ is nontrivial it contains a minimal normal subgroup of $H/Z$, elementary abelian by solvability. Its preimage centralizes $Z$ and is abelian modulo $Z$, hence nilpotent and normal. It lies in $F$ and therefore in $Z$, a contradiction.

Suppose $H$ is a finite solvable faithful irreducible matrix group of degree at most $b$ over an algebraically closed field of positive characteristic $t$. Let $x$ have large prime power order $\ell^a$ with $\ell>b^2+1$. For a normal $r$-subgroup $R$, if $r=t$ then $R$ is trivial by its nonzero invariant fixed space. Otherwise restriction to $R$ is semisimple, with at most $b$ constituent types. Conjugation by $x$ fixes each type since it permutes them and $\ell>b$. If $r\ne\ell$, Section 1 implies that $x$ centralizes $R$ on each type, hence in $H$. If $r=\ell$, each constituent is linear because irreducible degrees of an $\ell$-group are powers of $\ell$. Preservation of the types again implies centralization. Thus $x$ centralizes $F(H)$ and belongs to $F(H)$. All large primary elements therefore belong to the product of the large Sylow subgroups of $F(H)$, a normal large Hall subgroup of $H$.

## 3. Passage back to the group

Put $J=G/N$. Its small radical is trivial, so $F(J)$ is large. For each Sylow subgroup $P$ of $F(J)$ consider $P/\Phi(P)$ over its prime field of characteristic $p$. Extend scalars to the algebraic closure and take a composition series for the action of $J$. The dimensions are at most $b$. Each irreducible image has a normal large Hall subgroup by Section 2.

The joint kernel on these composition factors is large. Indeed on each Frattini quotient it acts unitriangularly along the series, so its finite image is a $p$-group. The kernel of $\operatorname{Aut}(P)\to\operatorname{Aut}(P/\Phi(P))$ is a $p$-group by its free action on the tuples lifting a basis. Every such tuple generates by the Frattini property, and their number is a power of $p$. The remaining common kernel centralizes $F(J)$, hence lies in $F(J)$ by Section 2. This proves the assertion, also when the list is empty.

Intersect in $J$ the inverse images of the normal large Hall subgroups of the irreducible images. This intersection has small index since the quotient embeds into a product of small groups. It is large since modulo the joint kernel it embeds in a product of large groups. This proves the lemma.
