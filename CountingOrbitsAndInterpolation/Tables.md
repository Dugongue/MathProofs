# Completing partial tables far from lexicographic coloring tests

Use $I,H$ and the [precolored graph tests](Coloring.md) defined in the sampling theorem. Here is an equivalent problem with a single output and no sampling. Hardness is required even against tests that may err on a small fraction of the addresses.

For an input $x$ of length $n\ge1$, use addresses $0,\ldots,n-1$ in $\lceil\log_2 n\rceil$ bits. A prescription is a family of precolored graphs constructible in polynomial time from $1^n$, with Boolean pins for $x$, an address and a bit $b$. A proper extension prescribes $b$ at that address. Assume that in each consecutive block of 1,000 addresses starting from zero, including the final shorter block, there is at most one prescribed pair (address, bit). There may be many extensions for that pair.

**Theorem.** $I\land H$ holds exactly when there is a constant $\epsilon>0$ with the following property. For every prescription a deterministic polynomial-time algorithm given $x$ outputs an $n$-bit table agreeing with all prescriptions. For every sufficiently large $n$ and every $x$ of that length, it differs in at least $n/200$ entries from the address table of every lexicographic coloring test of size at most $n^\epsilon$.

## Necessity of the two hypotheses

Put a disjoint NP pair at address zero, prescribing the side bit for members of either side. The Boolean clause construction in the [sampling proof](Coloring.md) implements the prescriptions. Reading the first output bit separates the pair, giving $I$. The empty input can be handled separately.

With no prescriptions, take $n=2^m$ and $x=0^n$. Computing the table and reading its bit at an $m$-bit input takes time $2^{O(m)}$. Every SAT-oracle circuit of size $2^{\beta m}$ for a sufficiently small fixed $\beta>0$ converts to a coloring test of size at most $n^\epsilon$. Even exact agreement is excluded, proving $H$.

## A uniform hard table at every length

We give the amplification argument to make the distance and its uniformity explicit. Assume $H$, witnessed by $f$ and exponent $\alpha>0$. We first construct a string of length $M=2^{O(k)}$ from the truth table of $f$ on $k$ bits. It will be hard to approximate to error $1/100$ using SAT-oracle circuits of size $2^{\alpha k/2}$ at all sufficiently large $k$.

Let $h=\lfloor\log_2 k\rfloor$, $b=2^h$ and $\ell=\lceil k/h\rceil$, for $k\ge 2$. Pad the $k$-bit addresses with leading zeros to $\ell h$ bits. Put the table on a grid of side $b$ in $\ell$ variables, filling unused positions with zero. Set $D=\ell(b-1)$ and choose a power of two $q$ with $8(D+1)\le q<16(D+1)$. Over $\mathbb F_q$, identify the grid coordinates with $b$ distinct field elements and interpolate a polynomial $P$ of individual degrees below $b$ and total degree at most $D$ by tensor products of univariate Lagrange interpolation.

The encoded string, indexed by $(a,u)\in\mathbb F_q^\ell\times\mathbb F_q$, has entries

$$
B(a,u)=\langle u,P(a)\rangle_{\mathbb F_2}
$$

using coordinate vectors in a fixed binary basis. Here $M=q^{\ell+1}$ is a power of two, $M\ge 2^k$ and $\log_2 M=O(k)$. The field can be constructed by trying monic binary polynomials of degree $\log_2 q$ and checking divisibility by polynomials through half that degree. This costs polynomial time in $q$, which is polynomial in $k$. Direct interpolation and evaluation at all addresses take $2^{O(k)}$ time including the original evaluations of $f$.

Suppose an oracle circuit predicts the string with error at most $1/100$. For a specified $a$, evaluate the predictor on all $q$ choices of $u$ and choose the closest binary inner-product table among the $q$ possible symbols. Distinct symbol tables have distance $q/2$. Fewer than $q/4$ errors guarantee correct decoding. Thus the decoded symbol is wrong at most a $1/25$ fraction of the time over uniform $a$.

To recover $P(z)$ at a particular grid point, choose uniform $v\in\mathbb F_q^\ell$ and evaluate these decoded symbols at $z+tv$ for every nonzero $t$. Each point is uniform. For $N=q-1$ and $e=\lfloor N/4\rfloor$, the chance of more than $e$ errors is at most $4/25$ by the expectation bound.

For received symbols $w_t$, solve over the field for a nonzero pair of polynomials

$$
A(t)=B_0(t)w_t\quad(t\ne0),\qquad
\deg A\le D+e,\quad \deg B_0\le e .
$$

With at most $e$ errors there is a solution, taking $B_0$ vanishing on the errors and $A=B_0 P(z+tv)$ as polynomials in $t$. Every nonzero solution has $B_0\ne0$ by the degree bound. The polynomial $A-B_0 P(z+tv)$ vanishes at no fewer than $N-e$ points, where $N-e>D+e$, so division recovers the line polynomial. Evaluate it at zero. Use a fixed default if the system or division fails.

Independent repetition with $O(k)$ directions and majority gives error below $2^{-k-1}$ at any specified original address by the binomial tail bound. Hence some fixed list of directions succeeds at all $2^k$ addresses by a union bound. Hardwire it. The decoder uses only polynomially many predictor copies and polynomial additional size in $k$ for field operations, linear algebra and majority. For predictor size at most $2^{\alpha k/2}$ this contradicts $H$ for all sufficiently large $k$.

Choose $k=\lfloor c\log_2 n\rfloor$ for a sufficiently small positive rational $c$ so $M\le n/2$ eventually. Repeat the encoded block to fill length $n$, truncating the final copy. Every small test on the $n$ addresses restricts on each complete block to a SAT-oracle circuit by hardwiring the block offset and using the [test simulation](Coloring.md). For sufficiently small fixed $\epsilon>0$, this size is at most $2^{\alpha k/2}$ for tests of size at most $n^\epsilon$, since the overhead is polynomial in $n^\epsilon+\log n$.

For the desired error margin, take $c$ still smaller so $M=o(n)$. Then complete blocks cover at least $9n/10$ entries eventually. Every such test errs on at least $9n/1000$ entries of the repeated table. All constructions run in polynomial time in $n$.

## Interpolation with a bounded number of changes

In each block encode a prescribed pair by its local offset and bit. For each position of this short code, existence of a prescription having code bit 0 or 1 gives disjoint NP predicates on the input, block number and code position. Under $I$ one polynomial-time separator recovers the code in each occupied block. In an empty block an arbitrary code is harmless. Ignore invalid codes and overwrite the selected position for each valid code. This changes at most $\lceil n/1000\rceil$ entries, so at least $n/200$ errors survive eventually. For the finitely many smaller sizes one may start with zeros and still apply the same prescription procedure. The exponent was chosen independently of the prescription family.
