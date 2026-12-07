# Structural Audits: P8, P9, P30, P3, P20, P21

This note records concise, rigorous audits of the remaining six problems in Cluster 4, documenting exact `MathProofs` connections and the precise mathematical barriers blocking full resolution.

---

## P8: $\mathrm{VP}$ has no efficient equations (arXiv:1701.05328)

### Existing `MathProofs` Result (`UnconditionalNaturalProofsBarrier/README.md`)
- **Input (H):** External unreviewed preprint (`hexagon 2611.00954`, Thm 1.4) claiming $b(\mathrm{HC}_m) > m^{c(\log m)^{1/3}}$ for all $m \ge m_0$.
- **Verified Lemma A (border root recovery):** If $Q(x, z) \neq 0$ has $b(Q) \le s$ and $Q(x, h(x)) = 0$ with $\deg h \le m$, then $b(h) \le C_0 s m^2 \log m$. (Self-contained proof via Hensel lifting and truncated Newton iteration in characteristic 0; we audited lines 72–82 and found it rigorous.)
- **Theorem 3 (subexponential $\mathrm{VNP}$ barrier):** Under (H), for $3/4 < \alpha < 1$, $N = 2^n$, and $W_n = \overline{\{\mathrm{perm}_M(A(x)) : M = \lceil 2^{n^\alpha} \rceil\}}$, every nonzero equation $P$ of $W_n$ of **any degree** has border circuit size $b(P) > N^{(\log N)^\eta}$.

### Exact Two-Part Barrier to P8 ($\mathrm{VP}$)
1. **Quantitative barrier:** In the Kabanets–Impagliazzo / CKRST Nisan–Wigderson generator $G_e(y) = h(y_{j, p_e(j)})$ on $N = 2^n$ coordinates, Lemma A gives $b(h) \le O((S(N) + N 2^\kappa) m^2 \log m)$. To hit circuits of size $S(N) = N^{\omega(1)} = 2^{\omega(n)}$ while keeping $m = \mathrm{poly}(n)$, one requires **exponential** border lower bounds $b(h) \ge 2^{\Omega(m^\varepsilon)}$ — far stronger than (H)'s $m^{c(\log m)^{1/3}}$.
2. **Structural ($\mathrm{VNP} \to \mathrm{VP}$) barrier:** Even with exponential lower bounds $b(\mathrm{perm}_m) \ge 2^{\Omega(m)}$, the polynomial $F(y, x) = \sum_{e \in \{0,1\}^n} x^e G_e(y)$ lies in $\mathrm{VNP}$, not $\mathrm{VP}$. Putting $F(y, x)$ in $\mathrm{VP}$ while keeping its coefficient vector $G(y)$ a hitting set for $\mathrm{poly}(N)$-size circuits requires a $\mathrm{VP}$-computable polynomial whose $2^n$ coefficients are simultaneously exponentially hard and admit a hybrid/reconstruction argument (essentially an algebraic PRF in $\mathrm{VP}$).
3. **Verification barrier:** (H) is an external unreviewed claim.

---

## P9: If one-way functions exist, one fixed polynomial map is one-way

### Complexity Barrier Observation
- **Fixed integer polynomial map interpretation:** Let $P : \mathbb{Z}^d \to \mathbb{Z}^r$ be any fixed polynomial map (fixed $d, r, \deg(P)$, fixed integer coefficients), evaluated on $n$-bit integer inputs $x \in [0, 2^n)^d$. Because iterated multiplication and addition of $O(1)$ $n$-bit integers are computable in **uniform $\mathrm{TC}^0$** (Hesse–Allender–Barrington), $P$ is computable in uniform $\mathrm{TC}^0$. Therefore, proving *"if arbitrary OWFs exist, then one fixed integer polynomial map is one-way"* necessarily proves:
  $$\exists\text{ OWF (in }\mathrm{P}\text{)} \implies \exists\text{ OWF in uniform }\mathrm{TC}^0.$$
- **Constant-degree $\mathbb{F}_2$-polynomial interpretation:** Applebaum–Ishai–Kushilevitz (2004/2006) obtain degree-3 $\mathbb{F}_2$-polynomial OWFs from $\mathrm{NC}^1$-OWFs (via randomized encodings). Removing the $\mathrm{NC}^1$ hypothesis to obtain constant-degree $\mathbb{F}_2$-polynomial OWFs from arbitrary $\mathrm{P}$-time OWFs implies $\exists\text{ OWF} \implies \exists\text{ OWF in }\mathrm{AC}^0[\oplus]$, which is likewise open.
- **Repository check:** `PBQPSurvivorsQuantumAndAlgebraic/OneWayPuzzles.md` and `TensorActionCryptoNotes` address quantum one-way puzzles and tensor-action crypto, not polynomial-time-to-$\mathrm{TC}^0$ OWF compilation.

---

## P30: Bag containment of database queries is undecidable (arXiv:2503.07219)

- **Exact formulation:** Given two finite relational structures (Boolean conjunctive queries) $A, B$ over a signature $\sigma$, decide whether $\#\mathrm{Hom}(A, D) \le \#\mathrm{Hom}(B, D)$ for all finite $\sigma$-structures $D$.
- **Upper bound:** Clearly in $\Pi_1^0$ (co-r.e.), since a counterexample database $D$ with $\#\mathrm{Hom}(A, D) > \#\mathrm{Hom}(B, D)$ can be found by finite enumeration.
- **Known boundary:** For **Unions of CQs (UCQs)**, $\mathrm{QCP}_{\mathrm{UCQ}}^{\mathrm{bag}}$ is $\Pi_1^0$-complete (Ioannidis–Ramakrishnan 1995; Kopparty–Rossman 2011) by encoding Hilbert's Tenth Problem $Q(x) + 1 \le P(x)$ over $\mathbb{N}^r$ using unary relations $U_1, \dots, U_r$ (monomials = disconnected CQs, sums = unions). Marcinkowski & Ostropolski-Nalewaja (arXiv:2503.07219) approximate UCQs by single CQs and resolve hybrid CQ-vs-UCQ cases, stopping "an $\varepsilon$ short" of pure CQ-vs-CQ.
- **Exact obstruction:** For a single CQ $A$, $\#\mathrm{Hom}(A, D)$ is a product over connected components of $A$; while a connected CQ sums over disjoint components of $D$, the adversary chooses $D$ arbitrarily (with cross-edges), and no general product-to-sum homomorphism gadget is known that prevents cheating databases. No relevant finite-model-theory machinery exists in `MathProofs`.

---

## P3, P20, P21 (Landmark Complexity Separations)

- **P3 ($\mathrm{NEXP} \not\subset \mathrm{TC}^0$ via short integer programs):** By Williams' algorithmic method, a $2^n / n^{\omega(1)}$-time deterministic algorithm for $\{0,1\}$-feasibility of short integer programs ($\mathrm{poly}(n)$ constraints and weights) yields a non-trivial $\mathrm{TC}^0$-SAT algorithm and hence $\mathrm{NEXP} \not\subset \mathrm{TC}^0$. No such algorithm exists in `MathProofs`.
- **P20 (Characteristic 0 "admits ports" $\implies \mathrm{VNP} \not\subset \mathrm{VQP}$):** Requires super-quasipolynomial algebraic circuit lower bounds $n^{\omega(\log n)}$ for $\mathrm{VNP}$ over characteristic 0. Even granting the external unreviewed (H) ($m^{c(\log m)^{1/3}}$), the bound is strictly sub-quasipolynomial and does not separate $\mathrm{VNP}$ from $\mathrm{VQP}$. Zero hits for "ports" or `VQP` in `MathProofs`.
- **P21 (Fixed equation with solutions, none with compressible digits $\iff \mathrm{NEXP} \not\subset \mathrm{P}/\mathrm{poly}$):** By Impagliazzo–Kabanets–Wigderson (2002) and Williams' succinct-witness characterization, $\mathrm{NEXP} \not\subset \mathrm{P}/\mathrm{poly}$ is equivalent to the existence of a $\mathrm{NEXP}$ relation (hence, via DPRM/succinct-SAT encoding, a fixed Diophantine equation family) having solutions none of whose bit-strings are $\mathrm{P}/\mathrm{poly}$-compressible. Equivalent to separating $\mathrm{NEXP}$ from $\mathrm{P}/\mathrm{poly}$; no bridge in `MathProofs`.
