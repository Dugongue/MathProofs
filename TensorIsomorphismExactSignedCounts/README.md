# Exact signed counts for tensor isomorphism over finite fields

**Proposed theorem for review.** For explicit finite-field tensors of fixed bounded order, with the field included in the input,
$$
 \boxed{\mathrm{TI}_{\mathrm{fin}},\ \mathrm{TI}_{\mathrm{SL},\mathrm{fin}}\in\mathrm{SPP}.}
$$

The [main proof](twentyfour-review.md) gives one polynomial-time signed witness predicate. Its sum over all witnesses is exactly one when a comparison exists and zero otherwise, as an equality of integers. It allows arbitrary stabilizers and simultaneous prescribed products of determinant powers. The finite field is given by a binary prime and a dense monic irreducible polynomial. The dimensions are charged explicitly. All spaces are named, and primal and dual slots are permitted. The algebraic closure and infinite fields are outside the statement.

## Why an exact gap is possible

Ordinary counting of comparisons gives either zero or the number $h$ of source automorphisms. Even one prime dividing $h$ can erase the answer modulo that prime. Knowing a nonzero residue for every separately chosen modulus still leaves the problem of constructing an exact integer gap.

The argument uses three additional facts.

1. **Subgroup flags select a Sylow order.** Weight a prime-subgroup flag by the number of cosets of its first term in the common normalizer. Each orbit of flags starting at a fixed subgroup then has the same total weight. The theorem of [Symonds on the orbit space of the subgroup complex](https://ems.press/content/serial-article-files/42802) gives cancellation for every initial subgroup below Sylow order. This yields an exact integer weight for each true prime valuation of $h$.
2. **Normalizer orders identify the missing units.** If $P$ is Sylow for $\ell$, then $h/|P|$ is congruent to $[N_H(P):P]$ modulo $\ell$. The proof selects the normalizer quotient order with a known power of that order as multiplicity. This lets the verifier use an inverse computed from a guessed integer even when $\ell$ is exponentially large.
3. **The signed sum corrects itself by an explicit integer.** Only the true order and normalizer labels survive. Their multiplicity divides a controlled power of $h$. A separate gap equals one modulo that power and has an exact value calculable from the true labels. The correction divides only explicit integers on a guessed label. Equation (8) in the main proof gives the final sum.

## Proof dependencies

| Note | Role |
| --- | --- |
| [Exact Sylow selection and integer correction](twentyfour-review.md) | Main argument, including the two uses of subgroup flags, all multiplicities and polynomial witness bounds |
| [Subgroup codes and normalizer quotients](twentyfour-geometry.md) | Prime subgroups without supplied generators, including large cross-characteristic primes |
| [Uniform field and scalar operations](twentyfour-fields.md) | Uniquely verified auxiliary choices, commutative algebra sections and character tests |
| [Defining-characteristic lift](twentyfour-defining.md) | Normalizer of a defining-characteristic Sylow subgroup via the graded stabilizer |

Two additional notes give independent results for more general matrix membership predicates.

* [Arithmetic variants](twentyfour-counting.md) give a simpler argument with short residue or order lists. In particular a promise of polynomially bounded prime divisors of the hidden group suffices for an arbitrary efficiently tested matrix coset. For this application use the ordinary prime codes at all primes up to the promised bound, increasing the cutoff in the rotation construction if needed. For a comparison decoration guess its representative first. With that element $x$ present, test the hidden group by $a\mapsto[xa\in X]$. No hidden generators are needed.
* [Canonical matrix cosets](twentyfour-groups.md) treat polynomially bounded noncharacteristic primes and polynomially bounded orders of nonabelian composition factors. This approach also gives bits of a canonical comparison and generating list on its promise. The main tensor proof uses no such bounds and does not depend on this alternative approach.

## Consequences and limits

The exact gap gives a single normalized witness construction for any binary $m\ge2$. Keep positive witnesses and replace each negative witness by $m-1$ copies, tagged by a binary integer in range. The resulting unsigned count is congruent to the comparison bit modulo $m$, including when the prime divisors are large. For exact integer zero on negative instances expand each $1-(1-Z)^c$ in the main proof without a constant term. Every retained summand then requires a comparison decoration, which cannot exist on a negative tensor instance.

A signed computation using either tensor decision as an oracle can be simulated by guessing its answer transcript. Multiply by the gap for each claimed yes and by one minus the gap for each claimed no. Only truthful transcripts contribute, preserving the integer gap. This gives lowness for GapP and hence for PP, SPP and the fixed modular classes. The finite-field TI classes under polynomial-time Turing reductions inherit SPP membership, with the conventions of [Grochow and Qiao, Definition 3.1](https://arxiv.org/pdf/1907.00309#page=8). For the counting-class background see [Fenner, Fortnow and Kurtz](https://www.cse.sc.edu/~fenner/papers/gaps.pdf) and the permutation-group results of [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002).

A comparison with prior modular work must account for the Sylow-coset construction in [Goenka and Thakkar, pp. 2–3](https://arxiv.org/pdf/2611.29358#page=2) and the tensor canonisation manuscript cited in their [bibliography](https://arxiv.org/pdf/2611.29358#page=23). Its full scope was unavailable for comparison. No priority claim is made here.

An exact gap need not be efficiently evaluable in deterministic polynomial time. A common SPP upper bound leaves the reduction in [Chen et al., Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) unresolved. The unrestricted theorem also uses more than abstract matrix membership, in particular the ability to test tensor constraints on commutative algebra sections and their graded lifts. These are informal mathematical proofs with internal checks. They have not undergone external peer review.
