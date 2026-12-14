# Geometric methods for solving simultaneous constraints

**Research proofs and executable examples for independent review.** No claim of priority or formal verification is made. The central question is which conclusions survive a change of representation. In particular, a solution over an algebraic closure, a rational point, an integer witness and a count of witnesses are different outputs.

## A common construction

Suppose a problem asks for compatible subspaces, polynomial identities, incident projective points, or choices in a finite game with closed projective constraints. Once the relevant variables and equations have been specified, the following results can be combined.

| Desired output | Result and hypotheses |
|---|---|
| Decide if every independent choice of coefficients works | [Simultaneous constraints](Logic.md), Sections 1–2. An exact dimension inequality for every subset of tests over an algebraically closed field. Includes adaptive matrix kernels. |
| Eliminate adversarial choices | [Closed games](Logic.md), Sections 3–5. Explicit finite sampling for successive moves or independent private observations. Arbitrary overlapping observations have a compactness theorem with no general effective bound here. |
| Estimate the frequency of rational success | [Finite fields](FiniteFields.md). A second moment gives the actual success exponent, a concentration result and a leading term with extra hypotheses. |
| Keep an entire projective solution scheme | [Quivers and two matrices](Geometry.md), Sections 5–7. Two polynomial-size matrices with scalar common centralizer suffice for multihomogeneous circuits over any commutative ring. |
| Retain first-order deformations and redundant equations | [Quiver chart](Geometry.md), Section 2. The Koszul complex survives on this particular affine chart. Sections 3–4 give whole Boolean and perfect-matching examples. |
| Work integrally with projective points | [Projectors and sparse Gram matrices](Projective.md). Keep every solution up to explicit affine fibres, with a rank-three versus rank-four alternative, diagram compatibility and a congruence closure formula. |
| Keep the full space of changes of tensor coordinates | [Tensor restriction](Arithmetic.md). Every affine solution scheme occurs times explicit affine and general linear factors. Count and lift witnesses over rings, and classify the possible prime spectra up to finitely many primes. |

### Combined theorem

Let $X$ be cut out on a finite product of projective spaces by syntactically multihomogeneous arithmetic circuits over a commutative ring $R$. Count the ambient dimensions and the circuit description in the input size. There are **simultaneous polynomial-size constructions**, uniform under all base changes, of

1. two endomorphisms with scalar common centralizer whose entire invariant subspace scheme at the specified rank is $X$,
2. a symmetric partial matrix of observation degree at most seven whose rank-three completion scheme $Y$ is a vector bundle torsor over $X$, and
3. a tensor restriction problem with one invertible mode whose witness scheme is $Y\times \mathbb A^b\times \mathbb G_m^a\times\prod_\nu\mathrm{GL}_{n_\nu}$.

For open restrictions specified by unions of basic opens use the corresponding open in (1) and a tower of torsors in (2). All three tests for existence agree on every affine test scheme. A given lifted witness can be continued across a nilpotent thickening exactly when its underlying solution can. Over a finite algebra $A$ the raw count in (3) is exactly

$$
 \#X(A)\cdot |A|^{u+b}|A^\times|^a\prod_\nu |\mathrm{GL}_{n_\nu}(A)|,
$$

where $u$ is the total torsor rank. The rank-three count is $\#X(A)|A|^u$. No normalizing factor at all is needed in (1). Invariant subspaces over rings here mean subbundles with locally free quotient.

**Proof.** For (1) apply the cyclic convolution construction of Geometry, Section 7 followed by the two-matrix construction of Section 5. For (2) apply its affine evaluation variant to the projectors in Projective, Section 2. Keep all intermediate gate variables with defining equations. These are unique and introduce no new factors. The Gram construction is an isomorphism on this affine presentation. Finally use the product theorem of Arithmetic on the same affine presentation, which need not list all the minors of a large matrix. Splitting of vector bundle surjections over affine tests and the sections of the extra factors give the existence equivalences. The lifting and counting formulas follow by multiplication of the fibre formulas. This also explains why an arbitrary extension of the base ring, even one that kills coefficients, does not require rebuilding the constructions.

For an explicit affine system one can skip projectors and have $u=0$. Alternatively use the open chart of Geometry, Section 2 to retain its equation complex. For a finite category of projective problems, Projective, Section 3 gives a simultaneous extension with a computable count correction for each finite limit. Over the complex numbers the separate stable-bundle comparison, if used, takes the two matrices to entire ordinary Quot schemes on a fixed smooth polarized surface. None of the proofs about solving the original constraints needs that additional comparison. The existing approach to infinite presentations via sections of an elliptic family is likewise distinct from finite-type point tests.

## Two ways to get answers back

**A network.** One decision is a point of $\mathbf P^4\times\mathbf P^5$. One test sees the first factor and another sees the Segre pair. Each test returns two three-by-two matrices, linearly in its observed coordinates. After any combination is requested it must be possible to give a nonzero kernel vector. Each test costs five dimensions. The first test sees only four, so the successful coefficient set has codimension one. Increasing the first space to $\mathbf P^5$ makes every input soluble over the algebraic closure, even if the kernel for each test must be chosen before the challenge. Over a growing finite field the original network succeeds with probability of order $1/q$. If the dimensions are instead six and six, failure has probability $O(1/q)$. The proofs are in Logic and FiniteFields. This answer uses dimensions and a flow computation without constructing a large invariant subspace scheme.

**A local obstruction.** In projective coordinates $x^2+y^2=3z^2$ has no rational point. Modulo four the only possible solutions have all coordinates even, contradicting primitivity. Thus the associated integral Gram problem has minimum rank four. Changing three to five gives $[2:1:1]$, hence an integral rank-three completion. The solver below returns a primitive point or an obstruction. For general polynomial systems the corresponding enumeration can run forever. Indeed Arithmetic, Section 5 gives an integral tensor family with optimal decompositions supplied and positive tests over every field and finite ring for which integral restriction remains undecidable.

## Running the code

Use Python 3.10 or later with SymPy (tested with 1.14). Run from the extracted directory with assertions enabled.

~~~sh
python solvers.py
python CheckEngine.py
python FieldChecks.py
python GeometryChecks.py
python ArithmeticChecks.py
~~~

~~~python
from solvers import kernel_cost, universal, quadric, quadric_pattern
from engine import Problem
import sympy as sp

cost = kernel_cost(3, 2, 1, 2)
print(universal([4, 5], [([0], cost), ([0, 1], cost)]))
M = sp.diag(1, 1, -5)
answer = quadric(M)
G = quadric_pattern(M)
rows = G.encode(answer["projector"])
assert G.verify(rows)
entry = lambda i, j: sum(a*b for a,b in zip(rows[i], rows[j]))
assert G.decode(entry) == answer["projector"]
observations_json = G.export()

x = sp.Symbol("x")
P = Problem([x], [x**2])
assert list(P.solutions(8)) == [(0,), (4,)]
print(P.algebraic())
~~~

The function `universal` routes each test's cost from a source through its visible factors to a sink with the given dimension capacities. Give every intermediate edge capacity one above the total demand. A minimum cut never cuts such an edge, hence minimizing cut capacity subtracts exactly the largest deficiency from total demand. Repeated shortest augmenting paths give a maximum flow, since at termination the residual reachable set supplies a cut of the same value. The returned allocation and deficient subset certify the answer. The inputs are dimensions of irreducible projective factors and independent tests on Segre subproducts, with zero-based factor indices. This decides universal solvability, not a specific exceptional coefficient tuple.

The Gram compiler takes explicit SymPy polynomial expressions with integer constants and optional integer parameter pins. The projective helper expects homogeneous forms supplied as callables. Use a different variable prefix per projective factor. Coordinate vectors use zero-based indexing. The compiler uses direct column tests on a single projective factor, returns sparse observations as JSON and encodes witnesses as Gram factors to avoid writing a dense matrix. The decode function expects a valid rank-three completion. The finite solver enumerates residue classes over the original affine variables. The lexicographic basis test decides existence over the algebraic closure of the rationals. The quadric algorithm is exact but exhaustive. The quiver and tensor constructions are given as mathematical algorithms, with small checks of their ingredients. The software does not implement every theoretical construction.

## Dependencies and limits

The structural transfers, dimension formulas and the finite-field proofs do not assume recent conjectural inputs. Two consequences are separated explicitly. The rational undecidability variant in Arithmetic assumes the Bhargava–Burungale preprint. The numerical cubic-surface example in Projective assumes the Browning–Zanoli preprint. The affine random-plane-curve comparison invokes a separate research proof. None of these inputs is used for the other results. Internal calculations and finite tests are aids to checking the arguments. No claim is made to have solved a named general conjecture about rational points.
