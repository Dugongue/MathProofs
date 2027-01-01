# One polynomial-space word and a weak list test

A list can depend arbitrarily on its input. Its entries need no ranking, no scores and no verification certificates. Even the degree of the polynomial bounding the list length is left free. We give a single family of polynomial-space functions on which hitting the right word in this model has an exact complexity criterion.

Everything below holds relative to **every decision oracle** $A$. All machines and circuits, including those in quantified statements, use the same oracle. We suppress superscripts when convenient.

**Theorem.** There is a uniform family $P_n^A:K_n^n\to K_n$ over binary fields with element lengths between $n$ and $2n$ bits. It has polynomial space complexity and total degree at most $n$. The following are equivalent.

1. $\mathsf{PSPACE}^A=\mathsf{BPP}^A$.
2. Some randomized polynomial-time procedure outputs an explicit list containing $P_n^A(y)$ with probability at least $n^{-c}$ for some constant $c$ and every sufficiently large $n$, averaged over independent uniform $y\in K_n^n$ and its coins.
3. The same as 2 with just **one guess**.

For deterministic polynomial-time lists required to contain the answer on **every** input, the exact criterion is $\mathsf{PSPACE}^A=\mathsf P^A$. In particular every polynomial-space function of polynomial output length admits polynomial-time lists covering its value everywhere if and only if every such function admits exact polynomial-time evaluation. The list bound may be a different polynomial for each function.

The proof uses the low-degree reconstruction ideas of [Goldreich, Rubinfeld and Sudan](https://people.csail.mit.edu/madhu/papers/1995/grs-journ.pdf) and [Sudan, Trevisan and Vadhan](https://people.csail.mit.edu/madhu/papers/1999/stv-journ.pdf). We give the argument including how to obtain uniform decisions. Advice is used at an intermediate stage only. This extends the constant-list step in [Two sharp approximation thresholds, §1](../ObservationFibers/Phase.md).

## 1. The word

Take $b$ the smallest power of two at least $n$. Use $K=K_n$ of order $2^b$, with a fixed binary vector space basis. For an elementary uniform presentation start with the two-element field and an element $d=1$ of absolute trace one. At each doubling adjoin a root $u$ of $X^2+X+d$ and replace $d$ by $ud$. The quadratic has no root in the preceding field since $x^2+x$ has trace zero. The relative trace of $u$ is one, so the new distinguished element again has absolute trace one. Binary tower arithmetic costs polynomial time in $b$ by recursion on the doublings. Inversion uses exponentiation or linear equations.

Fix a universal deterministic oracle transducer on $n$-bit inputs with a unary work and output bound, including its oracle tape. Stop after the configuration bound and default to zeros on invalid input. Pad outputs to $n$ bits with a length indicator, allowing unused input padding, with well-formed inputs required to have room for this convention. Denote the word by $H_n(x)$ and embed it in $K$ by zero extension. Any one fixed polynomial-space, polynomial-output machine can be represented by inserting its description and a polynomial unary bound and padding to a common polynomial length for all inputs of a given length. In particular the machine returning a verified accepting history for a polynomial-time verifier when one exists can be included by exhaustive search in polynomial space.

Define the multilinear extension

$$
P_n(y)=\sum_{x\in\{0,1\}^n}H_n(x)
\prod_{i:x_i=1}y_i\prod_{i:x_i=0}(1-y_i).
$$

It equals $H_n$ on Boolean inputs and can be evaluated in polynomial space by retaining just a counter, accumulator and temporary workspace. If polynomial space equals bounded-error polynomial time, amplify the bit decisions to return the whole word correctly with probability at least $2/3$. The deterministic equality gives exact evaluation. Conversely 3 implies 2, and a polynomial-size list can also be converted to a single guess by a random padded index at a polynomial cost in success.

## 2. Interpolation from rarely correct lists

Assume 2 with a known inverse-polynomial lower bound $\delta$ and polynomial list bound $L\ge1$, taking smaller lower bounds and larger upper bounds if needed. Ignore finitely many small lengths. Fix any Boolean $x$. Set $D=2n$ and choose independent uniform vectors $U,V\in K^n$. Form

$$
C(t)=x+tU+t^2 V,\qquad p(t)=P_n(C(t)).
$$

At any two distinct nonzero parameters the points are independent uniform, by the two-by-two determinant. Use $m$ distinct fixed nonzero parameters with $m$ a sufficiently large polynomial. Run the list procedure independently on these points. The indicators of hits are pairwise independent with a common mean at least $\delta$. Thus the probability of fewer than $\delta m/2$ hits is at most $4/(\delta m)$ by the variance bound.

Construct a nonzero bivariate polynomial $Q(t,Z)$ vanishing on every listed pair, using monomials $t^i Z^j$ with

$$
0\le i\le\lfloor \delta m/8\rfloor,\qquad
0\le j\le\lfloor \delta m/(8D)\rfloor .
$$

For $m>128DL/\delta^2$ there are more monomials than constraints. Solve by linear algebra with a fixed pivot convention. Since $\deg p\le D$, the univariate polynomial $Q(t,p(t))$ has degree at most $\delta m/4$. On the high-hit event it vanishes identically. In particular there are at most $\deg_Z Q$ candidate polynomial roots in $K[t]$, by viewing $Q$ over $K(t)$. All sizes here are polynomial and the field contains enough parameters.

We first need a list for $H_n(x)$ without an advice value or any nondeterministic query. Divide $Q$ by the highest common power of $t$ in its coefficients. The resulting polynomial at $t=0$ is nonzero and vanishes at $p(0)$ on the high-hit event. Its field roots can all be found in deterministic polynomial time. Intersect with the roots of $Z^{2^b}-Z$ by a greatest common divisor using modular squaring, obtaining a square-free product of linear factors. For each basis element $e$ split each factor by the greatest common divisor with

$$
\operatorname{Tr}(e Z)=\sum_{i=0}^{b-1}(e Z)^{2^i}
$$

computed modulo that factor. The resulting bits separate distinct field roots. Indeed for nonzero difference $w$, some multiplier gives trace one on $w$ by the distinguished trace-one element, hence so does some basis multiplier. Thus all remaining nonconstant factors are linear.

Take $m$ large enough that the failure bound is below $1/20$. Applying this Boolean-input list to the accepting-history machine of §1 and checking the listed answers gives $\mathsf{NP}^A=\mathsf{RP}^A$. This uses only verification on reported histories. In the deterministic everywhere-correct case simply use the original list on the Boolean input to obtain $\mathsf{NP}^A=\mathsf P^A$.

## 3. A small circuit for every bit

We next show that $H_n$ has polynomial-size deterministic circuits with oracle gates. The circuits may depend on $n$ and on the fixed oracle. Their descriptions need not be known.

Use a uniform random anchor $a\in K^n$ together with the correct value $P_n(a)$ as advice. Pick a uniform nonzero $r\in K$ and an independent uniform $V$, and set

$$
U=(a-x-r^2V)/r .
$$

For each fixed $x$, the resulting $U,V$ are independent uniform and **independent of $r$**. The restriction therefore has the law used above. Form $Q$ using the same fixed sampling parameters and independent coins. Use no advice value in forming $Q$. Conditional on the curve and the lists, $r$ is still uniform nonzero. Every degree-at-most-$D$ polynomial root other than $p$ can agree with $p(r)$ at at most $D$ choices. Thus except with probability at most

$$
4/(\delta m)+D\deg_Z Q/(|K|-1)
$$

there is exactly one such root satisfying the anchor test $p(r)=P_n(a)$, and it is correct. The error estimate remains valid if the anchor happens to be a sampling point.

For each bit of the value at zero, ask whether a degree-at-most-$D$ polynomial satisfying the identity, anchor test and indicated bit exists. The coefficients constitute a polynomial certificate checked by substitution. By §2 this predicate has a randomized polynomial-time decision procedure with arbitrarily small constant error, or a deterministic one in the deterministic case. Consequently each bit is correct with probability at least $3/4$ for large $n$. Uniform nonzero $r$ can here simply be part of the distribution used to prove circuit existence.

Take a sufficiently large linear number of independent trials and use majority per bit. The exponential tail bound and union bound over all $n2^n$ input-bit pairs allow **one simultaneous fixing** of anchors, their true values, parameters and coins that works everywhere. Each fixed procedure unrolls to a polynomial-size circuit with oracle gates. This proves the circuit assertion. Polynomially many exceptional small sizes can use arbitrary constant-size tables at those lengths.

## 4. Removing the advice

For any fixed polynomial-space decision machine, use a stationary halting convention and times $0\le t\le 2^{p(|x|)}$ with a known polynomial $p$ bounding configuration length and the logarithm of the time bound. The function returning its configuration on input $x$ at binary time $t$ is itself a polynomial-space function of polynomial output length. The padding in §1 and §3 therefore supply polynomial-size oracle circuits for this function. A fixed polynomial upper bound on their size suffices.

On input $x$ guess such a circuit specialized to $x$. Check the initial configuration, the final acceptance condition and, for **all** binary times before the final time, the deterministic single-step equation between successive outputs. Every query to the oracle during such a step is checked with that same oracle. This existential-universal test is exact by induction on time. No guessed circuit can forge an accepting trajectory.

With $\mathsf{NP}^A=\mathsf P^A$ the two quantifiers collapse successively to deterministic polynomial time. With $\mathsf{NP}^A=\mathsf{RP}^A$ the universal check for each candidate circuit admits a bounded-error test by complementing the test for a bad time. Amplify so that the error is less than $2^{-h-3}$ for candidates described in $h$ bits. With probability at least $7/8$ a single random tape works for **all** candidates by a union bound. For this sampled tape the outer existence test is in $\mathsf{NP}^A$ and can again be run with small bounded error. Thus polynomial space is contained in bounded-error polynomial time. The reverse containment follows by counting random tapes in polynomial space. This proves the theorem.

The argument allows arbitrary oracle gates even if that oracle has no efficient algebraic extension. Only the finite table of the universal machine's **outputs** is extended from the Boolean cube.

## 5. One balanced bit

An equivalent average test uses only the bit

$$
L_n(y,w,b')=\langle P_n(y),w\rangle_{\mathbb F_2}\oplus b'
$$

under the uniform distribution on all three arguments, with $w$ a binary vector of field-element length and $b'$ a bit. It is exactly balanced, even for fixed $y,w$. A randomized polynomial-time prediction with success at least $1/2+n^{-c}$ for some fixed $c$ at every sufficiently large length exists exactly when $\mathsf{BPP}^A=\mathsf{PSPACE}^A$.

Here are details of the passage from a bit to a list. Undo the mask $b'$ in the prediction and, for fixed $y$, let $h(w)\in[-1,1]$ be the expected sign of the resulting bit, averaging the mask and coins. For $\epsilon=n^{-c}$ the hypothesis gives

$$
\mathbb E_y\widehat h(P_n(y))\ge2\epsilon,\qquad
\widehat h(v)=\mathbb E_w h(w)(-1)^{v\cdot w}.
$$

At least an $\epsilon$ fraction of $y$ have this coefficient at least $\epsilon$. For a prefix $a$ of $v$, the sum of squared coefficients extending $a$ equals

$$
\mathbb E_{u,u',z} h(u,z)h(u',z)(-1)^{a\cdot(u+u')}
$$

with independent uniform prefixes $u,u'$ of the indicated length and a common uniform suffix $z$. This follows by orthogonality of binary characters. Estimate the expression by independent sampled signs in the two factors. Starting at the empty prefix, extend retained prefixes by both bits and retain estimates at least $3\epsilon^2/4$. Cap the number retained at $\lceil 2/\epsilon^2\rceil$, aborting on overflow. If all errors are at most $\epsilon^2/4$, the cap is respected by Parseval and every coefficient of magnitude at least $\epsilon$ survives. The cap gives a polynomial bound on the number of tests. Sample means of bounded variables with fresh randomness at each test achieve that simultaneous precision with probability at least $3/4$ by the variance bound and a union bound. This is a polynomial-time list with inverse-polynomial average success, so §4 applies. The converse evaluates the bit itself. This elementary character calculation is the heavy Fourier coefficient argument.
