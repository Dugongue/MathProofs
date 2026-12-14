# A sparse unary quartic predicate with arbitrary computably enumerable prime spectra

**Research note.** This is a written proof proposal. It has not undergone independent review or formal verification and carries no priority claim.

## Main result

For a finite field $K=\mathbb F_q$ of characteristic $p$, expand its ring language by **one unary predicate** $W(x)$. It asks for a rational point over $K(t)$ on the plane quartic of [Q] with the single substitution
$$
a=x,\qquad b=x+1.
$$
The guard is $g(x)g(x+1)\ne0$, where
$$
g(X)=(32X-7)(16X-3)(4X-1)(9X-2)(64X-17).
$$
This guard is equivalent to the one in [Q], including in characteristic two where $g(X)=X$. The predicate is false outside the guard. The quartics on the guard are smooth.

The predicate is empty on every prime field and on every characteristic-zero field. It is also empty on $\mathbb F_{p^m}$ whenever $p\nmid m$. Across all finite fields its density tends to zero as $q\to\infty$.

Nevertheless, as a first-order sentence $\varphi$ in this language varies, its three prime spectra have exactly the following complexities.

| For a prime $p$, the sentence holds in the expansion of $\mathbb F_{p^m}$ for | Possible sets of primes |
| --- | --- |
| Some $m\ge1$ | All computably enumerable sets |
| Infinitely many $m$ | All $\Pi^0_2$ sets |
| All sufficiently large $m$ | All $\Sigma^0_2$ sets |

For each fixed $p$, the corresponding decision problems on sentences are respectively $\Sigma^0_1$-, $\Pi^0_2$- and $\Sigma^0_2$-complete under computable many-one reductions. These complexities persist over all finite fields ordered by size. This gives a unary version of the table in [B]. It does not assert the stronger eventual stabilization for the first row that [B] obtains with two parameters.

## 1. The information in the sparse predicate

By [Q], in characteristic $p$ the test is exactly
$$
W(x)\quad\Longleftrightarrow\quad \exists i\ge0\quad x^{p^i}=x+1.
$$
Indeed the excluded parameters lie in $\mathbb F_p$ and never satisfy this relation. In characteristic zero the section test would require $x=x+1$.

Write $m=d p^e$ with $p\nmid d$, set $K_j=\mathbb F_{p^{d p^j}}$ for $0\le j\le e$, and let $F$ be Frobenius. Then $W$ is the disjoint union for $1\le j\le e$ of
$$
W_j=\{x\in K_j:F^{d p^{j-1}}x-x\in\mathbb F_p^*\}.
$$
To see this, let $x$ have orbit length $l$. If $F^i x=x+1$, then $F^i$ acts with order $p$ on its orbit, so $l=d' p^j$ for $d'\mid d$ and $j\ge1$. Its exponent modulo $l$ generates the unique subgroup of order $p$ in $\mathbb Z/l\mathbb Z$. Another generator is $d p^{j-1}$, giving a nonzero prime-field increment on $x$. Conversely any such increment can be iterated to give increment one. The sets are disjoint since $W_j\subset K_j\setminus K_{j-1}$.

The image of $F^{d p^{j-1}}-1$ on $K_j$ is the kernel of the relative trace to $K_{j-1}$. This follows by inclusion and equality of dimensions since the trace polynomial is nonzero of degree smaller than $|K_j|$. All prime-field elements have relative trace zero. Hence
$$
|W|=(p-1)\sum_{j=1}^{e}p^{d p^{j-1}} .
$$
This gives the emptiness assertions and density zero. In fact for $e\ge1$ one has $p\le m\le\log_2 q$ and $|W|\le pe\sqrt q$.

The key definable set is its additive stabilizer
$$
S=\{c\in K:\forall x\ (W(x)\leftrightarrow W(x+c))\}=K_0 .
$$
Inclusion of $K_0$ follows immediately from the description of the $W_j$. If $c\notin K_0$, choose $j$ with $c\in K_j\setminus K_{j-1}$. When $c\in W_j$, translation by $c$ takes $-c\in W_j$ to zero. Otherwise $F^{d p^{j-1}}c-c$ lies outside $\mathbb F_p$, since it is nonzero. Adding $c$ to any $x\in W_j$ now produces an element of $K_j\setminus K_{j-1}$ whose increment lies outside $\mathbb F_p$. Neither possibility stabilizes $W$.

## 2. Choosing field sizes and coding relations

Fix $p$ and let $n$ grow. Choose $d$ minimal with $p\nmid d$ and $p^d\ge n$. Then $n\le p^d\le p^2 n$ for $n$ large. Choose $e$ minimal with $m=d p^e\ge n^4$. Thus
$$
n^4\le m<pn^4,\qquad n\le |S|\le p^2 n .
\tag{1}
$$
For all sufficiently large $n$ in these fields one can choose an $n$-element subset $D$ of $S$ and realize arbitrary unary and binary relations on $S$ using fixed formulas with field parameters.

Here are the coding estimates. To specify a relation on $s$ tuples, use a linear form separating them. At most $s^2$ values are forbidden for the coefficient in $x+\lambda y$ for pairs. Denote the resulting set of distinct elements by $T$. In the application $s\le |S|^2=O_p(n^2)$.

For odd $p$, the test that $v+z$ is a nonzero square on $z\in T$ realizes every subset provided
$$
q/2^s>s\sqrt q+s .
$$
For prescribed signs $\epsilon_z$, sum $2^{-s}\prod_z(1+\epsilon_z\chi(v+z))$ over $v$, where $\chi$ is the quadratic character extended by zero. The empty term gives $q/2^s$. Weil's bound [W] for squarefree products of distinct linear factors gives total error at most $s\sqrt q$. Discarding zeros costs at most $s$. The inequality holds by (1).

For $p=2$, choose $v$ so that $1/(v+z)$ for $z\in T$ are defined and independent over $\mathbb F_2$. Each nontrivial binary combination is a nonzero rational function by its poles, with numerator of degree less than $s$. Thus $q>s+2^s s$ suffices. Any pattern of zero and one can be assigned on the reciprocals by a trace functional $\operatorname{Tr}(c\,\cdot)$ since the trace pairing is nondegenerate. Here the trace is absolute. The test $\operatorname{Tr}(u)=0$ means $\exists y\ (y^2-y=u)$ by inclusion and dimension. This proves the coding assertion in both cases. The two formulas are combined by the ring test $1+1=0$.

## 3. The input prime and the computation

Use the finite computation test of [B, Section 3]. For clarity, choose the domain $D\subseteq S$ by a coded unary relation. Use it as the time and tape domain with a coded linear order, one state and one head position per time, and one tape symbol per time and cell. The transition table is a finite list of local conditions for consecutive times, with all cells away from the head unchanged. Require the initial word $1^p\,0\,1^k\,\#$ followed by blanks, the initial state and head position, and a first halt in the accepting state at the last time. All labels require only unary or binary relations. The deterministic machine scans the input before running, so a run taking $n-1$ steps fits its own $n$ cells. Conversely every valid certificate of size $n$ gives exactly such a run.

There is a change in how the first input block is checked. We have $S$ but no named prime field. Require a coded relation on $D\times S$ assigning a single value in $S$ to each position of the first, nonempty block. The first value must be one, each successive value its predecessor plus one, and the final value zero, with no earlier zero. This forces the block length to equal $p$. The required values are available because $S$ contains the prime field.

Consequently every actual accepting run of sufficiently large length has a certificate in a field satisfying (1) with $n$ the size of the run. A fixed shorter run can also be realized without imposing (1), by first choosing $S$ large enough for its domain and then taking $e$ sufficiently large for the coding estimates. Conversely no false run can have a certificate, regardless of field size. A machine accepting exactly $(p,0)$ for $p$ in a given computably enumerable set proves the first row.

## 4. A bound on field size certified by short binary strings

For the second row we must prevent a fixed short run from occurring over arbitrarily large fields. We impose a further first-order condition which guarantees
$$
q\le 2^{6n^5}
\tag{2}
$$
and is feasible for all sufficiently large $n$ in (1). Require six binary tests on $y\in K$ indexed by $\mathbf u\in D^5$, with a fixed finite list of field parameters, such that every two different $y,y'$ differ in some test at some index. This is a first-order injectivity requirement into strings of length $6n^5$, giving (2). We now specify the tests and prove feasibility.

Separate the tuples by a linear form $L$ over $K$, since fewer than $n^{10}$ proper hyperplanes need be avoided in coefficient space. Write $T=L(D^5)$, of size $s=n^5$.

### Odd characteristic

For each test choose parameters $\lambda\ne0,v$ and use the nonzero-square status of
$$
v+y+\lambda L(\mathbf u).
$$
Fix $y\ne y'$. A uniform $\lambda\in K^*$ makes the $2s$ shifts in the two strings distinct except with probability at most $s^2/(q-1)$, by checking pairs of elements of $T$. Conditional on distinct shifts, for a uniform $v$ the collision probability is at most
$$
2^{-s}+2s/\sqrt q+2s/q.
$$
Indeed outside the at most $2s$ zeros the collision indicator is
$$
2^{-s}\prod_{z\in T}
\big(1+\chi((v+y+\lambda z)(v+y'+\lambda z))\big).
$$
The bound follows by expansion and [W]. Under (1) the total collision probability for this fixed pair in a single test is $O_p(n^{10}/\sqrt q)$ since $n^5$ eventually exceeds $\log_2 q$. Choose six independent tests. The union bound over fewer than $q^2$ pairs is $O_p(n^{60}/q)$, less than one for large $n$. This proves existence of parameters working for every pair.

### Characteristic two

Use the bit
$$
\operatorname{Tr}\big(wy/(v+L(\mathbf u))\big)
$$
and require all denominators to be nonzero. Let $h=\lfloor m/2\rfloor$. Since $h\le n^5$, choose $h$ elements of $T$. There is a $v$ avoiding the $s$ poles such that the $h$ chosen reciprocals are independent. As in Section 2, at most $s+2^h h<q$ choices are excluded. For fixed $y\ne y'$ and uniform $w$, the probability of identical bits at all these $h$ indices is $2^{-h}$ by nondegeneracy of trace and invertibility of multiplication by $y-y'$. Six independent choices of $w$ therefore give a union bound $q^2 2^{-6h}<1$ for large $m$. This proves feasibility of (2) also in characteristic two.

## 5. The two higher spectra

For any computable relation $R(p,i,j)$ take a machine accepting $(p,k)$ exactly when each $i\le k$ has some $j$ with $R(p,i,j)$. Impose Sections 3 and 4 simultaneously. If $\forall i\,\exists j\,R(p,i,j)$, there are accepting lengths tending to infinity, giving fields with unbounded extension degrees by (1). Otherwise there are only finitely many possible $k$ and hence finitely many accepting lengths by determinism and the exact halt requirement. Now (2) bounds the field sizes. This proves the second row, and negation proves the third.

All constructions are effective. Satisfaction in each individual finite structure is computable by iterating Frobenius, which gives the matching upper bounds by enumeration and the quantifier patterns for infinite and eventual occurrence. For fixed $p$, hardwire a decision-problem input in the machine and ignore the prime input. The same reductions prove the three completeness statements. For the versions over all finite fields, restrict to one characteristic by a ring formula for the first two problems and use negation for eventual truth.

## References

* [A] J. Ax, [The elementary theory of finite fields](https://annals.math.princeton.edu/1968/88-2/p04), Annals of Mathematics 88 (1968), 239–271. This gives the decidable common theory in the unexpanded ring language.
* [B] *Exact prime spectra and the asymptotic theory of finite fields with one quartic section predicate*, accompanying note.
* [Q] *One plane quartic for every Frobenius orbit, including characteristic two*, accompanying note.
* [W] R. Lidl and H. Niederreiter, *Finite Fields*, second edition, Cambridge University Press, 1997, Theorem 5.41. We use the quadratic character bound $(d-1)\sqrt q$ for a product of $d$ distinct monic linear factors.
