# Rational tensor isomorphism under a hypothetical P = BQP

**Status.** Written proofs, not independently audited. Statements marked "(cited from memory, not re-checked)" rely on literature that was not re-read for this manuscript.

**Hypotheses.** (L) $\mathsf P=\mathsf{BQP}$ for languages; (Pr) $\mathsf{PromiseP}=\mathsf{PromiseBQP}$; (S) $\mathsf{SampBQP}=\mathsf{SampBPP}$. **DGRH** is the assumption of the generalised Riemann hypothesis for Dirichlet $L$-functions. **ERH** is the assumption of GRH for Dedekind zeta functions of non-abelian number fields. Both are assumptions, flagged at every use; neither is claimed. Verdict tags: SOUND, GAP, OPEN.

**Portfolio entries.** Theorem T2 concerns the rational semisimple family of result #15 in the MathProofs top-thirty list ([rational semisimple reduction](../CrossProjectSynthesis/RationalSemisimpleReduction.md); see also [arithmetic levels](../ComplexityLensIntegralLocalGlobal/Arithmetic.md)). T3 concerns result #30 ([canonization of complete invariants](../CanonicalFormsAndPNP/PROOF.md)). Principle U is applied to result #18 ([average-case orthogonal and unitary TI](../Problem18)).

## 0. Results

| Item | Statement | Hypotheses | Status |
| --- | --- | --- | --- |
| T2 | TI over $\mathbb Q$ on semisimple multiplication isotopes (unbounded dimension and degree) is in $\mathsf P$. Its search version is polynomial-time equivalent to the explicit isomorphism problem for central simple algebras. With prescribed determinants it is in $\mathsf P$ for a common Galois centre. | (L); (L)+DGRH for abelian centres; (L)+ERH for Galois centres | SOUND, given the cited algorithms |
| T1 | Fixed-format $\mathrm{TI}_{\mathbb Q}$ decision is QR-hard. Under (L) it falls to $\mathsf P$, and so does its search, with deterministic witnesses. | DGRH for hardness; (L)+DGRH for witnesses | SOUND |
| U | Bookkeeping of (L)/(Pr)/(S) for algorithmic outputs. Unique values need only (L); non-unique NP-search needs (S) and (Pr). | as stated | SOUND |
| T3 | Ideal classes, and hence $2\times2\times2$ projective cubes over maximal orders, get a polynomial-time **canonical form**, not just an equivalence test. | (L)+ERH; (L)+DGRH for abelian fields | SOUND sketch; novelty low |
| C1 | Fixed-format $\mathrm{TI}_{\mathbb Q}\in\mathsf P$ | (L)+ERH | OPEN, gap list in §5 |

## 1. Principle U (which hypothesis gives which output)

**U1 (SOUND, (L)).** Let $f(x)$ be uniquely determined, with $\lvert f(x)\rvert\le\mathrm{poly}$, and computed by a quantum polynomial-time algorithm with error $\le1/3$. Then $f\in\mathsf{FP}$ under (L).

*Proof.* The language $\lbrace(x,i,b):\text{bit } i\text{ of } f(x)\text{ is } b\rbrace$ is in $\mathsf{BQP}$. ∎

The rule also holds inside promise problems whose promise is decidable in $\mathsf P$: such a problem becomes a language by rejecting off the promise. This is how every promise below is handled without invoking (Pr).

**Consequences under (L) (folklore).** All of the following lie in $\mathsf{FP}$:
- the factorisation of $N$, as the sorted list of prime powers;
- discrete logarithms in $\mathbb F_q^\times$, normalised to the least nonnegative exponent;
- $\mathrm{ord}(a)$;
- the Hermite normal form of the hidden subgroup in the abelian hidden subgroup problem, for explicitly given abelian groups;
- the Smith invariants of $\mathrm{Cl}(K)$, assuming ERH, or assuming DGRH for abelian $K$;
- the Hermite normal form of the relation lattice of any canonically chosen generating sequence.

Polynomial factorisation over $\mathbb F_p$ (Las Vegas, unique output) is in $\mathsf{FP}$ under (L). So every **ff-algorithm** in the sense of Rónyai and Ivanyos–Rónyai–Schicho (algorithms with oracles for integer factoring and polynomial factoring over $\mathbb F_p$; IRS, [arXiv:1106.6191](https://arxiv.org/abs/1106.6191), p. 2) becomes a deterministic polynomial-time algorithm under (L).

**U2 (SOUND).** Search problems with non-unique answers do not follow from (L) by U1.
- General $\mathsf{FBQP}\subseteq\mathsf{FBPP}$ is equivalent to (S) (Aaronson, [arXiv:1009.5104](https://arxiv.org/abs/1009.5104), Theorem 6).
- For NP-search (answers verifiable in $\mathsf P$): (S) gives $\mathsf{FBPP}$. Then $\mathsf{prBPP}=\mathsf{prP}$, which (Pr) supplies, derandomises BPP-search with verifiable answers by coin-fixing (Goldreich, "In a world of P = BPP", cited from memory, not re-checked).
- So **(S) ∧ (Pr) ⇒ FP** for verifiable FBQP search. Nothing is known from (L) alone, nor from (Pr) alone. Greedy prefix-fixing with additive probability estimates loses a factor of 2 per bit, and quantum algorithms have no coins to fix.

**Applications.**
- **Result #18 (average-case orthogonal/unitary TI).** The zero-error decision becomes deterministic polynomial time under (L), which is trivial. The transporter search (verifiable, Las Vegas) is in $\mathsf{FP}$ under (Pr) by Goldreich's argument. It is not known under (L).
- **Compact S-unit and norm-equation solutions** (§3). Under (L) we get only decisions. Explicit solutions need (S) ∧ (Pr) or a canonicalisation.
- **$2\times2\times2$ integral TI.** The decision is in $\mathsf{BQP}$ for every discriminant, so under (L) it is in $\mathsf P$. The BQP bound comes from Hallgren's regulator and principal-ideal algorithms combined with the coupled criterion of CouplingRepairForIntegralCubeIsomorphism. (Correction, December 2026: an earlier version cited the equivalence with principality of Grochow–Qiao–Stange–Sun, Theorem 1.7. Its proof is incomplete for non-fundamental discriminants; see CompactCertificatesForIntegralCubeIsomorphism.) A transporter can need exponentially many bits: real-quadratic ideal generators have height $e^{\Theta(R)}$, and the regulator $R$ can be as large as $\sqrt D$. So search lies outside $\mathsf{FP}$ for output-length reasons. Compact witnesses are non-unique, so U2 applies. This rules out "integral $2\times2\times2$ TI search $\in\mathsf{FP}$", even under the hypothesis.

## 2. T1: fixed-format $\mathrm{TI}_{\mathbb Q}$ is QR-hard; the hypothesis removes exactly this hardness

**Background.** Take $K=\mathbb Q(i)$, $V=K$, $L$ = multiplication by $i$, and $N=x^2+y^2$. Then $(L,N)\sim_{\mathbb Q}(L,cN)$ iff $c$ is a sum of two rational squares. Through Grochow–Qiao's functorial reduction of algebra isomorphism to TI ([arXiv:1907.00309](https://arxiv.org/abs/1907.00309)), fixed small-format $\mathrm{TI}_{\mathbb Q}$ therefore decides sums of two squares, and more generally norm-equation solvability $c\in N_{K/\mathbb Q}(K^\times)$. That observation gave no hardness. T1 sharpens it.

**Theorem T1.**

(a) **Classical, assuming DGRH.** There is a Las Vegas polynomial-time many-one reduction from QR to fixed-format TI over $\mathbb Q$. Here QR means: given an odd squarefree $N$ and $a$ with Jacobi symbol $(a/N)=1$, decide whether $a$ is a square mod $N$. The reduction targets the quadratic norm systems above, and isomorphism of 4-dimensional $\mathbb Q$-algebras composed with Grochow–Qiao's functorial AlgIso $\le$ TI. So fixed-format $\mathrm{TI}_{\mathbb Q}\in\mathsf{BPP}$ ⇒ $\mathrm{QR}\in\mathsf{BPP}$, including for Blum integers $N=pq$.

(b) **Under (L).** Decision on the whole quadratic family $\lbrace(L,N_K)\text{ vs }(L,cN_K):K=\mathbb Q(\sqrt d)\rbrace$ is in $\mathsf P$.

(c) **Under (L), assuming DGRH.** A transporter for every positive instance is computed in deterministic polynomial time.

**Proof of (a).**
- Given $(N,a)$, choose a prime $a'$ with $a'\equiv a\bmod N$, $a'\equiv1\bmod8$ and $N<a'<(8N)^3$. Sample uniformly from that residue class modulo $8N$ and test primality (AKS).
  - Assuming DGRH, $\pi(x;8N,c)=\mathrm{li}(x)/\varphi(8N)+O(\sqrt x\log x)$. At $x=(8N)^3$ the expected number of trials is $O(\log N)$.
  - Unconditional Linnik-type bounds give only a $1/\sqrt q$ density, so the reduction depends on DGRH.
- Output the quaternion algebra $Q=(a',N)_{\mathbb Q}$ against $M_2(\mathbb Q)$. Equivalently, output the norm-system pair for $K=\mathbb Q(\sqrt{a'})$ and $c=N$, since $N\in N(K^\times)\iff(a',N)$ splits.
- Hilbert symbols of $(a',N)$:
  - $v=\infty$: $a'>0$, so the symbol is 1.
  - $v=2$: $a'\equiv1\bmod8$ is a square in $\mathbb Q_2$, so the symbol is 1.
  - $v=a'$: $(a',N)_{a'}=(N/a')$. By Jacobi reciprocity with $a'\equiv1\bmod4$, this equals $(a'/N)=(a/N)=1$.
  - $v=p\mid N$: $N$ is squarefree, so $v_p(N)=1$ and the symbol is $(a'/p)=(a/p)$.
  - Every other $v$: both entries are units, so the symbol is 1.
- So $Q$ splits $\iff(a/p)=1$ for all $p\mid N\iff a$ is a QR mod $N$.
- Squarefreeness of $N$ is used at $v=p$. QR is therefore reduced as the cryptographic promise problem. ∎

*Machine check.* A C++ program tested the reduction on every instance with $N=pq$, $p,q$ primes below 32, and every $a$ with Jacobi symbol 1: 4714 instances, 4714 agreements, of which 2357 split. Splitting was tested by brute force within Holzer's bound, which makes the test exact.

The earlier observation said only that $\mathrm{TI}_{\mathbb Q}$ "would decide sums of two squares", a decision problem with no known hardness. Combined with Rónyai's reduction (factoring squarefree integers $\le$ explicit isomorphism of 4-dimensional $\mathbb Q$-algebras, under GRH, Las Vegas; as stated in Grochow–Qiao, [arXiv:1907.00309](https://arxiv.org/abs/1907.00309)), fixed-format $\mathrm{TI}_{\mathbb Q}$ is **QR-hard as a decision problem and factoring-hard as a search problem**. Novelty of (a) is unverified: one arXiv search (quadratic residuosity AND quaternion) returned no hits. It may be folklore in computational algebra.

**Proof of (b).** By U1, factor $d$ and $c$. Then $c\in N(\mathbb Q(\sqrt d)^\times)$ iff the Hilbert symbol $(d,c)_v=1$ at every $v$ dividing $2dc\infty$. These symbols are explicit Legendre-symbol formulas once the factorisations are known. ∎

**Proof of (c).**
- Reduce to the Legendre equation $x^2-dy^2=cz^2$, with $d$ and $c$ squarefree and coprime after the standard substitutions, which need the factorisations.
- Cremona–Rusin (cited from memory, not re-checked) solve it deterministically, given square roots of $d$ mod $\lvert c\rvert$ and of $c$ mod $\lvert d\rvert$, followed by lattice reduction in dimension 3.
- Square roots mod a prime $p$ are deterministic: assuming DGRH, the least non-residue is below $2\ln^2p$ (Bach), and Tonelli–Shanks then applies. Combine across primes by CRT.
- The transporter is $L_y$ with $y=(x+y\sqrt d)/z$.
- The procedure is deterministic given the unique factorisation, so U1 applies. Neither (Pr) nor (S) is needed, because DGRH replaces the coin flips. ∎

**Meaning.** Under (L), the norm-equation hardness and Rónyai's hardness of fixed-format $\mathrm{TI}_{\mathbb Q}$ disappear completely, for both decision and witness. The witness part uses the DGRH assumption.

## 3. T2: semisimple TI over $\mathbb Q$ under (L). Decision in P; search is the explicit isomorphism problem

**Setting (result #15).** SS-$\mathrm{TI}_{\mathbb Q}$: given dense rational 3-tensors $X,Y$, each promised to be an isotope of the multiplication of a finite-dimensional unital semisimple $\mathbb Q$-algebra, decide $X\cong Y$ under $\mathrm{GL}\times\mathrm{GL}\times\mathrm{GL}(\mathbb Q)$. The dimension and the degrees of the centres are unbounded.

**Theorem T2.**

(i) **(L).** SS-$\mathrm{TI}_{\mathbb Q}\in\mathsf P$. The promise is decidable in $\mathsf P$, so this is a language statement.

(ii) **(L).** The search version is polynomial-time equivalent to **EXPLICIT-ISO**: given a semisimple $\mathbb Q$-algebra $A\cong M_n(K)$, construct an isomorphism.
- EXPLICIT-ISO has a polynomial ff-algorithm only when $[K:\mathbb Q]$, $n$ and $\lvert\Delta_K\rvert$ are bounded. It is exponential in these parameters otherwise (IRS Theorem 1 and the remark after it).
- Under (L), therefore, $\mathrm{TI}_{\mathbb Q}$ on this family has polynomial decision while its search is open. Any family-preserving polynomial search-to-decision reduction would solve EXPLICIT-ISO in polynomial time.

(iii) **(L), assuming GRH for $\zeta_K$.** The prescribed-determinant comparison of result #15 is in $\mathsf P$ when all simple blocks have one common Galois centre $K$. When $K$ is abelian, and in particular when $K=\mathbb Q$, the DGRH assumption suffices. For distinct centres there is an exact GAP (§3.4).

### 3.1 Proof of (i)

1. **Promise test and normalisation.**
   - Compute the right-multiplication intertwiner algebra and an invertible slice by constructive module isomorphism over $\mathbb Q$ (Chistov–Ivanyos–Karpinski, deterministic; cited in result #15).
   - Normalise to a product. Verify associativity, a unit and semisimplicity; the radical is computable deterministically (IRS p. 2).
   - Reject if any test fails. On the promise, $X\cong Y\iff A\cong B$, where $A,B$ are the normalised algebras. Every isotopy of unital algebras is $(L_u\varphi,R_v\varphi,L_uR_v\varphi)$ with $\varphi$ an isomorphism (result #15; Albert).
2. **Wedderburn blocks.** Decompose the centres into fields and the algebras into simple blocks $C$ with centre $K$ (deterministic over number fields, IRS p. 2).
3. **Block comparison.**
   - $C\cong_{\mathbb Q}C'$ iff there is a field isomorphism $\sigma:K\to K'$ with $C^\sigma:=C\otimes_{K,\sigma}K'\cong C'$ as $K'$-algebras.
   - Enumerate $\sigma$ by factoring the minimal polynomial of a primitive element of $K$ over $K'$. This takes deterministic polynomial time (Lenstra, Landau; cited from memory, not re-checked) and gives at most $[K:\mathbb Q]$ candidates.
4. **Splitting test.**
   - For equal dimensions, $C^\sigma\cong C'$ iff $D:=C^\sigma\otimes_{K'}C'^{\mathrm{op}}\cong M_N(K')$ with $N=m^2$ (Wedderburn and the Brauer group).
   - Decide splitting of $D$: compute a maximal $\mathbb Z$-order $\Lambda\subset D$. Ivanyos–Rónyai give a polynomial ff-algorithm; IRS cite it as their reference [26] and use it as step 1 of their algorithm.
   - $\Lambda$ contains $O_{K'}$, and its reduced discriminant is $d(\Lambda)=\prod_{\mathfrak p}\mathfrak p^{N^2(1-1/m_{\mathfrak p})}$, where $m_{\mathfrak p}$ is the local index (Reiner, *Maximal Orders*, cited from memory, not re-checked).
   - So $D$ splits at every finite place iff $\lvert\mathrm{disc}_{\mathbb Z}(\Lambda)\rvert=\lvert\Delta_{K'}\rvert^{N^2}$. This is an integer test.
   - Real places: $D\otimes_\tau\mathbb R$ is $M_N(\mathbb R)$ or $M_{N/2}(\mathbb H)$ according to whether the trace-form signature is $+N$ or $-N$. This is computed exactly by real root isolation, as in result #15.
   - By Albert–Brauer–Hasse–Noether, local splitting everywhere is global splitting. (Rónyai already put this decision in $\mathsf{NP}\cap\mathsf{coNP}$, IRS p. 2.)
5. **Matching.** Partition all blocks of $A\sqcup B$ into isomorphism classes by pairwise tests and compare multiplicities.

Every step is a polynomial ff-algorithm, with the factorisations of discriminants as the only number-theoretic oracles. The whole procedure is a BQP decision with unique intermediate outputs, so U1 puts it in $\mathsf P$ under (L). ∎ SOUND, given IRS reference [26] (cited from memory, confirmed as cited by IRS) and the normalisation of result #15.

### 3.2 Proof of (ii)

**Search ≤ EXPLICIT-ISO.**
- Steps 1–5 give a matching of blocks and centre maps $\sigma$.
- An explicit isomorphism $D=C^\sigma\otimes C'^{\mathrm{op}}\cong\mathrm{End}_{K'}(V)$ makes $V$ a $C^\sigma$–$C'$ bimodule. Simple-module decomposition, which is polynomial given an explicit splitting, yields $\varphi:C^\sigma\to C'$.
- The units in the isotopy can be taken to be $u=v=1$.
- Multiple blocks and the normalising slices compose by linear algebra.

**EXPLICIT-ISO ≤ search.**
- Given $A\cong M_n(K)$, a transporter $(f,g,h)$ between the multiplication tensors of $A$ and $M_n(K)$ gives $\varphi(x)=f(1)^{-1}h(x)g(1)^{-1}$. This holds because $f=L_u\varphi$, $g=R_v\varphi$ and $h=L_uR_v\varphi$.

This equivalence is relative to (L), which handles the factoring calls on both sides.

**Status of EXPLICIT-ISO.**
- Factoring-hard classically (IRS p. 2, their references [40], [47]). Under (L) that barrier is gone.
- The best known algorithm is exponential in $n$, $[K:\mathbb Q]$ and $\log\lvert\Delta_K\rvert$ (IRS, remark after Theorem 1).
- **OPEN:** no quantum polynomial-time algorithm is known. A cyclic-algebra presentation would reduce it to explicit norm equations, but finding a cyclic maximal subfield inside $A$ is itself the explicit problem.

**Consequence (SOUND).** Under (L) the rational family of result #15 has polynomial decision while its search problem is exactly EXPLICIT-ISO.
- Marked decision variants are also in $\mathsf P$ under (L). Fixing images of central elements is the $\sigma$-test. Fixing a single element $a\mapsto b$ inside a simple block is conjugacy, by Skolem–Noether plus rational canonical form.
- The standard finite-field search-to-decision strategy, which pins images one at a time by enumeration, therefore cannot work over $\mathbb Q$. The missing ingredient is producing rational points (zero divisors), not deciding them.
- This is the first family in the tensor-isomorphism portfolio where (L) **provably separates decision status from best-known search status**, with the search pinned to a named problem.

### 3.3 Proof of (iii)

By result #15, a comparison with prescribed determinants holds iff the following holds:
- the positive formula $W\wedge(D\vee(S_0\wedge P_\varepsilon)\vee(S_1\wedge P_{\varepsilon+1}))$, all of whose atoms are marked block comparisons with prescribed centre maps; and
- two unit tests $a/d,\,b/d\in U_B$, where $U_B=\prod_jN_{K_j/\mathbb Q}(\mathrm{Nrd}(C_j^\times))^{m_j}$.

Each atom is decided by the $\sigma$-test of steps 3–4. The formula is then evaluated directly, rather than compiled into one TI instance, since the compiled instance leaves the semisimple family. The remaining work is the unit tests, by Hasse–Schilling–Maass: $\mathrm{Nrd}(C^\times)=K^{T+}$, where $T$ is the set of real places ramified in $C$.

**Lemma G (S-unit reduction, Galois $K$; SOUND).**
*Setup.* Let $K/\mathbb Q$ be Galois and $c\in\mathbb Q^\times$. Let $S_0$ be the primes dividing $c\cdot\Delta_K$, together with the primes below a set of prime ideals generating $\mathrm{Cl}(K)$. Let $S$ be all primes of $K$ above $S_0$.
*Claim.* $c\in N(K^\times)\iff c\in N(O_{K,S}^\times)$.
*Proof.*
- Write $c=N(x)$ and $(x)=\mathfrak a\mathfrak b$, with $\mathfrak a$ supported on $S$ and $\mathfrak b$ prime to $S$.
- For $p\notin S_0$ put $\mathfrak b_p=\prod_{\mathfrak P\mid p}\mathfrak P^{a_{\mathfrak P}}$. Since $v_p(c)=0$, the exponents satisfy $\sum a_{\mathfrak P}=0$.
- Fix $\mathfrak P_0\mid p$ and write $\mathfrak P=\mathfrak P_0^{\sigma_{\mathfrak P}}$. Then $\mathfrak b_p=\prod(\mathfrak P_0^{\sigma_{\mathfrak P}}\mathfrak P_0^{-1})^{a_{\mathfrak P}}$.
- Since $S$ generates $\mathrm{Cl}(K)$, $\mathfrak P_0=(\alpha)\mathfrak q$ with $\mathfrak q$ supported on $S$. Then $\mathfrak P_0^\sigma\mathfrak P_0^{-1}=(\alpha^\sigma/\alpha)\cdot\mathfrak q^\sigma\mathfrak q^{-1}$, and $\mathfrak q^\sigma$ is supported on $S$ because $S$ is Galois-stable.
- So $\mathfrak b=(y)\cdot(S\text{-ideal})$, with $y$ a product of the elements $\alpha^\sigma/\alpha$ and $N(y)=1$.
- Then $x/y\in O_{K,S}^\times$ and $N(x/y)=c$. ∎

**Lemma Sgn (Galois $K$; SOUND).**
- If $K$ is totally complex, every $N(K^{T+})$ equals $A:=N(K^\times)$.
- If $K$ is totally real and $T$ is not all real places, then $N(K^{T+})=A$. If $T$ is all real places, then $N(K^{T+})=A_+:=A\cap\mathbb Q_{>0}$.

*Proof.*
- The norm-one elements $w^\sigma/w$ realise every sign vector of the form $s+\sigma s$. These generate the even vectors in $\mathbb F_2^{G}$, since the real places form a regular $G$-set.
- So any $x$ can be corrected on $T$ without changing $N(x)$, except for the total parity, which is the sign of $N(x)$. ∎

**Reduction of $U_B$ (common centre $K$; SOUND).**
- $U_B=A^{g_A}A_+^{g_+}$, where $g_A$ (respectively $g_+$) is the gcd of the $m_j$ over blocks of $A$-type (respectively $A_+$-type), by Bézout. Put $g=\gcd(g_A,g_+)$.
- Then $U_B=A^g$ if $K$ is totally real, there is at least one $A$-type block, and $g_A/g$ is odd. Otherwise $U_B=A_+^g$.
- Proof: $A_+^g\subseteq U_B\subseteq A^g$, and $[A^g:A_+^g]\le2$. A negative $w^g$ lies in $U_B$ exactly in the stated case.
- So $r\in U_B$ costs at most two rational $g$-th-root extractions and two norm-equation decisions.

**Norm-equation decision for Galois $K$.**
1. Factor $c$ and $\Delta_K$ (U1). Compute $O_K$ (Buchmann–Lenstra, given the factorisation).
2. Take $S$ from Bach's bound: $\mathrm{Cl}(K)$ is generated by prime ideals of norm $\le12\log^2\lvert\Delta_K\rvert$. This needs GRH for $\zeta_K$. For abelian $K$, $\zeta_K$ is a product of Dirichlet $L$-functions, so the DGRH assumption suffices.
3. Compute $O_{K,S}^\times$ in compact representation in quantum polynomial time (Biasse–Song 2016; Eisenträger–Hallgren–Kitaev–Song 2014 for units; cited from memory, not re-checked).
4. Map each generator to its sign and to the $S_0$-valuation vector of its norm. This is computable from the compact factors.
5. Decide lattice membership by Hermite normal form.

The output bit is unique, so U1 puts it in $\mathsf P$ under (L). ∎

### 3.4 GAP for distinct centres (multinorm)

With different Galois centres $K_j$, Lemma G breaks down: norms from distinct fields can cancel at primes $p\notin S_0$.

The correction terms depend on the classes $[\mathfrak P_j]\in\mathrm{Cl}(K_j)$ and on the residue degrees $f_{j,p}$. Which tuples $(([\mathfrak P_j],f_{j,p}))_j$ actually occur is governed by Frobenius classes in the compositum of the Hilbert class fields $H_j$. Its Galois group is a fibre product, which is not known to be computable in $\mathrm{poly}(\sum\log\lvert\Delta_j\rvert)$ time even under (L).

Gap list:
- **G-a:** compute the realisable Frobenius types;
- **G-b:** show that each type is realised by a prime of polynomial bit size;
- **G-c:** show that the contribution subgroup is generated by polynomially many types.

If G-a through G-c close, (iii) extends to all normal centres. This is the multinorm local–global problem (Pollio–Rapinchuk, Demarche–Wei; cited from memory, not re-checked) in algorithmic form.

## 4. T3 (result #30): a natural canonical form under the hypothesis

**Proposition (SOUND sketch; (L), assuming GRH for $\zeta_K$, or DGRH when $K$ is abelian).** Fix $K$, given by a minimal polynomial, with its maximal order $O_K$. Equivalence of fractional ideals up to principal ideals has a polynomial-time **canonical form** under (L).

*Proof.*
- **Generators.** List the prime ideals of norm $\le12\log^2\lvert\Delta_K\rvert$ in a canonical order: by norm, then by the Hermite normal form of the ideal. Keep the prime $\mathfrak p_i$ iff its class is not in the span of the earlier ones.
  - This greedy sequence is unique. Membership in a span is a class-group discrete logarithm, which is BQP with a unique answer.
- **Relations.** The relation lattice $\Lambda\subset\mathbb Z^k$ of the kept primes is unique, and so is its Hermite normal form. It is in $\mathsf{FP}$ by U1.
- **Invariant.** For an ideal $\mathfrak a$, take any $v$ with $[\mathfrak a]=\prod[\mathfrak p_i]^{v_i}$ (Biasse–Song class-group discrete logarithm, cited from memory, not re-checked). Reduce $v$ modulo $\mathrm{HNF}(\Lambda)$ to its unique representative $\bar v$.
  - $\mathrm{Inv}(\mathfrak a):=(K,\bar v)$ is a complete invariant in $\mathsf{FP}$ under (L).
- **Canonical form.** $\mathrm{CF}(\mathfrak a)$ := the reduced ideal obtained from $\bar v$ by a fixed deterministic square-and-multiply with LLL reduction after each step.
  - It is a deterministic function of $\mathrm{Inv}$, so it is canonical. It has polynomial bit size and lies in the class of $\mathfrak a$.
- **Cubes.** For $2\times2\times2$ projective cubes over maximal quadratic orders, the same construction applies to Bhargava's pairs of classes (cited from memory, not re-checked). **GAP:** non-maximal orders, through Picard groups. ∎

**Relevance to result #30.** Result #30 proves that complete invariants yield canonical forms relative to every oracle exactly when $\mathsf P=\mathsf{NP}$. T3 is a natural non-trivial instance where (L) gives the kernel and the canonical form at once. The reason is that the invariant comes with an efficient section, namely group structure plus discrete logarithm. Classically only $\mathsf{NP}\cap\mathsf{coNP}$-type equivalence is known for real quadratic fields (cited from memory, not re-checked). The proposition does not touch the theorem of result #30, which relativises. Novelty: low.

## 5. C1 (OPEN): fixed-format $\mathrm{TI}_{\mathbb Q}\in\mathsf P$ under (L), assuming ERH?

T1 and T2 suggest that in fixed format the only barriers are factoring, QR and unit/class-group arithmetic. Under (L) all of these are polynomial.

The transporter $X_{A,B}$ is a torsor under $H=\mathrm{Stab}(A)$, a linear $\mathbb Q$-group defined by degree-3 equations in $O(1)$ variables. Its number of components is bounded by a function of the format alone (Bézout).

Gap list for "fixed-format $\mathrm{TI}_{\mathbb Q}\in\mathsf P$ under (L), assuming ERH":
- **C1-a:** an effective, height-polynomial Levi decomposition and maximal-torus construction for $H$ over $\mathbb Q$ in fixed dimension;
- **C1-b:** reduce the torsor class in $H^1(\mathbb Q,H)$ to:
  - $H^1$ of the finite component group, which has bounded order, by twisting;
  - a real-place test for the simply connected semisimple part, using Kneser–Harder–Chernousov;
  - Borovoi abelianisation $H^1_{\mathrm{ab}}$ via tori split over fields of bounded degree;
- **C1-c:** polynomial-time computation of $H^1$ and Ш for those tori from S-units of their splitting fields; this is quantum, assuming ERH;
- **C1-d:** decide existence of a $\mathbb Q$-point on the torsor itself (not just its class); for torsors this is the class being trivial.

No step is known to fail. C1-a and C1-b are the substantive gaps. If C1 holds, Rónyai's and T1's hardness is the entire hardness of fixed-format $\mathrm{TI}_{\mathbb Q}$, and the hypothesis would make it polynomial.

## 6. Entries the hypothesis does not move

- **Results #12 and #22.** Field-uniform, constant-free constructions over arbitrary fields and rings. Nothing arithmetic is involved.
- **Result #19.** Polynomial Calculus degree and size bounds are proof-complexity statements, untouched by (L). Under (L), T2(i) gives short coNP certificates for the semisimple family, which is trivial and unrelated to Polynomial Calculus.
- **Result #23.** Logspace Cayley-table generation. $\mathsf{BQP}$ gives nothing in logspace.
- **Results #24, #21, and the GI levels of #15.** GI is not known to be in $\mathsf{BQP}$: strong Fourier sampling fails for $S_n$ (Hallgren–Moore–Rötteler–Russell–Sen, cited from memory, not re-checked). The hardness survives.
- **Result #13.** Representation-ring reconstruction is not algorithmic over number fields.
- **Special-linear TI.** $\mathrm{TI}_{\mathrm{SL}}(\mathbb F_3)\in\oplus\mathsf P^{\mathrm{TI}}$; no relation between $\mathsf{BQP}$ and $\oplus\mathsf P$ is known.
- **TOCI ⊆ AM.** No relation to the hypothesis.
- **Monomial-torus transporters.** Covered by [Tensor.md](../HypotheticalPBQPCrossovers/Tensor.md) in the earlier package; not redone.

**Consistency.** Nothing here conflicts with the assumptions used. DGRH strengthens the conclusions: it makes the T1(c) witnesses deterministic, and it makes T2(iii) and T3 hold for abelian centres without ERH. The QR-hardness in T1(a) needs DGRH for the density of primes in progressions.

## References

- G. Ivanyos, L. Rónyai, J. Schicho, *Splitting full matrix algebras over algebraic number fields*, [arXiv:1106.6191](https://arxiv.org/abs/1106.6191).
- S. Aaronson, *The equivalence of sampling and searching*, [arXiv:1009.5104](https://arxiv.org/abs/1009.5104).
- J. Grochow, Y. Qiao, *Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions*, [arXiv:1907.00309](https://arxiv.org/abs/1907.00309).
- O. Goldreich, *In a world of P = BPP* (cited from memory, not re-checked).
