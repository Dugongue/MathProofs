# Restricted IPS lower bounds for the two sums with extension variables

We address [Grochow and Pitassi, Open Question 8.2](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=44). Write the variables as two lists $z_1,\ldots,z_n$ and $w_1,\ldots,w_n$ and two extra variables $u,v$. The displayed question ends the Boolean list at $x_n$. Read literally, it has the solution $w_1=\beta$, all other list entries zero, $u=0$ and $v=\beta$, so no IPS refutation exists. We take the intended inconsistent version, imposing Boolean axioms on both lists. The equations are

$$
\sum z_i-u,\quad \sum w_i-v,\quad u+v-\beta,\qquad
z_i^2-z_i,\quad w_i^2-w_i .
$$

Assume characteristic zero or $p\ge2n+1$, and $\beta\notin\{0,\ldots,2n\}$ in the field $K$. Denote the first three placeholders by $L$ and the two Boolean lists by $Y,W$. An IPS certificate vanishes at zero placeholders and is identically one after substituting the equations. No linearity in placeholders is required.

**Theorem.** For all sufficiently large $n$, in characteristic zero or when $\beta$ lies in the prime field, the following conclusions hold with **arbitrary degrees**.

1. Every certificate has exponentially many distinct supports on the pairs $(z_i,Y_i)$ alone. Even the following expansion needs exponentially many subsets $S$.
   $$
   \sum_{S\subseteq[n]} f_S\left(\sum z_i,\sum Y_i,(z_i,Y_i)_{i\in S},w,W,u,v,L\right).
   $$
   Here the sums are formal inputs, and each $f_S$ is in the intersection of the ideals $(z_i,Y_i)$ for $i\in S$. Thus each local pair must occur in every monomial of the corresponding expression. Dependence on the displayed global sums is free. The same holds for the second list by interchanging the two blocks.
2. In a sum of arbitrary polynomials of the displayed inputs **without** the occurrence condition, some term must involve more than $\lfloor(n-2)/5\rfloor$ local pairs. In particular a depth-three powering expression, a linear combination of powers of affine linear forms, needs exponentially many terms if its collection of forms with powers and coefficients is closed under permuting the $n$ pairs. This restriction concerns symmetry of the expression. Symmetry of the output alone is weaker.
3. Consider a sum of products where each factor depends on at most $b$ local pairs besides the displayed global and auxiliary inputs, and each local pair occurs in at most $b$ factors per product. If every factor involving local pairs vanishes when those pairs are all zero with global inputs kept formal, the number of products is $\exp(\Omega_b(n))$ for fixed $b$. Global factors may be unrestricted.

For $\beta$ outside the prime field in characteristic $p$, parts 1 and 2 hold when the local weighted degree of each summand is less than $p$, giving $z_i$ weight one and $Y_i$ weight two and counting the global and auxiliary inputs as weight zero. In part 3 impose the same bound on the sum of local weighted degrees of the factors in each product. For the powering assertion in this case the bound applies when each power has local weighted degree below $p$ after collecting the common coefficients. An unrestricted extension of the sparse lower bound to arbitrary $\beta$ would be false, as shown below.

For comparison, [Forbes, Shpilka, Tzameret and Wigderson, Theorem 1.12](https://www.ias.edu/sites/default/files/FoShTzWi21.pdf#page=11) give small proofs of the single-sum principle in other circuit models. Our bounds concern the restrictions above and do not settle general powering circuits.

## 1. A functional with two prescribed moments

For $2\le N\le n$ put $P_j=\sum_{i=1}^N z_i^j$ and $d=\lfloor(N-2)/5\rfloor$. On the variety

$$
P_1=P_2=\beta
\tag{1}
$$

over an algebraic closure, consider symmetric averages of polynomials in at most $d$ variables, of degree less than $p$ if $\beta$ lies outside the prime field in positive characteristic. We construct a linear functional on their span giving one on the constant one and zero on averages of such polynomials vanishing on the Boolean cube.

For a list $\lambda=(a_1,\ldots,a_l)$ of positive exponents with $l\le d$ let

$$
M_\lambda=\sum_{i_1,\ldots,i_l\ {\rm distinct}}z_{i_1}^{a_1}\cdots z_{i_l}^{a_l},\qquad M_\varnothing=1 .
$$

Order is immaterial. These span the averages since $N!$ is invertible. Prescribe

$$
\mathcal L(M_\lambda)=(\beta)_l=\beta(\beta-1)\cdots(\beta-l+1),\qquad (\beta)_0=1 .
\tag{2}
$$

Each monomial average gets the same value as the average of its squarefree reduction, with normalization by $(N)_l$. This proves the cube assertion by uniqueness of multilinear representatives once consistency on (1) is proved.

Call 1 and 2 exceptional, together in characteristic $p$ with $p^j,2p^j$ for $j\ge1$. Every exceptional exponent $a$ under consideration has $P_a=\beta$ on (1), by Frobenius or the degree restriction. Remove it using

$$
M_{(a,\lambda)}=\beta M_\lambda-\sum_{i=1}^l M_{(a_1,\ldots,a_i+a,\ldots,a_l)} .
$$

This lowers length, never raises total degree, and respects (2) since $(\beta)_{l+1}=(\beta-l)(\beta)_l$.

We prove independence for the multisets without exceptional exponents. On a block of five variables with sum and sum of squares zero, each nonexceptional power sum is nonzero as a function. Strip off powers of the characteristic by Frobenius, leaving an exponent $h\ge3$ nonzero in the field. The first three entries can be freely specified and the last two obtained by solving a quadratic. Choose the first three so that the three rows given by the functions $1,t,t^{h-1}$ on these entries are independent. This is possible by linear independence over the infinite algebraic closure. The point is smooth for the two constraints, and the differential of the power sum of exponent $h$ is independent of their differentials. This proves nonvanishing. Distinct nonexceptional powers are independent by scaling.

Given a relation take the largest length $l>0$ appearing. Place $l$ such disjoint blocks in the list, with two more entries having sum and sum of squares both $\beta$ and the rest zero. On each block subtract the value obtained by setting that block to zero, applying all $l$ difference operators. Only terms using each block once survive. For each multiset of length $l$ the result sums all assignments of its exponents to blocks, with a power sum on each block. The products are independent for ordered lists by independence in each block. Each repeated coefficient is a product of multiplicity factorials, nonzero since $l\le N$. Distinct multisets have disjoint lists. All top-length coefficients must vanish. The constant is independent since (1) is nonempty. This establishes the functional.

## 2. Application to a certificate

Keep any $N$ of the $z$ variables and set the rest to zero with their Boolean placeholders. Set $w=W=0$, $u=\beta$, $v=0$ and $L=0$. On (1) these choices give the right substitutions for the three linear equations. Compare $Y_i=z_i^2-z_i$ with $Y_i=0$ on the remaining variables. The two global inputs are $(\beta,0)$ in both cases, yet the two evaluations of the certificate differ by one.

Suppose every surviving summand used at most $d$ local pairs. Freezing the global inputs as above, each individual difference is a polynomial in at most $d$ variables vanishing on the cube and respecting the degree condition when needed. Average the identity over permutations of the $N$ variables and apply §1. This gives $1=0$, a contradiction. With $N=n$ we obtain the local bound of part 2.

For the powering assertion each affine form has a pair of scalar coefficients at each index. If all but $d$ agree, the form is a linear combination of the two global sums, the exceptions and auxiliary inputs. Hence some form must have largest coefficient class of size less than $n-d$. Its permutation orbit has exponential size. Indeed a union of coefficient classes has size between $d$ and $n-d$ by taking a single such class or accumulating classes of size less than $d$ until reaching $d$. Its images include all subsets of that size. This proves the assertion in the stated degree range, applying the local degree condition to the powers after the common coefficients are collected.

For part 1 choose $N=\lfloor n/2\rfloor$ surviving indices uniformly at random. Every choice must leave some entire $S$ of size larger than $d=\lfloor(N-2)/5\rfloor$, because losing a single local index annihilates its summand. A fixed such set survives with probability at most $2^{-d-1}$. Thus at least $2^{d+1}$ such subsets occur. Grouping ordinary monomials by the exact pairs they use gives the sparsity assertion.

For part 3 instead retain each index independently with probability one half. With probability at least one half at least $\lfloor n/2\rfloor$ remain. For such a restriction some surviving product must originally have used more than $\lfloor(\lfloor n/2\rfloor-2)/5\rfloor$ local pairs. In each such product greedily select factors with pairwise disjoint nonempty local sets until maximal. If there are $s$ selected, their union has size at most $bs$, so at most $b^2s$ factors with local variables meet the union. These cover all local indices by maximality, hence the product uses at most $b^3s$ distinct indices. Thus $s=\Omega_b(n)$. The product can survive only if every selected set retains an index. This has probability at most $(1-2^{-b})^s$ by independence. The union bound proves part 3.

## 3. Scope in positive characteristic

The local degree restriction for the sparse case still permits a proof. Write $T=\sum z_i+\sum w_i$. Interpolate the inverse of $T-\beta$ on bits by its multilinear representative $Q(z,w)$. Use $Q$ times the sum of the three linear placeholders, then correct the difference $1-Q(T-\beta)$ with the Boolean placeholders. Each monomial needs at most one reduction since multiplying a squarefree monomial by a variable creates at most one square. Thus local weighted degree in either list is at most $n+1$, below $p$.

When $\beta^p\ne\beta$, however, a short sparse identity is available at high degree. Write $A$ for the sum of the three linear placeholders and $B_i$ for the Boolean placeholder of a variable $t_i$ in the combined list. A certificate is

$$
\frac{\displaystyle\sum_i B_i\sum_{j=0}^{p-2}t_i^j-(A^p-A)}
{\beta^p-\beta}.
$$

Indeed the first sum becomes $T^p-T$, and $A$ becomes $T-\beta$. The expansion has $O(np)$ monomials by Frobenius. For instance one may take odd primes $p$, $n=(p-1)/2$ and $\beta$ outside the prime field in its quadratic extension. This explains why the restriction on exponents matters.

The same certificate has a symmetric powering expression of size polynomial in $n,p$. For $0\le j\le p-2$, the coefficient of $s$ in $(t_i+sB_i)^{j+1}$ is $(j+1)t_i^jB_i$. Recover it from $j+2$ distinct values of $s$ by interpolation and divide by $j+1$. Using identical choices for every $i$ preserves permutation symmetry. The two remaining powers of $A$ are already invariant. Thus even symmetry of the powering expression permits short proofs in this example, outside the stated degree range.
