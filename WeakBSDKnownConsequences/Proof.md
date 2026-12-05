# Weak Birch and Swinnerton-Dyer over Q: what follows from known theorems, and what does not

Status: written deductions from published theorems, checked once by a hostile internal read; not
independently refereed. **The weak Birch and Swinnerton-Dyer conjecture remains open.**
Nothing in this document proves any case with analytic rank >= 2 unconditionally. Most
statements below are short deductions from published theorems and are likely folklore; see
Section 7. Corollary 3.4a, Theorem 5.2, items 9-14 of Section 6 and Section 8 were added after
that read and were checked less.

## 0. Notation and conventions

E is an elliptic curve over Q of conductor N, and p is a prime. Write:
- r = r(E) = rank E(Q), and a = a(E) = ord_{s=1} L(E,s), which is defined by modularity;
- s_p = s_p(E) = corank_{Z_p} Sel_{p^inf}(E/Q), and Sel_p(E) for the p-Selmer group over F_p;
- w = w(E) in {+1, -1}, the global root number;
- X = Hom(Sel_{p^inf}(E/Q_inf), Q_p/Z_p) for the cyclotomic Z_p-extension Q_inf/Q, with
  Lambda = Z_p[[T]];
- L_p(E,T) for the Mazur-Swinnerton-Dyer p-adic L-function at a good ordinary p, ord_T its
  order at T = 0, and f_E a generator of char_Lambda(X) when X is torsion.

Weak BSD for E means r(E) = a(E). Its two halves are (UP) r <= a and (LOW) a <= r.

Two classes of primes are used.
- p is **admissible** for E if p >= 5, E has good ordinary reduction at p, the mod-p
  representation rhobar_{E,p} is surjective, if l == +-1 mod p and l || N then rhobar_{E,p}
  is ramified at l, and, if N is not square-free, rhobar_{E,p} is ramified at some l || N and,
  when it is ramified at exactly one such l, the number of primes l || N is even.
  These are hypotheses (1)-(4) of [Z, Thm 1.4]. Surjectivity excludes CM curves.
- p is **suitable** for E if p > 3, E has good ordinary reduction at p, and E[p] is an
  irreducible Galois module. Every admissible prime is suitable.

Citation flags. OPENED means the theorem was read in the source, and its hypotheses and
conclusion were compared with the use made here. OPENED (secondary) means it was read as quoted,
with hypotheses, in a source other than the original. UNVERIFIED means it was not opened.

## 1. Cited results

- **[GZK]** Gross-Zagier, Kolyvagin: if a(E) <= 1, then r(E) = a(E) and Sha(E/Q) is finite.
  Valid for every E/Q, CM included. OPENED (secondary): stated for all weight-two newforms in
  Skinner, arXiv:1405.7294, p. 1, and for all E/Q in W. Zhang, Camb. J. Math. 2014, p. 4.
- **[DD]** T. and V. Dokchitser, arXiv:math/0610290, Thm 1.4: for every E/Q and every prime p,
  s_p(E) is even iff w(E) = +1. OPENED.
- **[FE]** Modularity gives the functional equation Lambda(s) = w Lambda(2-s), so
  (-1)^{a(E)} = w(E). Modularity is OPENED (secondary) in Kim, arXiv:2404.05186, Thm 1.2. The
  identification of the sign with the root number in [DD] is UNVERIFIED (standard).
  [DD] + [FE] together give **s_p == a (mod 2) for every prime p**.
- **[Z]** W. Zhang, "Selmer groups and the indivisibility of Heegner points", Camb. J. Math.
  2014. OPENED.
  - Thm 1.4: for p admissible, (i) s_p = 1 implies a = r = 1 and Sha finite; (ii) a > 1
    implies s_p >= 2 if w = +1 and s_p >= 3 if w = -1.
  - Thm 1.5: if N is square-free, or N has at least two prime factors l with l || N, then
    (r = 1 and Sha finite) <=> a = 1.
  - Remark 3: the admissible primes have density one. This holds for non-CM E with N
    square-free or at least two l || N; as printed, the remark is false outside that class.
- **[BCS]** Burungale-Castella-Skinner, arXiv:2405.00270v2. OPENED.
  - Thm 1.1.2(a): if p > 3 is good ordinary and E[p] is irreducible, then X is
    Lambda-torsion and char_Lambda(X) = (L_p(E)) in Lambda (x) Q_p. The statement has no CM
    exclusion.
  - Sec 1.2 asserts that Thm 1.2.2(a) "yields a p-converse": s_p = 1 implies a = 1, without
    assuming Sha[p^inf] finite. The paper does not write out the deduction. Here this is
    called **[BCS-conv]** and treated as an asserted consequence, not an opened proof.
- **[Ctrl]** Mazur's control theorem: for p good ordinary, Sel_{p^inf}(E/Q) ->
  Sel_{p^inf}(E/Q_inf)^Gamma has finite kernel and cokernel. OPENED (secondary): Kim,
  arXiv:2404.05186, Prop 2.7.
- **[Int]** Interpolation: L_p(E,0) = (1 - 1/alpha)^2 L(E,1)/Omega_E, where alpha is the unit
  root of X^2 - a_p X + p. OPENED (secondary): Stein-Wuthrich, Math. Comp. 2013, Sec 3.2 and
  (3.2); Kim (2.1).
  Note that alpha != 1: alpha = 1 would give 1 - a_p + p = #E~(F_p) = 0, which is impossible.
- **[Kato]** Kato's bound: for p good ordinary, corank Sel_{p^inf}(E/Q) <= ord_T L_p(E,T).
  OPENED (secondary): Kim Cor 2.13, quoting Kato, Asterisque 295, Thm 18.4. The source's
  setting is non-CM. The divisibility f_E | p^m L_p (non-CM, p odd good ordinary) is
  Stein-Wuthrich Thms 7.3/7.4, OPENED.
- **[SW6.1]** Schneider, Perrin-Riou: for p good ordinary and E non-CM, ord_T f_E >= r, with
  equality iff the cyclotomic p-adic height on E(Q) is nondegenerate (Reg_p(E) != 0,
  Schneider's conjecture) and Sha(E/Q)[p^inf] is finite. Stein-Wuthrich Thm 6.1, OPENED. The
  whole of that paper from Sec 3 on assumes E non-CM.
- **[PR]** Perrin-Riou's p-adic Gross-Zagier formula (good ordinary, non-CM): if a = 1 and P
  generates E(Q) modulo torsion, then L_p'(E,0) is a nonzero multiple of h_p(P). OPENED
  (secondary): Stein-Wuthrich Sec 9.
- **[Manin]** If weak BSD holds, then r(E) is computable. OPENED (secondary): Stein-Wuthrich
  Prop 2.2, citing Manin 1971, Sec 11.
- **[Desc]** For every prime p there are exact sequences
  0 -> E(Q) (x) Q_p/Z_p -> Sel_{p^inf} -> Sha[p^inf] -> 0 and
  0 -> E(Q)/p -> Sel_p -> Sha[p] -> 0, and Sel_p -> Sel_{p^inf}[p] is surjective.
  Hence r <= s_p, with equality iff Sha(E/Q)[p^inf] is finite. OPENED: Zhang, pp. 2-3.
- **[BS5]** Bhargava-Shankar, arXiv:1312.7859, Thm 1: when elliptic curves E/Q are ordered by
  the height H(E_{A,B}) = max{4|A|^3, 27B^2}, the average size of the 5-Selmer group Sel_5(E) is
  equal to 6. OPENED.
- UNVERIFIED, used only where flagged: Mazur's isogeny theorem; Serre's open image theorem and
  density one of ordinary primes for non-CM E; Deuring's criterion for CM; Elkies' infinitude
  of supersingular primes; Silverman's explicit bound for h - h_hat; Nagell-Lutz.

## 2. A descent lemma

**Lemma 2.1.** For every prime p,
dim_{F_p} Sel_p(E) >= s_p + dim_{F_p} E(Q)[p].
In particular, s_p <= 3 whenever dim Sel_p(E) - dim E(Q)[p] <= 3.

*Proof.* The cohomology sequence of 0 -> E[p] -> E[p^inf] -> E[p^inf] -> 0 shows that the
surjection Sel_p -> Sel_{p^inf}[p] of [Desc] has kernel E(Q)[p^inf]/p. For a finite abelian
p-group M, dim M/pM = dim M[p], and E(Q)[p^inf][p] = E(Q)[p], so the kernel has dimension
dim E(Q)[p]. Since Sel_{p^inf} = (Q_p/Z_p)^{s_p} + (finite), we have
dim Sel_{p^inf}[p] >= s_p. QED.

**Lemma 2.2 (algebra).** Let Y be a finitely generated torsion Lambda-module. Then
rank_{Z_p} Y/TY <= ord_T char_Lambda(Y). Moreover, Y/TY is finite iff T does not divide
char_Lambda(Y).

*Proof.* Take a pseudo-isomorphism Y -> Y' = (+)_i Lambda/(g_i^{e_i}) (+) (+)_j Lambda/(p^{m_j}),
where the g_i are distinguished irreducible. Its kernel and cokernel are finite. Since taking
T-coinvariants is right exact, Y/TY and Y'/TY' have the same Z_p-rank, and one is finite iff
the other is. Now:
- Lambda/(g^e, T) = Z_p/(g(0)^e) is finite when g != T, and equals Z_p when g = T;
- Lambda/(p^m, T) is finite.
So rank Y'/TY' = #{i : g_i = T} <= sum over {i : g_i = T} of e_i = ord_T char(Y). It is zero
iff no g_i equals T. QED.

## 3. Unconditional theorems

**Theorem 3.1 (rank-zero p-converse at a suitable prime).** Let p be suitable for E. If
s_p(E) = 0, then L(E,1) != 0, and hence r(E) = 0 and Sha(E/Q) is finite.

*Proof.* Sel_{p^inf}(E/Q) is finite, so Sel_{p^inf}(E/Q_inf)^Gamma is finite by [Ctrl]. Its
Pontryagin dual is X/TX, so X/TX is finite. X is torsion by [BCS] Thm 1.1.2(a), so T does not
divide char(X) by Lemma 2.2. Again by [BCS] Thm 1.1.2(a), (L_p) = char(X) in Lambda[1/p].
Units of Lambda[1/p] are p^k times units of Lambda, so T does not divide L_p, i.e.
L_p(E,0) != 0. By [Int], with alpha != 1, L(E,1) != 0. The last clause is [GZK]. QED.

**Theorem 3.2 (Selmer-analytic sandwich at an admissible prime).** Let p be admissible for E.
Then:
- (a) s_p == a (mod 2);
- (b) s_p <= 1 iff a <= 1, and in that case s_p = a = r and Sha(E/Q) is finite;
- (c) if s_p != a, then s_p == a (mod 2), min(s_p, a) >= 2 and max(s_p, a) >= 4. In
  particular, s_p = a whenever max(s_p, a) <= 3.

*Proof.*
- (a) is [DD] + [FE].
- (b), direction a <= 1: [GZK] gives r = a and Sha finite, so s_p = r = a by [Desc].
- (b), case s_p = 1: [Z] Thm 1.4(i) gives a = 1.
- (b), case s_p = 0: [Z] Thm 1.4(ii) gives a <= 1, and a is even by (a), so a = 0.
- (c): by (b), if either of s_p, a is at most 1 then they are equal. So s_p != a forces
  both to be >= 2. They have the same parity by (a), so the larger is at least the smaller
  plus 2, which is at least 4.
QED.

Scope. Admissible primes exist, with density one, for every non-CM E whose conductor is
square-free or has at least two prime factors l with l || N ([Z] Remark 3; see Section 1 for
the caveat).

**Theorem 3.3 (the same at a suitable prime, without the corank-one converse).** Let p be
suitable for E. Then:
- (a) s_p == a (mod 2), and s_p = 0 iff a = 0;
- (b) a = 1 implies s_p = 1;
- (c) if a >= 2 is even, then s_p >= 2.

*Proof.* (a) is [DD] + [FE], Theorem 3.1, and [GZK] with [Desc]. (b) is [GZK] with [Desc].
(c): s_p is even, and s_p != 0 by (a). QED.

If [BCS-conv] is accepted, Theorem 3.2 holds verbatim at every suitable prime, with the same
proof, [BCS-conv] replacing [Z] Thm 1.4(i). The case s_p = 0 is then Theorem 3.1. This
version covers every curve that has a suitable prime. As stated, [BCS] has no CM exclusion.

**Theorem 3.4 (rank <= order in Selmer corank <= 3, at any prime).** Suppose r(E) > a(E). Then
a >= 2, r >= 3, and **s_p(E) >= a + 2 >= 4 for every prime p**. Consequently:
- if s_p(E) <= 3 for some prime p (any p, including p = 2), then r(E) <= a(E);
- the same holds if dim_{F_p} Sel_p(E) - dim E(Q)[p] <= 3 for some p.

*Proof.* Since r > a, [GZK] forbids a <= 1, so a >= 2 and r >= 3. By [Desc], s_p >= r >= a + 1.
By [DD] + [FE], s_p == a (mod 2), so s_p >= a + 2 >= 4. The second bullet follows from
Lemma 2.1. QED.

Remark. This uses only [GZK], [DD] and modularity. It is stronger than the version derived from
Theorem 3.2: no hypothesis on p and no converse theorem is needed.

**Corollary 3.4a (the half rank <= order holds for more than 99% of curves).** Order elliptic
curves over Q by height as in [BS5]. Then the set of E with r(E) <= a(E) has lower density at
least 1 - 5/624 = 619/624 > 99.19%.

*Proof.* If r(E) > a(E), then s_5(E) >= 4 by Theorem 3.4, so #Sel_5(E) >= 5^4 = 625 by
Lemma 2.1. Let pi_X be the proportion of curves of height < X with #Sel_5(E) >= 625. Every
Selmer group has at least one element, so the average of #Sel_5 over height < X is at least
625 pi_X + (1 - pi_X). By [BS5] this average tends to 6, so limsup pi_X <= 5/624. QED.

Remarks.
- By [GZK] alone, r <= a for every curve of rank <= 2 (if a <= 1 then r = a). The same Markov
  argument with 5^3 gives 1 - 5/124 > 95.9%. The parity input of Theorem 3.4 raises this to
  619/624.
- This concerns the half (UP) only. For full weak BSD the best unconditional proportion found in
  the literature is > 66.48% (Bhargava-Skinner-W. Zhang, arXiv:1407.1826, Thm 1 and display (1),
  OPENED).
- The corollary says nothing about any individual curve of analytic rank >= 2. It only bounds
  how often large Selmer groups occur.

**Theorem 3.5 (constraints on a counterexample).** Suppose r(E) != a(E). Then:
- (a) a >= 2, and s_p == a (mod 2) for every prime p.
- (b) At every admissible p: s_p >= 2, and s_p >= 3 if a is odd. At every suitable p: s_p >= 2
  if a is even.
- (c) If r <= 1, then Sha(E/Q)[p^inf] is infinite, of corank s_p - r >= 2 - r, at every
  admissible p and at every suitable p when a is even. If r = 1 and N is square-free or has at
  least two prime factors l with l || N, then Sha(E/Q) is infinite.
- (d) If Sha(E/Q)[p^inf] is finite for some prime p, then r == a (mod 2) and |r - a| >= 2. If
  moreover p is admissible, then min(r, a) >= 2 and max(r, a) >= 4. So the smallest possible
  shapes with finite p-part of Sha at an admissible p are
  (r, a) in {(2,4), (4,2), (3,5), (5,3)}. Without that finiteness, the smallest shapes are
  (0,2) and (1,3).
- (e) If r > a, then s_p >= a + 2 >= 4 at every prime p (Theorem 3.4).

*Proof.*
- (a): [GZK] gives a >= 2 (if a <= 1 then r = a). Parity is [DD] + [FE].
- (b): Theorem 3.2(b) with (a), and Theorem 3.3(c).
- (c): by [Desc], corank Sha[p^inf] = s_p - r, which is positive by (b). The last clause: if
  Sha were finite, [Z] Thm 1.5 would give a = 1, contradicting (a).
- (d): r = s_p by [Desc], then use parity. With p admissible, use Theorem 3.2(c).
- (e) is Theorem 3.4.
QED.

**Theorem 3.6 (the Iwasawa chain at one prime).** Let E be non-CM and let p be an odd prime of
good ordinary reduction.
- (a) r <= s_p <= ord_T f_E <= ord_T L_p(E,T).
- (b) If p is moreover suitable, then ord_T f_E = ord_T L_p(E,T). Also ord_T L_p = r iff
  Sha(E/Q)[p^inf] is finite and Reg_p(E) != 0.
- (c) If ord_T L_p(E,T) <= a(E) at one such p, then r <= s_p <= a. This is the half (UP), with
  no hypothesis on Sha or on heights.
- (d) For p suitable, under "Sha(E/Q)[p^inf] finite and Reg_p(E) != 0": weak BSD holds for E
  iff ord_T L_p(E,T) = a(E).
- (e) For p suitable: if a = 0, then ord_T L_p = 0. If a = 1, then ord_T L_p = 1 iff
  Reg_p(E) = h_p(P) != 0 for a generator P. This is Schneider's conjecture for E, open for
  non-CM curves.
- (f) For p admissible and a in {2, 3}: ord_T L_p >= a.

*Proof.*
- (a): the first inequality is [Desc]. The second is [Ctrl] plus Lemma 2.2 applied to X, using
  (Sel^Gamma)^dual = X/TX; X is torsion by Kato's theorem (Stein-Wuthrich Sec 6.1, quoting
  Kato Asterisque 295, Thm 17.4). The third is the divisibility f_E | p^m L_p of Stein-Wuthrich Thms 7.3/7.4; a power of p
  does not change ord_T.
- (b): [BCS] Thm 1.1.2(a) and [SW6.1].
- (c): from (a).
- (d): by (b), ord_T L_p = r under the hypotheses.
- (e): if a = 0, [Int] gives L_p(E,0) != 0. If a = 1, [GZK] gives r = 1 and Sha finite, and
  (b) applies. Alternatively use [PR].
- (f): (a) together with s_p >= a from Theorem 3.2.
QED.

**Theorem 3.7 (logical complexity).** All statements below are provable in ZFC (modularity is
a theorem).
- (a) "For every E/Q, r(E) <= a(E)" is equivalent to a Pi^0_1 sentence. Hence it is
  equivalent to the non-solvability of an explicit Diophantine equation. If it is false, then
  it is refutable by a finite certificate: a curve, k + 1 points certified independent, and a
  certified nonzero value of Lambda^{(j)}(E,1) for some j <= k.
- (b) Weak BSD for all E/Q is equivalent to a Pi^0_2 sentence.
- (c) There is an algorithm D which, on input E, halts iff r(E) >= a(E), and then outputs an
  integer k with a(E) <= k <= r(E). So weak BSD holds iff (UP) holds and D halts on every
  input. Under (UP), D(E) halts iff weak BSD holds for E. D halts with the correct value
  whenever a(E) <= 1.
- (d) Under weak BSD, E -> r(E) is computable. This is Manin's conditional algorithm [Manin].
- (e) The sentence B_0: "for every E and every prime p, if dim Sel_p(E) = dim E(Q)[p] then
  L(E,1) != 0" is Pi^0_1. It is exactly weak BSD for curves whose p-Selmer group is reduced
  to torsion. It holds for every pair (E, p) with p suitable for E.

*Inputs.*
- Lambda(s) = N^{s/2}(2 pi)^{-s} Gamma(s) L(E,s) is entire with Lambda(s) = w Lambda(2-s)
  (modularity).
- Lambda^{(j)}(1) equals (1 + w(-1)^j) times an absolutely convergent series sum_n a_n F_j(n)
  with explicitly decaying weights. Tails are bounded using |a_n| <= d(n) sqrt(n) (Hasse).
- N, w and the a_n are computable from a Weierstrass equation.
- Together these make (E, j) -> Lambda^{(j)}(1) a computable real, uniformly. Hence
  "Lambda^{(j)}(1) != 0" is semi-decidable, and a(E) <= k iff Lambda^{(j)}(1) != 0 for some
  j <= k.
- Linear independence of given points P_1..P_m in E(Q) is semi-decidable: the Neron-Tate
  pairing is positive definite on E(Q) (x) R, and the canonical height is a computable real by
  an explicit bound on h - h_hat (Silverman, UNVERIFIED). Dependence is semi-decidable by
  search plus a decidable torsion test (Nagell-Lutz, UNVERIFIED). Hence independence is
  decidable.

*Proof.*
- (a): r > a iff there exist E, k, independent P_1..P_{k+1} and j <= k with
  Lambda^{(j)}(1) != 0 (take k = a). This is Sigma^0_1. MRDP converts it to a Diophantine
  statement.
- (b): a <= r for all E iff for every E there exist k, independent P_1..P_k and j <= k with
  Lambda^{(j)}(1) != 0. This is Pi^0_2. Conjoin with (a).
- (c): D dovetails the search in (b) over all k, all point tuples and all precisions, and
  outputs the k of the first certified instance. Halting with output k gives a <= j <= k <= r.
  If r >= a, the instance with k = a exists. The last clause is [GZK].
- (d): under weak BSD the output of D equals r.
- (e): Sel_p(E) is effectively computable (p-descent). L(E,1)/Omega_E is a rational number
  determined by modular symbols (Stein-Wuthrich Sec 3; Manin), so "L(E,1) = 0" is decidable.
  If dim Sel_p(E) = dim E(Q)[p], then Sel_{p^inf} = 0 by the proof of Lemma 2.1, so s_p = 0.
  At a suitable p, Theorem 3.1 gives L(E,1) != 0.
QED.

Prior art. Part (d) and the dovetailing idea are Manin's. No source placing (a) or (b) in the
arithmetical hierarchy was located in a short search. They are routine and should be treated as
folklore.

## 4. Statements conditional on finiteness of Sha (a standard conjecture)

**Theorem 4.1.** Let p be admissible for E, and suppose Sha(E/Q)[p^inf] is finite. Then:
- r = s_p, and r == a (mod 2);
- r <= 1 or a <= 1 implies r = a;
- if max(r, a) <= 3, then r = a; if a <= 3, then r >= a; if r <= 3, then r <= a;
- if weak BSD fails for E, then min(r, a) >= 2, max(r, a) >= 4 and r == a (mod 2).

*Proof.* [Desc] gives r = s_p. Then apply Theorem 3.2. For "a <= 3 implies r >= a": a = 2
gives s_p >= 2 by 3.2(b), and a = 3 gives s_p odd and not 1. "r <= 3 implies r <= a" is
Theorem 3.4. QED.

**Corollary 4.2.** Assume Sha(E/Q)[p^inf] is finite for every E and some admissible p of E.
Then, for curves having an admissible prime, weak BSD is equivalent to the following
statement: for each such E, r(E) >= 2 implies a(E) = r(E). This is the Selmer-corank-two
p-converse, which is open. Under [BCS-conv], "admissible" can be replaced by "suitable".

**Theorem 4.3 (order comparison).** Let E be non-CM and p suitable. Then
weak BSD(E) and Sha[p^inf] finite and Reg_p(E) != 0
is equivalent to
ord_T L_p(E,T) = a(E) and Sha[p^inf] finite and Reg_p(E) != 0.

*Proof.* Theorem 3.6(b). QED.

So at one prime, the hypotheses beyond known theorems are exactly three: finiteness of
Sha[p^inf], Schneider's nondegeneracy, and the order comparison ord_T L_p = ord_{s=1} L. Only the
last mentions L(E,s), and in analytic rank one it already contains Schneider's conjecture
(Theorem 3.6(e)).

## 5. Versions conditional on an unrefereed AI manuscript (hypothesis OAI-SC)

**OAI-SC** is the statement of Thm 1.1 of the manuscript "The Selmer converse for elliptic
curves at every prime" (OpenAI, dated 7 October 2026). It is an unrefereed AI-generated
manuscript. Its statement was OPENED; its proof was not audited here. The statement: for every
E/Q, every prime p and r in {0, 1}, s_p(E) = r implies a(E) = r(E) = r and Sha(E/Q) is finite.
The manuscript states that there is no restriction on reduction type, CM, residual
representation or isogenies. **Everything in this section depends on that manuscript being
correct.**

**Theorem 5.1 (under OAI-SC).** For every E/Q and every prime p:
- (a) s_p <= 1 iff a <= 1, and in that case s_p = a = r;
- (b) if s_p != a, then min(s_p, a) >= 2, max(s_p, a) >= 4, and s_p == a (mod 2);
- (c) the sentence B_0 of Theorem 3.7(e) is true;
- (d) any counterexample to weak BSD has s_p >= 2 at every prime p, including p = 2. Hence
  dim_{F_2} Sel_2(E) >= 2 + dim E(Q)[2]. If r <= 1, then Sha(E/Q)[p^inf] is infinite for
  every prime p;
- (e) if Sha(E/Q)[p^inf] is finite for some prime p, then weak BSD fails for E only if
  min(r, a) >= 2, max(r, a) >= 4 and r == a (mod 2).

*Proof.* The proofs of Theorems 3.2, 3.5 and 4.1 go through with OAI-SC in place of [Z] and
[BCS], at every prime. For (c), use OAI-SC with r = 0 and the proof of Lemma 2.1. For (d), use
Lemma 2.1. QED.

The unconditional Theorem 3.4 already gives the rank <= order half in Selmer corank <= 3 at
every prime. OAI-SC adds nothing to it.

**Theorem 5.2 (under OAI-SC; proportion).** Order curves by height as in [BS5]. Then the set of
E/Q with r(E) = a(E) <= 1 and Sha(E/Q) finite has lower density at least
.5501 x 7/8 + .4499 x 19/24 > 83.75%.

*Proof.* Bhargava-Shankar, arXiv:1312.7859, proof of Thm 4 (p. 30, using their Thm 6 and
Props 38(b), 40(b); OPENED) shows that dim_{F_5} Sel_5(E) <= 1 on a set of that lower density.
By Lemma 2.1, s_5 <= 1 there, and OAI-SC at p = 5 gives the conclusion. QED.

Without OAI-SC the corank-one converse at p = 5 needs local hypotheses on E, which is why the
unconditional figure is 66.48%. OAI-SC does not change anything for analytic rank >= 2.

Dependencies of OAI-SC, from a partial read of the manuscript (pp. 1-20, 52-56, 63-68): at
p = 2 and at odd p it relies on two further manuscripts from the same collection (a 2-converse
and a Goldfeld-density paper). Its two length bounds concern a non-standard "admissible
cohomology", and the sections carrying the automorphic input (Sections 4-7) were not read. No
false step was found in the pages read. This is not a certification.

## 6. Routes that do not work, and why

1. **Corank-two p-converse via Heegner points.** The corank-one converses (Skinner, Zhang,
   Burungale-Castella-Skinner) go through three steps:
   - a one-dimensional Selmer group makes a Heegner point non-torsion;
   - by Gross-Zagier, this gives L'(E/K,1) != 0;
   - Kolyvagin then completes the argument.
   For order >= 2 there is no number-field formula expressing L^{(r)}(E,1), r >= 2, as a height
   of a constructed cycle. Yun-Zhang's higher Gross-Zagier formula is for function fields only
   (UNVERIFIED for its precise scope). Base change does not help: if s_p(E) = 2 and
   s_p(E^K) = 1, then s_p(E/K) = 3, outside every corank-one converse.
2. **Iwasawa main conjecture chain.** Even with the main conjecture as an equality, the chain
   reaches only ord_T L_p (Theorem 3.6). Passing to ord_{s=1} L requires the order comparison,
   and the identification with the rank requires Sha finiteness and Schneider's conjecture. In
   analytic rank one, the order comparison is equivalent to Schneider's conjecture for E, an
   open p-adic transcendence problem for non-CM curves. In analytic rank 2 and 3, only
   ord_T L_p >= a is known.
3. **Transfer of the function-field proof** (Tate, Milne). Over F_q(C), L(E,s) is, by
   Grothendieck's trace formula, a characteristic polynomial of Frobenius on finite-dimensional
   cohomology. The inequality rank <= ord is then "geometric multiplicity <= algebraic
   multiplicity" (sources UNVERIFIED here). Over Q the Iwasawa-theoretic replacement
   exists: Kato's bound s_p <= ord_T L_p. But the Iwasawa variable belongs to the ramified
   cyclotomic tower, so L_p replaces L(E,s). Q has no unramified Z_p-extension (Minkowski).
   This explanation is heuristic. The precise missing input is the inequality
   ord_T L_p <= ord_{s=1} L (Theorem 3.6(c)).
4. **GRH for L(E,s), or Dirichlet GRH.** GRH for L(E,s) gives only upper bounds of the shape
   a(E) << log N / log log N, and says nothing about either half of weak BSD. GRH for Dirichlet
   L-functions says nothing about L(E,s).
5. **Parity and root-number arguments.** Every parity input (root numbers, self-dual Selmer
   pairings) determines ranks only modulo 2. Sign +1 occurs with analytic rank 0 and 2 alike.
6. **Base change, Artin formalism, abelian varieties containing E.** The trivial-character
   component of BSD over any extension, or for any abelian variety having E as a factor, is
   weak BSD for E itself. L(E,s) is a primitive degree-2 L-function, so an order-2 zero cannot
   split into two order-1 zeros.
7. **Density theorems.** Results on positive proportions or 100% of a family certify only
   curves of analytic rank <= 1. Analytic rank >= 2 has density zero in the families
   concerned, so density statements never reach it.
8. **Information-theoretic no-go claims are not valid.** L(E,s) is determined by twisted
   central values (UNVERIFIED citation: Luo-Ramakrishnan), and L_p is built from such values.
   So nothing prevents recovering a(E) from p-adic data in principle. What is missing is a
   mechanism.

9. **A second-derivative reciprocity law mod p.** The Bertolini-Darmon "second reciprocity law"
   refers to a second level-raising prime, not to a second derivative. It concerns central values
   mod p (W. Zhang, Camb. J. Math. 2014, Thm 6.1, Cor 6.2, Rmk 12, OPENED). A mod-p law for
   L''(E,1) needs a p-integral normalisation. The period times a rank-two regulator presupposes
   rank-two points and Sha, which is circular. The second derivative of L_p lands in the order
   comparison of route 2.
10. **p-adic transcendence for heights.** The p-adic analytic subgroup theorem
   (Burungale-Skinner-Wan, arXiv:2603.20886, OPENED) gives non-vanishing of p-adic logarithms.
   For p-adic heights it would need the unit-root complement of Fil^1 to be defined over
   Q-bar. That holds for CM curves and is not known, and not expected, for non-CM curves. For
   rank two the regulator is quadratic in logarithms, beyond linear-forms methods.
11. **Derived Kolyvagin classes and Kurihara numbers.** These are derivatives in the character
   variable, not in s. By Zhang's Thm 1.2 (OPENED) the first nonzero depth equals
   max(r_p^+, r_p^-) - 1, which Selmer data alone determines. A link from depth to
   L^{(r)}(E,1) would be the corank >= 2 converse itself.
12. **Generalized Kato classes.** Castella-Hsieh, arXiv:1809.09066, Thm A and Cors B, C: a
   nonzero class forces a two-dimensional Selmer group, and rank two with Sha[p^inf] finite gives
   a nonzero class. Nothing reaches ord = 2. Running the length contradiction of OAI-SC with the
   Kato class in place of the Heegner trace fails at the upper bound: the obstruction pairing on
   the Greenberg Selmer group is alternating on an odd-dimensional space, hence degenerate.
   (Read from abstracts and HTML for Castella-Hsieh; treat theorem numbers as UNVERIFIED.)
13. **Average analytic rank bounds.** The tail bound for analytic ranks of quadratic twists in
   the OpenAI mean-analytic-rank manuscript (unrefereed) uses Poisson summation in the twist
   parameter, which is specific to quadratic twists, and covers only large orders of vanishing.
   It does not give a positive proportion with L''(E_t,1) != 0 in a one-parameter family with a
   forced double zero. No unconditional infinite family with r = a = 2 was found in the
   literature.
14. **Mazur-Tate refined conjecture.** Ota, arXiv:1509.00682, Thm 1.2 gives rank <= order of
   vanishing of Mazur-Tate elements in the augmentation filtration. That filtration is in the
   character variable at s = 1 and sees L(E,s) only through L(E,1). Comparing higher orders is
   the order comparison of route 2 at finite level.

Common pattern of routes 2, 9, 10, 11 and 14: every congruence or p-adic route to analytic rank
>= 2 factors through either a rank-r regulator (which needs the points and Sha) or the p-adic
L-function (which needs ord_T L_p compared with ord_{s=1} L).

## 7. Not established, and folklore status

- **Weak BSD over Q remains open.** No result here proves r(E) = a(E) for any curve with
  analytic rank >= 2 by a general argument. For individual curves such as 389a1 (rank 2) and
  5077a1 (rank 3), the equality is known from explicit points plus certified numerical
  evaluation of L-derivatives. This document uses such data only as consistency checks.
- **Nothing here reaches analytic rank >= 2 unconditionally.** For a >= 2 the unconditional
  content is limited to lower bounds on Selmer coranks (Theorems 3.2, 3.3, 3.5) and the
  rank <= order half in Selmer corank <= 3 (Theorem 3.4). The latter applies to curves where
  a >= 2 is already forced; it gives no information when s_p >= 4 at every prime.
- The half "a <= r" is not known for any curve family with a >= 2 without computation. Its
  minimal open instances, under finite Sha at an admissible prime, are
  (r, a) in {(2,4), (4,2), (3,5), (5,3)}. Without that finiteness they are (0,2) and (1,3).
- Not covered by the sources opened:
  - existence of a suitable prime for every E (Mazur, Serre, Deuring: UNVERIFIED);
  - the corank-one converse at suitable primes that are not admissible ([BCS-conv] is asserted,
    not proved, in the source);
  - Theorem 3.6 for CM curves;
  - B_0 at p in {2, 3}, at primes of bad or supersingular reduction, and when E[p] is
    reducible (all covered only under OAI-SC).
- **Likely folklore.**
  - Theorem 3.2 is a repackaging of Zhang's Thm 1.4 together with Gross-Zagier-Kolyvagin and
    p-parity.
  - Theorems 3.1, 3.5, 3.6, 4.1 and 4.3 are standard consequences of the cited theorems.
  - Theorem 3.4 is a two-line consequence of Gross-Zagier-Kolyvagin and p-parity.
  - Theorem 3.7(d) is Manin's.
  - Theorem 3.7(a)-(c) are routine observations, not located in print.
  - Corollary 3.4a is Markov's inequality applied to Bhargava-Shankar's average. The figure
    619/624 was not located in print; no search beyond the papers cited was made.
  - No claim of novelty is made for any statement in this document.

## 8. The formal statement

The formal-conjectures repository (google-deepmind/formal-conjectures, file
`FormalConjectures/Millennium/BSD.lean`, read on 2026-12-04) states weak BSD as: there is a
meromorphic L on C agreeing with the L-series of E for Re s > 3/2, with
`meromorphicOrderAt L 1 = Module.finrank Z E.Point`. By reading the source, without compiling:
- two such continuations agree near s = 1, so the order does not depend on the choice of L;
- the order cannot be infinite, because the right-hand side is a natural number;
- Mathlib's L-series is built from minimal models, and every local factor is finite and nonzero
  at s = 1, so the order is that of the usual L(E,s);
- `finrank` over Z of the group of rational points is the Mordell-Weil rank.

So the formal statement is the mathematical one. A reduction in the open-math-agents repository
derives it from three hypotheses: Mordell-Weil, finiteness of Sha[2^inf], and "analytic rank =
2^inf-Selmer corank". The last is the 2-adic Selmer form of BSD. It is open exactly when
s_2 >= 2 if OAI-SC is granted, and it is not known to be equivalent to weak BSD plus finiteness
of Sha[2^inf].
