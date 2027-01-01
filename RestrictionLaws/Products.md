# An induced infinite grid of right triangles in one colour

Assume the measurable recurrence assertion in [Partition Regularity of Pythagorean Triples, communicated by James Leng, Theorem 1.1](https://hexagonmath.org/pdf/2612.11841v3). We need its positive lower average, which gives room to remove forbidden shapes.

**Theorem.** In every finite colouring of the positive integers one can choose infinitely many Pythagorean triples $(a_i,b_i,c_i)$ such that all their entries are multiplicatively independent and the following set has one colour. Take all nonempty finite products choosing at most one entry from each row. The only Pythagorean triples in this set, up to interchanging the legs, are
$$
 (u a_i,u b_i,u c_i)
$$
where $u$ is any allowed product omitting row $i$, including the empty product. Thus the entire induced relation is prescribed. At each step any finite list of primes may also be required to divide all three new entries.

## A supply of shapes

Call a subset $S$ of the positive integers multiplicatively thick if it contains some common dilate of every finite set. Suppose $\bigcup_{f\in F}f^{-1}S$ is thick for finite nonempty $F$, where $f^{-1}S=\{x:fx\in S\}$. We show that $S$ contains arbitrarily large common dilates of a triple
$$
 P=(2mn,m^2-n^2,m^2+n^2),\qquad m>n>0,
$$
with the following freedoms. Exclude finitely many ratios $m/n$. Given any finite prime set $D$, also require that each entry has a prime divisor outside $D$ dividing neither other entry. The common multipliers can be required to be divisible by any prescribed integer $M$.

First these exclusions cost density zero among pairs $1\le n<m\le N$. The three forms on a coprime pair have no common prime between any two except possibly two. Write $(m,n)=g(u,v)$ with coprime $u,v$. The fraction with $g>H$ is $O(1/H)$ by summing over divisors. For each fixed $g\le H$ adjoin its prime divisors and two to $D$. Counting exponents shows that the number of integers up to $2N^2$ supported on this finite prime set is bounded by a fixed power of $\log(2N)$ for large $N$. For each such value of one primitive form there are at most $N$ pairs, by fixing $v$. This proves the assertion on letting $H$ increase. A fixed ratio costs at most $N$ pairs.

For each $k$ choose $t_k$ divisible by $M k!$ with $t_k[1,k]$ in the thick union, by applying thickness to the scaled interval of integers. Colour $j\le k$ by some $f\in F$ with $f t_k j\in S$. Pass to a subsequence giving a limiting colouring $c$ of the positive integers. Every finite monochromatic set for $c$ thus has arbitrarily large common dilates in $S$ with multiplier divisible by $M$.

We justify carefully the use of recurrence for this colouring. On $F^{\mathbb Q_{>0}}$ take a limit point along $l\to\infty$ of the configurations $x_l(q)=c(l!q)$, filling nonintegral arguments arbitrarily. Every finite pattern of the limit occurs after clearing denominators in $c$. The same holds throughout its shift orbit closure for $(T_r x)(q)=x(rq)$, by first translating the finite list. This compact space carries an invariant probability by averaging on boxes of exponents $[-k,k]$ of the first $k$ primes and taking a weak limit. Apply the cited assertion to the colour at $1$. The positive lower average survives the exclusions, since each integrand is at most one. Hence an allowed $P$ occurs monochromatically after a rational shift and clearing denominators in $c$. More explicitly the pattern at the three integer arguments occurs at a common rational multiple in $c$ with integral outputs. To keep the multiplier integral, choose the factorial $l!$ large enough to clear the shift itself. This gives the claimed supply.

## Keeping one colour for all products

We recall the short ultrafilter argument. In the compact space of ultrafilters on the multiplicative positive integers use the product
$$
 S\in pq\quad\Longleftrightarrow\quad\{n:n^{-1}S\in q\}\in p .
$$
This is associative by substitution and continuous in the left variable. A minimal nonempty compact left ideal $L$ exists by nested compactness. It contains an idempotent $p$. Indeed in a minimal compact nonempty subsemigroup $K$ of $L$, for $a\in K$ one has $Ka=K$ by minimality, then $\{b\in K:ba=a\}=K$ by the same argument.

Every $S\in p$ satisfies the thickness hypothesis. For each $q\in L$ its principal left ideal $\beta\mathbb N_{>0}\,q$ is $L$, so some $f$ has $f^{-1}S\in q$. A finite subcover gives $F$. For $U=\bigcup_{f\in F} f^{-1}S$ all principal translates $np$ contain $U$. Thus any finite intersection of sets $n^{-1}U$ belongs to $p$, proving thickness.

Take a colour $C\in p$ and put $C^*=\{x\in C:x^{-1}C\in p\}$. Idempotence gives $C^*\in p$ and $x^{-1}C^*\in p$ for each $x\in C^*$, the latter by applying idempotence to $x^{-1}C$. With $W$ the finite old products including $1$, inductively all nonempty ones are in $C^*$. Apply the supply argument to $\bigcap_{u\in W}u^{-1}C^*\in p$ with $D$ containing all old prime divisors.

## No accidental triangles

For each form choose a prime outside $D$ dividing that form alone. On these three primes the valuation matrix of the scaled entries is a positive diagonal matrix $\operatorname{diag}(d_i)$ plus a nonnegative column $(v_i)$ times the all-ones row. Its determinant is $(\prod_i d_i)(1+\sum_i v_i/d_i)>0$. Thus the three new entries are independent modulo the old ones, irrespective of the multiplier.

A proposed equation involving three new products $u_j tP_{i_j}$ cancels the common multiplier $t$. Among the three squared forms the only linear dependence is generated by $P_1^2+P_2^2=P_3^2$, since no two are proportional. If all indices coincide the equation is an old one, and $1$ cannot participate in a positive integral right triangle. With two distinct indices no identity is possible since one occurs just once. With three indices the only identity has equal old factors and the prescribed hypotenuse. Each nonidentity excludes only finitely many ratios by homogeneity, and there are finitely many tests at this stage. If both old and new products occur, the equation is linear in $t^2$ with a nonzero coefficient on the side having only a single term of its kind, so excludes at most one positive multiplier. Choose the shape first and then the multiplier. Induction proves the theorem.
