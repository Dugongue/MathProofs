# Nondeterministic canonical forms characterise NP = coNP

**Status.** Theorem B is a written proof, not independently audited. Theorem C is a **SKETCH**.

The base result is already in this repository at [CanonicalFormsAndPNP/PROOF.md](../CanonicalFormsAndPNP/PROOF.md). It says that for every oracle A, CF^A = Ker^A holds if and only if P^A = NP^A. This answers the first clause of the Fortnow–Grochow question below and gives negative answers to both of its oracle clauses. This file reuses its relation, anchors and witness strings.

## Source

L. Fortnow and J. A. Grochow, *Complexity classes of equivalence problems revisited*, Inform. Comput. 209 (2011), [arXiv:0907.4775v2, §5](https://arxiv.org/html/0907.4775v2#S5). Open Question 5.10:

> "Does CF=Ker imply P=NP? Or is there an oracle relative to which CF=Ker but nonetheless P≠NP? Further, is there an oracle relative to which P≠NP but CF=Ker=PEq?"

The same question is Open Question 5.6 of Grochow's 2008 University of Chicago MS thesis.

## Definitions

- **Ker(FP)** (= Ker): equivalence relations that have a polynomial-time complete invariant.
- **NPSVt**: total single-valued NP functions. Every input has an accepting path, and all accepting paths output the same value.
- **CF(𝒞)**: relations that have a canonical form computable in the function class 𝒞.

All statements relativise to an oracle A.

## Theorem B

For every oracle A,

  Ker(FP^A) ⊆ CF(NPSVt^A)  ⟺  NP^A = coNP^A.

The same holds with CF(FP^{(NP∩coNP)^A}) in place of CF(NPSVt^A).

### Proof of (⇒)

Let L ∈ NP^A. Take the relation of the base file: anchors a(x, d) = 0γ(x)1^d0·0^{(n+2)^d}, and witness strings b = 1γ(x)1^d0w with V^A(x, w) = 1. This relation lies in Ker(FP^A).

Let N be an NPSVt^A transducer for a canonical form c of this relation. Every computation path of N has length at most C(m+1)^k, so |c(z)| ≤ C(|z|+1)^k.

Choose d > ek with 2^{d−ek} > C(d+10)^k, exactly as in the base file. Then every witness string b for (x, d) satisfies |c(b)| < (n+2)^d ≤ |a(x, d)|. So c(b) is a witness string, and it starts with 1. The anchor and the witness strings form one class, so c(a(x, d)) = c(b) also starts with 1 whenever x ∈ L.

The following NP^A procedure decides the complement of L. On input x, guess an accepting path of N on a(x, d), and accept if its output starts with 0.
- If x ∉ L, the anchor is a singleton class, so c(a) = a starts with 0. Since N is total, such a path exists.
- If x ∈ L, every accepting path outputs c(a), which starts with 1, so no guess succeeds.

Hence the complement of L is in NP^A, and so NP^A = coNP^A.

For the FP^{(NP∩coNP)^A} variant, compute c(a(x, d)) and read its first bit. This decides L in P^{(NP∩coNP)^A} = (NP∩coNP)^A, so L ∈ coNP^A.

The equality P^{NP∩coNP} = NP∩coNP is standard. Guess each oracle answer together with a certificate for it, whether the answer is yes or no. ∎

### Proof of (⇐)

Assume NP^A = coNP^A, and let R ∈ Ker(FP^A) ⊆ PEq^A. The shortlex-first member y of the class of x has |y| ≤ |x|. The NPSVt^A machine is:
1. Guess y and check x R y.
2. Guess a certificate that no string z which is shortlex-smaller than y satisfies x R z. This predicate is in coNP^A = NP^A.
3. Output y.

Every accepting path outputs the same y, and some path accepts. So this is a canonical form in NPSVt^A. This is the argument in Grochow's MS thesis, proof of Theorem 4.6 (known).

For the FP^{(NP∩coNP)^A} variant, use the known equality NPSVt = FP^{NP∩coNP} (Selman; Hemaspaandra–Naik–Ogihara–Selman). Both inclusions are elementary.
- Each output bit of an NPSVt function is decidable in NP∩coNP: guess an accepting path showing the bit is 1, or one showing it is 0.
- Conversely, an FP^{NP∩coNP} machine can be simulated by guessing each oracle answer together with its certificate. ∎

### Context

Blass–Gurevich (1984), as restated in Grochow's thesis, prove

  Ker(FP)_= ⊆ CF(NPSVt) ⟺ NPMV ⊆_c NPSV,

where the subscript = restricts to length-restricted relations. In the journal text this reads "Ker(FP)= ⊆ CF(NPSVt)", and the subscript is easy to misread.

Theorem B shows what happens when the restriction is dropped. The condition moves from the uniformisation principle, which is known to imply only a collapse of the polynomial hierarchy, to exactly NP = coNP. It also sharpens Corollary 4.8 of Grochow's thesis, "Ker(FP) ⊆ LexEq NPSVt ⇒ NP = coNP", from LexEq to CF, and adds the converse.

**Novelty check.** The statement is not in Fortnow–Grochow, in Grochow's thesis, or in Grochow 2023 ([arXiv:2301.07123](https://arxiv.org/abs/2301.07123)). The full text of Blass–Gurevich, *Equivalence relations, invariants, and normal forms II* (LNCS 171, 1984), was not available to us. Priority against that paper is therefore **unchecked**.

## Theorem C (balance threshold) — SKETCH

Let b be nondecreasing and time-constructible with b(m) ≥ m. Let Ker_b and CF_b denote the classes restricted to relations in which x ~ y implies |y| ≤ b(|x|).

**Claim.** Suppose CF_b^A = Ker_b^A. Then NP^A ⊆ DTIME^A(s(n)^{O(1)}) for every time-constructible s with s(n) ≤ b(n) and s(n)/n^j → ∞ for every j.

*Sketch.* Use the relation above with a single anchor per x, a(x) = 0γ(x)0^{s(n)}, and no parameter d.
1. Anchors have length at most s(n) + 2n + 2, and witness strings have length at least 2n + 2. After a linear reindexing of b, the relation is b-balanced.
2. The invariant is in FP^A because s is time-constructible.
3. The canonical form of a witness string has length at most C·n^{ek}·O(1), which is less than s(n) for n ≥ n₀.
4. Decide x by computing c(a(x)) in time poly(s(n)). Hard-code the finitely many inputs with n < n₀.

Fortnow–Grochow Theorem 5.5(2) gives an oracle relative to which CF_p = Ker_p and P ≠ NP. Together with that result, the claim says that the implication fails at polynomial balance but forces nearly polynomial NP just above it.

**Missing for a full proof:** fixing the reindexing constant so that the class bound is exactly b.
