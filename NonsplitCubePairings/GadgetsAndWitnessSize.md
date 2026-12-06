# Nonsplit 2x2x2 cubes: normal form, squaring, exponential witnesses, a gcd gadget, and the literature

Notation follows the companion note *One prescribed value per hyperedge: arity, outputs and noncommutative scalars* (cited as [Arity]); its Result 1 (pinning), Result 2 (restriction to affine lines) and Result 6 (classification of cubes) are used throughout. PAIR(T) takes a tripartite 3-uniform hypergraph with binary integer labels and asks for integral vectors with \(T(x_i,y_j,z_k)=c_{ijk}\) on every hyperedge.

---

## Result A. Normal form of a nondegenerate cube

**Statement.** Let \(T\) be a nondegenerate integral trilinear form on \(\mathbb Z^2\times\mathbb Z^2\times\mathbb Z^2\). There are an integer \(d\), matrices \(R_1,R_2,R_3\in\mathrm{GL}_2(\mathbb Q)\) and the form
\[
T_d(x,y,z)=x_0y_0z_1+x_0y_1z_0+x_1y_0z_0+d\,x_1y_1z_1
\]
such that \(T(v_1,v_2,v_3)=T_d(R_1v_1,R_2v_2,R_3v_3)\). \(T_d\) is \(\ell(xyz)\) on \(A_d=\mathbb Q[\omega]/(\omega^2-d)\), with \(x=x_0+x_1\omega\) and \(\ell(a+b\omega)=b\). The type is: \(d=0\) dual numbers (DN); \(d\) a nonsquare, the quadratic field \(\mathbb Q(\sqrt d)\) (FIELD); \(d\) a nonzero square, split. Thus PAIR(T) is PAIR\((T_d)\) on the three lattices \(L_i=R_i\mathbb Z^2\subset\mathbb Q^2\), and \(T_d\) is symmetric in its three arguments.

**Status.** PROVED.

**Proof.** By [Arity] Result 6 (proof of (4)), a nondegenerate cube has a regular slot-1 pencil. Choose the slot-1 basis so that the slice \(M_1\) is invertible and write \(T=y^{\mathsf T}(x_1M_1+x_2M_2)z\). Substitute \(z\mapsto M_1^{-1}z\) to get \(y^{\mathsf T}(x_1I+x_2J)z\) with \(J=M_1^{-1}M_2\). \(J\) is not scalar, since otherwise the slices are dependent and slot 1 has a radical. So \(A=\mathbb Q[J]\) is a 2-dimensional commutative algebra, and \(\mathbb Q^2\) has a cyclic vector \(v\) for \(J\). Identify slot 1 with \(A\) by \(x\mapsto x_1I+x_2J\) and slot 3 with \(A\) by \(a\mapsto av\). Then \(T=\varphi_y(a_xa_z)\) with \(\varphi_y(b)=y^{\mathsf T}bv\), and \(y\mapsto\varphi_y\) is an isomorphism \(\mathbb Q^2\to A^*\) because \(b\mapsto bv\) is onto. Completing the square, \(A=\mathbb Q[\omega]\) with \(\omega^2=d\in\mathbb Q\); rescaling \(\omega\) makes \(d\) an integer. The functional \(\ell(a+b\omega)=b\) has Gram matrix \(\begin{pmatrix}0&1\\1&0\end{pmatrix}\) for \(\ell(ab)\), so \(a\mapsto\ell(a\,\cdot)\) is an isomorphism \(A\to A^*\). Hence \(\varphi_y=\ell(a_y\,\cdot)\) for a linear isomorphism \(y\mapsto a_y\), and \(T=\ell(a_xa_ya_z)\). Expanding the \(\omega\)-coefficient of \(xyz\) gives \(T_d\). The type follows from the characteristic polynomial of \(J\): repeated root gives \(d=0\), irreducible gives a nonsquare, distinct rational roots give a nonzero square. \(\square\)

**Bookkeeping convention.** Fix \(N\ge1\) with \(N\mathbb Z^2\subseteq L_i\subseteq N^{-1}\mathbb Z^2\) for \(i=1,2,3\). For a vertex value \(v\in L_i\) write \(R_iv=N\hat v\). Then \(T=N^3\,T_d(\hat v_1,\hat v_2,\hat v_3)\). Every \(\hat v\in\mathbb Z^2\) comes from an integral vertex value. A *register of height \(h\)* (\(h\) a nonzero integer) is a vertex restricted by [Arity] Result 2 to the affine line \(\hat v\in\{(\sigma,h)\}\), which passes through the integral point \(N(0,h)\). Its *value* \(\sigma\) is a priori a rational number in a discrete set depending on \(L_i\). The pinned vectors used below are \(\hat p=(1,0)\) and \(\hat q=(0,1)\) in each slot, which are integral because \(N\mathbb Z^2\subseteq L_i\).

---

## Result B. Gadget calculus, valid for every \(d\) and all lattices

**Statement.** In the convention above, with registers in three different slots (any assignment of slots, by symmetry of \(T_d\)) and labels written as \(N^3\times\) (normal-form value), the following hyperedges impose the stated equations.

| gadget | vertices | normal-form value | equation imposed |
|---|---|---|---|
| pin test | \((\sigma,h),\hat p,\hat q\) | \(\sigma\) | \(\sigma=a\) |
| tie / copy | \((s,h),\hat p,(t,k)\) | \(ks+ht\) | \(ks+ht=a\) |
| half squaring | tie \((s,1),\hat p,(t,1)\) with value 1, then \((s,1),(t,1),(w,1)\) | \(st+w+d\) | \(w=s^2-s+E-d\) |
| exact squaring at height \(h\) | tie \((s,h),\hat p,(t,h)\) with value \(2h\), then \((s,h),(t,h),(w,2h)\) | \(2h(st+w+dh^2)\) | \(w=(s-1)^2+e\) with label \(2h(1+e+dh^2)\) |
| doubling | \((s,h),\hat p,(u,2h)\) | \(h(u+2s)\) | \(u=c-2s\) |

In particular the copy with equal heights \(H\) gives \(s'=c-w\), so registers support negation and integer shifts within one height, the map \(x\mapsto x^2-x+e\) at height 1, and the exact map \(x\mapsto x^2+e\) at the cost of doubling the height.

**Status.** PROVED.

**Proof.** Direct expansion of \(T_d\):
- \(T_d((\sigma,h),(1,0),(0,1))=\sigma\cdot1\cdot1+\sigma\cdot0\cdot0+h\cdot1\cdot0+d\,h\cdot0\cdot1=\sigma\).
- \(T_d((s,h),(1,0),(t,k))=s\cdot1\cdot k+s\cdot0\cdot t+h\cdot1\cdot t+d\,h\cdot0\cdot k=ks+ht\).
- \(T_d((s,1),(t,1),(w,1))=st+sw+tw+d=st+(s+t)w+d\), which is \(st+w+d\) under the tie \(s+t=1\). Then \(w=E-d-s(1-s)\).
- \(T_d((s,h),(t,h),(w,2h))=2h\,st+h\,sw+h\,tw+2dh^3=2h\,st+2h\,w+2dh^3\) under \(s+t=2\). With value \(2h(1+e+dh^2)\): \(w=1+e-s(2-s)=(s-1)^2+e\).
- \(T_d((s,h),(1,0),(u,2h))=2hs+hu\).

All labels are \(N^3\) times integers, hence legitimate. \(\square\)

**Check of the dual-number squaring formula.** The DN formula \(w=s^2-s+c\) (tie \(s+t=1\), then \(st+w=c\)) is correct and is the case \(d=0\) of the half squaring. Two cautions. (i) A tie with value 0 kills the squaring: the coefficient of \(w\) in the second hyperedge is the value of the tie hyperedge, so \(s+t=0\) gives \(-s^2+d=c\) with no \(w\). (ii) Within this gadget family an *integer-centred* map \(x\mapsto x^2+e\) at fixed height is impossible. With heights \(h_s,h_t,h_w\) and tie value \(a\) one gets \(w=\frac{h_wh_t}{ah_s}s^2-\frac{h_w}{h_s}s+\text{const}\), with centre \(a/(2h_t)\). An integer centre together with a monic leading term and integrality of \(t\) forces \(h_s=1\), \(a=2h_t\) and \(h_w=2\). Hence the height doubling in the table.

---

## Result C. Exponential witnesses for every nondegenerate cube

**Statement.** Let \(T\) be any nondegenerate \(2\times2\times2\) integral cube (DN, FIELD or split) on any lattices. There are a constant \(c_T>0\), a finite label set \(\Sigma_T\) and instances \(I_k\) (\(k\ge1\)), computable in time polynomial in \(k\), with \(O(k)\) vertices and hyperedges and all labels in \(\Sigma_T\), such that:
1. \(I_k\) is solvable;
2. every solution has an integer entry of absolute value at least \(c_T\,2^{2^{k-1}}\).

With binary labels of length \(n\) one gets magnitude \(2^{2^{\Omega(n)}}\) from an instance of size \(O(n)\).

**Corollary.** PAIR\((T)\) is decidable iff there is a computable \(B\) such that every solvable instance of size \(n\) has a solution with entries at most \(B(n)\). For split cubes no computable \(B\) exists ([Arity] Result 6(3)). For DN and FIELD every admissible \(B\) satisfies \(B(n)\ge2^{2^{\Omega(n)}}\). So the solution itself is never a polynomial certificate, and membership in NP, if true, needs a different certificate.

**Status.** PROVED.

**Proof.** Pin the frame ([Arity] Result 1) and the vectors \(\hat p,\hat q\) in all slots. Take an \(X\)-register \(s_0\) with the pin test \(s_0=-2\). For \(j=0,\dots,k-1\) add a \(Y\)-register \(t_j\), a \(Z\)-register \(w_j\) and an \(X\)-register \(s_{j+1}\), all of height 1, with three hyperedges:
- tie \(s_j+t_j=1\);
- half squaring with \(E=d\), giving \(w_j=s_j^2-s_j\);
- copy \(s_{j+1}+w_j=0\).

Each register also carries the fixed set of line tests of [Arity] Result 2. The labels lie in a fixed finite set: \(N^3\{1,-2,d,0\}\) together with the frame and test labels.

*Uniqueness.* After the normalization of [Arity] Result 1, the tests place each register on its line. The pin test fixes \(s_0=-2\) exactly. Each subsequent hyperedge is a linear equation with nonzero coefficient in the new register, given the previous values. So all register values are uniquely determined rational numbers, and an induction shows they are \(s_{j+1}=s_j-s_j^2\), \(t_j=1-s_j\), \(w_j=s_j^2-s_j\). In particular they are integers.

*Existence.* These integer values give \(\hat v\in\mathbb Z^2\), hence vertex values in \(N\mathbb Z^2\subseteq L_i\). The frame is set to the identity. Every label then holds by Result B.

*Growth.* By induction \(s_j<0\) and \(|s_{j+1}|=|s_j|^2+|s_j|>|s_j|^2\). So \(|s_k|\ge2^{2^k}\).

*Back to the original coordinates.* In a solution, the frame matrix \(P_1\in\mathrm{GL}_2(\mathbb Z)\) has entries that are entries of the solution, say at most \(M\) in absolute value. The vertex \(s_k\) has original value \(u=P_1u^\circ\), where \(u^\circ=R_1^{-1}N(s_k,1)\) is its normalized value. Since \(P_1^{-1}=\pm\operatorname{adj}P_1\), we get \(\|u^\circ\|_\infty\le2M\|u\|_\infty\), and \(\|u^\circ\|_\infty\ge|s_k|/\|R_1\|\). Hence \(\max(M,\|u\|_\infty)\ge(|s_k|/(2\|R_1\|))^{1/2}\ge c_T2^{2^{k-1}}\).

*Binary labels.* Replace the pin value \(-2\) by \(-2^n\).

*Corollary.* If PAIR is decidable, put \(B(n)\) equal to the maximum, over solvable instances of size \(n\), of the least solution height; this is computable by deciding each instance and then searching. Conversely, given \(B\), search the box. \(\square\)

**Weakest step.** None of substance. The only care needed is that registers on lines in a non-standard lattice can a priori carry non-integral values; the argument avoids this because every chain value is forced by an exact linear equation.

---

## Result D. A free vertex turns a hyperedge into a gcd condition

**Statement.** Let \(y\) be a vertex of slot 2 that lies in exactly one hyperedge \((x,y,z)\), with label \(c\) and no tests. Then the hyperedge is satisfiable for given \(x,z\) iff \(c\in\ell(xz\,L_2)=g_{L_2}(xz)\mathbb Z\). In the standard normal form \(L_1=L_2=L_3=\mathbb Z+\mathbb Z\omega\), with height-1 registers \(x=s+\omega\) and \(z=w+\omega\):
\[
\exists y:\ T_d(x,y,z)=c\iff \gcd(s+w,\ sw+d)\mid c\iff\gcd(s+w,\ w^2-d)\mid c .
\]
For DN (\(d=0\)) and \(c=1\) this is \(\gcd(s,w)=1\). For FIELD and \(c=1\) it says that \(s+w\) is coprime to the norm \(w^2-d=N(w-\omega)\).

**Status.** PROVED.

**Proof.** \(y\mapsto\ell(xzy)\) is a linear functional on \(L_2\), and its image is a subgroup of \(\mathbb Q\) of the form \(g\mathbb Z\). For the standard lattice, \(T_d((s,1),(y_0,y_1),(w,1))=y_0(s+w)+y_1(sw+d)\), whose image is \(\gcd(s+w,sw+d)\mathbb Z\). Modulo \(s+w\) we have \(sw+d\equiv d-w^2\). For \(d=0\), a prime divides both \(s+w\) and \(sw\) iff it divides both \(s\) and \(w\). \(\square\)

**Remark.** This is a *thick* binary relation between two registers, because coprime pairs have positive density. It arises from existential projection of a free vertex, which the register-only no-go statements do not cover. It is not a ternary addition, however. If one register is forced to a value \(\sigma\), the relation only says that \(w\) avoids finitely many residue classes modulo primes of \(\sigma^2-d\).

---

## Result E. Succinct coprimality reduces to the nonsplit cubes

**Definitions.** A *height-1 chain* is a sequence \(f_1,\dots,f_k\), each of the form \(x\mapsto x^2-x+e\) or \(x\mapsto c-x\) with binary integers \(e,c\), together with a binary start value \(a\). Its value is \(f_k\circ\cdots\circ f_1(a)\), an integer of up to \(\approx2^k\) bits. Define
- SCOPRIME = {pairs of chains whose values \(\sigma,W\) satisfy \(\gcd(\sigma,W)=1\)};
- NCOPRIME\(_d\) = {pairs with \(\gcd(\sigma+W,\,W^2-d)=1\)}.

**Statement.** SCOPRIME \(\le_p\) PAIR(T) for every DN cube \(T\), and NCOPRIME\(_d\) \(\le_p\) PAIR(T) for every cube of type \(d\), on any lattices. Both targets lie in EXP. We know no polynomial-time, NP or coNP procedure for either (a common factor or a Bezout certificate can have exponentially many bits). So a polynomial certificate system for PAIR(nonsplit) would give one for succinct coprimality of these chain integers.

**Status.** The reductions are PROVED. That the targets are hard is a heuristic, not a theorem.

**Proof.** Build \(\sigma\) in an \(X\)-register and \(W\) in a \(Z\)-register of height 1 by the chain gadgets of Result B, forced exactly as in Result C. Add a fresh slot-2 vertex \(y\) with the single hyperedge \((x,y,z)\) and label \(N^3\). In hat coordinates, \(\ell(xzy)\) over \(y\in L_2\) takes the values \(N^3\{y_0A+y_1B:\hat y\in N^{-1}L_2\}\), where \(A=\sigma+W\) and \(B=\sigma W+d\). Since \(\mathbb Z^2\subseteq N^{-1}L_2\subseteq N^{-2}\mathbb Z^2\), the value set \(G\) satisfies \(g\mathbb Z\subseteq G\subseteq N^{-2}g\mathbb Z\) with \(g=\gcd(A,B)\).
- If \(g=1\), then \(1\in G\) and the instance is solvable.
- If \(g\) has a prime factor not dividing \(N\), then \(1\notin G\) and the instance is unsolvable.

Before building the instance, the reduction computes \(A\) and \(B\) modulo each prime \(p\mid N\). This takes polynomial time by iterating the chain maps modulo \(p\). If some such \(p\) divides both, the reduction outputs a fixed unsolvable instance. Otherwise \(g\) is coprime to \(N\), so solvability holds iff \(g=1\). For DN, \(g=1\iff\gcd(\sigma,W)=1\) by Result D. \(\square\)

---

## Result F. The ring-language Diophantine problem over \(\mathbb Z[\varepsilon]\) is just Hilbert's tenth problem

**Statement.** A system \(P_i\in\mathbb Z[X_1,\dots,X_m]\) has a solution in \(\mathbb Z[\varepsilon]/(\varepsilon^2)\) iff it has one in \(\mathbb Z\). So the Diophantine problem of the dual-number ring is undecidable, and this says nothing about PAIR(DN), which uses only the single trilinear operation \(\ell(xyz)\).

**Status.** PROVED (folklore).

**Proof.** \(P(n+b\varepsilon)=P(n)+(\nabla P(n)\cdot b)\varepsilon\). A solution forces \(P_i(n)=0\). Conversely \(b=0\) works. \(\square\)

---

## Lower-bound routes examined and set aside

- **PSPACE or NEXP hardness from chains.** Height-1 and exact registers support only unary maps (affine maps, squaring) and the thin quadric \(\delta st+\gamma sw+\beta tw=c\). No addition of two forced register values is available, so iterated computations cannot branch on bits. Every attempt to encode a succinct predicate reduced to a congruence of a chain value modulo a label, which is polynomial-time by iterating modulo the label.
- **Mersenne and Fermat primality.** Lucas–Lehmer requires "\(M_p\) divides \(S_{p-2}\)". The free-vertex gadget expresses only "gcd divides a label", which is the wrong direction, and a product of a free register with a forced register is exactly the multiplier excluded by [Arity] Result 6.
- **Quadratic residuosity with a huge modulus.** The tie-plus-square integrality condition gives \(s^2\equiv d-c\pmod a\) only for a *label* \(a\). With a label modulus this stays in NP\(\cap\)coNP.

---

## Literature (exact statements; how each source was read)

1. **Lipshitz, The Diophantine problem for addition and divisibility, Trans. AMS 235 (1978) 271–283.** There is an algorithm deciding existential formulas in \(+\) and \(\mid\) over \(\mathbb N\) (equivalently \(\mathbb Z\)). Independently Bel'tyukov (1976). *Abstract and secondary citations only.*
2. **Lechner, Ouaknine, Worrell, On the complexity of linear arithmetic with divisibility, LICS 2015, 667–676.** A satisfiable existential sentence of Presburger arithmetic with divisibility has a satisfying assignment of bit size at most exponential in the formula, so the problem is in NEXP; it is NP-hard. *Abstract read.* Contrast with Result C: in PAIR(nonsplit) the least solutions already have exponential *bit size*, the same order as the upper bound proved there for that theory.
3. **Barros, Cadilhac, Pérez, NEXP-completeness of existential Presburger arithmetic with divisibility, arXiv:2606.14167 (2026).** Claims NEXP-hardness, hence NEXP-completeness with item 2. *Abstract read; unrefereed preprint.*
4. **Lipshitz, Undecidable existential problems for addition and divisibility in algebraic number rings II, Proc. AMS 64 (1977) 122–128, and Trans. AMS 241 (1978).** For rings of integers other than \(\mathbb Z\) and imaginary quadratic rings, the existential theory of \((\mathcal O,+,\mid)\) is equivalent to Hilbert's tenth problem over \(\mathcal O\). It is undecidable for real quadratic rings and decidable for imaginary quadratic rings. *Secondary sources only (publisher page refused access).* Relevance: it splits exactly as the units do, real quadratic (infinite units) versus imaginary quadratic. That is the same dichotomy as the unit route for FIELD.
5. **Martínez-Ranero, Diophantine definability from addition and divisibility over rings of S-integers, arXiv:2611.05687 (Nov 2026).** For a number field \(K\) and finite \(S\supseteq\) archimedean places, multiplication is positive-existentially definable in \((\mathcal O_{K,S},0,1,+,\mid)\) iff \(\mathcal O_{K,S}^\times\) is infinite. The proof recovers multiplication on units from the Evertse–Schlickewei–Schmidt uniform bound for unit equations. *Abstract read; preprint.* This is the closest published template for the real-quadratic unit route. There, multiplication of units is thick and a unit-equation finiteness theorem controls the ambiguity.
6. **Hormazábal, Martínez-Ranero, arXiv:2510.15758 (2025).** For imaginary quadratic \(K\) and nonempty finite \(S\), linear systems with divisibility conditions over \(\mathcal O_{K,S}\) are undecidable (in contrast with \(S=\emptyset\)). *Abstract read.*
7. **Büchi's problem.** If every five integer squares with second difference 2 are consecutive, then the positive existential theory of \((\mathbb Z;0,1,+,\mathrm{Sq})\), with Sq the set of squares, is undecidable, since squaring and hence multiplication become definable. Xiao, *Hilbert's tenth problem for systems of diagonal quadratic forms, and Büchi's problem*, arXiv:2412.16740 (v3 2025), claims an unconditional proof with five terms. Vojta proved the conditional case (Bombieri–Lang, length 8). Survey: Pasten–Pheidas–Vidaux 2010. *Abstracts and secondary sources only; Xiao is unrefereed.* Relevance: PAIR(nonsplit) has squaring maps between registers but no addition of two registers. Büchi's setting is the opposite (addition plus the square predicate).
8. **Bacik, Nieuwveld, Ouaknine, Vahanwala, Venkatesh, Wieser, On variable-bounded non-linear expansions of Presburger arithmetic, LICS 2026, arXiv:2605.16985.** The single-variable theory of Presburger arithmetic with a fixed-power predicate is decidable via hyperelliptic equations (Baker), as is the case of polynomial predicates of degree at most 3. Two-variable fragments encode open problems, including "does \(f(u)=g(v)\) have an integer solution", which is open in general. *Introduction read.*
9. **Bilu, Tichy, The Diophantine equation f(x)=g(y), Acta Arith. 95 (2000) 261–288.** \(f(x)=g(y)\) has infinitely many integer solutions only if \(f=\varphi\circ f_1\circ\lambda\), \(g=\varphi\circ g_1\circ\mu\) with \((f_1,g_1)\) a standard pair (five kinds). This is ineffective for finiteness in general. *Secondary sources only.* Relevance: in PAIR(nonsplit), a cycle of chain gadgets gives \(F(x)=G(y)\) with \(F,G\) compositions of monic quadratics. These are decidable by repeated factoring of \((2X+a)^2-(2Y+a')^2=\text{const}\), so they do not reach the open two-variable problem (logged as a sketch).
10. **Starchak, Positive existential definability with unit, addition and coprimeness, ISSAC 2021.** After adding unary minus, \(\neq\) and the predicates \(\gcd(\cdot,\cdot)=d\), every positive existential formula over \(\langle\mathbb Z;1,+,\perp\rangle\) is equivalent to a positive quantifier-free one. The order and non-coprimality are not positive-existentially definable. A later quasi-elimination treats the existential theory with coprimeness. *Secondary summary and slides only.* Relevance: Result D produces coprimality-type relations. With addition, coprimality stays decidable existentially, so Result D alone cannot give undecidability.
11. **Benedikt, Chistikov, Mansutti, The complexity of Presburger arithmetic with power or powers, ICALP 2023.** The existential fragment of Presburger arithmetic with \(x\mapsto2^{|x|}\) is in NEXP; the full theory is decidable (Semenov). *Abstract read.* Relevance: exponent addition on real-quadratic units gives Lucas sequences, a power-like function.
12. **Allender, Bürgisser, Kjeldgaard-Pedersen, Miltersen, On the complexity of numerical analysis, SIAM J. Comput. 38 (2009).** PosSLP and EquSLP; EquSLP is in coRP, and BitSLP is #P-hard. *From memory, not re-read in this session.* Relevance: Result E is a succinct-integer problem in this family; no gcd or coprimality result for SLP integers was found (a search found only Div2SLP in Bläser–Dörfler–Jindal, arXiv:2403.00115, not checked).
13. **Manin, Weinberger, Rational homotopy type and computability, arXiv:2007.10632.** Solvability in integers of bilinear systems \(u^{\mathsf T}Bv=c\) (Q-BLIN) is undecidable for suitable \(B\). This is the bilinear prior art; no trilinear or one-functional-of-a-product result was found. *Search snippet only.*
14. **No literature found** on: Diophantine problems in the trilinear language \(\ell(xyz)\) over orders; systems \(x+y=c\), \(xy+xz+yz=c\) as a theory; the multiplicative structure of quadratic orders with one linear functional. One targeted search on "trilinear / prescribed values / Bhargava cube" returned nothing relevant.
