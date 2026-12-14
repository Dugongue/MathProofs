# Exact prime spectra and the asymptotic theory of finite fields with one quartic section predicate

**Research note.** This is a written proof proposal. It has not undergone independent review or formal verification and carries no priority claim.

## Theorem

Expand each finite field by the same binary predicate $P(a,b)$ from *One plane quartic for every Frobenius orbit, including characteristic two* [Q]. It asks whether a particular smooth plane quartic over the one-variable rational function field has a rational point, with the parameter guard in [Q]. Write $K_{p,m}$ for the resulting structure on $\mathbb F_{p^m}$. Every atomic predicate here is computable on finite fields.

For a first-order sentence $\varphi$ in the ring language with $P$, consider three sets of rational primes. As the sentence varies, each row of the table gives **exactly** the indicated class.

| Condition on $p$ | Possible sets of primes |
| --- | --- |
| $K_{p,m}\models\varphi$ for at least one $m\ge1$ | All computably enumerable sets |
| $K_{p,m}\models\varphi$ for infinitely many $m$ | All $\Pi^0_2$ sets |
| $K_{p,m}\models\varphi$ for all sufficiently large $m$ | All $\Sigma^0_2$ sets |

The first row admits a stronger realization. For primes in the desired computably enumerable set the sentence holds for **every sufficiently large extension degree**. For other primes it never holds.

For every fixed prime $p$, there are also exact completeness results for the decision problems with $\varphi$ as input. Truth for some $m$ is $\Sigma^0_1$-complete, truth for infinitely many $m$ is $\Pi^0_2$-complete, and eventual truth is $\Sigma^0_2$-complete, under computable many-one reductions. The same complexities hold when all prime powers are considered together, ordered by field size.

Ax's theorem [A] gives decidability for the common elementary theory of finite fields in the ring language. In the expansion here, even the problem of eventual truth reaches the full second level allowed by direct enumeration of finite structures. The results concern sentences with quantifiers over finite fields. Each quartic query by itself still has the explicit solution of [Q].

## 1. What the geometric predicate provides

By [Q], uniformly in $p,m$,
$$
O(x,y)\quad\Longleftrightarrow\quad x=y\ \lor\ P(x,y)
$$
means $y=x^{p^i}$ for some $i\ge0$. In particular $O(x)=\{y:O(x,y)\}$ is a finite orbit of length at most $m$. Orbits of length $m$ exist, and the singleton orbits define the prime field.

We will use finite domains $D$ cut out inside a single orbit. Two separate issues matter. We need enough definable relations on $D$ to describe a computation, and we must sometimes prevent a fixed short computation from being valid in unbounded extension degrees. The second issue is addressed in Section 4.

The upper bounds throughout are immediate. Satisfaction in $K_{p,m}$ can be decided effectively by finite search. An existential quantifier on $m$ gives the computably enumerable bound. Infinitely many $m$ means $\forall N\,\exists m>N$, and eventual truth is its dual after negation.

## 2. Coding small finite domains

Write $q=p^m$. We give fixed formulas, using field parameters, with the following capabilities for each fixed $p$.

* For every fixed $n\ge p$ and all sufficiently large $m$, a domain $D$ of size $n$ can be chosen. Every prescribed unary or binary relation on $D$, and every relation on $\mathbb F_p\times D$, can then be realized by the formulas, with separate parameters for separate relations.
* The same statement holds as $n\to\infty$ with the particular choice $m=n^6$.

The formulas are uniform, using a ring-language case distinction for $p=2,3$.

### Primes at least five

Let $\chi$ be the quadratic character with $\chi(0)=0$. On a set $S$ of $s$ different field elements any choice of signs for $\chi(v+x)$, $x\in S$, is realizable provided
$$
q/2^s>s\sqrt q+s .
\tag{1}
$$
Indeed, sum $\prod_{x\in S}(1+\epsilon_x\chi(v+x))/2^s$ over $v$, for prescribed signs $\epsilon_x$. The empty term gives $q/2^s$. Every other term uses a squarefree product of distinct linear factors and the multiplicative character bound of Weil [W], giving a total error at most $s\sqrt q$. Removing the at most $s$ zeros of the factors costs at most $s$.

Choose a full orbit of size $m$. Since $p>4$, (1) holds for $s=m$ and large $m$. Select an arbitrary $n$-element subset $D$ of the orbit by the test that $v+x$ is a nonzero square. To prescribe a binary relation, choose $\lambda$ so that $x+\lambda y$ separates all pairs in the relevant product, and apply the same test with a fresh $v$. At most $s^2$ choices of $\lambda$ are excluded for $s$ pairs. Here $s\le n^2$, so all the bounds hold in both regimes. The unary case is immediate.

### Primes two and three

The normal basis theorem [N] supplies an element whose Frobenius orbit is an $\mathbb F_p$-basis of $\mathbb F_q$. Any subset $D$ of this basis can be cut out by
$$
\operatorname{Tr}(c x)=0,
$$
choosing the trace functional to take values zero and one on the selected and unselected elements respectively. The trace pairing is nondegenerate since the trace polynomial is nonzero of degree less than $q$. The test $\operatorname{Tr}(z)=0$ is equivalent to $\exists y\ (y^p-y=z)$ by inclusion and equality of dimensions. Only the fixed exponents two and three are used.

To prescribe a relation on at most $s\le n^2$ tuples, first separate them by a linear form as before. For the resulting set $S$ choose $v$ so that $1/(v+x)$, $x\in S$, are linearly independent over $\mathbb F_p$. This is possible if
$$
q>s+(p^s-1)s .
$$
Indeed each nontrivial prime-field linear combination has distinct possible simple poles with at least one nonzero residue, so its numerator is nonzero of degree at most $s-1$. Avoid its roots and the poles. Both size regimes satisfy the inequality for sufficiently large indices. Now a new trace functional can assign zero or one independently to these reciprocals, giving the required relation by a fixed formula.

These arguments are existence proofs for coding parameters. A sentence simply quantifies over such parameters. In any field, even one too small for arbitrary coding, the formulas still define genuine subsets and relations.

## 3. Testing a finite accepting computation

Given a deterministic machine $M$ on a pair of unary inputs $(p,k)$ with $k\ge0$, one can effectively construct a first-order sentence asserting the existence of a coded finite accepting computation on some $(p,k)$. We detail the restrictions on its length.

Use a one-sided tape and input word $1^p\,0\,1^k\,\#$ followed by blanks. Arrange that the machine first scans the entire input and returns to the first cell before simulating the desired computation. Accepting and rejecting states are halting. Use a domain $D$ from Section 2 for both the time order and the tape order. Require a strict linear order on $D$. Its first and last elements and its immediate successor relation are first-order definable.

Use unary labels for the state at each time and binary relations for the head position and the symbol at each time and cell. Require exactly one state and head position at each time and exactly one symbol at every pair. In the initial row require the displayed word with the indicated separators, the initial state and the head at the first cell. Require a bijection between the prime field, defined by singleton orbits, and the first block of ones. This uses a relation on $\mathbb F_p\times D$. The length of the second block is unconstrained.

For every consecutive pair of times impose the transition table by a finite disjunction over its rules. The rule specifies the new state, the symbol at the old head position, and the new head position via successor, predecessor or equality. Every other cell keeps its symbol. Forbid a move outside the right boundary and use the machine's specified left boundary convention. Require the last state to be accepting, with no halting state earlier. These are finite first-order tests. Each relation just described is replaced by its coding formula with its own existentially quantified parameters.

Consequently a certificate in any finite field gives an actual accepting run. If its domain has size $n$, the run takes exactly $n-1$ steps. Conversely an accepting run fits its own $n$ cells since it starts at the first cell and moves at most one position per step. The preliminary scan ensures the input fits. Section 2 realizes the corresponding certificate for all sufficiently large $m$ at fixed $p,n$, and also at $m=n^6$ for all sufficiently large accepting lengths at a fixed $p$. Determinism and the prohibition of padding ensure that a finite set of accepted inputs at fixed $p$ gives only finitely many possible lengths.

For any computably enumerable set of primes, take a machine accepting exactly the pairs $(p,0)$ with $p$ in that set. This proves the first row and its stronger form.

## 4. Preventing a short certificate from persisting forever

We add a first-order condition on $D$ with two properties.

1. If it holds and $|D|=n$, then $m\le3^n$.
2. For fixed $p$, the domains of Section 2 can satisfy it when $m=n^6$ and $n$ is sufficiently large.

For each Frobenius orbit $C$ require parameters assigning to each $y\in C$ a distinct string of at most three colors indexed by $u\in D$. There is no quantification over strings. Quantify universally over an orbit representative, then existentially over the parameters, and require that every pair of distinct members differs in color at some $u\in D$. A full orbit immediately gives the bound $m\le3^n$.

For $p=2,3$ use the color $\operatorname{Tr}(w y u)$, testing equality of two colors by the trace-zero formula of Section 2. For each fixed distinct $y,y'$ in the orbit, a uniformly random $w$ gives equal strings with probability $p^{-n}$. Indeed the $u\in D$ are linearly independent, multiplication by $y-y'$ is invertible, and the trace pairing is nondegenerate. The union bound over at most $m^2$ pairs is less than one for $m=n^6$ and large $n$.

For $p\ge5$ choose $\lambda$ making the $y+\lambda u$ distinct on $C\times D$, possible since $q>(mn)^2$ for large $n$. Use the binary color given by whether $v+y+\lambda u$ is a nonzero square. For a fixed pair $y\ne y'$, outside at most $2n$ exceptional $v$ the indicator of equal strings is
$$
2^{-n}\prod_{u\in D}
\big(1+\chi((v+y+\lambda u)(v+y'+\lambda u))\big).
$$
All $2n$ linear factors are distinct. Expanding and applying [W] to each nonempty product bounds the collision probability by
$$
2^{-n}+2n/\sqrt q+2n/q .
$$
Multiplying by $m^2$ still gives a quantity less than one when $m=n^6$ and $n$ is large. Thus for each orbit some $v$ works. The quantifiers permit separate choices on separate orbits, proving both properties.

## 5. Exact spectra and completeness

Let $A$ be any $\Pi^0_2$ set of primes, given by
$$
p\in A\quad\Longleftrightarrow\quad
\forall i\ge0\ \exists j\ge0\ R(p,i,j)
$$
for computable $R$. Take a deterministic machine that accepts $(p,k)$ precisely when each $i\le k$ has some such witness. It searches for them successively. Use the certificate of Section 3 **with** the condition of Section 4.

For $p\in A$ all $k$ are accepted and the lengths $n$ are unbounded. All sufficiently large such lengths give certificates in $K_{p,n^6}$, so infinitely many extension degrees work. For $p\notin A$ only finitely many $k$ can be accepted. There are only finitely many possible $n$ and $m\le3^n$ for each, so only finitely many extension degrees work. This proves the second row. Negating sentences proves the third.

For fixed $p$, the same effective construction with a machine index hardwired and the characteristic input ignored reduces an arbitrary $\Pi^0_2$ problem to infinitely-often truth. Section 3 without the length restriction reduces an arbitrary computably enumerable problem to truth in some extension. Negation gives the eventual version. To obtain the same lower bounds over all prime powers jointly, include a fixed-characteristic guard for the existential and infinitely-often problems and then take complements for eventual truth. This proves all the stated completeness results.

## References

* [A] J. Ax, [The elementary theory of finite fields](https://annals.math.princeton.edu/1968/88-2/p04), Annals of Mathematics 88 (1968), 239–271.
* [N] R. Lidl and H. Niederreiter, *Finite Fields*, second edition, Cambridge University Press, 1997, normal basis theorem.
* [Q] *One plane quartic for every Frobenius orbit, including characteristic two*, accompanying note. Only the explicit orbit characterization is used.
* [W] R. Lidl and H. Niederreiter, *Finite Fields*, second edition, Theorem 5.41. The special case used here bounds the sum of the quadratic character of a product of $d$ distinct monic linear factors by $(d-1)\sqrt q$ in absolute value. See also [The Weil bounds](https://www.math.toronto.edu/swastik/courses/rutgers/finitefields-F13/weil.pdf).
