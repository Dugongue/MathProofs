# The one-exponential-variable fragment of R_exp is decidable, and two exponentiated values reach open problems

**Status: PROVED for the fragment F_1 (unconditional; the only transcendence input is Hermite–Lindemann), with a proved frontier encoding. Schanuel's Conjecture remains open, and so does the decidability of the full theory of (R, exp).** Written proof, not independently audited. The decidability of essentially this fragment is due to Achatz–McCallum–Weispfenning (ISSAC 2008) and McCallum–Weispfenning (J. Symbolic Comput. 2012) for exp(x). We give a self-contained proof that covers exp(p(x)) for any nonconstant p ∈ Q[x] with an arbitrary semialgebraic matrix, and that locates the boundary.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Sentences Q x ψ(x, exp(p(x))), with p ∈ Q[x] nonconstant and ψ any first-order formula of ordered rings (other variables quantified freely inside ψ), and Boolean combinations of them, are decidable in (R, exp). This includes several terms exp(q_i x) with rational q_i. | **proved** (priority for p(x) = x: Achatz–McCallum–Weispfenning; McCallum–Weispfenning) |
| Lem B | The only irreducible algebraic curve invariant under x′ = 1, y′ = p′(x)·y is y = 0 | proved |
| Lem C | Off the roots of p, every zero of f(x, exp p(x)) is transcendental and simple, and distinct irreducible factors share no zeros (Hermite–Lindemann + Lemma B + resultants) | proved |
| Prop 2 | Two flat exponentiated variables already encode "P(log 2, log 3) = 0", and one nesting encodes "P(e^e) = 0". A decision procedure for those fragments would need new transcendence input | proved (encoding) |
| Prop 3 | Depth-one constant problem Σ a_i exp(α_i) = 0 (a_i, α_i algebraic) decidable | classical (Lindemann–Weierstrass) |

## Why this is the right line

The algorithm needs to recognise zeros of φ_f(x) = f(x, exp p(x)) exactly. A tangential zero, or a common zero of two factors, would force an algebraic point α with exp(p(α)) algebraic, which Hermite–Lindemann forbids except at the roots of p. There exp(p(α)) = 1 and everything is exact algebraic arithmetic. In the language of RealExponentialDecidabilityIsZeroRecognition, every zero-recognition query that arises in F_1 is answered by Hermite–Lindemann. As soon as two exponential values can be compared (F_2), the queries include relations between log 2 and log 3, and between e^e and Q̄, which are open.

## Honesty checks

Theorem 1 decides P(e) = 0, P(log 2) = 0 and P(e^{√2}) = 0, always "false" for P ≠ 0, which is consistent with Hermite–Lindemann. It never relates two exponential values, so it is silent on e + π, e·π, e^e, π^e and log 2 · log 3. Proposition 2 shows precisely that any extension to two values would have to decide those open cases instance by instance.

## Relation to project packages (github.com/Dugongue/MathProofs)

- RealExponentialDecidabilityIsZeroRecognition: the full theory is equivalent to zero recognition at Khovanskii points. This package is the largest natural fragment where that recognition is unconditional.
- DiscreteTrapLaw (86ecd8f), Conjecture 3 ("∃-ignition needs an ∃-trap", modulo Schanuel): F_1 is an unconditional instance of the decidable side.

## Open questions

1. (Remark, not open.) Two exponentials whose arguments are Q-linearly dependent, such as exp(q_1 x) and exp(q_2 x), are covered by Theorem 1. The first genuinely open case has two Q-linearly independent arguments. Which subcases of it are decidable unconditionally?
2. Is there a fragment between F_1 and F_2^flat, for example two exponentiated variables constrained to an algebraic curve of genus ≥ 1, where Ax–Schanuel-type functional transcendence still makes every arising zero query decidable?
3. Can the bounded-domain existential theory with two exponentiated variables be decided under Baker-type linear-forms bounds alone?

## Credits

Hermite (1873), Lindemann (1882), Weierstrass (1885), Baker (1966); Tarski (quantifier elimination); Achatz, McCallum, Weispfenning (2008) and McCallum, Weispfenning (2012) (one-variable polynomial-exponential problems); Wilkie (1996, o-minimality); Krawczyk (1969), Moore (1977) (interval Newton); Richardson (constant problem); Macintyre–Wilkie (1996).
