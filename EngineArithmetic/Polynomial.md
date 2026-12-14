# Diagonal polynomial equations and periodic observations

For the class below, the number of solutions at an exact Frobenius depth is an effectively ultimately periodic function. This gives a finite procedure for existence, exact finite counts and infinitude. Conversely, every ultimately periodic set is a finite union of depth sets of three-term equations over $\mathbb F_2$, even without congruence filters.

## The questions

Fix a prime $p$, nonzero coefficients $C_i\in\mathbb F_p[t]$ and positive exponents $n_i$ for $1\le i\le r$, with $r\ge3$. Write $b_i$ for the part of $n_i$ prime to $p$. Require

$$
(r-2)\sum_{i=1}^r\frac1{b_i}<1.
$$

Count ordered polynomial tuples $X$ with $\sum_i F_i=0$ for $F_i=C_iX_i^{n_i}$. Impose the following conditions.

* At most $z$ coordinates vanish, where $0\le z\le r-3$. On the support $I$ of size $m$, the terms have common gcd one and at least one is nonconstant.
* Write $F_i=G_i^{p^h}$ with $h\ge0$ as large as possible. This depth exists since some degree is positive. Put $w=m-2$ and denote by $D_jf$ the coefficient of $u^j$ in $f(t+u)$. Require the square minor with rows $j=0,\ldots,w$ and columns $(D_jG_i)_j$ for all but one index of $I$ to be nonzero.

The omitted column is arbitrary. The columns sum to zero by injectivity of Frobenius, so these minors agree up to sign. The rank condition excludes every nonempty proper vanishing subsum. For $m=3$ it is automatic. Indeed the three terms are pairwise coprime since they sum to zero. If the minor vanished then $G_1 G'_2=G_2 G'_1$ after relabeling. Coprimality forces $G_i\mid G'_i$ for $i=1,2$, hence both derivatives vanish. The sum gives $G'_3=0$ too. This would make all three $p$th powers, contradicting maximality. Thus the three-term result covers all primitive nonconstant term tuples in the indicated exponent range.

For larger support the rank condition matters. In characteristic two the four polynomials $1,t,t^4,1+t+t^4$ have depth zero and no vanishing proper subsum, yet the row of order two vanishes. They are allowed as coefficients with $X_i=1$ and $n_i=9$, but this tuple is outside our rank condition.

**Source and scope.** In [Alpöge and collaborators' arithmetic release, part 11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz), project 12 states a four-term number-field bound for $N\ge7$, $N\ne8$, off pairwise cancellations. The proof file for the statement leads through module M20912 to M08018. In the latter, the proof of w502001 first treats all nonzero coordinates and then isolates the possible missing coordinate. The no-cancellation condition forces the other three terms to survive. We keep the exact support throughout the reduction and count each support separately. Here four active coordinates with a common exponent require its prime-to-$p$ part to exceed eight, and the minor test is stronger than exclusion of pairs. The argument below proves its own estimates independently of the number-field claims.

## Exact descent by one step

Fix the support. A current term is constrained to have the form $CY^n$. To take one $p$th root, let $d=\gcd(p,n)$. At an irreducible $P$ with $v_P(C)=e$, solve

$$
p k=e+n j,\qquad j\ge0.
$$

If $d\nmid e$ the next state is impossible. Otherwise take the least solution $j_0$ modulo $p/d$, in the range $0\le j_0<p/d$, and put $k_0=(e+n j_0)/p$. Then the new exponent is $n'=n/d$, and the new coefficient $C'$ has the same leading scalar as $C$ and multiplicities $k_0$. Primes with $e=0$ keep multiplicity zero. Put $A=\prod_P P^{j_0}$ with monic primes. We have

$$
(C')^p=CA^n,\qquad (C'Z^{n'})^p=C(AZ^{p/d})^n.
$$

Conversely, if $CY^n$ is a $p$th power, each multiplicity of $Y$ is $j_0$ plus a nonnegative multiple of $p/d$. Thus $Y=AZ^{p/d}$ uniquely, including the scalar, since Frobenius acts identically on $\mathbb F_p$. This proves a bijection on **variables**, preserving the sum-zero equation and primitivity. A tuple with nonzero minor at a reached state has exact original depth equal to the number of steps, because another common descent would make row one vanish.

The transition is deterministic on each supported list of coefficients and exponents. Each multiplicity stays bounded by the larger of its initial value and the initial exponent since

$$
k_0\le\frac{e+n(p-1)}p\le\max(e,n).
$$

No prime is added, and exponents can only decrease. Hence the list ends or repeats. One pass through the initial segment and one cycle suffice. The state reached at depth $h$ represents a singleton or a progression of depths. Intersecting with a prescribed residue class uses ordinary linear congruences.

## A finite degree bound for each state

Use $C_i,n_i$ now for the current data. Set $G_i=C_iY_i^{n_i}$, $c_i=\deg C_i$, $D=\max_i\deg G_i$, $J=w(w+1)/2$, and

$$
R=\sum_{i\in I}\sum_P\deg(P)\min(w,v_P(C_i)).
$$

Let $W$ be a nonzero minor as above. Omitting a column of degree $D$ gives

$$
\deg W\le\sum_{i\in I}\deg G_i-D-J
$$

by expansion of the determinant. At every prime $P$ we may choose a different omission, namely a column with valuation zero by primitivity. For $v_P(f)=v$, each summand contributing to $D_j f$ retains at least $\max(0,v-j)$ copies of $P$ by expanding $f(t+u)$ as a product. Consequently

$$
v_P(W)\ge\sum_{i\in I}\max(0,v_P(G_i)-w).
$$

Combining the two estimates, and charging at most $w$ per unit of multiplicity of each $Y_i$, gives

$$
D+J\le\sum_{i,P}\deg(P)\min(w,v_P(G_i))
\le R+w\sum_i\deg Y_i
\le R+w\sum_i\frac{D-c_i}{n_i}.
$$

Every current $n_i$ is a multiple of the original $b_i$. Therefore the denominator in the following integer bound is positive.

$$
D\le L=\left\lfloor\frac{R-J-w\sum_i c_i/n_i}{1-w\sum_i 1/n_i}\right\rfloor,
\qquad
\deg Y_i\le B_i=\left\lfloor\frac{L-c_i}{n_i}\right\rfloor.
$$

A negative $B_i$ excludes the state. Otherwise enumerate the $\prod_i(p^{B_i+1}-1)$ possible nonzero variable tuples, testing the sum, gcd and minor. This counts exactly the original tuples on the given support at **each** represented depth. Finite summation over supports proves effective ultimate periodicity of the count. A positive count on a progression gives infinitely many distinct tuples by uniqueness of depth. In the remaining case summing the singleton counts gives the exact total.

## Which depth sets can occur?

**Realization theorem.** Finite unions of the sets of depths realized by these equations are exactly the ultimately periodic subsets of $\mathbb N$.

Only the converse remains. Work in characteristic two with coefficients $1,t^e,(1+t)^e$ for $e=2^a$ and common exponent $n$. At any reached state the exponents are a common $N\ge5$ in the constructions below, and the two nonconstant coefficients have the same positive multiplicity $k$. The degree estimate gives

$$
D\le\left\lfloor\frac{N-2k}{N-3}\right\rfloor.
$$

For $k\ge2$ this is less than one. For $k=1$ it is one, so all three reduced variables equal one. Their terms $1,t,1+t$ do give a primitive solution with nonzero minor.

* For a ray $a+T\mathbb N$, $T\ge3$, take $n=2^T-1$. The multiplicity at step $h$ is the least positive $k$ such that $2^h k=e+n j$ for some $j\ge0$, by the exact descent. Hence $k=1$ precisely when $h\ge a$ and $2^{h-a}\equiv1\pmod n$. The order is exactly $T$ since $0<2^j-1<n$ for $0<j<T$.
* For the singleton $\{a\}$ take $n=5\cdot2^{a+1}$. Up to depth $a$, the data are $k=2^{a-h}$ and $N=5\cdot2^{a+1-h}$. At depth $a$ a further descent is impossible since $k=1$ and $N$ is even.

Both constructions give exactly one solution at each indicated depth. Any ultimately periodic set decomposes into finitely many singletons and rays, taking a multiple of the period at least three. This proves the assertion without residue filters.

**Consequence for observation budgets.** Consider finite binary observations and finitely many possible answers, where every observed bit and every answer's acceptability at a common hidden depth depends on Boolean combinations of these depth sets. Use a cutoff beyond all singletons and progression starts and the least common multiple of the positive periods, or one if absent. The game on the prefix and one period has exactly the same feasible budgets. Indeed, each depth gives identical bits and acceptable answers to its representative, so every tree works in both directions. Under an additional restriction on the hidden depth, retain precisely the representatives attained by allowed depths.

Conversely, label $s\ge1$ worlds of any finite binary observation game by residues modulo a multiple $T$ of $s$ with $T\ge3$, assigning every residue its remainder modulo $s$. Represent each question's yes set and each answer's acceptability set by unions of the corresponding rays of period $T$. Preserve each **whole** question's price. The resulting game at a common hidden depth has the same trees and costs, since the residue map onto worlds is surjective. This applies when a union is priced as one observation. Charging separately for each constituent equation defines a different game. The hidden-depth interpretation is separate from querying whether an individual equation has a solution at *any* depth.

## Executable contract

Use the following object with the polynomial adapter. Lists of polynomial coefficients are in ascending order with entries in $[0,p-1]$ and a nonzero final entry.

~~~json
{"kind":"polynomial","p":2,"coeff":[[1],[0,1],[1,1]],"exp":[5,5,5],"ask":"infinite"}
~~~

Here $h$ runs through multiples of four, with one solution at each. This follows from the ray proof using the order of two modulo five. Changing all three exponents to ten leaves one solution in total. The optional fields are `ask` (default `exists`, alternative `infinite`), `zeros` (default zero) and `residue` (default `[0,1]`, giving the allowed depth remainder and positive modulus). The output lists support indices starting at zero and `depths` pairs of start and step, with zero step for a singleton. Each record includes degree bounds, a hexadecimal count per depth and, for a positive count, one list of reduced terms. The total is hexadecimal or `infinite`.

The implementation groups primes of equal multiplicity without factoring them. For monic $f$ let $g=\gcd(f,f')$, $w_0=f/g$. Each prime with multiplicity $e$ prime to $p$ occurs once in $w_0$, because irreducible polynomials over a finite field are separable. Others occur only in $g$. At iteration $i$ starting at one, put $v=\gcd(w_0,g)$. Output $w_0/v$ with multiplicity $i$, omitting units, and replace $(w_0,g)$ by $(v,g/v)$. Each surviving prime of $w_0$ loses one copy from $g$ until its original multiplicity is reached. Once $w_0=1$, the remaining $g$ is a $p$th power. Continue with its $p$th root, multiplying all subsequent multiplicities by $p$.

The search groups equal terms and joins two halves by opposite sums. Each represented nonzero term has exactly $\gcd(n_i,p-1)$ variable preimages, since their ratios are precisely the constant $n_i$th roots of unity. This accounts for multiplicity in the count. Verification replays the entire computation. Recognition certifies termination with unbounded resources. The reported box count precedes the join and excludes transition, polynomial and bit costs.

These are written proofs. The accompanying checks compare 1,029 three-term equations over $\mathbb F_2$ against direct bit arithmetic for original term degrees at most twelve, and test 48 singleton or ray constructions. They also include a four-term instance using Hasse order two in characteristic two.
