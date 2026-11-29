# Exact symbolic counting with sparse changes across quotient fibers

A Boolean circuit may disagree with an exactly countable baseline on exponentially many assignments while changing only polynomially many quotient labels. If each changed fiber still has a simple dependence on the baseline outcome, these changes admit exact symbolic correction. A SAT oracle identifies the changed fibers and checks this dependence. The resulting polynomial-time compiler under P=NP applies to an explicit family whose accepting-assignment polynomial requires exponential monotone circuit size.

## The compiler

For a Boolean predicate h on N bits, write
\[
W_h(X)=\sum_{a\in\{0,1\}^{N}}h(a)\prod_{i:a_i=1}X_i .
\]
A ring circuit below has binary addition, subtraction, and multiplication gates and explicit integer constants. It denotes a polynomial over the integers, so reduction of its constants gives the same polynomial over any commutative ring.

The input supplies Boolean circuits f and h on N bits and a Boolean circuit q with m output bits. For a label y, put I_y(a)=[q(a)=y] and J_y(a)=h(a)I_y(a). Assume W_h is supplied as a certified ring circuit and that a certified polynomial-time constructor outputs ring circuits for W_{I_y} and W_{J_y} on demand. These algebraic primitives can be justified by a specific family, as below. A further bound t is supplied on the number of labels in
\[
S=\{q(a):f(a)\ne h(a)\}.
\]
For each y in S, assume f on its fiber is a function only of the bit h. This allows forcing either output and flipping the old output inside the fiber.

Enumerate S using SAT on the predicate f(a)≠h(a) together with q(a)≠y for every label already found. A satisfying witness gives a new label; an unsatisfiable answer certifies completeness. Standard SAT self-reduction produces a witness in at most N additional queries. If a further label exists after t discoveries, report violation of the stated bound. This enumeration uses SAT for projected labels, so the number of witnesses used is independent of the size of a fiber.

For each found label and each b∈{0,1}, ask which values of f occur under q(a)=y and h(a)=b. If both occur, report violation of the fiber condition. If just one occurs, assign that value to c_b(y). If neither occurs, set c_b(y)=0, since that case is empty. Consequently the indicator identity is
\[
 f=h+\sum_{y\in S} \big(c_0(y) I_y+
       (c_1(y)-c_0(y)-1)J_y\big).
\]
Off S this holds because f=h. On a fiber in S its right side is c_0(y) on h=0 and c_1(y) on h=1. Applying the coefficientwise linear map from tables to W gives the exact integer polynomial
\[
 W_f=W_h+\sum_{y\in S} \big(c_0(y)W_{I_y}+
       (c_1(y)-c_0(y)-1)W_{J_y}\big).
\]
Thus the algorithm uses polynomial time and circuit size in the Boolean input lengths, t, and the costs of the algebraic primitives, with a SAT oracle. For polynomial budgets P=NP makes the compiler deterministic polynomial time.

The exact unweighted count follows by evaluating W_f at all ones modulo 2^{N+1} and interpreting the residue in [0,2^N]. This bounds intermediate bit lengths even if exact intermediate gate values would be large. The size distribution follows from evaluating at X_i=z in the truncated ring (ℤ/2^{N+1}ℤ)[z]/(z^{N+1}), also in polynomial time. To retain individual assignment variables in degree d, compute W_f(zX) modulo z^{d+1} by truncated convolution at every multiplication gate and output its z^d coefficient. A circuit of size s has overhead O((s+N)(d+1)^2) for these degree operations.

## Division-free conversion to the multilinear extension

For X=(X_1,...,X_N), the multilinear extension E_f is the unique multilinear polynomial that equals f on the Boolean cube. By expanding in Boolean indicators,
\[
 E_f(X)=\prod_i(1-X_i)\,
 W_f\!\left(\frac{X_1}{1-X_1},\ldots,\frac{X_N}{1-X_N}\right).
\]
To produce an actual ring circuit, introduce z and replace each argument by the truncated series \(\sum_{j=1}^{N}(zX_i)^j\). Evaluate the W_f circuit with coefficient vectors modulo z^{N+1}, then multiply by \(\prod_i(1-zX_i)\) in the same truncated ring. Each formal denominator 1−zX_i has constant term one, so these steps compute E_f(zX) modulo z^{N+1} over any commutative ring. Since E_f(zX) has degree at most N in z, the coefficient vector is exact. Summing its components yields E_f(X), with no division and size O((s+N)(N+1)^2). The use of formal series and bounded-degree truncation follows the standard division-removal method. [Strassen, *Vermeidung von Divisionen*](https://doi.org/10.1515/crll.1973.264.184)

## Explicit family beyond monotone witness circuits

Fix n≥3 vertices with root 1, and use variables X_{ij} for i=2,...,n and j=1,...,n. A parent map chooses exactly one j for each i. The baseline accepts all these choices, including choices of loops. Its parent-map polynomial is
\[
 F_{n-1,n}(X)=\prod_{i=2}^{n}\sum_{j=1}^{n}X_{ij}.
\]
Add m one-hot tag pairs (Y_{k,0},Y_{k,1}) with m=n, and also require exactly one bit in each pair. For a valid tag a∈{0,1}^m put \(U_a=\prod_k Y_{k,a_k}\), and put \(U=\prod_k(Y_{k,0}+Y_{k,1})\). Then the full baseline has witness polynomial \(W_h=U F_{n-1,n}\).

A parent map is an arborescence if every i≠1 reaches 1 by iterating the parent pointers. Let T_n(X) be the polynomial of these rooted arborescences. The directed matrix-tree theorem computes T_n as the determinant of the outgoing Laplacian with row and column 1 removed: its row i has diagonal \(\sum_{j\ne i}X_{ij}\) and off-diagonal entries \(-X_{ij}\) for j≠i. The deletion of row and column 1 leaves only variables with nonroot tails, and excludes loops from the determinant. The determinant has a uniform polynomial-size division-free ring circuit by Berkowitz. [Chaiken, *A Combinatorial Proof of the All Minors Matrix Tree Theorem*](https://doi.org/10.1137/0603033) · [Berkowitz, *On Computing the Determinant in Small Parallel Time*](https://doi.org/10.1016/0020-0190(84)90018-8)

Let q encode a flag and an m-bit tag. It outputs (1,a) when the tag is valid and the chosen arc set is an arborescence, and (0,0^m) otherwise. This is a polynomial-size Boolean circuit, since checking parent pointers takes polynomial time. Every fiber (1,a) has both W_{I_y} and W_{J_y} equal to \(U_a T_n\). For the remaining attained label, W_{I_y} is the complete cube polynomial \(\prod_{Z}(1+Z)\) over all input variables minus \(UT_n\), and W_{J_y} is \(UF_{n-1,n}-UT_n\). Other labels have zero circuits. These are explicit certified fiber constructions.

Choose any nonempty set S_0 of at most n valid tags, hidden in the target evaluator. The target accepts the baseline except that it rejects all arborescences with a tag in S_0. The compiler finds the change labels (1,a) and obtains
\[
 W_f=U F_{n-1,n}-\sum_{a\in S_0}U_aT_n .
\]
The number of labels is at most n among 2^m possible tagged arborescence labels. Every changed fiber contains at least \(2^{n-2}\) assignments: vertex 2 can point to 1, and each i≥3 independently points to 1 or 2. All accepted assignments have weight n−1+m, so this whole polynomial is also the first accepting layer of E_f. For unweighted counting the formula specializes to \(2^m n^{n-1}-|S_0|T_n(\mathbf 1)\).

Fix any a∈S_0. Substitute \(Y_{k,a_k}=1\) and \(Y_{k,1-a_k}=0\) for all k. Exactly tag a survives, and the resulting polynomial is \(F_{n-1,n}-T_n\). Chattopadhyay, Datta, Ghosal and Mukhopadhyay prove that this polynomial has real monotone arithmetic circuit complexity \(2^{\Omega(n)}\), using their Theorem 1.2 at epsilon one. The orientation and loops match their parent-map variables in Section 6. Substitution of zeros and ones preserves monotonicity and never increases size. Thus both W_f and the first accepting layer of E_f require \(2^{\Omega(n)}\) monotone gates. In particular, an adaptive row-class decomposition whose exact W circuit uses only nonnegative addition and multiplication cannot have polynomial size for this family. The sparse-fiber compiler uses ring cancellation, so its signed circuits are polynomial. The lower-bound theorem is prior work. The contribution here is the SAT-discoverable correction model and its separation from the earlier positive compilation promise. [Chattopadhyay, Datta, Ghosal and Mukhopadhyay, *Monotone Complexity of Spanning Tree Polynomial Re-Visited*, Theorem 1.2](https://doi.org/10.4230/LIPIcs.ITCS.2022.39)

## Hamiltonicity specialization

Let f be directed Hamiltonicity on a given allowed arc set, with inputs indicating which arcs are present. On v≥2 vertices without loops, no accepting assignment has weight below v, and every weight-v accepting assignment is exactly the arc set of a Hamiltonian cycle. If polynomial-size baseline and fiber primitives and the polynomial sparse-change promise hold for a family, then under P=NP this compiles the exact Hamiltonian-cycle polynomial as degree v of W_f or E_f, and gives its integer count. The explicit family above proves the compiler's scope for parent maps. The required sparse-fiber structure for unrestricted Hamiltonicity remains open.

This is a written proof. Lean verification remains open.
