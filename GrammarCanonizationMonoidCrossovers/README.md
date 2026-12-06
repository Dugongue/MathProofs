# Grammar-compressed canonization, two-generated nil monoids, and sharp moment thresholds: crossover theorems

**Status:** written informal proofs, self-checked, not independently audited. The acyclic straight-line grammar distinct-substring bound (`grammar_substrings_bound`) and its stride-$8$ clock-code generalization (`stride8_clock_grammar_bound`) are independently verified in [`Verification.lean`](Verification.lean) (Lean 4.33.0, zero external dependencies, zero `sorry`).

Four crossover theorems uniting three files in this repository:
1. **Unrestricted, bounded-class-size, honest-invariant, grammar-compressed, and randomized canonization** (`CanonizationExtensions/Main.md` [CE]).
2. **Two-generated bounded-index nil monoids ($x^7 = 0$) with clock codes and exponential finite-quotient lower bounds** (`CanonizationExtensions/TwoGeneratorMonoids.md` [TGM]).
3. **Fixed-padding logspace canonization for residually finite monoids** (`FixedPaddingCanonization/Proof.md` [FPC]).

All cited repository files were read in full.

**Conventions.** For $m \ge 2$, let $B_m = \mathrm{lexConcat}(m)$ denote the concatenation of all $2^m$ binary words of length $m$ in lexicographic order; its length is $|B_m| = m 2^m$. An acyclic binary straight-line grammar (SLP) is a list of rules, each emitting a single bit or concatenating two earlier rule outputs (with arbitrary reuse). A *grammar-compressed canonizer* for an equivalence relation $R$ outputs a binary straight-line grammar whose expanded word belongs to the $R$-class of the input and agrees as an expanded word across equivalent inputs.

---

## Theorem 1 (Polynomially balanced classes separating unconditional logspace explicit canonization from degree-$k$ grammar-compressed canonization)

Fix an integer $k \ge 1$, set $d = k + 2$, and for $n \ge 0$ set $m(n) = d \lceil \log_2(n + 2) \rceil + 1$. There is a fixed equivalence relation $R_k$ on binary strings with the following properties:
1. Every equivalence class is finite and **polynomially balanced**: for every $u \, R_k \, v$, $|u| \le O_k((|v| + 2)^{k + 3})$.
2. $R_k$ has a deterministic logspace complete invariant and an **unconditional** deterministic logspace explicit canonical representative function.
3. For every constant $C \ge 1$, $R_k$ admits a polynomial-time grammar-compressed canonizer whose output grammar on every input $z$ has at most $C (|z| + 2)^k$ concatenation rules **if and only if** $\mathsf{P} = \mathsf{NP}$.

In particular ($k = 1$, $C = 1$), **nonexpanding grammar-compressed canonization** (output grammar size at most $|z|$) is equivalent to $\mathsf{P} = \mathsf{NP}$ even on polynomially balanced classes with an unconditional deterministic logspace explicit canonizer.

**Sources combined.** [FPC] (fixed-exponent logspace anchor-writing canonization); [CE, "One extra bit suffices" and "Canonization with grammar-compressed output"] (nonexpanding separation and $B_m$ grammar-size lower bound).

**Proof.**
Use a deterministic logspace CNF satisfiability verifier $V(x, w)$ accepting witnesses of length exactly $n = |x|$, and let $\gamma(x) = 1^n 0 x$. For each valid formula $x$ of length $n$, form one equivalence class consisting of the single anchor
$$a_k(x) = 0\,\gamma(x)\,B_{m(n)}$$
and all accepted witness strings $b_k(x, w) = 1\,\gamma(x)\,w$ ($V(x, w) = 1$). Every remaining binary string is a singleton class.

*Polynomial balance.* For $m = m(n) = d \lceil \log_2(n + 2) \rceil + 1$, we have $\lceil \log_2(n + 2) \rceil \le n + 2$ and $2^{\lceil \log_2(n + 2) \rceil} \le 2(n + 2)$, so
$$|B_{m(n)}| = m(n) \cdot 2^{m(n)} \le (d + 1)(n + 2) \cdot 2^{d + 1}(n + 2)^d = (d + 1) 2^{d + 1} (n + 2)^{d + 1} = O_k((n + 2)^{k + 3}).$$
Every witness string has length $3n + 2 = \Theta(n + 2)$, so every class is finite and polynomially balanced with exponent $k + 3$.

*Logspace invariant and unconditional logspace explicit canonizer.* Because $d = k + 2$ is fixed, $m(n)$ is computable in $O(\log(n + 2))$ space, and $2^{m(n)}$ fits in $O(\log(n + 2))$ bits. Checking whether a string is a valid anchor $a_k(x)$ or witness $b_k(x, w)$ uses logarithmic space by the $B_m$-enumeration counter of [CE] and the logspace verifier $V$. Returning the tagged header $0\gamma(x)$ on designated classes and $1z$ on singletons gives a deterministic logspace complete invariant. Moreover, the map sending every $a_k(x)$ and $b_k(x, w)$ to $a_k(x)$ and fixing every singleton is an unconditional deterministic logspace explicit canonical form (just like [FPC]): on a valid witness $b_k(x, w)$, a logspace transducer streams $0\gamma(x)$ and then enumerates all $2^{m(n)}$ binary words of length $m(n)$ in lexicographic order using an $m(n)$-bit counter.

*Degree-$k$ grammar-compressed canonization $\iff \mathsf{P} = \mathsf{NP}$.* Suppose $c$ is a polynomial-time grammar-compressed canonizer for $R_k$ whose output grammar on every input $z$ has at most $C (|z| + 2)^k$ concatenation rules. On any accepted witness $b_k(x, w)$ of length $3n + 2$, the output grammar has at most $C (3n + 4)^k \le C' (n + 2)^k$ concatenation rules (with $C' = 3^k C$). By the acyclic straight-line grammar distinct-substring bound (`Verification.lean`, `grammar_substrings_bound`), any grammar whose output contains $B_{m(n)}$ has $r$ concatenation rules satisfying
$$2^{m(n)} \le r (m(n) - 1) = r \cdot d \lceil \log_2(n + 2) \rceil.$$
Since $2^{m(n)} = 2 \cdot (2^{\lceil \log_2(n + 2) \rceil})^d \ge 2 (n + 2)^{k + 2}$ and $\lceil \log_2(n + 2) \rceil \le n + 2$, for every $n \ge C' d$ we have
$$C' (n + 2)^k \cdot d \lceil \log_2(n + 2) \rceil \le C' d (n + 2)^{k + 1} < 2 (n + 2)^{k + 2} \le 2^{m(n)},$$
forcing $r > C' (n + 2)^k$. Hence for all $n \ge C' d$, the grammar $c(b_k(x, w))$ cannot expand to $a_k(x)$, so it expands to a witness string (starting with bit $1$). Since $a_k(x)$ is constructible in deterministic polynomial time for fixed $d$, computing $c(a_k(x))$ and extracting the first bit of its expansion in linear time in the grammar size decides SAT for all $n \ge C' d$ (with finitely many smaller $n$ hardcoded). Conversely, if $\mathsf{P} = \mathsf{NP}$, the polynomial-time shortlex canonizer of [CE] always outputs a word of length at most $|z|$, which can be emitted as a literal straight-line grammar of at most $|z|$ concatenation rules. ∎

**Why new.** [FPC] shows fixed-padding relations have unconditional logspace explicit canonization; [CE] shows $+1$-bit nonexpanding *explicit* canonization collapses $\mathsf{P} = \mathsf{NP}$, but with unary padding $0^{n+1}$ grammar-compressed canonization is trivial ($O(\log n)$ rules). Theorem 1 achieves the grammar-compressed analogue on polynomially balanced classes with an unconditional logspace explicit canonizer.

**Weakest step.** The degree gap between the grammar-size cap $k$ and the class balance exponent $k + 3$ is not optimized (e.g., $k + 2$ with a $\log$ factor suffices).

---

## Theorem 2 (Two-generated bounded-index nil monoid $x^7 = 0$ with hard grammar-compressed canonization for $\mathsf{P} = \mathsf{NP}$ and $\mathsf{P} = \mathsf{UP}$)

1. There is a fixed recursively presented two-generated monoid $M_{\mathrm{nil}}^*$ with zero satisfying $x^7 = 0$ for every nonidentity element (sharp, with $0^6 \ne 0$) such that:
   - $M_{\mathrm{nil}}^*$ has a deterministic logspace complete word invariant, finite nonzero word classes, a universal separating finite quotient of size $2^{O(N)}$ for the length-$N$ ball, an unconditional $2^{\Omega(N)}$ pairwise finite-quotient lower bound, and no finite presentation;
   - $M_{\mathrm{nil}}^*$ admits a polynomial-time **grammar-compressed** canonical word function **if and only if** $\mathsf{P} = \mathsf{NP}$.
2. For every fixed integer $b \ge 1$, there is a family of such two-generated $x^7 = 0$ monoids in which every nonzero word class has at most $b + 1$ representatives such that polynomial-time **grammar-compressed** canonical word functions exist for every member of the family **if and only if** $\mathsf{P} = \mathsf{UP}_{\le b}$ (equivalently, $\mathsf{P} = \mathsf{UP}$).

**Sources combined.** [TGM §6–§8] (the Thue–Morse clock code $C(p) = D' B_{\tau_0, p_0} \cdots B_{\tau_{l-1}, p_{l-1}} D'$ with $D' = 11110$ and $B_{t, b} = 1100t0b0$, the $x^7 = 0$ quotient, finite-quotient bounds, non-finite presentability, and the $\mathrm{UP}_{\le b}$ family); [CE, "Canonization with grammar-compressed output"]; `Verification.lean` (`stride8_clock_grammar_bound`).

**Proof.**
In [TGM §2, §6], replace the unary-padded anchor $a(x, m) = 0\,\gamma(x)\,1^m 0\,0^{2^m}$ by the lexicographic anchor
$$a^*(x, m) = 0\,\gamma(x)\,1^m 0\,B_m \qquad (m \ge 2),$$
keeping the witness payloads $b(x, m, w) = 1\,\gamma(x)\,1^m 0\,w$ unchanged, and apply the exact clock-code Rees quotient construction of [TGM §6]: let $F$ be the set of all literal factors of $C(p)$ over arbitrary binary payloads $p$, take the Rees quotient of $\{0, 1\}^*$ by $\{0, 1\}^* \setminus F$, and adjoin $C(a^*(x, m)) = C(b(x, m, w))$ for all accepted $(x, w)$ and $m \ge 2$.

*Preservation of all monoid and quotient properties.* In [TGM §6, §8], the proofs of $u^7$-freeness of $F$, sharpness ($0^6 \in F$), logspace membership in $F$, finite nonzero word classes, residual finiteness with universal quotient size $2^{O(N)}$ (since $|C(a^*(x, m))| = O(N + m 2^m) = O(N 2^N)$ when $|x| + m \le N$), non-finite presentability (using $B_{0, 0}, B_{1, 0}$), and the unconditional $2^{\Omega(N)}$ pairwise finite-quotient lower bound (using $C(b(x_0, m, w))$ vs. $C(b(x_1, m, w))$, whose anchors have length $\ge 8 m 2^m \ge 2^m$) depend *only* on the clock bits $\tau_i$, the markers $D', 110$, and the anchor length bound $2^m \le |a^*(x, m)| \le O(N 2^N)$. Checking whether a decoded payload is a valid $a^*(x, m)$ uses deterministic logspace by reading payload bits at stride $8$ and comparing against the logspace $B_m$-enumeration counter of [CE]. Hence every algebraic, invariant, and finite-quotient property of [TGM §6, §8] holds verbatim.

*Stride-$8$ grammar lower bound and $\mathsf{P} = \mathsf{NP}$ collapse.* Because $C(a^*(x, m))$ contains the stride-$8$ clock encoding $\mathrm{clockEncode}_\tau(B_m)$ as a contiguous substring, every $m$-bit word $u \in \{0, 1\}^m$ occurs as a contiguous length-$8m$ substring of $C(a^*(x, m))$ whose payload projection (reading offset $6$ in each $8$-bit block) recovers $u$ uniquely. By `stride8_clock_grammar_bound` in `Verification.lean`, any acyclic binary straight-line grammar expanding to $C(a^*(x, m))$ must have $r$ concatenation rules satisfying
$$2^m \le r (8m - 1).$$
Now assume $M_{\mathrm{nil}}^*$ has a polynomial-time grammar-compressed canonical word function $c$ whose output grammar on any input of length $s$ has at most $C (s + 1)^k$ concatenation rules. Choose $d = k + 2$ and set $m = d \lceil \log_2(n + 2) \rceil + 1$. On any accepted witness word $C(b(x, m, w))$, the input length is $O_d(n + 2)$, so the grammar size is $O_{C, d}((n + 2)^k)$, whereas any grammar expanding to $C(a^*(x, m))$ requires at least $2^m / (8m - 1) = \Omega_d((n + 2)^{k + 2} / \log(n + 2))$ concatenation rules. For all sufficiently large $n$, $c(C(b(x, m, w)))$ cannot expand to $C(a^*(x, m))$; since the expanded canonical word is constant on the class, $c(C(a^*(x, m)))$ expands to a witness code $C(b(x, m, w'))$ iff $x$ is satisfiable, and to $C(a^*(x, m))$ otherwise. In $C(p) = D' B_{\tau_0, p_0} \cdots$, the first payload bit $p_0$ (the tag `0` vs. `1`) sits at fixed $0$-based index $|D'| + 6 = 11$. Given any straight-line grammar of size $r$, computing rule lengths capped at $12$ bottom-up and descending left/right children extracts bit $11$ in $O(r)$ time. Since $C(a^*(x, m))$ has polynomial length for fixed $d$, this decides SAT in polynomial time. The converse ($\mathsf{P} = \mathsf{NP}$) follows from [TGM §6] by emitting the polynomial-time explicit canonical word as a literal grammar.

*(2) Bounded class size and $\mathsf{P} = \mathsf{UP}$.* Repeat the exact replacement $0^{2^m} \mapsto B_m$ inside the $\mathrm{UP}_{\le b}$ tableau construction of [TGM §7]. Each nonzero class has one anchor $C(a^*(y, m))$ and at most $b$ witness codes $C(b(y, m, w))$. If the family admits polynomial-time grammar-compressed canonization, choosing $d$ above the tableau degree times the canonizer's exponent decides the prefix language of every $\mathrm{UP}_{\le b}$ verifier by extracting bit $11$ of $c(C(a^*(y, m)))$, yielding $\mathsf{P} = \mathsf{UP}_{\le b}$ (hence $\mathsf{P} = \mathsf{UP}$ by [TGM §7]). The converse follows from [TGM §7] by emitting the explicit canonical word as a literal grammar. ∎

**Why new.** [TGM §6–§7] uses unary zero padding $0^{2^m}$, for which grammar-compressed canonization is unconditionally in $\mathsf{FP}$ by repeated doubling (as explicitly noted in [CE]). Theorem 2 upgrades the entire two-generated $x^7 = 0$ nil-monoid package (both $\mathsf{P} = \mathsf{NP}$ and $\mathsf{P} = \mathsf{UP}$) to resist arbitrary straight-line grammar compression without sacrificing $x^7 = 0$, logspace invariants, or the $2^{\Omega(N)}$ finite-quotient lower bound.

**Weakest step.** The finite-quotient universal upper bound $2^{O(N)}$ uses $|B_m| = m 2^m \le N 2^N$ (increasing the implicit constant $c$ in $2^{c(N+1)}$ relative to $0^{2^m}$, with no change in asymptotics).

---

## Theorem 3 (Sharp running-time moment threshold and nondeterministic parity-support collapse for grammar-compressed canonization)

Use the $B_m$-anchor relation of [CE] modified for parity as follows: for each $(x, d)$ with $1 \le d \le n + 1$ ($n = |x|$), let $m = d \lceil \log_2(n + 2) \rceil + 1$; form the anchor by appending at most one zero bit to $0\gamma(x)1^d 0 B_m$ so its total expanded length $L$ is **even**, and form each witness by appending at most one zero bit to $1\gamma(x)1^d 0 w$ ($V(x, w) = 1$) so its total expanded length $S$ is **odd**. All other strings are singletons. The tagged invariant is computable in deterministic logspace.

- **(a) Sharp randomized moment threshold.** Fix a positive rational $r > 0$ and a nonnegative real $\alpha \ge 0$. For a randomized **grammar-compressed** output procedure, let $p_z(i)$ be the probability of outputting a grammar whose expanded word is a valid equivalent representative of length parity $i \in \{0, 1\}$, and let $\Omega(z, z') = \sum_{i=0}^1 \min(p_z(i), p_{z'}(i))$ and $M = \max(2, |z|, |z'|)$.
  - When $\alpha < r$, a randomized grammar-compressed procedure with polynomial per-input $r$-th running-time moment and overlap $\Omega(z, z') \ge c M^{-\alpha}$ (for a constant $c > 0$) exists **if and only if** $\mathsf{NP} = \mathsf{RP}$.
  - When $\alpha \ge r$, such a procedure exists **unconditionally**.
- **(b) Nondeterministic parity-support collapse.** A nondeterministic polynomial-time **grammar-compressed** output procedure with at least one successful branch per input (each returning a grammar for a valid representative) and identical sets of possible expanded-word parities across equivalent inputs exists **if and only if** $\mathsf{NP} = \mathsf{coNP}$.

**Sources combined.** [CE, "A sharp running-time moment threshold", "Possible parities on nondeterministic branches", and "Canonization with grammar-compressed output"]; `Verification.lean` (`grammar_substrings_bound`).

**Proof.**
Note first that for any straight-line grammar $G$ of size $g$, the length $|{\mathrm{val}}(G)| \bmod 2$ (parity) and the first bit of $\mathrm{val}(G)$ are computable deterministically in $O(g)$ time bottom-up.

*(a)* Suppose $\alpha < r$ and a randomized grammar-compressed procedure has $r$-th running-time moment bounded by a polynomial $B(s)$ on inputs of length $s$. Let $z'$ be a short witness input ($S = |z'| = O(n + 2)$) and $z$ the corresponding anchor ($L = |z| = \Theta(m 2^m)$). Every run on $z'$ that outputs a grammar expanding to $z$ must write at least $2^m / (m - 1)$ concatenation rules (`grammar_substrings_bound`), so its running time is at least $T_{\min} = 2^m / (m - 1)$. Since $L = \Theta(m 2^m)$ and $m = O(\log L)$, we have $T_{\min} = \Omega(L / (\log L)^2)$. By Markov's inequality on the $r$-th moment,
$$p_{z'}(0) \le \frac{B(S)}{T_{\min}^r} = O\!\left(\frac{B(S) (\log L)^{2r}}{L^r}\right).$$
Because $\alpha < r$ and $L \ge (n + 2)^d$, choose a fixed integer $d$ large enough that $d(r - \alpha)$ exceeds the degree of $B(S)$ plus $1$. Then for all sufficiently large $n$, $p_{z'}(0) \le (c / 4) L^{-\alpha}$. Since $\Omega(z, z') \ge c L^{-\alpha}$, on the polynomial-length anchor $z$ we have $p_z(1) \ge (3c / 4) L^{-\alpha}$. Truncating runs on $z$ at time $L^K$ (for $K$ large enough that the tail probability is $\le (c/4) L^{-\alpha}$ by the $r$-th moment bound), reading the output grammar's first bit and parity in linear time, and repeating polynomially many times yields an $\mathsf{RP}$ algorithm for SAT. The reverse implication ($\mathsf{NP} = \mathsf{RP}$) follows from [CE] by emitting the computed shortlex word as a literal grammar.

When $\alpha \ge r$, the unconditional explicit randomized procedure of [CE] (emitting the anchor on anchors, and on witnesses emitting the anchor with probability $2^{-j}$ for $j = \lfloor r \lfloor \log_2 L \rfloor \rfloor$ and otherwise the input) already works when each output word is emitted as a literal grammar of linear size.

*(b)* For the hard direction, fix $d$ so large that no polynomial-time branch on a witness $z'$ can write $2^m / (m - 1)$ concatenation rules. Then in a satisfiable class every successful branch on $z'$ expands to an odd-length witness, so the expanded-parity support at the anchor $z$ is $\{1\}$; in an unsatisfiable class every successful branch on $z$ expands to the even-length anchor, so the support is $\{0\}$. Guessing a successful branch on $z$ and computing its expanded length modulo $2$ in linear time certifies unsatisfiability, giving $\mathsf{NP} = \mathsf{coNP}$. The converse follows from [CE] by emitting the shortlex word as a literal grammar. ∎

**Why new.** In [CE], the moment threshold $\alpha < r$ and the $\mathsf{NP} = \mathsf{coNP}$ parity-support collapse rely on writing $L$ explicit bits and fail immediately under grammar compression for unary $0^L$ anchors. Replacing $0^L$ by $B_m$ incurs only a $(\log L)^{2r}$ overhead in $T_{\min}^r$, which is strictly absorbed by $L^{r - \alpha}$ for every $\alpha < r$, leaving the threshold $\alpha = r$ completely unchanged.

**Weakest step.** At the critical line $\alpha = r$, the unconditional construction still uses explicit literal grammars (linear in $L$), matching the explicit endpoint of [CE].

---

## Theorem 4 (Honest complete invariants with decidable images: grammar-compressed canonization $\iff \mathsf{TFNP} \subseteq \mathsf{FP}$)

For every oracle $A$, the following are equivalent:
1. Every total $\mathsf{NP}^A$ search problem ($\mathsf{TFNP}^A$) has a deterministic polynomial-time solver relative to $A$.
2. Every honest polynomial-time invariant relative to $A$ whose image is decidable in $\mathsf{P}^A$ has a deterministic polynomial-time **grammar-compressed** canonical representative function relative to $A$.

The same equivalence holds for total search with at most $b$ witnesses per input ($\mathsf{TFUP}_{\le b}^A$), with fibres of size at most $b + 1$, and (without an oracle) with deterministic logspace invariant and image test.

**Sources combined.** [CE, "Honest complete invariants and total search" and "Canonization with grammar-compressed output"]; `Verification.lean` (`grammar_substrings_bound`).

**Proof.**
$(1) \implies (2)$: Given an honest invariant $f$ with $\mathsf{P}^A$-decidable image, [CE] produces a deterministic polynomial-time explicit canonical representative function from a $\mathsf{TFNP}^A$ solver; emitting the explicit word as a literal straight-line grammar gives a grammar-compressed canonical representative.

$(2) \implies (1)$: Given a total search verifier $V^A(x, w)$ with polynomial witness-length bound (and computation-history padding in the unrelativized logspace variant), modify the honest invariant of [CE] by replacing the anchor $y 0^{(n+2)^d}$ of fibre label $y = 0\gamma(x)1^d 0$ ($d \ge D$) with $y B_{m(n, d)}$, where $m(n, d) = d \lceil \log_2(n + 2) \rceil + 1$. As in [CE], choose $D$ large enough that $|y B_{m(n, d)}| > q(|y|)$ for all $n \ge 0$ and $d \ge D$, where $q$ bounds the witness length and covers singletons; this keeps the invariant honest with $q$-short preimages equal to the accepted witnesses, and keeps image recognition in $\mathsf{P}^A$ (logspace without an oracle).

Assume a polynomial-time grammar-compressed canonizer $c^A$ whose output grammar on length-$s$ inputs has at most $C (s + 1)^k$ concatenation rules. Choose a fixed $d \ge D$ with $d \ge k + 2$ large enough that on every witness input $1\gamma(x)1^d 0 w$, the grammar size bound $C (|1\gamma(x)1^d 0 w| + 1)^k$ is strictly less than $2^{m(n, d)} / (m(n, d) - 1)$ for all sufficiently large $n$. By `grammar_substrings_bound`, the canonizer cannot expand to the anchor $y B_{m(n, d)}$ on any witness input, so on the polynomial-length anchor $y B_{m(n, d)}$ it must output a grammar $G$ expanding to a valid witness string $1\gamma(x)1^d 0 w$. Because every valid witness string has length bounded by a fixed polynomial $p(n)$ in $n$, we can explicitly decompress $G$ up to length $p(n)$ in polynomial time (returning the literal witness $w$ directly, with finitely many small $n$ hardcoded). This solves $V^A$ in deterministic polynomial time relative to $A$. ∎

**Why new.** [CE] proves the $\mathsf{TFNP}$ equivalence for explicit canonization only, where unary anchors $0^{(n+2)^d}$ are trivially compressed to $O(d \log n)$ rules. The $B_m$ anchor and polynomial-length decompression of witness grammars close both directions for grammar-compressed canonization.

**Weakest step.** Decompression of the returned grammar $G$ on the anchor succeeds in polynomial time specifically because we know a priori that any witness in the fibre has length at most $p(n)$ (and we already know $G$ expands to a witness, not the anchor).

---

## Candidates examined and killed

| candidate | sources | rung | reason |
|---|---|---|---|
| grammar-compressed canonization separation using [FPC]'s unary $0^{n+2}$ anchor | [FPC], [CE] | triviality | $0^{n+2}$ has a straight-line grammar of $O(\log n)$ rules by repeated doubling, so anchor-writing is unconditionally sublinear |
| improving Theorem 3(a) to $\alpha = r$ for grammar-compressed output | [CE], `Verification.lean` | barrier | the $(\log L)^{2r}$ overhead from $2^m/(m-1)$ prevents $p_{z'}(0) = o(L^{-r})$ at $\alpha = r$, and at $\alpha = r$ an explicit unconditional sampler already exists |
| reducing Theorem 2's stride-$8$ constant $8m - 1$ to $m - 1$ via a length-$1$ clock code | [TGM §6], `Verification.lean` | obstruction | the $u^7$-free property requires separating the $110$ block markers from payload bits; stride $8$ is intrinsic to $B_{t, b} = 1100t0b0$ |
