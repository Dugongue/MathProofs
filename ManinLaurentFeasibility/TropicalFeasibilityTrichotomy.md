# A feasibility trichotomy for one Laurent matrix language

The three branches use the same ring, unknowns, and valuation convention. Let \(R=\mathbb Z[t,t^{-1}]\), let \(M\) be an unknown finite rectangular matrix over \(R\), and require all its entries to be nonzero and \(M_{00}=1\). Define
\[
v(f)=\max\{e:[t^e]f\ne0\},\qquad E(f)=f(1)\in\mathbb Z.
\]
An instance gives max-plus affine inequalities in the integer variables \(v(M_{ij})\), with binary integer shifts and constants. A fragment may additionally permit the following two types of requirements:

- \(R_1\) requires all two-by-two minors of \(M\) to vanish.
- \(E_1\) permits affine-linear equations with integer coefficients among the evaluated entries \(E(M_{ij})\).

**Theorem.** Even when all the valuation inequalities are ordinary difference constraints \(v(M_{ij})-v(M_{kl})\le c\), worst-case feasibility has the following unconditional classification.

| Rank-one requirement | Integral evaluation equations | Complexity |
| --- | --- | --- |
| Absent | Absent or permitted | In \(\mathrm P\) |
| Present | Absent | \(\mathrm{NP}\)-complete |
| Present | Permitted | \(\Sigma^0_1\)-complete |

In the third branch the hardness persists with one fixed matrix size and one fixed matrix of evaluation constraints, with only the integer right-hand side varying. All entry valuations can be fixed to zero and all entries can be required to lie in \(1+\mathbb Z t^{-1}+\mathbb Z t^{-2}\). The two hard branches remain complete for arbitrary max-plus affine inequalities. The corresponding \(\mathrm P\) assertion with arbitrary max-plus affine inequalities follows from the tropical LP algorithm stated in the November 24 preprint.

Here the classification is of decision problems defined by the available constraints. Individual instances in a hard fragment can still be easy. Permitting the additional probes is the structural distinction in this theorem.

## Rank absent

Given arbitrary exponents \(h_{ij}\in\mathbb Z\) and arbitrary values \(a_{ij}\in\mathbb Z\) at all nonpivot entries, the choices
\[
M_{ij}=t^{h_{ij}}+(a_{ij}-1)t^{h_{ij}-1}
\]
realize both features simultaneously. The pivot has exponent zero and evaluation one. Thus the two constraint systems separate exactly. Feasibility of affine-linear integer equations is in polynomial bit time by an integer normal form. Difference constraints are feasible exactly when their directed graph has no negative cycle. Add a super-source and take shortest path distances to get integer potentials, then subtract the pivot potential to set it to zero.

For arbitrary max-plus affine inequalities, an all-finite real feasible solution can be rounded down coordinatewise. Floor commutes with maximum over a finite list and with shifts by integers, so all inequalities remain valid and the pivot stays zero. Conversely an integral solution is real. Tropical affine feasibility reduces to homogeneous feasibility by adding a coordinate for the constants and asking that all required coordinates be finite. Corollary 12 of the November 24 LP preprint claims a strongly polynomial algorithm that finds a solution of maximal support. This gives the stated conditional bit complexity for the integer-shift input. [Polynomial algorithms for Smith and Hermite normal forms](https://doi.org/10.1137/0208040) · [Strongly polynomial linear programming, Corollary 12](https://github.com/openai/math/blob/main/preprints/Strongly-polynomial-linear-programming-November-24-2026/build/closing.tex).

## Rank present, valuations only

The unit pivot gives the exact ring identity
\[
M_{ij}=M_{i0}M_{0j}.
\]
Conversely these identities imply all the minors vanish. The top coefficient of a product of two nonzero Laurent polynomials over \(\mathbb Z\) is the product of their top coefficients and is nonzero. Hence the allowed valuation arrays are exactly
\[
h_{ij}=u_i+w_j,\qquad u_i,w_j\in\mathbb Z,\qquad u_0=w_0=0.
\]
Every such array lifts by using the monomials \(t^{u_i+w_j}\).

For hardness use a square matrix with a label for each literal and one auxiliary label \(p\) for each clause. Require \(h_{i0}=h_{0i}\) at all labels, so that both row and column potentials equal \(u_i=h_{i0}\). For each literal label impose \(0\le h_{i0}\le1\), using the pivot for the constant zero. Its integer potential is Boolean. For each complementary pair \(i,\bar i\), impose \(h_{i\bar i}=1\), forcing \(u_i+u_{\bar i}=1\). For the clause with literals \(i,j,k\) and auxiliary \(p\), impose
\[
h_{p0}=h_{ij},\qquad h_{pk}\ge1.
\]
These say \(u_p=u_i+u_j\) and \(u_i+u_j+u_k\ge1\). Every satisfying assignment uniquely determines the auxiliary potentials and yields a feasible rank-one valuation array. Conversely every solution yields a satisfying assignment. All the displayed conditions are differences of two entries bounded by a fixed integer. The valuation relaxation with rank absent has a solution for every formula, by setting all nonpivot entries to have valuation one. The use of integer potentials is essential to this particular difference-constraint proof. The [companion max-plus reduction](TropicalRankBoundary.md) establishes hardness even over real potentials using maxima.

For membership in NP with arbitrary max-plus inequalities, in each max comparison choose one term attaining the maximum on the right and impose that it dominates every term on both sides. With the additive representation the resulting system is a system of linear integer inequalities of polynomial encoding length in \(u,w\). Integer linear feasibility has polynomial-size certificates. Equivalently there is a solution of polynomial bit length whenever this guessed system is feasible. A certificate therefore records the potential vectors, which can be checked directly in the original max inequalities. [Papadimitriou, integer programming is in NP](https://doi.org/10.1145/322276.322277).

## Rank present, integral evaluation allowed

Evaluation is a ring homomorphism. Put \(a_i=E(M_{i0})\) and \(b_j=E(M_{0j})\). Now
\[
E(M_{ij})=a_i b_j.
\]
Restrict to square matrices and impose the allowed affine equations \(a_i=b_i\). Any finite integer polynomial system can be written as an arithmetic circuit with auxiliary integer wires, affine-linear equations and multiplication equations \(x_k=x_i x_j\). Use one index per wire. Compile a multiplication gate into the linear equation \(E(M_{0k})=E(M_{ij})\). Compile every affine-linear wire constraint in the first row. This gives an exact implication from a feasible Laurent matrix to an integral solution of the original polynomial system.

For the reverse implication, given the integer wires \(x_i\), set \(q_0=1\), \(q_i=1+(x_i-1)t^{-1}\), and \(M_{ij}=q_iq_j\). The matrix has rank one, every entry has valuation zero and the required leading coefficient one, and its bottom exponent is at least \(-2\). Evaluating gives exactly \(E(M_{ij})=x_i x_j\), with \(x_0=1\). The restriction to these very short polynomials therefore loses no integral solutions. The valuation inequalities can all be set to the fixed requirements \(v(M_{ij})=0\).

Use a fixed Diophantine polynomial realizing a complete computably enumerable set. Its circuit, index set and affine equations are fixed. A chosen parameter is supplied by one equality fixing an evaluated wire to the input integer, so only the right-hand side varies. This proves \(\Sigma^0_1\)-hardness. Membership follows by enumerating finite Laurent polynomials and checking the prescribed conditions by exact arithmetic. This remains valid with the very short polynomial restriction. [Matiyasevich, enumerable sets are Diophantine](https://www.mathnet.ru/eng/im1910).

## The same language in the alternating tensor chart

The [affine-linear alternating slice](RankAndLP.md) embeds the entries as independent coefficients, copies the pivot column in an extra column, and fixes the normalized volume coefficient. Without the rank requirement the entries are unconstrained in this coefficient subspace. Imposing the minimum border partition rank over the fraction field forces the two-by-two minors of this matrix to vanish by the explicit chart. Since \(R\) embeds in its fraction field, these identities hold over \(R\) as well. The fixed pivot makes the rank-one description valid integrally and fixes the ordinary partition rank exactly one higher than the border rank. Thus the same three branches apply to these sparse alternating tensor coefficient probes.

The proof is informal. The difference-constraint trichotomy is independent of the November 24 preprint. Extending its P entry to arbitrary max-plus inequalities uses the preprint, whereas the two hardness and completeness results already hold inside the restricted language.
