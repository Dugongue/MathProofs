# An audit of the uniform theorem and an extension to a binary modulus

## Statements and conventions

A witness count means the number of accepted binary strings of a specified polynomial length for a deterministic polynomial-time predicate. Equivalently it is a $\#\mathrm P$ function. For fixed $m\ge2$ use the convention that a nonzero residue recognizes the language in $\mathrm{Mod}_m\mathrm P$. A count taking residues exactly zero and one is stronger as a specification.

Let $I$ be an explicitly based finite-field tensor comparison. The field $k$ is given by a binary prime and a dense monic irreducible polynomial of positive degree, with elements in polynomial-basis coordinates. Charge all vertex dimensions, the lists of tensor positions and the full tables. The ambient group is $G=\prod_i\mathrm{GL}_{n_i}(k)$. Each position uses a named natural space or its dual. Allow additional requirements
$$
\theta(g)=\prod_i\det(g_i)^{e_i}=\delta
$$
with binary integer exponents. A zero right side is impossible. Use the empty list for ordinary comparison and one determinant-one equation per vertex for special-linear comparison. Invalid inputs have no witnesses.

**Audit conclusion.** For each fixed $m\ge2$ the two tensor problems have a witness count equal to zero on negative inputs and one modulo $m$ on positive inputs. The same holds with mixed tensors and the indicated determinant constraints. The result is uniform in the field. In particular a single parity verifier works in all finite characteristics, including two. The original bounded-order statement is sufficient here. Dense tables of variable order also work when full matrix action and the storage of every vertex matrix have polynomial cost.

**Extension.** There is one polynomial witness predicate with both $I$ and an arbitrary binary $m\ge2$ as inputs. Its count $F(I,m)$ satisfies
$$
\begin{aligned}
 I\text{ negative}&\ \Longrightarrow\ F(I,m)=0,\\
 I\text{ positive}&\ \Longrightarrow\ \gcd(F(I,m),m)=1.
\end{aligned}
$$
For any fixed $B$, on inputs of total length $s$ where every prime divisor of $m$ is at most $s^B$, we can also require $F(I,m)\equiv1\pmod m$ on positive inputs. The first conclusion imposes no such size bound. It says the count is nonzero modulo **each** prime divisor requested, simultaneously. It gives no arbitrary-modulus normalization to one. The modulus is supplied to the verifier and the count can depend on it.

## What prevents cancellation

The admissible comparisons $X$ are empty or $gH$, since translating by one success leaves the source stabilizer with all characters set to one. For a prime $\ell$ and a Sylow $\ell$-subgroup $P$ of $G$, label each left coset in $\Omega=G/P$ exactly once. Accept a pair $aP,bP$ if $X\cap bPa^{-1}$ is nonempty. When $X$ is nonempty the allowed targets of each source are the translate of its $H$-orbit. An orbit of length $t$ therefore contributes $t^2$ to the count $N$. Write $|H|=\ell^r u$ with $\ell\nmid u$. The point stabilizers in $H$ are $\ell$-groups, so $t$ is either divisible by $\ell$ or equal to $u$. Consequently
$$
 N=\sum_{\mathcal O}|\mathcal O|^2\equiv
 u\sum_{\mathcal O}|\mathcal O|=u[G:P]\ne0\pmod\ell .
$$
Counting the individual transporters inside the pair would lose the argument. At $\ell=2$ the formula reduces to the parity of the number of points, which is odd.

An independent check uses only the index condition. Count one source and $\ell-1$ ordered targets with repetition, each reachable from the source by some member of $X$. A positive instance contributes $\sum_{\mathcal O}|\mathcal O|^\ell\equiv|\Omega|\pmod\ell$. This works for any subgroup of index prime to $\ell$ with a suitable local test. The length of this witness grows with the value of $\ell$. The pair count avoids that cost and is the one used below.

## Dependency check on the original proof

Three independent issues must be resolved before the orbit identity yields the complexity statement.

1. **Unique presentation.** A sorted list of all monic irreducible factors of the prime cyclotomic polynomial and complete sorted lists of distinct roots at each lifting step give just one auxiliary string in the small-prime construction when those choices are called for. A product check and field-polynomial tests verify the lists. The proof never needs deterministic polynomial-time selection of a primitive root. All unused bits, lengths, and encodings of field elements must be fixed.
2. **Cosets.** In defining characteristic, earlier-column elimination is invariant under right multiplication by the unitriangular group. In cross characteristic, the trace coordinates of a block determine its map, even if the trace of one is zero. Primary-component division, a possible quadratic involution and the allowed block permutations account for exactly the right action. Distinct block images exclude ties. The nonsplit two-dimensional case requires the involution at $q\equiv3\bmod4$. At $q\equiv1\bmod4$ the proof uses the split construction. See the [field and encoding checks](twentythree-fields.md).
3. **Local test.** Set $x'=a^{-1}x,\ y'=b^{-1}y$. In addition to $v x'=y'$ impose $\theta(v)=\delta\theta(a)\theta(b)^{-1}$ on $v\in P$. The defining-characteristic displacement on the next level is additive after all earlier levels are fixed. The cross-characteristic recursion splits the coordinate positions and only handles scalar multipliers at stable singleton positions. Each scalar test uses small successive quotients. The group-list proof needs normality only within the preceding kernel. See the [direct and alternative transporter proofs](twentythree-groups.md). A separate [signed chain argument](twentythree-counting.md) dispenses with the tensor-specific local solver for fixed primes.

Together these supply a polynomial witness for each fixed prime, with bit complexity polynomial in $\log q$. They also work jointly for primes bounded by a fixed polynomial in the input length. A list of $\ell$ roots cannot be used unchanged for an unbounded binary prime. The next argument removes that list for tensors.

## Counting for an arbitrary binary prime

Fix a prime $\ell$ and put $D=\max(\{2\}\cup\{n_i\})$. We construct a count $W_\ell$ that is zero on no instances and nonzero modulo $\ell$ on yes instances, with polynomial cost in the input size and $\log\ell$. Use the preceding construction if $\ell\le D$. Assume $\ell>D$.

If $\ell=\operatorname{char} k$, use the unitriangular construction without enumerating prime-field digits. To prescribe an additive displacement pick a pivot with nonzero image and divide the requested value by that image in the prime field. A binary power of the pivot realizes the correction. The same division corrects earlier generators. All operations are polynomial in the bit length even in large defining characteristic.

Otherwise test $q^j=1\bmod\ell$ for $1\le j\le D$. If no test succeeds then $\ell\nmid|G|$ by the general linear order formula. Take $P=1$ and test pairs directly. If a test succeeds let $d$ be the first successful $j$. For $d=1$ take $L=k$ with no auxiliary choice. For $d>1$ guess one monic irreducible polynomial $f$ of degree $d$ over $k$ with
$$
 T^\ell=1,\qquad T\ne1\quad\text{in } L=k[T]/(f).
$$
Verify by the field-polynomial test and binary powering. The primitive $\ell$th roots form $(\ell-1)/d$ Frobenius orbits of size $d$, so this is the exact number of legal choices. It is a unit modulo $\ell$. Make this choice only once across all vertices. Constructing the polynomial of degree $\ell-1$ is unnecessary.

Write $a_0=v_\ell(q^d-1)$, $h=\ell^{a_0}$ and $C=\{z\in L^\times:z^h=1\}$. In vertex $i$ split off $\lfloor n_i/d\rfloor$ full $d$-blocks, identify each with $L$, let $C$ multiply independently on each, and fix the remainder. The resulting group $P$ is a direct product of copies of $C$. It is Sylow since only exponents $dj$ contribute, and each has valuation $a_0$ as $j<\ell$. There are no block permutations of order $\ell$.

In trace coordinates on each full block, divide by the primary component of the first nonzero coefficient using the Chinese remainder projection exponent for $h$ and $(q^d-1)/h$. This selects the unique coset code without choosing any generator. For a fixed $f$ each pair is represented once. The pair residue $u[G:P]$ is the same for all valid $f$, so adding over the allowed presentations retains a unit.

### Local equations without a generator

Over $L$ the $d$ embedding coordinates of a full block give diagonal multipliers $z,z^q,\ldots,z^{q^{d-1}}$ for the same unknown $z\in C$. The change of basis is invertible by separability and its entries are obtained by field powering. Use inverse multipliers on the dual. The determinant contribution of that block is its norm $z^{1+q+\cdots+q^{d-1}}$. Thus after pulling back by the two coset representatives, matching the zero pattern and removing zero-zero equations, every remaining condition has the form
$$
 \prod_{j=1}^{t} z_j^{E_{ij}}=b_i,\qquad z_j\in C.
$$
Here $t$ is the number of full blocks over all vertices. Reject if any $b_i$ is outside $C$, including zero. The unknowns still parameterize the original $k$-linear block maps. No independent variables have been introduced for the conjugates.

Reduce $E$ over $\mathbb Z/h\mathbb Z$. In the unprocessed rectangle select a nonzero entry of least $\ell$-valuation $j$, interchange rows and columns to place it first, and scale its row by a unit so the pivot is $\ell^j$. It divides every remaining entry, so row and column additions clear its column and row. Repeat on the smaller rectangle. Row operations act on the right sides by the same multiplicative combinations. Invertible column operations just reparameterize $C^t$ by a bijection. All operations are reversible because $C$ has exponent $h$.

A diagonal equation $z^{\ell^j}=b$ is solvable exactly when $b^{\ell^{a_0-j}}=1$ by cyclicity. A zero row requires $b=1$. This is an existence test, so extracting any such root is unnecessary. The matrix dimensions are bounded by the charged table sizes and vertex dimensions. The working ring and the extension field have polynomial bit length. This proves the required bound on $W_\ell$, including when $\ell$ is exponentially large.

## From prime counts to an arbitrary supplied modulus

Guess the **complete sorted prime factorization** of $m$ with positive exponents. Check the product with bounded intermediate lengths, the strict ordering, the exponents at most $\log_2m$, and [primality](https://annals.math.princeton.edu/2004/160-2/p12). This gives one auxiliary transcript. No deterministic factoring algorithm is used. For $\ell^c\Vert m$ compute
$$
 e_\ell=(m/\ell^c)\big((m/\ell^c)^{-1}\bmod\ell^c\big)\pmod m,
 \qquad 0\le e_\ell<m.
$$
Select a prime by its index and one integer less than $e_\ell$, then a witness for $W_\ell$. Use canonical binary widths and zero padding throughout. Thus
$$
 F(I,m)=\sum_{\ell\mid m,\ \ell\ {\rm prime}} e_\ell W_\ell(I)
 \equiv W_\ell(I)\pmod{\ell^c}\quad(\ell^c\Vert m).
$$
This is exactly zero on no instances and is a unit modulo $m$ on yes instances. The full factorization is useful for prime powers. Weighting the prime branches merely by $m/\ell$ gives nondivisibility by $m$ but can leave a common factor with $m$.

For a fixed polynomial bound on the prime divisors replace each $W_\ell$ in the congruence by
$$
 1-(1-W_\ell^{\,\ell-1})^c .
$$
This is one modulo $\ell^c$ on positive inputs by Fermat's theorem and zero on negative inputs. Its constant term is zero. Expand and implement each coefficient times $e_\ell$ by its least nonnegative residue modulo $m$. A term of degree $j$ uses $j$ independent witnesses. The degree $c(\ell-1)$ is polynomial in this case. Since every term uses at least one witness, the integer count still vanishes on no instances. The [two-sided polynomial](twentythree-fields.md) is useful for transcript simulation when one has only a congruence on negative inputs.

The variable-modulus assertion concerns the exact supplied integer. For comparison, [Köbler and Toda, Definition 3.1](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui/Ulmer_Informatik_Berichte/1992/UIB_1992-11.pdf#page=5) use a polynomial-time computable unary prime in their definition of a generalized modular class. We avoid identifying the two formulations. No exact integer gap of one, polynomial-time evaluation of the witness count, or arbitrary binary modulus simulation of negative oracle answers follows here.
