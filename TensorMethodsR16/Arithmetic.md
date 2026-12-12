# A uniform jump in periodicity complexity for graph strips

For a strip built by repeating one fixed tile $n$ times between finite caps, write $r_D(n)$ for minimum diagonal rank with entries in $D$. For integer entries use ordinary rational rank. Ask whether there are $p>0,N,c$ with

$$
r_D(n+p)=r_D(n)+c\qquad(n\ge N).
$$

**Theorem.** The property holds effectively for every strip over any finite field. It is $\Sigma^0_2$-hard over **every infinite field**, using the same reduction independent of characteristic. It is $\Sigma^0_2$-complete over any fixed infinite field with decidable polynomial feasibility, including the real and algebraically closed cases with fixed characteristic. Over the integers it is $\Sigma^0_3$-complete.

All lower bounds use graphs of maximum degree five, girth at least eight and uniformly bounded bandwidth. For each reduction only the initial cap needs to vary. The [finite-field theorem and the characteristic-zero simulation](../TensorMethodsR15/Arithmetic.md) supply the starting point. The obstacle in positive characteristic is that repeated addition cannot count unboundedly.

## One clock for all infinite fields

Take the same fixed counter program that emits a one-step pulse on an increase of a tentative least witness for $\exists j\,\forall k\,P(e,j,k)$. This gives finitely many pulses if the predicate is true and infinitely many with growing gaps otherwise. Initialize the input counter from zero by $e$ increments in the variable cap. All counters start at zero before this initialization.

For a computation of $T$ steps, including initialization and any padding, choose $a\ne0$ in the field. Pass $a$ unchanged through the bags. Begin a clock at $h_0=1$ and impose

$$
h_{j+1}=a h_j,\qquad (h_{j+1}-1)v_j=1
$$

at every step. This requires $a^i\ne1$ for $1\le i\le T$. Such $a$ exists in every infinite field because finitely many nonzero polynomials have only finitely many roots. This works even in an algebraic closure of a finite field, where each nonzero element has finite order.

Represent counter value $k$ by $x=a^k$. Increment by multiplication by $a$, decrement via $ax'=x$, and detect zero by $x=1$. Since no counter exceeds $T$, the clock certifies all zero tests. In a conditional instruction with active bit $b$ and zero and decrement bits $z,w$, use

$$
z+w=b,\quad bz=z,\quad bw=w,\quad
z(x-1)=0,\quad u(x-1)=w,\quad (1-w)u=0.
$$

Impose $t^2=t$ on each bit. The two guard equations $bz=z,bw=w$ rule out two active branches on an inactive instruction in characteristic two. With $b=1$ exactly one branch is chosen. From a one-hot initial state, summing incoming branch bits then preserves the one-hot property by induction. A counter update with active increment bit $i$ and decrement bit $d$ can be expressed as

$$
(1-d+ad)x'=(1-i+ai)x.
$$

Only one of these two bits can be active. Every gate equation is local to one step.

Use the [strip compilation](../TensorMethodsR14/Arithmetic.md) to read whether the terminal pulse is zero. If that last test fails, the same single rank-one correction on the two nonanchor test indices attains a gap of one. Thus the minimum rank is an affine function plus the pulse bit, with identical values across all infinite fields. Eventual affine periodicity is equivalent to finitely many pulses. This proves hardness. The upper bound when polynomial feasibility is decidable follows by deciding each rank threshold using a factorization and testing the displayed quantifiers. For algebraically closed fields see [effective quantifier elimination](https://www.sciencedirect.com/science/article/pii/0304397583900026).

## The integer upper bound

For fixed $n,t$ the predicate $r_{\mathbb Z}(n)\le t$ is computably enumerable by searching diagonals. For fixed $p,N,c$ the required equality for all $n\ge N$ is equivalent to both implications between

$$
r_{\mathbb Z}(n+p)\le t+c,\qquad r_{\mathbb Z}(n)\le t
$$

for all integers $t$ and all such $n$. Each implication says that every witness on one side has a witness on the other, a universal-existential condition. Prepending the existential choice of parameters gives the $\Sigma^0_3$ upper bound.

## The integer lower bound

Here is a direct reduction from a general predicate $\exists j\,\forall k\,\exists l\,P(e,j,k,l)$. At stage $s$, for every $j\le s$ compute the longest prefix of $k<s$ for which witnesses $l\le s$ have been found. Treat a strict increase as an event at $j$. There are infinitely many events at $j$ exactly when its universal-existential condition holds.

Construct a computably enumerable set $A_e$ with movable markers. Introduce one new marker of index $s$ at each stage. For every event at $j$, enumerate the current locations of all existing markers of indices at least $j$ into $A_e$ and relocate those markers. Use fresh distinct locations greater than $s$ and every previously used location. At the end of the stage enumerate all unmarked numbers at most $s$. A number omitted forever is precisely a final location of a marker that eventually stops moving. If some $j$ has infinitely many events, at most $j$ markers can stabilize. Otherwise every marker stabilizes, since only finitely many lower indices affect it. Thus $A_e$ is cofinite exactly in the yes case.

Let $K_e$ contain every nonsquare and the squares $j^2$ with $j\in A_e$. Apply the [integer strip theorem](../TensorMethodsR14/Arithmetic.md) uniformly to the computably enumerable relation $(e,n)$ with $n\in K_e$. One fixed Diophantine circuit handles both parameters. Carry $e$ through the strip on an additional equality wire, initializing it by repeated addition of the selector bit in the prefix so the all-zero fallback remains valid. The resulting integer rank sequence is affine plus the indicator of the complement of $K_e$. This indicator is eventually periodic exactly when it is eventually zero, since it is supported on squares. This proves $\Sigma^0_3$-hardness.

The finite checks test the guard equations against every available clock base over fields of sizes 3, 5, 11 and 32, with the binary extension defined by $T^5+T^2+1$. The largest supported horizons are respectively 1, 3, 9 and 30. The clock argument uses a fresh admissible base for each length, without requiring one field element of infinite order. The proposed transfer concerns the exact complexity of rank periodicity on these strips. No priority claim is made.
