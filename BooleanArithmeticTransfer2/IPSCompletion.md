# Exact complexity of filling IPS certificate templates

Fix a finite field K of constant cardinality. The Ideal Proof System uses a division-free arithmetic circuit C(x,y) as a refutation of F_1(x) = ⋯ = F_r(x) = 0 if the formal identities
$$
C(x,0)=0,\qquad C(x,F(x))=1
$$
hold. Boolean axioms may be included among the F_i. A certificate template is a given circuit C(x,y,a) with a specified list of scalar slots a; to fill it is to select a ∈ K^k satisfying the two identities. The identity tests are formal polynomial tests. [Grochow–Pitassi, IPS definitions](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf)

## Theorem 1. Affine templates are equivalent to formal PIT

For templates formally affine in the scalar slots, deciding fillability and finding a filling are deterministic polynomial-time Turing reducible to polynomial identity testing over K. Conversely polynomial identity testing reduces, by a many-one reduction, to fillability of such a template over one fixed contradictory CNF with one affine slot.

Put
$$
P(x,t,a)=C(x,0,a)+t(C(x,F(x),a)-1).
$$
The two identities hold precisely when P vanishes. Because P is formally affine in a, evaluating at a=0 and at the unit vectors yields arithmetic circuits for f_0 and f_i such that P = f_0 + Σ_i a_i f_i. Filling is precisely the span-membership test −f_0 ∈ span_K(f_1,…,f_k). If desired a formal-affineness claim on the original template can itself be checked by a single PIT query, comparing to its affine expansion obtained from the same substitutions.

Let g_1,…,g_j be any candidate list in this calculation. Introduce j independent copies u_1,…,u_j of the full variable tuple (x,t). Then g_1,…,g_j are independent over K exactly when
$$
\det(g_b(u_a))_{a,b=1}^j
$$
is a nonzero formal polynomial. A dependence over K makes every such evaluation matrix singular. Conversely if the g_b are independent, they remain independent over an algebraic closure, as is seen by taking ranks of their coefficient vectors. The evaluation vectors at all points in that closure span its j-dimensional vector space. Otherwise a nonzero linear combination of the g_b would vanish at every point of an infinite field. Thus some j evaluation vectors give a nonsingular matrix, proving nonzero determinant.

A division-free determinant circuit of polynomial size and one PIT query therefore decide independence for each candidate list. Greedily choose a basis among the f_i, and check if adding f_0 changes its rank. In the solvable case, use the determinant D for the chosen basis and the determinants D_i obtained by replacing its i-th column by the evaluations of −f_0. The unique basis coefficients are the scalars λ_i ∈ K characterized by the identities D_i−λ_iD=0. Test all field elements, of which there are a fixed number, by PIT. Assign zero to the unchosen slots. The zero-dimensional basis case just requires testing f_0.

For the reverse reduction, let the contradictory CNF consist of the unit clauses p and ¬p, with clause polynomials 1−p and p and placeholders y_L,y_R. Given an arithmetic circuit Q(x), use
$$
C=(y_L+y_R)(1+Q(x)+a z)
$$
where z is a fresh ordinary variable and a the one scalar slot. The first IPS identity holds automatically. The second becomes Q(x)+a z=0, which can hold precisely when Q is zero and a=0. Ordinary auxiliary variables can be declared in the instance or included through tautological clauses. Any Boolean axioms for them have placeholders that the template ignores. This proves the deterministic equivalence. It includes a randomized polynomial-time completion algorithm through the ordinary PIT algorithm.

## Theorem 2. Quadratic templates already give an NP-complete normal form

Over K = 𝔽₂ use the same two contradictory unit clauses. Given a list of explicitly displayed polynomials q_i(a) of total degree at most two, the template
$$
C=(y_L+y_R)\left(1+\sum_i x_i q_i(a)\right)
$$
has a filling exactly when the binary quadratic system q_i(a)=0 has a solution. This completion problem is NP-complete even when each q_i has at most three monomials and each scalar slot occurs in at most three of the equations. The template is linear in the axiom placeholders.

Indeed replacing y_L,y_R by their clause polynomials turns their sum into 1, so the formal identity is equivalent to each coefficient q_i(a) vanishing. Membership in NP follows by evaluating the explicitly listed equations. For hardness take Boolean circuit satisfiability over AND, XOR, NOT and constants. Give each input and gate wire a scalar slot. An AND gate output c with inputs a,b gives q=c+ab, an XOR gate gives q=c+a+b, and a NOT gate gives q=c+a+1. Constant inputs give q=a+d, d=0 or 1, and output acceptance gives q=c+1. These equations have exactly the consistent assignments of the Boolean circuit with accepting output. Copies implemented by equality q=c+a reduce fan-out to two with a binary tree of copied wires. Counting the equation that defines a slot and its at most two subsequent uses gives the claimed occurrence bound. The contradictory CNF always has a short refutation of its own, irrespective of template fillability.

The same construction can fix all template wiring for each input length of directed Hamiltonian-cycle decision. Take a polynomial-size Boolean verifier with fixed graph input locations and a Boolean witness for a single-cycle successor permutation. Use graph bits only as constants in the equations which set those input-wire slots. All other equations describe the fixed verifier. Thus graph-to-template encoding requires only replacing designated constant slots, and template fillability on these instances is exactly the decision problem. On m-edge graphs the verifier has at most one witness if successors have a fixed binary encoding and all internal gates are constrained. This also supplies a finite-field Boolean version of the sparse-witness template studied in the companion width result.

In particular, conditional on the Hamiltonian-cycle arithmetic bound and the Boolean width transfer, polynomial-size Boolean decision circuits for these fixed-wiring completion instances require the same superlogarithmic treewidth when the instance is presented by just its graph-dependent scalar constant bits. No conversion from a general certificate circuit to a given template is used.

## What P = NP gives for arbitrary IPS proof search

Over a fixed finite field, formal PIT lies in coNP directly. A nonzero size-s circuit polynomial of degree at most 2^s has a nonzero evaluation in a sufficiently large extension of degree O(s+1). A witness supplies an irreducible defining polynomial for the extension and the evaluation point. The defining polynomial can be checked in polynomial time by the Frobenius irreducibility criterion, and arithmetic evaluation is polynomial time. The degree bound follows from the fact that each multiplication adds the degrees, at most doubling the maximum degree so far. The existence of a nonzero evaluation is the usual grid bound for polynomials when the field cardinality exceeds the degree.

Under P = NP therefore PIT is deterministic polynomial time. With a unary gate budget s, there are polynomial-length binary encodings of candidate IPS proofs over a fixed field. The two identities are deterministic polynomial-time verifiable under the assumption, including the circuits obtained by substitution of the axioms. Deciding if any valid encoding exists with any prescribed prefix is then in NP and hence in P. Prefix self-reduction finds a proof within the specified bound in time polynomial in the instance length and s.

For Boolean CNFs, a satisfiability check under the same assumption first handles the case where no refutation exists. On an unsatisfiable input one can double the size budget until a proof exists, then binary search for the exact minimum. IPS completeness follows from the Boolean quotient ring or the Nullstellensatz. This gives deterministic time polynomial in the input size plus the minimum IPS proof size, and produces a minimum-size proof. The result supplies an output-sensitive algorithm and does not bound the minimum proof size in terms of the input size alone.

Thus P = NP gives polynomial-time completion of the quadratic normal form and an output-sensitive algorithm for unrestricted IPS refutations. The NP-completeness theorem also means that deterministic polynomial-time completion of its explicit quadratic normal form would imply P = NP. The template result concerns a fixed prescribed circuit shape, where choices are scalar slots. It is not a lower bound on unrestricted refutation size.
