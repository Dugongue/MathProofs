# Matching reciprocals and IPS refutations

The arithmetic premise is OpenAI's written degree-component border lower bound for the permanent in characteristic different from two. Write L(m) = exp(c·(log m)²/(log log m)²) for that lower bound for sufficiently large m. The statements below are written consequences of this premise. [Pinned OpenAI paper, Theorem 1.1](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf)

Consider a refutation of one equation g(x)=0 and the Boolean axioms x_i²−x_i=0. Write its IPS polynomial as C(x,y,z), where y is the placeholder for g and z lists the Boolean placeholders. The certificate is unrestricted unless a further condition is expressly stated.

## Extracting the reciprocal from any certificate

The formal first identity says C(x,0,0)=0. Consequently C(x,y,0) is divisible by y. For every gate with computed polynomial P one can retain P, P|_(y=0) and the divided difference (P−P|_(y=0))/y. This costs a constant number of gates per original gate. For a product P=UV, the divided difference is the sum of the divided difference of U times V, and U|_(y=0) times the divided difference of V. Additions and the input cases are immediate. Thus there is a division-free circuit for the polynomial
$$
Q(x)= \left.(C(x,y,0)/y)\right|_{y=g(x)}
$$
of size O(size(C)+size(g)+1), regardless of syntactic degree of the proof. On Boolean inputs the second IPS identity gives g(x)Q(x)=1. This is a concrete version of the functional-reciprocal method. There is no assertion that Q is always formally multilinear. [Forbes–Shpilka–Tzameret–Wigderson on functional lower bounds](https://doi.org/10.4086/toc.2021.v017a010)

In a Hilbert-like IPS certificate, linear in all axiom placeholders, Q(x) is simply C(x,1,0). This extraction introduces no copy of g.

## Theorem 1. A true finite-field separation at arbitrary circuit depth

Over 𝔽₃, use m² Boolean variables x_ij for selected bipartite edges. Let B(x) be the arithmetization of an O(m²)-size Boolean circuit checking that there is exactly one selected edge at every row and column. Such a circuit can scan each row and column while maintaining whether it has seen a selected edge and whether it has seen two, then conjoin the resulting conditions. Put g=2−B.

The equation g=0 with the Boolean axioms is unsatisfiable and has IPS refutations of size O(m²). However every refutation whose extracted reciprocal Q is formally multilinear in x needs Ω(L(m)) gates. More generally, if the circuit extracted for Q has propagated variable-overlap width w in the companion compiler, then the tradeoff is
$$
(\operatorname{size}(C)+m^2+1)(w+1)2^w \ge c_0 L(m)
$$
for an absolute constant c₀. These restrictions are on the extracted polynomial or its circuit, and impose no depth bound.

On the Boolean cube B equals 0 or 1, so g is 2 or 1. Its inverse has these respective values 1/2 or 1. Therefore 2Q−1 equals B on that cube. If Q is formally multilinear, 2Q−1 is the unique multilinear extension of B. Its degree-m component is the permanent. To check this directly, no support of fewer than m edges has B=1, and a support of exactly m edges has B=1 precisely when it is a perfect matching. For a squarefree degree-m monomial the multilinear coefficient is the alternating sum over subsets of its support, so only the full support can contribute. There are no other monomials of degree m because of multilinearity. The cited arithmetic theorem, applied to size O(size(C)+m²+1), gives the lower bound.

For a circuit for Q with overlap width w, the companion compiler applies to scalar-valued arithmetic gates as well as to Boolean truth gates. In its induction only the input values need be Boolean for interpolation. Addition and subtraction require no disjoint-variable claim. At multiplication, fixing the variables shared by both subcircuits makes their remaining variables disjoint, so the product of restricted multilinear extensions is again multilinear. Grouping each table once per wire gives O((w+1)2^w) overhead per gate. Apply this compiler to Q before the same permanent extraction.

For the polynomial unrestricted upper bound, every Boolean arithmetic truth gate f(u,v) satisfies an algebraic identity
$$
f(u,v)^2-f(u,v)=H_1(u,v)(u^2-u)+H_2(u,v)(v^2-v)
$$
for fixed-size polynomials H_i associated with the gate. To see it, divide by u²−u and v²−v to get a bivariate multilinear remainder. The remainder vanishes at the four Boolean points, hence is identically zero. The original gate polynomial has constant degree, so H_i have fixed size. Unary gates have the analogous identity. Over the whole Boolean circuit, reuse the raw gate values and inductively build a circuit P_B(x,z) with P_B(x,0)=0 that gives B²−B after substituting the Boolean axioms. For an input, its certificate component is its associated placeholder. At each gate combine the two already constructed proof components with the evaluated fixed H_i. This has only constant extra cost per gate.

With Q₀=(B+1)/2 one has
$$
(2-B)Q_0=1-(B^2-B)/2 .
$$
Consequently yQ₀ + P_B/2 is an explicit O(m²)-size IPS refutation. The multilinear restriction is nonvacuous as a proof class. Take the unique multilinear interpolant Q* of the inverse values, write 1−gQ* in the Boolean ideal using polynomial reduction, and add its ideal representation to yQ*. This certificate extracts Q*.

## Theorem 2. One linear knapsack axiom over ℚ(t)

There is also a family with a single linear axiom and Boolean axioms over the fixed rational function field ℚ(t). Put b=m+1, index rows and columns from 0 to m−1, and set
$$
a_{ij}=b^i+b^{m+j},\qquad
T=\sum_{k=0}^{2m-1}b^k,\qquad
g_t(x)=t+\sum_{i,j}a_{ij}x_{ij}-T .
$$
The displayed integer coefficients have polynomial bit length in m. Since t is transcendental over ℚ, the instances are unsatisfiable. The same Ω(L(m)) size lower bound holds for proofs whose extracted reciprocal is formally multilinear, and the same width tradeoff holds with the compiler.

On a Boolean assignment, write h(x)=Σ a_ij x_ij−T, an integer. The base-b row and column digits of the weighted sum are their respective edge counts. All are at most m, so there is no carry. Thus h=0 holds exactly for perfect-matching support. The forced multilinear reciprocal over ℚ(t) has values 1/(t+h(x)). Multiplying by t, its interpolated coefficients are regular at t=0 and specialize to the multilinear extension of the matching indicator. This follows term by term from the Boolean interpolation formula: t/(t+h) tends to 1 for h=0, and to 0 otherwise.

A circuit over ℚ(t) for tQ can be specialized at rational t outside the finitely many poles of its gate constants. Every specialization has the same arithmetic size bound. Since the degree-m components tend to the permanent, the latter belongs to the Zariski closure of degree-m outputs of this size over the algebraic closure of ℚ. Equivalently, any polynomial relation satisfied by those outputs also vanishes at the coefficientwise limit. The degree-component border lower bound yields the claim. With the overlap compiler first replace Q by its multilinear interpolant over ℚ(t) and apply exactly the same limit argument.

This proof gives an explicit linear-axiom family in the normalized setting. It does not claim a general proof size lower bound for the linear family.

## Scope of the proof-complexity consequence

The forced inverse reduction applies to each individual unrestricted certificate. The arithmetic lower bound transfers when the resulting proof polynomial is multilinear, or when a low-width multilinearization is available. In the finite-field construction the ordinary proof size is provably small. Thus equality of formal normal-form complexity and unrestricted IPS proof complexity cannot be assumed even for a single circuit-defined axiom.

Santhanam and Tzameret's iterated lower-bound formulas give a separate relation between VP versus VNP and absence of short IPS proofs for formulas about lower-bound proofs. Their candidate outer CNFs may be satisfiable if the indicated inner formula has a short proof. Their equivalence does not by itself give an unsatisfiable unrestricted IPS lower-bound family from the permanent theorem. [Santhanam–Tzameret, §1.1.1 and Theorem 3.22](https://eccc.weizmann.ac.il/report/2021/138/)
