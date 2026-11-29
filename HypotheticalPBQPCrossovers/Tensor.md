# Exact extension degrees for monomial tensor transporters

Assume the equality of the total-language classes $\mathsf P=\mathsf{BQP}$. For the class of ordinary three-tensor pairs constructed below, one can compute in deterministic polynomial bit time both the least extension degree admitting a transporter and the least extension degree over which every geometric transporter component has a rational point. These two integers describe the full respective sets of degrees by divisibility. The construction also gives polynomial certificates and embeds two order-finding problems in the extension parameters. The field and monomial equations are supplied explicitly as the input presentation of the constructed family.

## 1. Statement and compiler

Let $K=\mathbb F_q$, with $q=p^f$, given by an explicit irreducible-polynomial presentation over $\mathbb F_p$. Given $A\in\mathbb Z^{m\times n}$ and $b\in(K^\times)^m$, consider the scheme

$$
X(A,b)=\{x\in\mathbb G_m^n:\ \prod_{j=1}^n x_j^{A_{ij}}=b_i\ (1\le i\le m)\}.
$$

All integer exponents are binary. There is a uniform polynomial-bit-time construction of two ordinary 3-tensors $T_0,T_1$ whose transporter scheme is $X(A,b)$ times an explicit geometrically connected factor with a $K$-point. The sides of the tensors are linear in the total size of the binary monomial circuits, counting the variables and equations. The tensors can be taken as multiplication tensors of unital associative algebras. In particular, a single pair works over every extension of $K$.

If $X$ is geometrically empty, both extension sets are empty, with the second set defined to require a nonempty transporter. Otherwise there are positive integers $D,S$ with

$$
\begin{aligned}
T_0\simeq_{\mathbb F_{q^d}}T_1 &\quad\Longleftrightarrow\quad D\mid d,\\
\text{Every geometric transporter component has an }\mathbb F_{q^d}\text{-point}
&\quad\Longleftrightarrow\quad S\mid d.
\end{aligned}
$$

The emptiness result and characterization are unconditional. The pair $(D,S)$, in binary, admits a uniform bounded-error quantum algorithm. Under the stated class equality it has a uniform deterministic polynomial-time algorithm. Given an explicit accepting extension with a supplied generator of its multiplicative group, the same hypothesis gives a deterministic polynomial-time algorithm to produce a transporter. Time for this last task is measured in the size of the explicit extension presentation.

To construct the tensors, use one marked line for each variable and each intermediate gate, and an additional line $E$. The two diagrams each record the multiplication $E\otimes E\to E$ with coefficient $1$. An invertible map on $E$ preserving this record is the identity because the multiplier $u$ satisfies $u^2=u$. On the other lines an invertible map is multiplication by a unit in the test algebra. A product gate with inputs $i,j$ and output $k$ is a marked map with coefficient $1$ in both diagrams and forces $x_k=x_ix_j$. A reciprocal gate with input $i$ and output $j$ records a product into $E$, forcing $x_ix_j=1$. Repeated inputs in a record refer to the same line. Each row is evaluated with these gates by repeated squaring and multiplication, with $E$ providing the constant $1$ when needed. Mark a linear map from $E$ to each result line, of coefficient $1$ in the first diagram and $b_i$ in the second. A row with empty product can use $E$ as its result line. Each resulting equation is exactly the desired Laurent monomial equality. The intermediate multipliers are uniquely determined by the $x_j$, over every test algebra.

Apply the linear-side compiler and its exact transporter theorem. All records above have at most three slots of rank one. The theorem adjoins affine spaces, multiplicative groups and general linear groups, each geometrically connected and with an identity choice for a section. Thus field points and occurrence of a rational point on each geometric component are determined by the displayed scheme $X$. The construction is the mixed-network universality of portfolio result 6, applied to the binary power-gate idea in result 24. [Ring universality](https://github.com/Dugongue/MathProofs/blob/80edc63fed46dea443a7c541782411c68ef5f443/HigherOrderUniversality/RingUniversality.md) · [Exact transporter schemes](https://github.com/Dugongue/MathProofs/blob/80edc63fed46dea443a7c541782411c68ef5f443/UniversalityConsequences/ExactTransporterSchemes.md) · [Compact power tests](https://github.com/Dugongue/MathProofs/blob/80edc63fed46dea443a7c541782411c68ef5f443/OrdinaryTensorTransferFallout/Arithmetic.md)

## 2. Computing both spectra

Compute a Smith normal form $UAV$ with unimodular multipliers $U,V$. If the nonzero diagonal entries are $h_1,\ldots,h_t$, take them positive. Raising the rows to combinations prescribed by $U$ replaces $b$ by $c_i=\prod_j b_j^{U_{ij}}$. The substitution $x_j=\prod_k y_k^{V_{jk}}$ is a torus automorphism and puts the equations into the form

$$
y_i^{h_i}=c_i\quad (1\le i\le t),\qquad 1=c_i\quad (t<i\le m).
$$

The last tests detect geometric emptiness. If they pass, the remaining $n-t$ coordinates are free units. The Smith algorithms with multipliers have polynomial bit complexity, and powers in the field are evaluated without expanding exponents. The description of the geometric components is the usual Laurent binomial Smith decomposition. [Kannan and Bachem](https://doi.org/10.1137/0208040) · [Eisenbud and Sturmfels, §2](https://arxiv.org/abs/alg-geom/9401001)

Write $r_i=\operatorname{ord}_{K^\times}(c_i)$. In the cyclic group of order $Q-1$, where $Q=q^d$, the $h_i$-th powers are the subgroup of order $(Q-1)/\gcd(h_i,Q-1)$. Consequently the $i$-th equation has a solution precisely when that order is divisible by $r_i$. Equivalently, for every prime $\ell\mid r_i$,

$$
v_\ell(q^d-1)\ge v_\ell(h_i)+v_\ell(r_i).
$$

Set $a_\ell=v_\ell(q-1)$ and $u_{i\ell}=v_\ell(h_i)+v_\ell(r_i)-a_\ell$. If $u_{i\ell}\le0$, that prime imposes no condition. Otherwise define

$$
e_{i\ell}=\begin{cases}
u_{i\ell},& \ell\ne2\text{ or }q\equiv1\pmod4,\\
\max(1,u_{i2}-v_2(q+1)+1),&\ell=2,\ q\equiv3\pmod4.
\end{cases}
$$

The condition for a positive $u_{i\ell}$ is exactly $\ell^{e_{i\ell}}\mid d$. For odd $\ell\mid q-1$, multiplying an exponent by a number prime to $\ell$ leaves the valuation unchanged by the geometric sum, and raising a number congruent to $1$ to the $\ell$-th power adds one by its binomial expansion. Thus $v_\ell(q^d-1)=a_\ell+v_\ell(d)$. The same identity for $\ell=2$ and $q\equiv1\pmod4$ follows from repeated squaring, with $v_2(z+1)=1$ when $z\equiv1\pmod4$. For $q\equiv3\pmod4$, odd $d$ gives $v_2(q^d-1)=a_2=1$, and even $d$ gives $a_2+v_2(q+1)+v_2(d)-1$ by applying the previous case to $q^2$. These are exactly the two branches in the formula. The first parameter $D$ is the least common multiple of all the required prime powers, with empty least common multiple $1$.

Let $h_i'=h_i/p^{v_p(h_i)}$ and $M=\operatorname{lcm}(h_1',\ldots,h_t')$. Over an algebraic closure, $y_i^{h_i}=c_i$ has $h_i'$ distinct roots. Their ratios form the full group of $h_i'$-th roots of unity. Each selection of roots gives one geometric component after taking the product with the free torus and the connected compiler factor. Hence every component has a rational point over $\mathbb F_{q^d}$ precisely when there is one solution there and all the indicated roots of unity are there. Necessity follows by taking the ratios of roots from rational points on different components. Sufficiency follows by multiplying one solution by the roots of unity, setting free coordinates to one and using the compiler section. The roots-of-unity condition is $M\mid q^d-1$. Thus

$$
S=\operatorname{lcm}\bigl(D,\operatorname{ord}_{(\mathbb Z/M\mathbb Z)^\times}(q)\bigr),
$$

where modular order is defined to be $1$ for $M=1$. In both formulae the tests involve integers of polynomial bit length. In particular each $e_{i\ell}$ is at most $v_\ell(h_i)$, so $D$ divides the least common multiple of the Smith entries. The modular order in the formula for $S$ is at most $M$.

## 3. Uniform algorithms and certificates

Factor $q-1$ using Shor's algorithm. It then suffices to initialize each $r_i$ at $q-1$ and divide by each prime factor as long as the resulting exponent annihilates $c_i$ by modular powering in $K$. The prime factors needed for $D$ are all in the same list. Compute the modular order in the formula for $S$ by Shor's order-finding algorithm. This gives the required pair with bounded error, without constructing $\mathbb F_{q^D}$ or $\mathbb F_{q^S}$. A polynomial certificate consists of complete prime factorizations of $q-1$ and the reported modular order $z$. The verifier checks them with deterministic primality testing, verifies $q^z\equiv1\pmod M$ and $q^{z/\ell}\not\equiv1\pmod M$ for every prime $\ell\mid z$, and recomputes the other steps. The case $M=1$ is handled directly. The certificate can itself be produced in bounded-error quantum polynomial time by additionally factoring $z$. [Shor](https://arxiv.org/abs/quant-ph/9508027) · [Agrawal, Kayal and Saxena](https://annals.math.princeton.edu/2004/160-2/p12)

For an explicit extension $L$ with supplied generator $g$ of $L^\times$, compute the unique discrete logarithm $k_i\in[0,|L|-2]$ of each $c_i$ relative to $g$. The congruence $h_i z_i\equiv k_i\pmod{|L|-1}$ is then solved by extended Euclid. Choose its least nonnegative solution. Each free coordinate is set to $1$. Recover the $x_j$ via $V$ and apply the compiler section. Exponentiation, lifting and matrix output take time polynomial in the explicit input size. The discrete-log algorithm applies to the cyclic group with known group order $|L|-1$ and efficient coherent multiplication and inversion. In the order two field the unique logarithm is $0$.

For the transfer from quantum functions to deterministic algorithms, choose a fixed padded binary encoding for each output, including invalid-input and empty outputs. Prime-field primality and polynomial-presentation irreducibility can be validated in deterministic polynomial time. The latter uses the Frobenius tests modulo the input polynomial, with the prime divisors of its degree obtained by trial division in time polynomial in that degree. An explicitly supplied extension can be presented by an irreducible polynomial over $K$ and checked in the same way. For the witness function, validate the supplied generator by factoring $|L|-1$ and testing the corresponding powers. This check is in bounded-error quantum polynomial time and gives a definite invalid output for invalid generators. The actual algebraic outputs, including the chosen witness in the given bases, are unique under the specified computation when all subroutines succeed. For each function there is a single total language asking whether a specified output bit is $1$. Performing the quantum algorithm and reading that bit decides the language with bounded error on every input, including invalid encodings. The assumed language equality supplies a deterministic polynomial-time bit decider. Calling it for all polynomially many positions computes the output. Acceptance decisions concern the specified constructed family and can use its field and monomial input records to check the reproduction of a presented pair.

## 4. Two exact order reductions

Take a single equation $x^{q-1}=a$ with $a\in K^\times$. For every root in an algebraic closure, $x^q=ax$ and therefore $x^{q^d}=a^d x$ by induction. The extension degrees admitting a root are exactly the multiples of the multiplicative order of $a$, and the same degrees make every root rational. Thus $D=S=\operatorname{ord}_{K^\times}(a)$. The sparse power construction of portfolio result 24 gives ordinary multiplication tensors with side and rank $O(1+\log q)$ for this instance. The trivial exponent case $q=2$ can also use the line construction. On the explicitly indexed single-power family with exponent $q-1$, computing $D$ is exactly equivalent to finite-field order-finding via polynomial-time function reductions.

There is a fixed-base version over $\mathbb F_2$. Start with an explicit $K=\mathbb F_{2^f}$ and use the coefficient-marking restriction-of-scalars compiler on the pair from the preceding paragraph. Over $\mathbb F_{2^d}$ the scalar algebra $K\otimes_{\mathbb F_2}\mathbb F_{2^d}$ is a product of $\gcd(f,d)$ copies of $\mathbb F_{2^{\operatorname{lcm}(f,d)}}$. This follows by factoring the defining irreducible of $K$ over $\mathbb F_{2^d}$, where the $2^d$-Frobenius has orbits of length $f/\gcd(f,d)$ on its $f$ roots. In each factor the image of $a$ has the same order $r$. Hence the new test accepts exactly when $r$ divides $d/\gcd(f,d)$. Writing $f_r=\prod_{\ell\mid r}\ell^{v_\ell(f)}$, the equivalent condition is $rf_r\mid d$, by evaluating each prime valuation. From the least degree $D_2=rf_r$ one recovers $r=D_2/\gcd(D_2,f)$. The side over $\mathbb F_2$ is $O(f^2)$. Computing this least degree on the indexed fixed-base family is equivalent to finding the order of an element of an explicitly presented finite field of characteristic two. [Restriction of scalars for ordinary tensors](https://github.com/Dugongue/MathProofs/blob/80edc63fed46dea443a7c541782411c68ef5f443/UniversalityConsequences/RestrictionOfScalars.md)

For the second reduction, take the self-pair from the sparse power compiler with $x^N=1$ over $\mathbb F_2$, for any odd $N\ge3$ in binary. The stabilizer has a rational point already over the base, and its geometric components are indexed by $\mu_N$. They all have rational points first at degree $\operatorname{ord}_{(\mathbb Z/N\mathbb Z)^\times}(2)$. The tensor side and rank are $O(\log N)$. Computing the component-splitting degree on this indexed fixed-field family is therefore equivalent to modular order-finding with base $2$. The same reduction over a variable explicitly given $\mathbb F_q$ recovers modular order for the coprime base $q$.

## Scope and verification

The paper combines the existing ordinary-tensor compiler and its compact power examples with an exact spectrum, a second spectrum for the full geometric transporter component set, and uniform bit-complexity results for binary monomial presentations. The Smith change of variables and cyclic-group tests are classical. The earlier compact power examples already supply fixed-prime exponential thresholds. The new claims are the two general spectrum formulas on the stated tensor family, their conditional deterministic algorithms and the converse order reductions, including the fixed-base case. This is a written proof. Independent arithmetic controls matched the cyclic-group criteria in 1,476,000 finite cases and the restriction-of-scalars degree formula in 645,000 cases. The supplied field and monomial presentation delimit the algorithm's domain, and priority beyond the cited comparisons remains provisional.
