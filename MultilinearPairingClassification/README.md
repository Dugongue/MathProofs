# One prescribed value per hyperedge: the classification for all multilinear forms

> **Status.** Informal written proofs, self-checked, for review. Nothing here is machine-checked. Results marked as using Bhargava–Burungale (arXiv 2611.16130) depend on that preprint; without it, read "at least as hard as deciding rational zeros of polynomials".

**Status.** Informal written proofs, checked by hand. "H10(Q)" is the problem whether an integer polynomial has a rational zero. Every H10(Q)-hardness statement is unconditional. Where completeness for computably enumerable (c.e.) sets is inferred from H10(Q)-hardness, the source is Bhargava–Burungale, arXiv 2611.16130 (Z is Diophantine in Q), together with the Davis–Putnam–Robinson–Matiyasevich theorem (DPRM). Such statements are marked **[BB]**.

## 1. Results

Let T : Z^{m_1} × … × Z^{m_D} → Z be multilinear. PAIR(T): given a D-partite D-uniform hypergraph with a binary integer label on each hyperedge, are there integral vectors at the vertices giving T the prescribed value on every hyperedge? Feasible instances can be enumerated, so c.e.-hard means c.e.-complete.

The *rank of a slot* is the rank over Q of T as a linear map from that slot to multilinear forms on the others.

**Theorem 1 (trilinear forms).** Let T be trilinear with slot ranks (a, b, c).

| slot ranks | PAIR(T) |
|---|---|
| (0,0,0) | in P |
| (1,1,1), (1,2,2) up to order | NP-complete |
| (1,r,r) up to order, r ≥ 3 | c.e.-complete |
| (2,2,2), split: nonzero square discriminant | c.e.-complete |
| (2,2,2), nonsplit: dual numbers or a quadratic field | H10(Q)-hard; c.e.-complete **[BB]** |
| all ranks ≥ 2, some rank ≥ 3 | c.e.-complete |

No other rank triples occur. So PAIR(T) is c.e.-complete exactly when no slot has rank 1 or some slot has rank ≥ 3 (T ≠ 0), and [BB] is needed only for nonsplit 2×2×2 cubes.

**Theorem 2 (Bhargava cubes).** A nonzero integral 2×2×2 cube is NP-complete if it is degenerate and H10(Q)-hard, hence c.e.-complete **[BB]**, if it is nondegenerate. The quadratic ring, its discriminant and the three ideal classes of Bhargava's dictionary play no role. For a fixed cube a fixed finite set of labels suffices.

**Theorem 3 (every arity D ≥ 3).** Join two slots i, j when, for some vectors placed in the other slots, the resulting bilinear form has rank ≥ 2. Let S_1, …, S_r be the connected components. Then T factors as a product of multilinear forms T_k in the slots S_k. For T ≠ 0:

- if every component has at most two slots, and the form on each two-slot component has rank 2, PAIR(T) is NP-complete;
- otherwise PAIR(T) is H10(Q)-hard, hence c.e.-complete **[BB]**.

For D = 2 the known answer is P / NP-complete / c.e.-complete at rank ≤ 1 / 2 / ≥ 3. With Theorem 3 every multilinear form is classified: each is in P, NP-complete or c.e.-complete **[BB]**. For example B(x,y)·C(z,w) with two rank-two bilinear forms is NP-complete, although all four slots have rank two.

**Theorem 4 (the core).** The following problem is H10(Q)-hard, hence c.e.-complete **[BB]**: given equations x + y = a with a ∈ {0, 1} and xy + yz + zx = b with b ∈ {−1, 0, 1}, is there an integral solution?

Here xy + yz + zx is the weighted number of spanning trees of a triangle, and x + y that of a pair of parallel edges. So it is undecidable **[BB]** whether integer edge weights exist that give prescribed small weighted spanning-tree numbers to marked triangles and marked 2-cycles.

**Corollary 5 (one hypergraph). [BB]** For every nondegenerate cube T there is one fixed hypergraph, with labels that are fixed polynomials in c of degree at most two, such that the set of integers c ≥ 1 for which it is feasible is c.e.-complete.

**Corollary 6 (rings).** Let A be a commutative ring of finite rank over Z, λ : A → Z additive, D ≥ 3, T = λ(x_1⋯x_D). Let I be the largest ideal of A_Q inside ker λ, and r = dim A_Q/I. Then PAIR(T) is in P for r = 0, NP-complete for r = 1, H10(Q)-hard and c.e.-complete **[BB]** for r = 2, and c.e.-complete unconditionally for r ≥ 3.

**Why the discriminant is invisible.** In the algebra Q[ω], ω² = d, the ω-coefficient of (x+ω)(y+ω)(z+ω) is xy + yz + zx + d. Since a label is at our disposal, d disappears. All arithmetic below takes place on the vectors x + ω, so it is the same for the dual numbers and for every quadratic field.

---

## 2. Tools

**Frame lemma.** Let T be nondegenerate (all slot radicals zero). Add frame vertices in every slot, one per standard basis vector, and prescribe on all frame tuples the values of T at the corresponding basis tuples. In every solution the frame matrices P_i are unimodular and T(P_1x_1, …, P_Dx_D) = T(x_1, …, x_D). Hence one may apply P_i^{-1} in every slot and assume the frame is standard.

*Proof.* The identity is multilinearity. If P_1x = 0 then T(x, ·) = 0, so x = 0; thus each P_i is invertible over Q. Write T(x_1,…,x_D) = x_1^t M (x_2⊗⋯⊗x_D). M has full row rank, so Λ = M Z^n is a full lattice, and P_1^t M (P_2⊗⋯⊗P_D) = M gives P_1^{-t}Λ = M(P_2⊗⋯⊗P_D)Z^n ⊆ Λ. So det P_1^{-1} is an integer; so is det P_1. ∎

After normalisation, a vertex is *pinned* to w by prescribing its values against all frame tuples.

**Line lemma.** Let T be nondegenerate, e ≠ 0 and a vectors in slot 1, a integral. Finitely many tests against pinned tuples restrict a vertex of slot 1 exactly to the integral points of a + Qe. The same holds in every slot.

*Proof.* Let β = T(e, ·) ≠ 0. *Claim: if α = T(x, ·) vanishes at every pure tuple where β does, then α = cβ.* For one argument this is linear algebra. In general fix the first argument f. If β(f, ·) ≠ 0, induction gives α(f, ·) = c(f)β(f, ·); if β(f, ·) = 0 then α(f, ·) = 0. For f, g with β(f, ·), β(g, ·) independent, expanding at f + g gives c(f) = c(g). If β(g, ·) = μβ(f, ·) ≠ 0, then g − μf is in the kernel of β, hence of α, and again c(f) = c(g). So c is constant. The functionals T(·, f), over integral pure f with β(f) = 0, therefore have common kernel Qe: an x in it has T(x, ·) = cT(e, ·), so x − ce is in the radical. Finitely many of them suffice; prescribe the values T(a, f). ∎

Removing radicals changes nothing: each radical is saturated, so vectors lift from the free quotient.

**Normal form of a nondegenerate 2×2×2 form over Q.** There are rational bases in which it is
T_d(x,y,z) = x_0y_0z_1 + x_0y_1z_0 + x_1y_0z_0 + d x_1y_1z_1, with d ∈ Z.
This is the ω-coefficient of xyz in Q[ω], ω² = d, where x = x_0 + x_1ω.

*Proof.* Let M_1, M_2 be the slot-1 slices; they are independent. Some combination is invertible: otherwise, M_1 = ab^t, M_2 = cd^t have rank one, and M_1 + M_2 singular forces a ∥ c or b ∥ d, a radical in another slot. Choose M_1 invertible and change the basis of slot 3 so that M_1 = I, M_2 = J, with J not scalar. Put A = Q[J], of dimension two, and let v be a cyclic vector. Identify slot 1 with A and slot 3 with Av = Q². Then T(x,y,z) = φ_y(xz) with y ↦ φ_y an isomorphism onto the dual of A. Write A = Q[ω], ω² = d ∈ Q, and scale ω to make d integral. With ℓ(a + bω) = b, the form ℓ(ab) is nondegenerate, so φ_y = ℓ(a_y ·). Thus T = ℓ(xyz). ∎

d = 0 is the dual-number type, d a nonzero square is split, other d are quadratic fields.

**Registers.** Let T be nondegenerate trilinear, and suppose its restriction to rational planes X', Y', Z' is a nondegenerate 2×2×2 form. In suitable rational coordinates of the planes T = κT_d. Scaling the coordinates (which only changes κ), we may assume that the coordinate lattice Λ_i of the integral points of each plane contains Z². Since T_d takes the value 1 on Z², κ is a nonzero integer. Pin p = (1,0) in each plane. A *register* is a vertex restricted by the line lemma to the line (s, 1) of its plane. As (0,1) and (1,0) are in Λ_i, its value s ranges over (1/M_i)Z for a positive integer M_i. Let M = lcm(M_1, M_2, M_3). So:

- in every solution each register value lies in (1/M)Z;
- every integer is a possible value in each slot.

For registers s, t, w in different slots
- T_d((s,1),(t,1),p) = s + t, for any two slots, so we can impose **s + t = c**;
- T_d((s,1),(t,1),(w,1)) = st + sw + tw + d, so we can impose **e_2(s,t,w) := st + sw + tw = c**,

for every integer c, with labels κc and κ(c + d). Two sum-zero constraints copy s from any slot to any slot, through a register of another slot; also −s and s + c are available. So constraints may use the same register value several times.

---

## 3. The core reduction

**Proposition 7.** Fix M ≥ 1. Consider systems of equations s + t = c and e_2(s,t,w) = c (c ∈ Z) in unknowns from (1/M)Z. There is a polynomial-time reduction that maps an integer polynomial P to such a system Σ_P, using constants from a finite set depending only on M, such that
- if Σ_P has a solution in (1/M)Z, then P has a rational zero;
- if P has a rational zero, then Σ_P has a solution in Z.

Because of the two-sided form, Proposition 7 serves every lattice: unknowns that differ in denominators from slot to slot are covered.

### 3.1 Divisibility by powers of two

The equation e_2(n, n, −k) = 0 reads n² = 2kn. So n = 0 or n = 2k. Chaining h such equations (n, k_1), (k_1, k_2), …, every solution has n ∈ 2^h(1/M)Z; and an integer n divisible by 2^h has the integral witnesses n/2, n/4, …. Applied to the shift n − r this restricts n to r + 2^h(1/M)Z, with integral witnesses whenever n is an integer ≡ r mod 2^h. Write v for the exponent of 2 in M. With h = e + v, the first condition implies n ≡ r mod 2^e in Z_(2).

### 3.2 A guard against zero

Let F be the finite set of all m ∈ (1/M)Z with 1/m ∈ (1/M)Z. Choose e ≥ 3 and an integer r ≡ 3 mod 4 such that no element of F lies in r + 2^e Z_(2); this is possible once 2^{e−2} > |F|. Put h = e + v. (For M = 1: F = {±1}, e = h = 3, r = 3.)

**Guard on n:** there are m, k with
  e_2(n, m, −k) = nm − k(n + m) = −1, and m ∈ r + 2^h(1/M)Z.

*(i) n = 0 fails.* Then km = 1, so m ∈ F, but m ≡ r mod 2^e in Z_(2), contradiction.

*(ii) If n is an integer divisible by 2^h, and some prime l ≡ r mod 2^h divides n² − 1, then n passes, with integral witnesses.* Take m = l − n and k = n − (n² − 1)/l. Then nm − k(n+m) = nl − n² − nl + n² − 1 = −1, and m ≡ l ≡ r mod 2^h.

The guard is not claimed to hold for every nonzero n. Only (ii) is needed.

### 3.3 Arithmetic on reciprocals

On guarded n, m, k the equation e_2(n, m, −k) = 0 says **1/n + 1/m = 1/k**. The equation
 e_2(1 + n, 1 − n, w) = 1 − n² + 2w = 1
says 2w = n², that is **1/w = 2(1/n)²**.

A guarded register n carries the value 1/n. One guarded register carries a distinguished value u ≠ 0. A register with value a decodes as a/u. Sums of decoded values are sums of values. The product relation (a/u)(b/u) = c/u, that is ab = cu, is equivalent to
 (a+b)² + c² + u² = (c+u)² + a² + b².    (∗)
Build a + b and c + u, take twice the square of each of the six terms by the second gate, add three terms on each side by the first gate, and identify the two results. All registers n, w and all sums carry guards; the registers 1 ± n, the witnesses k, m and the halves are never inverted and carry none.

### 3.4 The system

Given P, write each variable as a difference of two new variables, move negative terms to the other side and add 1 to both sides. (For binary coefficients and exponents in sparse form use pairs (p,q) for p − q, componentwise addition, (p,q)(s,t) = (ps+qt, pt+qs), and repeated doubling and squaring; start from pairs of positive numbers, with (1,1) for zero.) This gives an arithmetic circuit of polynomial size with gates +, ×, the constant 1 and one equality of outputs, such that
- every rational solution of the circuit, of any signs, gives a rational zero of P by subtraction;
- every rational zero of P comes from a solution in which every wire is positive.

Σ_P consists of the gates of 3.3 for this circuit. Constants of absolute value at most max(1, r) occur; unit shifts suffice, so for M = 1 the constants a ∈ {0,1}, b ∈ {−1,0,1} suffice.

**Soundness.** In a solution all guarded registers are nonzero by 3.2(i). All gate equations are identities between rational numbers, so they hold for the values 1/n. Decoding by u gives a rational solution of the circuit. Integrality was used only in 3.1 and 3.2(i), in the stated (1/M)Z version.

**Completeness.** Fix a solution of the circuit in positive rationals, with unit 1. Let Q be the finite set of positive rationals q consisting of the wire values (including 1) and the sums a + b, c + u in the product gates. Let R be the finite set of the squares of (∗) and their partial and total sums; each r' ∈ R is a positive rational. Choose distinct primes l_q (q ∈ Q) and l'_{r'} (r' ∈ R), all ≡ r mod 2^h and dividing no numerator or denominator in Q ∪ R (Dirichlet). Let B be 2^{h+1} times a positive integer whose divisors include the numerators of all elements, each multiplied by the largest power of 2 dividing any of them; explicitly B = 2^{h+1} ∏ num(q)·∏ num(r'). No l divides B, as l is odd. By the Chinese remainder theorem choose D > 0 with

 D ≡ 0 mod B, D ≡ q mod l_q (q ∈ Q), D² ≡ ±2r' mod l'_{r'} (r' ∈ R).

The last congruence is solvable for one of the signs: l' ≡ 3 mod 4, so −1 is a nonresidue and exactly one of 2r', −2r' is a square modulo l'. Put

 n_q = D/q on the registers with value q, n'_{r'} = D²/(2r') on the registers for squares and their sums.

Both are positive integers divisible by 2^h: n_q is a multiple of B/num(q), and D²/(2r') is a multiple of B²/(2 num(r')). They carry q/D and 2r'/D². So all sums hold, and the square gate sends n_q to n_q²/2 = D²/(2q²) = n'_{q²}. The identities (∗) hold because the circuit products do. Finally n_q ≡ 1 mod l_q and n'_{r'} ≡ ±1 mod l'_{r'}, so the required prime divides n² − 1, and every guard passes by 3.2(ii). All auxiliary values are integers. ∎

**Theorem 4** is the case M = 1.

**Proposition 8.** Let T be trilinear with all slot ranks ≥ 2. Then PAIR(T) is H10(Q)-hard, with a finite label set depending on T.

*Proof.* Remove radicals. By Lemma 9 below some rational planes give a nondegenerate 2×2×2 restriction. Compile Σ_P into registers (Section 2), with the frame, pins and line tests. A feasible instance normalises to a solution of Σ_P in (1/M)Z, so P has a rational zero. A rational zero gives an integral solution of Σ_P, hence registers (s,1) ∈ Z² ⊆ Λ_i, which with the standard frame solve the instance. ∎

Theorem 2 follows: for a degenerate nonzero cube see Section 5.

*Check that nothing degenerate slips in.* The frame is used only through the frame lemma, which allows any unimodular change. Registers of value 0 and negative registers are excluded or harmless: the guard excludes 0, and signs of reciprocals are unrestricted in the soundness direction.

---

## 4. Finding a cube inside a form

**Lemma 9.** If a trilinear form over Q has all slot ranks ≥ 2, its restriction to generic rational planes X', Y', Z' is a nondegenerate 2×2×2 form.

*Proof.* Restrict slot 1 to a generic plane X'. Slot 1 keeps rank 2. If slot 2 had rank ≤ 1 for every X', then any two functionals T(x, ·, z), T(x', ·, z') would be proportional (take X' ∋ x, x'), so slot 2 of T would have rank ≤ 1. Rank ≥ 2 is an open condition, so it holds for generic X'; likewise for slot 3. Now repeat with slots 2 and 3. ∎

**Lemma 10.** If moreover some slot has rank ≥ 3, then PAIR(T) is c.e.-complete unconditionally.

*Proof.* Let slot 3 have rank ≥ 3. View T as a bilinear map β : X × Y → Z*, with image spanning a space of dimension ≥ 3. Let ρ be the generic rank of β(x, ·).

If ρ ≥ 3, pin such an integral x; the bilinear form T(x, ·, ·) has rank ≥ 3 and its pairing problem is c.e.-complete.

ρ ≤ 1 is impossible: a linear space of maps Y → Z* of rank ≤ 1 has a common kernel hyperplane or a common image line, so slot 2 or slot 3 would have rank ≤ 1.

If ρ = 2, take x_1, x_2 and a plane Y' generic, so that β(x_i, Y') = β(x_i, Y) =: W_i is two-dimensional. If β(⟨x_1,x_2⟩, Y') always had dimension ≤ 2, then W_1 = W_2 for generic x_1, x_2; so β(x, Y) is contained in one plane for all x, against rank ≥ 3. Hence generic planes X', Y' give a nondegenerate form on X' × Y' × Z whose third slot has rank 3 or 4. Identify the forms T(·,·,z) with a subspace V ⊆ M_2(Q) of dimension 3 or 4. It contains rank-one matrices ab^t, cd^t with a, c independent and b, d independent: clear for dimension 4; in dimension 3, V = {N : tr(ΦN) = 0}, and one needs b^tΦa = d^tΦc = 0. For Φ invertible take any independent a, c and b ⊥ Φa, d ⊥ Φc. For Φ = pq^t take a ⊥ q with b arbitrary, and d ⊥ p with c arbitrary, in general position. The corresponding two vectors of Z span a plane Z' on which T is x_1y_1z_1 + x_2y_2z_2, the split cube. A form with a split 2×2×2 restriction is c.e.-complete (there registers (u,1), (v,1), (1,w) give uv + w, hence integer multiplication and successor, and addition by J. Robinson's identity). ∎

---

## 5. Proof of Theorem 3, and of Theorem 1

**Lemma 11 (factorisation).** T is, over Q, the product of forms T_k in the slots of the components S_k.

*Proof.* Let S be a union of components, S' its complement, T ≠ 0. For i ∈ S, j ∈ S', every bilinear form in slots i, j obtained by filling the other slots has rank ≤ 1. Hence
T(x,y,h)T(x',y',h) = T(x,y',h)T(x',y,h) (x, x' in slot i; y, y' in slot j; h in the rest).
So the rational function T(x',…)/T(x,…), for a change in slot i alone, does not depend on the vector in any slot j ∈ S'. Changing the slots of S one at a time from a fixed generic tuple b to a generic tuple x, we get T(x,y) = f(x)T(b,y) with f independent of y. Choosing y_0 with T(b,y_0) ≠ 0 shows that f(x) = T(x,y_0)/T(b,y_0) is multilinear. Iterate. ∎

Contents multiply (Gauss), so T = c·∏T_k with c ∈ Z and primitive integral T_k.

**Upper bound.** Suppose all components have one or two slots, with bilinear T_k of rank 2. A nonzero label c_e must be c times a product of integers t_{e,k}, the values of T_k on e; guess these divisors. For a zero label guess one k with T_k = 0 on e; the other factors are then unconstrained on e. What remains is independent problems for the T_k: for one slot, a primitive functional has prescribed values, consistent at each vertex; for two slots, an instance of PAIR(T_k), rank two, which is in NP (package OneValueIntegralPairings); parallel constraints must agree. So PAIR(T) is in NP.

**NP-hardness for D ≥ 3, T ≠ 0.** Package OneValuePairingExtensions. In outline: pin vectors in slots 4,…,D and restrict three slots to lines through the origin, so that hyperedge values are a nonzero constant times s_1s_2s_3. Positive 1-in-3-SAT: units ±1 from the label 1; variables with |s| ∈ {1,2} from the label 2 against a unit and a fresh vertex; absolute copies from |p||w| = 2 = |o||w|; a clause is s_1s_2s_3 = 2.

**Hardness otherwise.** Pins in the remaining slots reduce to one component: if some T_k is bilinear of rank ≥ 3, use the bilinear theorem (c.e.-complete unconditionally). If a component has at least three slots, it contains slots i, j, k with i joined to j and j to k. Being joined is an open condition on the fillings. So one may pin integral vectors in all slots other than i, j, k in such a way that, in the trilinear form T' on slots i, j, k, a generic vector of slot k leaves rank ≥ 2 in (i,j) and a generic vector of slot i leaves rank ≥ 2 in (j,k). Hence all slot ranks of T' are ≥ 2, and Proposition 8 applies to the planes of T'. (Frame, pins and lines are those of T, or rather of T modulo radicals; the line lemma holds for T itself.) ∎

**Theorem 1.** If slot 1 has rank one, T = λ(x)B(y,z) and the ranks are (1,r,r); Theorem 3 gives r ≤ 2, and pinning x gives r ≥ 3. If all ranks are ≥ 2, use Proposition 8, Lemma 10, and the split cube. ∎

**Corollary 6.** T is invariant under I in each slot, and λ has no nonzero ideal in its kernel on A_Q/I, so all slot ranks are r. For r = 1, T is a product of D functionals up to a constant (A_Q/I = Q). For r ≥ 2 fill all slots but two with 1: the form λ(xy) on A_Q/I has rank r, so all slots are joined; and for r ≥ 3 this bilinear form gives unconditional completeness. ∎

**Corollary 5.** Let S be a c.e.-complete set of positive integers. By [BB] and DPRM there is a polynomial P(c, x) such that c ∈ S iff P(c, ·) has a rational zero. Use the fixed system Σ of Section 3 for P with c as an additional input, wired as follows. On the unit register n the equation e_2(c + n, c − n, w) = c² reads 2cw = n², so w carries 2c·u². It needs only the labels c (for the two shifts) and c² (plus the constant d). Then require on a new guarded wire a, with its sum a + u,
2(a+u)² = 2a² + 2u² + w-value + w-value,
which says a = cu. So a decodes as c. For completeness enlarge R by c and by the partial sums here. Everything else is independent of c. For a lattice with κ ≠ 1 multiply the labels by κ. ∎

---

## 6. Relation to other work

- The dual-number case, and the device of one common scale D and D², are from package DualNumberBinaryFeasibility. What is different here: the guard (that package's guard uses gcd(s,k) = 1 for a free vertex, which is special to ω² = 0), the observation that the shape xy + yz + zx alone suffices, arbitrary lattices, and the passage to all forms.
- The classification closes the questions about decidability left open in NonsplitCubePairings and OneValuePairingExtensions (the result on nonsplit cubes), given [BB].
- Lemma 11 resembles statements in quantum information on projecting multipartite entangled states to pairs (Popescu–Rohrlich). That literature was not read for this note.
- For prior work only the repository index was searched. No novelty claim is made beyond that.

## ESTABLISHED

- PROVED: Theorems 1–4, Corollaries 5–6 (completeness in the nonsplit (2,2,2) case, and for general D in Theorem 3, via [BB]; H10(Q)-hardness unconditional).
- PROVED: for trilinear forms [BB] is needed only for nonsplit 2×2×2 cubes.

## KILLED

- The nonzero guard with label +1 and n² + 1 ≡ 0 mod l: fails uniformly on the D²-scale registers. The primes have to satisfy l ≡ 1 mod 4, so the sign cannot be adjusted, and a quadratic-residue condition on 2r' is left over. Label −1 with l ≡ 3 mod 4 removes it.
- Residue tests through a free vertex (gcd(s+k, d−k²) = 1): not needed, and awkward on general lattices. Replaced by n² = 2kn.

## SURVIVES (open)

- Unconditional undecidability for the nonsplit cubes.
- The e_2 equations alone, without x + y = a. The system then has the global symmetry of negating all variables. From e_2(x,y,z) = c and e_2(x,y,w) = c + 1 one gets x + y = ±1 exactly, but no common sign has been extracted.
- Values |xy + yz + zx| only (determinants of three-strand pretzel links): the sign of the square gate is lost.

## NEXT

- Vector-valued multilinear maps, where each hyperedge prescribes several outputs.
- The smallest maximum degree and label set for each cube.

## Weakest steps

1. Everything labelled [BB] rests on a recent preprint, which was not checked here.
2. The bilinear theorem (rank 2 in NP, rank ≥ 3 c.e.-complete) and the split cube are quoted from earlier packages.
3. Section 3.4, completeness: the simultaneous choice of D. The points to check are that l does not divide B or any numerator or denominator, that r ≡ 3 mod 4, and the exponent of 2 in D²/(2r').
