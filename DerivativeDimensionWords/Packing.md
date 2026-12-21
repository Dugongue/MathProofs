# Consecutive output bits in a single derivative dimension

Write $H$ for the dimension of the span of all partial derivatives, including the input itself. For a homogeneous form write $h_j$ for the dimension at order $j$. Use binary indexing from zero.

**Output theorem.** Let $w(x)$ be any polynomial-space computable integer with $0\le w(x)<2^q$, where $q=q(|x|)\ge1$ is polynomially bounded and logspace constructible. A deterministic logspace transducer produces one sparse homogeneous multilinear form $P$ of even degree with unit coefficients such that over **every field simultaneously**
$$
H(P)\equiv 2w(x)\pmod{2^{q+1}}.
$$
The form is absolutely irreducible and every derivative matrix is totally unimodular. Thus bits 1 through $q$ are the entire answer in order, with no correction needed. In particular one may pack the answers to a polynomial list of polynomial-space decision instances. The construction requires only quadratically many machine forms in $q$.

Consequently exact evaluation is complete for polynomial-space functions with polynomially bounded output under logspace metric reductions (one evaluation with logspace pre- and postprocessing). Use a length marker to encode variable-length strings. The upper bound is [RankBits §5](../GeometricIPSAndDerivativeBits/RankBits.md), since a multilinear input in $n$ variables has dimension at most $2^n$. The [middle-order variant](Middle.md) uses a separate form and polynomial-time postprocessing.

The computational question originates with [García-Marco, Koiran, Pecatte and Thomassé](https://arxiv.org/abs/1607.05494). We use [Kolin Huang's machine encoding, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) as modified in [RankBits §§1–3](../GeometricIPSAndDerivativeBits/RankBits.md), denoted RB. The issue beyond a single bit is how to implement subtraction modulo an exponentially large number without exponentially many copies, while keeping all summands homogeneous.

## A difference with many controlled digits

Use one fixed space-bounded decider for the **complement** of bit $i$ of $w$, writing $\chi_i=1-w_i$ for its answer. Use the same power-of-two tape length $m\ge q+4$ for every index, taking it sufficiently large for the machine. Write $f_{1,i}, f_{2,i}$ for the two RB forms of degree $D=2m+2$. The first uses rule and padding monomials. The second adds the two-edge path. Each monomial contains exactly one state variable $Z$ and one rule variable $W$. Each pair specifies at most one monomial.

In the difference of their derivative profiles the generating polynomial is
$$
(1+4X+X^2)(1+X)^{2m}-(1+X^{m+1})(1+X)^{m+1}
        +2(1-\chi_i)X^{m+1}.
$$
Indeed below the middle these are exactly the four block counts of RB §3. Symmetry fixes the upper half. At the middle the subtraction removes two and the correction restores two less twice the acceptance bit. Evaluation at one gives
$$
H(f_{2,i})-H(f_{1,i})=6\cdot 2^{2m}-2^{m+2}+2w_i
                 \equiv 2w_i\pmod{2^{q+1}}.
$$

## Equal degree without a shift in the residue

Replace each $W$ by a product of $t\ge1$ private variables, disjoint across rules, obtaining $f^{[t]}$. In the matrix indexed by all subsets on both sides, with entries given by disjoint union into a monomial, the rank is $H$ by homogeneity. Unsplit tags reproduce the original matrix up to zeros. A nonempty proper split identifies its rule and the complementary split on the other side. Thus
$$
H(f^{[t]})=H(f)+(2^t-2)\sum_W H(\partial_W f).
$$
The same decomposition by orders preserves total unimodularity. In each split block the index on the side carrying the state determines the monomial, hence has at most one nonzero. For each rule the residual is a single monomial of degree $D-1$ or two such monomials differing in one or two variables on each side. Factoring out the common monomial multiplies dimension by its number of divisors, at least $2^{D-3}$, by disjoint variables. The extra term vanishes modulo $2^{q+1}$.

Now multiply by a fresh squarefree monomial of degree $a$. This multiplies $H$ by $2^a$ and preserves total unimodularity since the new subsets pair only with their complements. For $0\le a\le q$ take $t=q+1-a$. Every block has degree $N=D+q$. If $q$ is odd increase every $t$ by one so $N$ becomes $D+q+1$.

## Subtraction and endpoint calibration

For each $0\le i<q$ take the block for $f_{2,i}$ at $a=i$ and all blocks for $f_{1,i}$ at $i\le a\le q$. Their dimensions sum modulo $2^{q+1}$ to $2^{i+1} w_i$ since $\sum_{a=i}^q2^a=2^{q+1}-2^i$. Let $K$ be the number of these blocks over all indices. Give every occurrence fresh variables.

The sum on disjoint variables of $b$ nonzero degree-$N$ blocks has total dimension equal to the sum of the dimensions minus $2(b-1)$, since only the two endpoint ranks fail to add. Insert exactly $q$ more blocks. Write $c$ for the least nonnegative residue of $-(K+q-1)$ modulo $2^q$. At position $0\le r<q$ insert a single degree-$N$ monomial for a zero bit of $c$. For a one bit use two degree-$N$ monomials sharing exactly $r$ variables. Their sum has dimension
$$
2^r(2\cdot 2^{N-r}-2)=2^{N+1}-2^{r+1}
$$
by factoring the common product and applying the endpoint formula. These blocks are totally unimodular by the same complement decomposition and disjoint sums. The final residue is $2w-2c-2(K+q-1)$, as required.

The counters and $K$ use logarithmic space. Even when $q$ is large the bits of $c$ can be printed by complementing the low $q$ bits of $K+q-2$. Use the RB machine generator with repeated scans. All variable sets and lists are polynomial in input size. The final form is absolutely irreducible by the disjoint-support argument of RB §4. In a factorization, multilinearity partitions the variables and homogeneity forces homogeneous factors, so recombination across blocks would create a mixed term. Interior matrices are direct sums and endpoint matrices have a single row or column. This proves the theorem.
