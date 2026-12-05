# Constant-free equations in virtually nilpotent groups

**Status.** Written informal proof, not independently audited. The fixed-right-hand-side version is proved given the integral bilinear undecidability theorem (hence Koymans–Pagano). The one-parameter version has been checked only by its author and has not been independently read.

## Theorem

Let $G$ be a finitely generated virtually nilpotent group. "Coefficient-free" means that the left side of each equation is a word in the unknowns only; constants are allowed only on the right side. This mirrors Manin's bilinear language, which has no named elements in the slots and constants only in the target.

**(a)** If $G$ is virtually abelian, solvability of finite systems $w_q(X_1,\dots,X_k)=g_q$ with $w_q$ in the free group $F_k$ and $g_q\in G$ is decidable. Hence membership in the image of every word map $w:G^k\to G^s$ is decidable.

**(b)** If $G$ is not virtually abelian, there are
- a finite-index normal subgroup $H\trianglelefteq G$ ($H=G$ if $G$ is torsion-free nilpotent),
- a fixed tuple of coefficient-free words $w=(w_1,\dots,w_s)\in F_k^s$,
- fixed elements $g_0,g_1\in Z(H)^s$,

such that $\{t\in\mathbb N:g_0g_1^t\in w(G^k)\}$ is $\Sigma^0_1$-complete (the product $g_0g_1^t$ is coordinatewise). In particular the image of the word map $w:G^k\to G^s$ is not recursive.

There is also a fixed finite set $\Phi\subset Z(H)$ such that solvability of coefficient-free systems $w_q(X)=g_q$ with $g_q\in\Phi$ (the words being part of the input) is $\Sigma^0_1$-complete. The words can be taken of the shape $\bigl(\prod_{i,j}[X_i,Y_j]^{a_{ij}}\bigr)^E$ with $X_i$, $Y_j$ fixed words.

So the boundary for equations with constants (undecidable iff $G$ is not virtually abelian, by Garreta–Miasnikov–Ovchinnikov with Koymans–Pagano; stated in this form by Gray and Levine) is already reached with no constants on the left side and right sides drawn from a fixed finite set of central elements.

**Status of the parts.**
- (a): proved, citing Ciobanu–Holt–Rees, *Equations in groups that are virtually direct products*, J. Algebra 545 (2020), Proposition 2.2(ii), adapted there from Dahmani (Israel J. Math. 2009, Lemma 5.4): in a virtually abelian group, systems of equations and inequations with recognisable constraints are decidable. The statement was read in the arXiv HTML rendering (arXiv:1806.00244), not in the journal version.
- (b), fixed finite right sides: proved, given the integral bilinear undecidability theorem with a fixed finite set of right sides.
- (b), one parameter: written proof, checked by its author only.

## Proof of (b)

**Step 0 (a good finite-index subgroup).**
- Let $N_0\trianglelefteq G$ be nilpotent of finite index and $T_0$ its torsion subgroup. $T_0$ is finite and characteristic in $N_0$, hence normal in $G$.
- Put $H=C_{N_0}(T_0)$, the kernel of $N_0\to\mathrm{Aut}(T_0)$. It has finite index and is normal in $G$.
- The torsion subgroup of $H$ is $T_H=T_0\cap H$, and it lies in $Z(H)$ because $H$ centralises $T_0$.
- Let $m$ be the exponent of $G/H$, so $g^m\in H$ for all $g\in G$.
- $\bar H:=H/T_H$ is non-abelian. Otherwise $[H,H]\subseteq T_H$ would be finite, every conjugacy class of $H$ would be finite (the conjugates of $h$ lie in $h[H,H]$), $Z(H)$ would have finite index (intersection of the centralisers of finitely many generators), and $G$ would be virtually abelian.
- $\bar H$ is torsion-free nilpotent. Let $c\ge2$ be its class.

**Step 1 (the bilinear map).**
- In $\bar H$ the map $\gamma_{c-1}(\bar H)\times\bar H\to\gamma_c(\bar H)$, $(x,y)\mapsto[x,y]$, is bilinear, and constant on cosets of $\gamma_c(\bar H)$ in the first slot and of $\gamma_2(\bar H)$ in the second, because $[\gamma_c(\bar H),\bar H]=1$ and $[\gamma_{c-1}(\bar H),\gamma_2(\bar H)]\subseteq\gamma_{c+1}(\bar H)=1$.
- It is nonzero, because $\gamma_c(\bar H)=[\gamma_{c-1}(\bar H),\bar H]\neq1$.
- $\bar W=\gamma_c(\bar H)$ is finitely generated free abelian. Let $U=\gamma_{c-1}(\bar H)/\gamma_c(\bar H)$ modulo torsion and $V=\bar H^{ab}$ modulo torsion. Since $\bar W$ is torsion-free, we get a nonzero $\mathbb Z$-bilinear map $\beta:U\times V\to\bar W$ of free abelian groups of finite rank.

**Step 2 (reading $\beta$ inside $G$ without constants).**
- Let $e$ be the exponent of $T_H$ ($e=1$ if $T_H=1$) and $E=2e$.
- Every element of $\gamma_c(H)$ is central modulo $T_H$, so for $a,b\in\gamma_c(H)$ the commutator $[b,a]$ lies in $T_H\subseteq Z(H)$. Hence $(ab)^E=a^Eb^E[b,a]^{E(E-1)/2}$, and $e\mid E(E-1)/2=e(2e-1)$.
- Therefore $\Psi:\gamma_c(H)\to H$, $a\mapsto a^E$, is a homomorphism, with kernel $\gamma_c(H)\cap T_H$. So $\Psi$ induces an injective homomorphism $\iota:\bar W\cong\gamma_c(H)/(\gamma_c(H)\cap T_H)\to H$.
- Its image lies in $Z(H)$: for $h\in H$ put $z=[a,h]\in T_H$, central; then $h^{-1}a^nh=a^nz^n$, so $[a^E,h]=z^E=1$.
- For $x\in\gamma_{c-1}(H)$ and $y\in H$, $[x,y]\in\gamma_c(H)$ and its class modulo $T_H$ is $\beta(\bar x,\bar y)$. So $\Psi([x,y])=\iota(\beta(\bar x,\bar y))$, and for integers $a_{ij}$
$$\Bigl(\prod_{i,j}[x_i,y_j]^{a_{ij}}\Bigr)^E=\iota\Bigl(\sum a_{ij}\beta(\bar x_i,\bar y_j)\Bigr),$$
because $\Psi$ is a homomorphism on $\gamma_c(H)$. (In the torsion-free case take $E=1$ and $\iota$ the inclusion.) Bilinearity of $[x,y]$ is used only after applying $\Psi$, which kills exactly the $T_H$-ambiguity.

**Step 3 (words that range exactly over lattices).**
- *$Y$-words.* Let $S\subseteq V$ be the set of images of $z^m$, $z\in G$. $S$ is symmetric and contains $0$ and $mV$, since the image of $h^m$ for $h\in H$ is $m\bar h$. $V':=\langle S\rangle$ has finite index, and $V'/mV$ is a finite group generated by the image of $S$. So every element of $V'$ is a sum of at most $L_0=|V'/mV|$ elements of $S$ plus one element of $mV\subseteq S$. Put $L=L_0+1$ and $Y(z_1,\dots,z_L)=z_1^m\cdots z_L^m$. Then $Y$ takes values in $H$, and its images in $V$ range exactly over $V'$.
- *$X$-words.* Let $\mu:V^{c-1}\to U$ be the multilinear map induced by the left-normed commutator $[y_1,\dots,y_{c-1}]$, well defined modulo $\gamma_c(\bar H)$ and torsion. Its values on $V'^{c-1}$ span a sublattice $U''\supseteq m^{c-1}\mu(V^{c-1})$ of finite index in $U$. Choose basis tuples $b^{(1)},\dots,b^{(K)}$ of $V'^{c-1}$ whose $\mu$-values generate $U''$. By multilinearity $n\mu(b)=\mu(nb_1,b_2,\dots)$. Hence $X:=\prod_{\kappa=1}^K[Y_{\kappa,1},\dots,Y_{\kappa,c-1}]$, with each $Y_{\kappa,\ell}$ an independent copy of the $Y$-word, takes values in $\gamma_{c-1}(H)$, and its images in $U$ range exactly over $U''$. (The product of commutators is additive modulo $\gamma_c(H)$, since in $\bar H$ products of elements of $\gamma_{c-1}(\bar H)$ are additive modulo $\gamma_c(\bar H)$. This is the only point where the value set, as opposed to the span, matters.)
- The restriction $\beta'=\beta|_{U''\times V'}$ is a nonzero bilinear map of free abelian groups of finite rank.

**Step 4 (compile the bilinear problem).**
- *Fixed finite right sides.* For every fixed nonzero integral bilinear map there is a computable family of systems $\sum_{i,j}a^{(q)}_{ij}\beta'(u_i,v_j)=c_q$, with $c_q$ in a fixed finite set $\mathcal F\subset\bar W$, whose solvability is $\Sigma^0_1$-complete ([PortfolioTop30/ManinExtensions.md](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md), §3, which builds on the proof of Manin's Conjecture 7.2 in [BilinearDiophantineUndecidability/PROOF.md](https://github.com/Dugongue/MathProofs/blob/main/BilinearDiophantineUndecidability/PROOF.md) and [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md)). Take $\Phi=\iota(\mathcal F)$.
- *One parameter.* For every fixed nonzero integral bilinear map there is one fixed coefficient array whose right sides are affine in $t$, $c_{q,0}+t\,c_{q,1}$, with integral solvability $\Sigma^0_1$-complete in $t$ ([PortfolioTop30/ManinExtensions.md](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md), §4). The parameter enters through a scaling gate in the centre of the adjoint ring: given the gate $X_1=1$, whose compiled equations $B(x_{1,i},b_j)=B(e_i,f_j)=:w_{ij}$ have fixed right sides, the compiled equation $B(x_{T,i},b_j)-n\,B(x_{1,i},b_j)=0$ has the same solutions as $B(x_{T,i},b_j)=n\,w_{ij}$, so $t$ sits affinely in the right sides of a fixed array. (The proof of this transfer for the general residue field of the centre was checked line by line by its author: the residue ring is an order, products in $\mathcal O_L$ are fixed quadratic formulas in representatives, and lifting equations from the order to the centre is faithful in both directions. It has not been independently read. If some residue field of the centre is $\mathbb Q$, only the Davis–Putnam–Robinson–Matiyasevich theorem is needed.)
- Send each bilinear system to the group system with fresh copies of the $X$-words for the $u_i$ and of the $Y$-words for the $v_j$:
$$w_q:=\Bigl(\prod_{i,j}[X_i,Y_j]^{a^{(q)}_{ij}}\Bigr)^E=\iota(c_q).$$
In the one-parameter case the right side is $\iota(c_{q,0})\,\iota(c_{q,1})^t$, so $g_0=(\iota(c_{q,0}))_q$ and $g_1=(\iota(c_{q,1}))_q$ lie in $Z(H)^s$.
- ($\Rightarrow$) A group solution gives values $\bar x_i\in U''$ and $\bar y_j\in V'$. By Step 2, $\iota(\sum a\beta'(\bar x_i,\bar y_j))=\iota(c_q)$, and $\iota$ is injective.
- ($\Leftarrow$) A bilinear solution $(u,v)\in U''^r\times V'^s$ is realised by words (Step 3), and Step 2 gives the group equations.
- Membership in $\Sigma^0_1$ holds by enumerating tuples. $\square$

**Proof of (a).** If $G$ is virtually abelian, systems with constants are decidable (Ciobanu–Holt–Rees, Prop. 2.2(ii)), and coefficient-free systems with right sides are a special case. $\square$

## Checks

- $G=H_3(\mathbb Z)$ (torsion-free, $c=2$): $\beta$ is the commutator pairing $\mathbb Z^2\times\mathbb Z^2\to\mathbb Z$, the determinant, and $E=1$. Undecidability then follows from the bilinear theorem for the determinant, consistent with Duchin–Liang–Shapiro (single equations decidable, systems undecidable). The one-parameter family is a fixed system, not a single equation, so there is no conflict.
- The Klein bottle group: $\bar H$ is abelian and the argument stops at Step 0, as it should.
- $G=H_3(\mathbb Z)\times S_3$ (virtually nilpotent, not nilpotent): $N_0=H_3\times A_3$, $T_0=A_3$, $H=H_3\times A_3$, $T_H=A_3$ central in $H$, $E=6$, $\iota(z)=z^6$. The right sides lie in $Z(H)$ but not in $Z(G)$, which is why the statement claims only $Z(H)$.

## Relation to prior work

- With constants: Garreta–Miasnikov–Ovchinnikov interpret the ring in a bilinear structure in a language with constants; with Koymans–Pagano this gives undecidability of equations with constants in every finitely generated virtually nilpotent, non-virtually-abelian group. That dichotomy, together with the extension-theoretic reading, is already in [VirtuallyNilpotentExtension/README.md](https://github.com/Dugongue/MathProofs/blob/main/VirtuallyNilpotentExtension/README.md), §2, and the uniform commutator-pairing construction in [VirtuallyNilpotentExtension/Effectivity.md](https://github.com/Dugongue/MathProofs/blob/main/VirtuallyNilpotentExtension/Effectivity.md).
- Coefficient-free undecidability was known for specific groups: Roman'kov's class-two nilpotent group with undecidable commutator equation $[X_1,X_2]=g$ (J. Group Theory 19 (2016)), recorded in [ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md), §3, and free nilpotent groups.
- New here: the statement for every finitely generated virtually nilpotent group, with central right sides from a fixed finite set or a fixed word map. Once the frame idea is known, the proof is a careful transcription; the genuinely group-theoretic steps are the power map $\Psi$ and the exact-lattice words.
