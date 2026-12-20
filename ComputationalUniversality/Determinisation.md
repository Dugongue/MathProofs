# Determinisability of unrestricted rational weighted automata in polynomial space

**Theorem.** Given a weighted word automaton over $\mathbb Q$ with binary coefficients, deciding whether it has an equivalent deterministic weighted automaton belongs to PSPACE. There is no ambiguity restriction. The same upper bound holds over any fixed number field in a fixed rational basis.

[Bell and Smertnig](https://arxiv.org/abs/2209.02260) established decidability over number fields by computing the linear hull. [Jecker, Mazowiecki and Purser](https://arxiv.org/abs/2310.02204) proved PSPACE bounds for determinisation and unambiguisation with polynomial ambiguity. The unrestricted rational result for both problems is due to [Guttenberg, Lhote, Shirmohammadi and Worrell, December 2026](https://arxiv.org/abs/2612.22120). Here we give a direct proof for determinisation alone, avoiding the general Burnside theorem for matrix semigroup quotients. Section 5 also allows symbolic weights given by circuits. The proof uses the linear hull for an existence argument only. A single exterior product detects an infinite orbit, and a symmetric power bounds the length needed to witness it. This is a decision bound, with no corresponding space claim for printing an equivalent machine.

## 1. Residual lines

Write the series as $S(w)=\alpha M_w\beta$, with $M_w$ the ordered product of letter matrices. Use a basis of the span of the columns $M_v\beta$, obtained by closing under left multiplication by letters. Restrict the matrices, row and final vector to this space in the natural coordinates. This takes polynomial time by rational linear algebra. Basis columns can be taken from words shorter than the original dimension, by successive span growth, so entries and change-of-basis minors have polynomial bit length. The same holds over a fixed number field by expansion in rational coordinates. The zero-dimensional case is trivial. Let $n\ge1$ be the remaining dimension.

The row $x_u=\alpha M_u$ now represents the residual $v\mapsto S(uv)$ faithfully, since the test columns span. A deterministic machine with a single initial weight and at most one outgoing transition per letter per state has only finitely many nonzero residual lines. The accumulated prefix weight only rescales the continuation at a state. Conversely, for finitely many such lines choose one representative per line. On a letter, express the updated representative as a scalar times the next representative, putting the scalar on the transition. Omit zero transitions, use the initial scalar of $\alpha$, and evaluate representatives against $\beta$ for final weights. This realizes the series, with the zero series handled separately.

## 2. A uniform period and a single repeated word

Let $K$ be the field of degree $d$ over $\mathbb Q$, and set
$$
                       T=(2d^2n^4)! .
$$
For any matrix $A$ of size at most $n$ and row $x$ of matching size,
$$
 \{KxA^j:j\ge0\}\text{ is finite}
 \quad\Longleftrightarrow\quad
 (xA^n)\wedge(xA^{n+T})=0. \tag{1}
$$
After $n$ steps the action is invertible on the stable image. Thus the reverse implication follows by iteration, including the zero case. In the forward direction a nonzero $xA^n$ is an eigenvector of a positive power. Over an algebraic closure this is a sum of eigenvectors of $A$ with nonzero eigenvalues whose ratios are roots of unity. Indeed taking a positive power preserves the sizes of nonzero Jordan blocks in characteristic zero. Any such ratio has degree at most $dn^2$ over $\mathbb Q$ by adjoining the two eigenvalues. Its order $m$ therefore satisfies $\varphi(m)\le dn^2$ by the cyclotomic degree formula. Since $\varphi(m)^2\ge m/2$ by multiplying the prime-power formulas, $m$ divides $T$. This proves (1).

**Pumping claim.** Infinitely many reachable lines imply that (1) fails for some $x=x_u$ and $A=M_v$.

Suppose instead every such orbit is finite. Take the smallest finite union of $K$-linear subspaces covering the reachable rows, using Noetherianity and closure under intersections. In each irredundant component the reachable rows cannot be covered by finitely many proper subspaces, or we could shrink the cover. Every letter carries every component into a component, by minimality applied to inverse images and the finite-union property over an infinite field. Choose one target for each such edge.

If infinitely many lines occur, the largest component dimension $s$ is at least two. Consider just edges carrying an $s$-dimensional component isomorphically to another. At each vertex every loop acts projectively with order dividing $T$. Indeed by (1) and invertibility its $T$th power fixes each reachable line there. Its eigenspaces over $K$ form a finite cover of the reachable rows there, so it is scalar.

The projective loops at a vertex form a finite group. They form a group since inverses are powers. For finiteness represent each isomorphism by conjugation between the endomorphism spaces in chosen bases, then expand over $\mathbb Q$. This action on loops is faithful modulo scalars. Choose an odd prime $p$ avoiding denominators for these finitely many edge matrices and inverses. Reduction modulo $p$ is injective on the loop group. Otherwise the kernel contains a matrix of prime order $\ell$, written $1+p^k B$ with $k\ge1$ and some entry of $B$ a unit at $p$. By binomial expansion its $\ell$th power minus identity has minimum entry valuation $k$ if $\ell\ne p$ and $k+1$ otherwise, impossible.

Within a strongly connected component, appending a fixed return path therefore shows that only finitely many projective path maps connect each pair of vertices. Passing along the finite acyclic graph of strongly connected components gives the same for all isomorphism paths. Track a word from a chosen component containing $\alpha$ to a component of dimension $s$. After its last edge outside these isomorphisms, the row lies in one of finitely many edge images of dimension less than $s$. If there was no such edge start with the initial line. The remaining isomorphisms thus place all such endpoints in finitely many proper subspaces. Rows tracked to other components can only meet the chosen component in proper intersections. This contradicts minimality and proves the claim.

## 3. Compressing the search

By (1) and the claim, failure of determinisability is equivalent to
$$
              (x_u M_v^n)\wedge(x_u M_v^{n+T})\ne0
              \quad\text{for some }u,v. \tag{2}
$$
Each coordinate is homogeneous of degree two in $x_u$ and degree $D=2n+T$ in the $n^2$ entries of $M_v$. One may restrict to
$$
               |u|<\binom{n+1}{2},\qquad
               |v|<\binom{n^2+D-1}{n^2-1}.
$$
Indeed degree-$k$ monomials in $b$ entries evolve linearly under any linear update of the entries. From a fixed start their span stabilizes by word length strictly below $\binom{b+k-1}{b-1}$ since one plateau implies invariance. Apply this first to $x_u$ starting at $\alpha$ with $v$ fixed, then to $M_v$ starting at identity with the shortened $u$ fixed. In each pass a nonzero linear functional on the orbit stays nonzero somewhere in the spanning set. Crucially the second dimension is at most $(D+1)^{n^2}$, with polynomial binary length even though $T$ can be exponentially large.

## 4. Exact verification in small space

Use an integral basis of the fixed number field and clear denominators by nonzero integer scalings of $\alpha$ and each letter matrix. This preserves (2) by homogeneity. Multiplication now uses fixed integral structure constants. If $H\ge2$ bounds the absolute input coordinates after clearing, each coordinate of a product of $q$ input factors is bounded by $(C n H)^q$ for a fixed integer $C\ge2$ depending only on the multiplication table. This follows by induction from the sum over the inner matrix index and the fixed bilinear coordinate formulas, increasing $C$ to include the final two-term subtraction. Hence each integer coordinate in (2) has absolute value below $2^B$ for a computable $B$ of polynomial binary length. For instance use
$$
 B=2+(2+2U+DV)\lceil\log_2(CnH)\rceil
$$
with $U,V$ the two displayed length bounds.

A nonzero such coordinate survives modulo some integer between $2$ and $L=4(B+1)$. Indeed $\operatorname{lcm}(1,\ldots,L)\ge2^L/(L+1)$ since each binomial coefficient in row $L$ divides this least common multiple. For each prime the factorial valuation formula contributes at most one per prime power through $L$, proving divisibility. No primality or division in the residue ring is needed.

Guess the modulus and the two bounded words one letter at a time, keeping only length counters, the current row and the current matrix modulo that modulus. Compute the powers by repeated squaring there and accept if the wedge has any nonzero coordinate. The preceding bounds prove soundness and completeness in nondeterministic polynomial space. Savitch's theorem and closure of deterministic space under complement give the stated result. $\square$

## 5. Symbolic weights and specialization

**Extension.** The same PSPACE bound holds over $F=K(t_1,\ldots,t_h)$ with a variable number of independent parameters. Each weight may be given as a quotient of two division-free arithmetic circuits over the fixed number field $K$, using binary addition, subtraction and multiplication, with nonzero denominator promised. Furthermore, determinisability over $F$ is equivalent to determinisability at **every** specialization in $K^h$ where the input is defined. If it fails, it fails on a nonempty Zariski open set.

For (1) the cyclotomic degree bound still holds. Adjoining independent variables does not change the degree of a root of unity over $K$, since linear independence of constants persists by clearing denominators and comparing coefficients. For the loop argument, specialize the variables at integers avoiding the denominators of all finitely many isomorphism edges and their inverses in the conjugation representation. The specialization kernel is torsion free. A nonidentity element specializing to identity has an expansion about that point of the form $1+H+\cdots$ with first nonzero homogeneous correction $H$ of positive degree. In a positive power $k$ the corresponding term is $kH$, nonzero in characteristic zero. The specialized torsion groups are finite by the previous reduction argument. Thus pumping and the witness bounds hold over $F$.

To avoid any symbolic basis computation, use the original dimension $n$ throughout, also in the exponent and length bounds. The observable space from §1 has dimension at most $n$, so all period and span estimates still apply. Two residuals are independent exactly when their evaluations on two suffixes of length less than $n$ have nonzero determinant, since those suffix columns span the test space. Accordingly (2) is equivalent to the existence of a nonzero determinant
$$
 \det\begin{pmatrix}
 S(uv^n a)& S(uv^n b)\\
 S(uv^{n+T} a)& S(uv^{n+T} b)
 \end{pmatrix},
 \qquad |a|,|b|<n,
$$
with the same bounds on $u,v$. These bounded identities commute with every defined specialization. One nonzero rational determinant remains nonzero on a nonempty open subset, which has $K$-points because $K$ is infinite. This proves the specialization assertions.

Clear denominators globally by multiplying every input entry by the product of all denominator circuits and sufficient integer factors to clear rational constants. Within each polynomial circuit rational constants can be cleared recursively by carrying a numerator and integer denominator, multiplying denominators at each binary gate. All resulting circuits have polynomial size by sharing. Scaling every entry by the same nonzero field element preserves the test since both terms of the determinant have the same total word length and number of endpoint factors.

If the resulting circuits have depth at most $s$, each entry has degree at most $2^s$. A determinant thus has degree at most $E=(2U+DV+2n+4)2^s$. Nonzero determinants have a nonzero value on the integer grid $\{0,\ldots,E\}^h$ by successive univariate interpolation. This grid tests **cleared polynomials**, so no division at the grid point is needed. Guess a grid point and evaluate modulo a guessed small modulus as in §4, storing the two powered rows and guessing both suffixes. For the size bound, an upper bound $b$ on coordinate bit lengths at one circuit level grows to at most $2b+c_K$ at the next by the fixed multiplication table. Starting with the input and grid bit lengths, the bound after $s$ levels still has polynomial binary length. Use this bound in place of $\lceil\log_2 H\rceil$ in §4, allowing $2U+DV+2n+4$ factors. All counters, coordinates modulo the modulus and grid indices fit in polynomial space. $\square$

### Uniform control of the number of states

On the domain where the input is defined, the determinisable $K$-points form a relatively Zariski closed set by the bounded determinant tests. More precisely, in a symbolically determinisable family the minimum number of states for a nonzero series can only decrease under specialization from the generic point. Count the zero series as having zero live states. This count is exactly the number of nonzero residual lines by §1. Vanishing of a residual, or of the exterior product of two residuals, persists at every defined specialization by the suffix tests. Thus each generic line contributes at most one surviving line.

There is even a finite collection of deterministic transition graphs with rational-function weights covering the entire defined parameter domain of such a family, with no increase in the generic state bound $m$. To see this, every specialized line is reached by a word of length less than $m$ by removing loops in a shortest path. On this finite list of words and their one-letter extensions, partition the domain by which residuals vanish and which pairs are dependent. Also record which of the finitely many suffix tests give nonzero evaluations on each representative. These conditions give finitely many locally closed pieces. Choose the first representative per nonzero line, and compute each transition scalar by the ratio of evaluations on a suffix where the chosen target representative is nonzero. Use zero for a missing transition and take the empty word first in the ordering. The same graph and formulas work throughout each piece without poles there. The identically zero case needs no ratios. This supplies a uniform realization result without a size estimate for the partition.
