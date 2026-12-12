# A one-prime versus two-prime threshold for entropy continuation

Use one Shannon entropy of affine probabilities $p_i(t)=1/n+s_it$ with rational, distinct, nonzero slopes summing to zero. Start with real logarithms at zero. Ask for a simple counterclockwise loop, or a loop with all winding numbers nonnegative, such that the returned value increment is $-2\pi i/4$ and the derivative increment is zero. Since each probability is affine, this is also the exact request that the whole returned germ differ by the constant $-2\pi i/4$.

With separately unary-encoded rational numerators and denominators the following dichotomy holds for **both** loop rules:

* If each reduced slope denominator has at most one distinct prime divisor, counting successful winding vectors takes deterministic polynomial time.
* If two distinct primes are allowed, decision is NP-complete and counting winding vectors is #P-complete, even with squarefree denominators. The constructed instances have exactly the same solutions for both loop rules.

The probability vector at the base point is exactly uniform. Reading only the value would give a simple cardinality test.

## Arithmetic of the return

Continuation adds $-2\pi i\sum_i w_i p_i(t)$, so the conditions are

$$\sum_i w_i=n/4,\qquad \sum_i w_i s_i=0.$$

Here $w_i$ are nonnegative integers, restricted to zero or one for simple loops. Every zero-one choice is realizable because the roots are distinct and real. Join the selected roots to an upper horizontal bar by narrow disjoint vertical strips, with an extra strip ending at zero on its bottom edge. The boundary of this thickened tree encloses exactly the chosen roots. Nonnegative integer choices use repeated based circuits. These finite certificates give membership in NP and #P.

Partition prime-power denominators by their prime, and use an extra group for integers. Within one group clear denominators by their maximum, since all are powers of the same prime. Dynamic programming over terms counts choices by total winding up to $n/4$ and scaled signed sum. Both ranges are polynomial in unary input size. Each group's unscaled sum must be an integer, since denominators from different groups are coprime. Retain only integer totals and convolve the count tables over groups with the same two indices, now using unscaled totals. Intermediate counts have polynomial bit length. This proves the first assertion.

## Hardness with two primes

Reduce from [exact cover by triples](https://arxiv.org/abs/cs/9809017). Let $m$ be the number of elements and $h$ the number of triples. Add disjoint forced triples until $h$ is even, $3\mid m$, and $3\le m$ with $h\le m$. The source problem already has $3\mid m$, and each new triple introduces three new elements. This preserves the number of covers.

Set $n=12m$ and $L=(10m-3h)/2$. Construct $n$ nonnegative variables and homogeneous equations as follows. Each equation will receive its own prime.

1. Give each triple three occurrence variables $x_1,x_2,x_3$, one per element, with the equation $x_1+n x_2-(n+1)x_3=0$.
2. Give each element a variable $y_j$ and a connector $z_j$. On cyclic indices impose $y_j+n z_{j-1}-(n+1)z_j=0$.
3. Add $L$ pairs $r_j,t_j$ with a separate cycle $r_j+n t_{j-1}-(n+1)t_j=0$.
4. For each element $j$ of incidence degree $d_j$, impose
   $$\sum_{x\text{ incident to }j} x-y_j+(1-d_j)r_j=0.$$

There are $3h+2m+2L=n$ variables. Every equation has coefficient sum zero and every variable occurs in at most two equations. Assign distinct primes $P_e>n^3$ to equations, available in polynomial range by the prime number theorem and obtainable by sieving. If $M$ is the coefficient matrix, set

$$s_i=\sum_e M_{ei}/P_e.$$

Each fraction has polynomially bounded numerator and denominator, with a squarefree denominator involving at most two primes. Slopes sum to zero. They are distinct and nonzero because the coefficient columns are distinct and nonzero. In particular the three occurrences of a triple have different coefficients in its own row, and a connector is identified by its two cyclic rows. After clearing denominators, reduction modulo $P_e$ recovers equality of the coefficients in row $e$ since the possible differences are smaller than $P_e$.

The same argument applied to $\sum_i w_i s_i=0$ recovers every equation on $w$, because nonnegative total winding $n/4$ bounds each absolute row value by $(n+1)n/4$. For entries between $0$ and $n/4$ the equation $a+nb-(n+1)c=0$ forces $a=b=c$ by reduction modulo $n$. Consequently the occurrences of a triple agree, all $y,z$ share one winding $y$, and all reserve variables $r,t$ share one winding. The reserves vanish since $2L>n/4$. Each element then has incident sum $y$. Summing the element equations gives total occurrence winding $my$. Including the $y,z$ variables gives $3my=n/4=3m$, so $y=1$.

The selected triples form an exact cover with no repetitions. Conversely every cover yields exactly one zero-one solution. This proves the counting and decision bounds.

**Context.** [Wojtczak](https://livrepository.liverpool.ac.uk/3052214/) gives strong hardness results for rational subset sum. [Hardness of integer linear feasibility with cyclic support](https://arxiv.org/abs/2611.08304) investigates two-sparse constraints in a different feasibility model. The proposed distinction here concerns the prime support of one rational derivative equation together with a cardinality constraint. No claim of priority is made.
