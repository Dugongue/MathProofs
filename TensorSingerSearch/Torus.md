# Independent diagonal parameters in one tensor mode

**Research draft.** Fix $k=\mathbb F_q$. Let $E=\mathbb F_{q^n}$ in explicit coordinates. For matrix pencils $T,B:k^n\to M_n(k)$ seek invertible triples over $k$ with
$$
                      P T(x)Q^{-1}=B(fx).
                      \tag{1}
$$
Only the label map $f$ is constrained. Supply a source basis $(v_i)_{i=1}^n$ and a target basis $(v'_i)_{i=1}^n$ of the extended label spaces over $E$ on which the $q$-power Frobenius acts by the same permutation $\pi$. Require $f(v_i)=\alpha_i v'_i$ for unknown $\alpha_i\in E^\times$. One may include a polynomial list of further constraints $\alpha^a=c$ for integer vectors $a$ of polynomial bit length and $c\in E^\times$, where $\alpha^a=\prod_i\alpha_i^{a_i}$. Always include
$$
                     \alpha_{\pi(i)}=\alpha_i^q .
                     \tag{2}
$$
These equations are necessary and sufficient for the resulting map to commute with Frobenius and hence descend to $k$.

One cycle gives a Singer torus. The identity permutation gives independent ground-field scalings. Mixed cycle lengths are allowed when each divides $n$. This formulation also includes cosets inside these diagonal groups specified by monomial equations.

**Theorem.** On the simultaneous source class of [the two-copy construction](Blowup.md), constrained decision and exact counting take $q^{O_q(\sqrt n)}$ deterministic bit operations and polynomial working space. Neither needs discrete logarithms or integer factorization. All $L$ solutions can be streamed exactly once with additional time
$$
                    (q^{n/2}+L)\operatorname{poly}_q(n)
$$
and polynomial workspace. If $L$ is bounded by a fixed polynomial, listing takes $q^{O_q(\sqrt n)}$ time as well.

**Total mean bound.** There is a deterministic algorithm that lists exactly on every input in polynomial working space. For a uniform source its mean bit time is $q^{O_q(\sqrt n)}$, even with the maximum over source presentations, targets, supplied bases and allowed constraints inside the expectation. We fix polynomial input size bounds throughout. This algorithm does not produce a torus constraint for an unmarked input.

## 1. From independent scalings to word equations

Write $T_i=T(v_i)$, $B_i=B(v'_i)$ after extension. Use the lifted generators
$$
               X_{abi}=E_{ab}\otimes T_i,\qquad
               Y_{abi}=E_{ab}\otimes B_i
               \quad(1\le a,b\le2)
$$
with $E_{ab}$ the two by two matrix units. Equation (1) gives
$$
 \widetilde P X_{abi}\widetilde Q^{-1}=\alpha_i Y_{abi},
 \qquad \widetilde P=I_2\otimes P,\qquad \widetilde Q=I_2\otimes Q.
 \tag{3}
$$

Apply the [determinant and adjugate method](Singer.md) with the sparse anchor from [the two-copy proof](Blowup.md). Give every variable at label $i$ the weight $\varepsilon_i\in\mathbb Z^n$, the $i$th standard basis vector. A variable may collect different block positions of the same label. Use separate variables for different labels. The weight of a monomial is the sum of its variable weights with multiplicities.

Take a selected nonzero source determinant coefficient of weight $b_0$. For the selected adjugate coefficient matrices of weights $a_j$, divide by this determinant coefficient to form $U_j$. Use **the same selected monomials** at the target to form $U'_j$, rejecting if the denominator is zero. The span of the $U_j$ contains an invertible matrix and the family $X_{abi}U_j$ generates the full doubled matrix algebra. The two-copy construction supplies these properties.

Substitution of the scaled target variables multiplies each monomial by its character. The determinant ratio cancels in the normalized adjugate formula, so (3) implies
$$
 \widetilde P (X_{abi} U_j)\widetilde P^{-1}
      =\alpha^{\varepsilon_i+a_j-b_0}Y_{abi}U'_j.
      \tag{4}
$$
Build a word basis from the source generators in (4). Each word has weight the sum of its generator weights. Require that the same unscaled target words form a basis. Suppose word $j$ of weight $u_j$ times a generator of weight $e$ has coefficient $c_{jh}$ at word $h$ and the target coefficient is $d_{jh}$. Require identical zero patterns and, at every nonzero position, impose
$$
                      \alpha^{u_j+e-u_h}=c_{jh}/d_{jh}.
                      \tag{5}
$$
These equations suffice for (4). The weighted correspondence of word bases is a unital matrix algebra isomorphism and is therefore inner.

To pass from (4) to (3), rescale $Y_{abi}$ by $\alpha_i$ and $U'_j$ by $\alpha^{a_j-b_0}$. Choose an invertible $U$ in the span of the $U_j$ and form $U'$ by the same linear combination on the rescaled target side. Let $X_*$ be the invertible source anchor and take the corresponding target combination $Y'_*$. Then $X_*U$ is conjugate to $Y'_*U'$, so $U'$ is invertible and $\widetilde Q=U'\widetilde P U^{-1}$ gives (3) for all generators.

Both lifted maps commute with every $D\otimes I_n$ for $D\in M_2(E)$. Indeed multiplying $X_{abi}$ on the left by $D\otimes I_n$ gives a linear combination with unchanged label. Comparing the equations gives $[\widetilde P,D\otimes I_n]X_{abi}=0$ for all generators, hence commutation by taking their invertible combination. The right action similarly gives commutation for $\widetilde Q$. Thus both maps have repeated block form.

The solution space in the lifted pair is a line. Dividing by one invertible solution gives equations $R X_{abi}=X_{abi} S$. For the formal source combination $X(z)$ defining the adjugates, we have $S X(z)^{-1}=X(z)^{-1}R$ over the rational function field, since its determinant is nonzero. Clear the determinant and compare coefficients to obtain $S U_j=U_j R$. Thus $R$ commutes with the full algebra in (4), so $R,S$ are matching scalars. By (2) the undoubled equations in rational coordinates are over $k$. Elimination over $k$ therefore gives a solution line with every nonzero pair invertible. Each distinct $\alpha$ yields a distinct $f$ and exactly $q-1$ triples.

## 2. Diagonalization without factorization

Put $N=q^n-1$. Form the integer exponent matrix of (2), (5) and the additional constraints and reduce modulo $N$. Row additions correspond to multiplying an equation by a power of another, including its right side. Column additions correspond to invertible monomial changes of variables. Row or column swaps and multiplication by units are also allowed. Keep track of the inverse substitutions modulo $N$. No logarithm of a field element is needed. The trivial case $N=1$ can be tested directly.

Here is a polynomial bit time diagonalization. Move a nonzero entry $a$ into the pivot position. Multiply its row by a unit making the pivot $d=\gcd(a,N)$. To find the unit, put $M=N/d$. Remove from $N$ all prime powers supported on primes of $M$ by repeatedly dividing by the gcd with $M$ until the gcd is one. Call the remainder $R$. Solve
$$
           u\equiv(a/d)^{-1}\pmod M,\qquad u\equiv1\pmod R.
$$
These conditions give a unit with $ua=d$ modulo $N$.

If some other entry $b$ of the pivot column is not divisible by $d$, use a two-row Bézout matrix with determinant one to replace $(d,b)$ by $(\gcd(d,b),0)$. Do likewise for the pivot row using columns. Each such operation reduces the pivot by a factor at least two. Once all entries of that row and column are divisible by $d$, clear them away from the pivot by subtraction. Continue on the remaining rectangle. This gives independent equations
$$
                         y_i^{d_i}=c_i,\qquad d_i\mid N.
$$
Each zero row must have right side one. Treat each free variable as $d_i=N,c_i=1$. All reductions and stored substitutions have polynomial bit size.

The cyclic group $E^\times$ supplies a solution precisely when each $c_i^{N/d_i}=1$. In that case the number of solutions for the complete triple is
$$
                         (q-1)\prod_i d_i .
$$
For listing, apply the deterministic root procedure of [the Singer proof, §5](Singer.md) to each independent equation. Store one root and a generator of the corresponding kernel per coordinate, then stream their Cartesian product and undo the substitutions. Solve the rational linear system once per resulting parameter tuple.

When $0<L$ is polynomially bounded, so is each $d_i$. The polynomials $Z^{d_i}-c_i$ are then small, squarefree and completely split. To list their roots directly, let $p$ be the characteristic and let $b$ run over a prime-field basis of $E$. Split the current factors by gcd with
$$
                 \operatorname{Tr}_{E/\mathbb F_p}(bZ)-a
                 \qquad (a\in\mathbb F_p),
$$
interpreting the trace as a sum of Frobenius powers reduced modulo the factor. The trace pairing separates every two distinct roots. Indeed the trace polynomial is nonzero of degree less than $|E|$ and multiplication by a nonzero difference permutes the field. This produces all roots in deterministic polynomial time for these degrees. The count test chooses the short procedure whenever the specified output bound holds. $\square$

## 3. Exact completion and averaging

For the mean algorithm use the short procedure when the source test accepts and $L\le(q-1)^2$. Complete by the following elementary enumeration in every other case.

Equation (2) admits at most $q^n$ assignments. On each cycle of length $m$ choose the first value from the nonzero elements fixed by $q^m$-Frobenius, a space before deleting zero of dimension $m$ over $k$, obtained by elimination. Fill the rest of the cycle successively. Test the remaining constraints directly. For a surviving map $f$, solve the linear equations
$$
                       P T(x)=B(fx)Q
$$
on rational coordinates. Define
$$
  \mathcal E(T)=\{(R,S)\in M_n(k)^2: R T(x)=T(x)S\ \text{for all } x\}.
$$
If an invertible pair exists, dividing by it identifies the whole linear solution space with $\mathcal E(T)$. Discard a map if the dimensions differ. Otherwise enumerate the solution space and retain exactly the invertible pairs. This takes polynomial space and at most $q^n|\mathcal E(T)|\operatorname{poly}_q(n)$ bit operations on every input.

We give the averaging details since the completion bound depends on the source. For an $n$-square rational matrix let $a$ be $n$ minus its largest geometric eigenspace dimension. There are at most $q^{1+2na}$ such matrices of defect $a$. If $a<n/2$ the eigenvalue of largest eigenspace lies in $k$ by Frobenius, so factor the difference from the scalar matrix through dimension $a$. Otherwise the bound is trivial.

For a pair $R,S$ of maximum defect $a>0$, the linear condition $RX=XS$ on one matrix has codimension at least $an$. For instance, if the maximum occurs at $R$, triangularize $S$ over an algebraic closure and solve for columns in succession, with at most $n-a$ free dimensions per column. Transpose for the other case. The rank of the equations is unchanged by scalar extension. The $n$ basis slices are independent, and unequal scalar pairs require the zero pencil. Hence
$$
  \mathbb E\big(|\mathcal E(T)|-q\big)
     \le q^{2-n^3}
        +\sum_{a=1}^n (a+1)^2 q^{2+4na-an^2}
     =q^{-\Omega_q(n^2)}.
$$

When $T$ is nonzero, at most $(q-1)^2$ ordinary automorphisms have all three matrices scalar. Any set of more than $(q-1)^2$ transporters gives a nonscalar automorphism by division by one of them. The probability of such an automorphism is $q^{-\Omega_q(n^2)}$ by the [three-factor defect estimate, §2](../ExactAverageTensorSearch/ExactAverage.md). The zero source also has negligible probability. By [the two-copy proof](Blowup.md) and [the simultaneous source estimate, §1](Singer.md), all tests accept simultaneously outside a set of probability $q^{-3n+O_q(1)}$. Thus a completion in any presentation requires an invariant exceptional event $\mathcal B$ of probability at most $q^{-3n+O_q(1)}$.

The cardinality $|\mathcal E(T)|$ is invariant under the original basis changes. The completion charge before polynomial factors is bounded in expectation by
$$
 q^n\mathbb E\big[1_{\mathcal B}|\mathcal E(T)|\big]
 \le q^n\big(q\Pr(\mathcal B)+\mathbb E(|\mathcal E(T)|-q)\big)
 \le q^{-2n+O_q(1)} .
$$
All bounds hold with the indicated maxima inside the expectation, proving the total mean claim. $\square$
