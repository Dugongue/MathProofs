# Exact degrees and restricted certificates for three Grochow–Pitassi questions

The size lower bound below counts monomial occurrences in the literal, expanded, Hilbert-like certificate. Polynomial Calculus degree is the maximum degree of any proof line. Nullstellensatz degree is the maximum total degree of a coefficient times its axiom. These measures are distinct. [Grochow and Pitassi, Questions 7.3, 7.7 and 8.2](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf)

## Open Question 8.2 and split subset sum

Set $m=2n$, $n\ge1$. Work in characteristic zero or characteristic greater than $m$, with $\beta\notin\{0,\ldots,m\}$ in the field. Give all $m$ variables $x_i$ their Boolean axioms. The remaining equations are
$$
S_1-u=0,\qquad S_2-v=0,\qquad u+v-\beta=0,
$$
where $S_1,S_2$ sum the first and second halves. This is the intended Boolean split subset-sum system of Q8.2. The printed list ends its Boolean axioms at index $n$. With only those axioms the equations are satisfiable: set the first half and $u$ to zero, set $v=eta$, and set one second-half variable to $eta$ with the rest zero. The theorem uses all $2n$ Boolean axioms. [Question 8.2](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=44) · [Forbes, Shpilka, Tzameret and Wigderson, reciprocal method](https://theoryofcomputing.org/articles/v017a010/)

**Theorem.** The system has exact ordinary PC degree $n+1$ and exact Nullstellensatz total-product degree $2n+1$. Every sparse Hilbert-like IPS certificate has at least $2^n$ monomials. There are polynomial-size Hilbert-like circuit IPS certificates.

Eliminating $u,v$ by substituting $S_1,S_2$ preserves degree in both proof models. In PC, a substitution of a linear form for a multiplied variable is implemented by the same linear combination of legal variable multiplications. In the reverse direction derive $f=S_1+S_2-\beta$ by adding the three displayed linear axioms. In a Nullstellensatz identity the same replacement does not increase product degree. Thus the degree claims reduce to one equation $f=0$ with the Boolean axioms.

**PC lower bound.** Work modulo Boolean axioms with squarefree normal forms. Let $U,D$ be up and down incidence maps on squarefree monomials, adding or deleting one index respectively. On homogeneous degree $k$ one has $[D,U]=(m-2k)I$ by cancellation of the terms that exchange two indices. If $k<n$, the map $U$ is injective. Indeed, for $0\ne h$ with $Uh=0$, let $j$ be the least positive integer with $D^jh=0$. The commutation identity gives
$$
U D^j h=-j(m-2k+j-1)D^{j-1}h .
$$
Both integer factors are nonzero in the coefficient field, since $1\le j\le k+1$ and the second factor lies between $1$ and $m$. This is a contradiction. Consequently multiplication by $f$ in the Boolean quotient raises the degree of any nonzero polynomial of degree less than $n$ by exactly one.

In a degree-$n$ derivation every line in the Boolean quotient belongs to
$$
\{f h: \deg h\le n-1\}.
$$
The axioms do. Linear combinations preserve membership. For a legal variable multiplication the original operand has degree at most $n-1$. Its normal form has degree at most that much. If it is nonzero and equals $fh$, the up-map bound forces $\deg h\le n-2$, so multiplication on the $h$ side preserves membership. The displayed space cannot contain $1$, again by degree raising. This proves the lower bound.

**PC upper bound.** For any $k$ disjoint pairs of indices use $h_k=\prod_{i=1}^k(x_{a_i}-x_{b_i})$. Multiplication by the sum of the two variables of a pair acts as the identity on its difference modulo Booleans. For $k=n$ this gives $fh_n=(n-\beta)h_n$ modulo Booleans, producing $h_n=0$ in degree $n+1$. Descend. Suppose the assertion holds for every choice of $k+1$ pairs. For fixed $h_k$, each two unused indices $a,b$ gives the proved equation $h_k(x_a-x_b)=0$. Taking the corresponding linear combinations in $fh_k=0$ gives
$$
h_k[(m-2k)x_a+k-\beta]=0
$$
for one unused $a$. Multiply by $x_a$ and reduce $x_a^2=x_a$. This gives $(m-k-\beta)h_kx_a=0$. Both $m-k-\beta$ and $k-\beta$ are units, which yields $h_k=0$. These steps use degree at most $k+2\le n+1$. The step to $h_0=1$ finishes. All Boolean reductions can be performed in PC at degree at most the line's original degree by subtracting monomial multiples of Boolean axioms.

**Nullstellensatz degree and sparse size.** On Boolean points the coefficient of $f$ in a Hilbert-like certificate for the one-sum system equals $1/(S-\beta)$, where $S=S_1+S_2$. Its unique squarefree representative has, at every support of size $k$, the coefficient
$$
\sum_{j=0}^k(-1)^{k-j}\binom{k}{j}\frac1{j-\beta}
=\frac{(-1)^k k!}{\prod_{j=0}^k(j-\beta)}.
$$
The identity follows by partial fractions or induction on finite differences. It is nonzero for each $k\le m$. Hence the coefficient has degree at least $m$ and its product with $f$ has degree at least $m+1$. The upper bound comes from reducing $(S-\beta)g(S)-1$ by Boolean equations, where $g$ is its degree-at-most-$m$ interpolation of the reciprocal. Those reductions use products of degree at most $m+1$.

For the sparse lower bound on the original split system specialize the first half and $u$ to zero and $v$ to $\beta$. The first and third linear axioms disappear. Restrict the surviving coefficient of $S_2-\beta$ to the Boolean cube of the last $n$ variables. The same finite differences show that its squarefree representative has all $2^n$ monomials. Neither this specialization nor Boolean multilinearization can increase monomial count.

**Short circuits.** With $e_k$ the elementary symmetric polynomial and $B_i=x_i^2-x_i$, one has
$$
(S-k)e_k=(k+1)e_{k+1}+\sum_i B_i e_{k-1}(x_{\ne i}).
$$
This follows by splitting the products into membership and nonmembership of $i$ in the monomial. Take the Boolean term to be zero for $k=0$. With shared elementary-symmetric circuits, telescope this recurrence to express $\prod_{j=0}^m(S-j)$ as a Hilbert-like combination of the Boolean axioms. The interpolation relation $(S-\beta)g(S)-1=\lambda\prod_{j=0}^m(S-j)$ gives the polynomial-size circuit certificate. In the original system replace $f$ by the sum of its three displayed linear axioms. In fact the upper bound has a polynomial-size depth-three sum–product–sum formula. In the telescoping combination, the Boolean coefficient for $B_i$ is a linear combination over $k$ of $e_{k-1}(x_{\ne i})\prod_{j=k+1}^m(S-j)$. Compute each $e_{k-1}$ as a linear combination of $m$ evaluations of $\prod_{r\ne i}(1+t x_r)$ at distinct scalars. The factors in each product and the final placeholder are affine linear. The reciprocal interpolation formula gives the same form for the coefficient of the linear axiom. Thus each summand is one product of affine linear forms. The sparse and degree claims therefore coexist with a short depth-three refutation. The exact ordinary PC degree of the unsplit symmetric instance is due to Impagliazzo, Pudlák and Sgall, as recorded in Forbes–Shpilka–Tzameret–Wigderson, footnote 10. Together with the linear elimination it gives the numerical PC bound here. The argument above includes a direct proof and gives the restricted IPS comparison for the split formulation.

## Question 7.7 and regularity of homogeneous syzygies

Let $F_i$ be the axioms of a Boolean unsatisfiable system, including all $n\ge1$ Boolean polynomials. Exclude a unit input axiom, which gives a trivial degree-zero refutation. In $R=k[h,x_1,\ldots,x_n]$ let $I=(F_i^{\rm hom})$ denote the ideal generated by the individually homogenized axioms of degrees $d_i$. Let $e$ be the largest nonzero degree of $R/I$, let $D$ be the ordinary Nullstellensatz total-product degree, and let $M=\ker(\bigoplus_i R(-d_i)\to I)$. Then
$$
D=\min\{j:h^j\in I\},\qquad D-1\le e\le D+n-1,\qquad
\operatorname{reg}M=\max\{e+2,\max_i d_i\}.
$$
This is a quantitative connection for the graded zero-certificate module associated with the actual homogenized list. It gives a degree bound, with no circuit-size lower bound implied by growing regularity. [General Question 7.7](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=41)

The quotient has finite length. At $h\ne0$ the affine system is inconsistent, since Boolean solutions over the algebraic closure are Boolean points. At $h=0$, each $x_i^2=0$. Homogenizing an identity to its common total-product degree and dehomogenizing any homogeneous representation of $h^j$ give the first equality. The class of $h^{D-1}$ is nonzero. Also, modulo the Boolean forms $x_i^2-hx_i$, all monomials reduce to $h^a x_S$ with $x_S$ squarefree. In degree at least $D+n$ the power of $h$ is at least $D$. This proves both inequalities.

For a minimal homogeneous generator list of $I$, the graded free resolution of $R/I$ and its tail for the first syzygies give regularity $e+2$ for that syzygy module. Specifically $\operatorname{reg}(R/I)=e$ for a finite-length quotient, and the top-degree socle class supplies a summand shifted by $e+n+1$ in homological degree $n+1\ge2$. Thus the maximum shift minus homological degree is attained in the tail starting at homological degree two. Choose a minimal homogeneous sublist of the supplied generators using a basis modulo the homogeneous maximal ideal. Each omitted generator is a homogeneous combination of that sublist. Subtracting that combination in the domain identifies the full syzygy module with the minimal one plus one $R(-d_i)$ for each redundant entry. Minimal generator degrees are at most $e+1$, since $I$ contains every form of degree $e+1$. This proves the formula.

For example, contradictory unit clauses on one variable and Boolean axioms on $n-1$ other variables have a constant-size circuit IPS certificate, while $\operatorname{reg}M=n+1$. Adding redundant clauses involving the other variables can make every variable occur without changing the homogenized ideal. In this example $h=x_1=0$ in the quotient and the remaining variables square to zero.

## Question 7.3 and the polynomial-projection ordering

For the standard canonical Hilbert-like certificate $C$ of Grochow–Pitassi, $C^2$ is also a general IPS certificate. It retains both substitution identities. Every projection of a square is a square. A nonzero polynomial homogeneous of total placeholder degree one cannot be a square in a polynomial ring over a field. Thus no such canonical certificate family is a least degree under polynomial projections among all general IPS certificates. The comparison is with unrestricted certificates, as allowed by the question's literal wording. Comparisons solely inside Hilbert-like IPS and circuit reductions ask different questions. [Open Question 7.3](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=40)

There is also a nonexistence result for the related least-degree question in General Question 7.4. Take any minimally unsatisfiable CNF family with $\Omega(n)$ clauses and $n^{O(1)}$ total variables and axioms, indexed so that all sufficiently large members have these bounds. For example one may use an implication chain with opposing endpoint units. Every certificate depends on each clause placeholder, since dropping a clause otherwise gives a certificate for a satisfiable system, verified by evaluating at a satisfying Boolean assignment. Fix a polynomial-degree canonical family $E_m$ for the same formulas. If a least degree existed among polynomially bounded certificates, choose a representative $C_n$ of degree at most $n^a$.

For an integer $B$ put $D_m=E_m^{m^B}$, which is again a polynomial-degree certificate family. A projection from $D_m$ to $C_n$ needs $m^{O(1)}$ available variables to account for the $\Omega(n)$ essential clause placeholders. Thus there is a constant $\delta>0$, independent of $B$, such that $m\ge n^\delta$ for all large $n$ in any successful projection. The resulting nonconstant polynomial must be a perfect $m^B$th power, hence has degree at least $m^B$. Choose $B>a/\delta$. The projection is impossible for large $n$. Therefore this certificate coset has no least polynomial-projection degree. No assertion about minimal elements is needed. [General Question 7.4](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=41)

These are informal proofs. The literature behind Boolean reciprocal lower bounds, standard graded regularity, and the original certificate family is credited above.
