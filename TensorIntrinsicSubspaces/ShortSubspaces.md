# Beating the square-root exponent on a recognizable class of balanced tensors

**Research draft.** Let $k=\mathbb F_q$ have characteristic $p$, and let $T$ range uniformly over $X\otimes Y\otimes Z$, with three distinguished $n$-dimensional factors. A transporter is an invertible triple carrying the source onto the target. Equivalently we compare trilinear forms on the three dual spaces.

**Theorem.** Fix $q$ and an integer $r\ge2$. Put $K=256$, $w=p-1$, $a=\max(4,r)$, $l=(r-1)^2+1$ and
$$
 d_2=13wK,\qquad
 d_r=wK r(2l+1)(18a+4)\quad(r\ge3).
$$
Suppose $q>2d_r$. For sufficiently large $n$ a deterministic algorithm can decline a source, or list all transporters to any target exactly. Its bit cost, including the source test, is at most
$$
 p^n\operatorname{poly}_{q,r}(n)+q^{n/(2r)+O_{q,r}(\sqrt n)}.
$$
With probability at least
$$
 1-\frac{d_r}{q-d_r}-q^{-50}
 \tag{1}
$$
over the source, it accepts in **every** presentation. The target can be chosen after seeing the source. The algorithm uses no isomorphism oracle.

The $p^n$ term must also be counted. The bound improves the square-root exponent when the extension degree over the prime field is at least three.

For example, over $\mathbb F_{8192}$ the case $r=2$ gives a positive constant fraction with leading exponent $n/4$ instead of $n/2$. For fixed characteristic and sufficiently large fixed extension degree $e$, take $q=p^e$ and $r=\lceil e/2\rceil$. The field condition eventually holds since $d_r$ grows polynomially in $e$. The resulting bound is $p^{n+O_{q}(\sqrt n)}$. The lower bound on the accepted fraction approaches one as the extension degree increases. For one fixed field the estimate need not tend to one with $n$.

The key change from [exact average search](../ExactAverageTensorSearch/ExactAverage.md) is that the subspace in which we must meet now depends on the input. We use intrinsic endomorphisms to transport a short subspace even when their common centralizer is large. The class can be tested within the displayed time. Applying the old exact algorithm to declines gives a total procedure, but (1) alone gives no improvement to its leading mean exponent. The result does not give $q^{o(n)}$ at fixed $q$.

## 1. A polynomial that detects small composition factors

On the label space $V=X^*$ use $A=N_X^{\mathsf T}$ and $B=H_X^{\mathsf T}$ from [Intrinsic endomorphisms](Intrinsic.md), including its odd-characteristic construction. Their determinant weights are $4w$ and $9w$ in characteristic two, $4w$ and $5w$ otherwise. Under transport with first component $f$ they are conjugated by $f^{-\mathsf T}$ and multiplied by the corresponding powers of the determinant product. Let $\mathcal C$ be the unital algebra of matrices commuting with both. It is computed by linear equations.

Call a simple $\mathcal C$-module large if its dimension over $k$ exceeds $n/r$. Each such type occurs fewer than $r$ times in $V$. We construct a submodule of dimension at least $K$ with **no large composition factor**.

For $r=2$ use the image of $[A,B]$. Otherwise use a product of $r$ evaluations of the polynomial
$$
 P(D_1,\ldots,D_l;E_0,\ldots,E_l)
 =\sum_{\sigma\in S_l}\operatorname{sgn}(\sigma)\,
 E_0D_{\sigma(1)}E_1\cdots D_{\sigma(l)}E_l .
 \tag{2}
$$
Every argument is a word from the list
$$
 B^i,\qquad B^i A B^j,\qquad 0\le i,j<a .
$$
All selections, with separate words for each evaluation, are tried. There are constantly many for fixed $r$. The arguments commute with $\mathcal C$. Equation (2) is alternating multilinear in the $D$ slots even in characteristic two, by pairing permutations.

Write $J$ for the radical of $\mathcal C$. Every word preserves the filtration $J^i V$. In each semisimple layer, on the sum of copies of a given large simple $S$, the induced maps are matrices of size $b<r$ over the finite field $\operatorname{End}_{\mathcal C}(S)$, by Schur's lemma and the finite division ring theorem. Since $l>b^2$, the alternating evaluation is zero there. For $r=2$ the commutator is zero there because $b\le1$.

Here is why the image after the indicated number of factors has no such $S$. For a submodule $U$, consider the first layer $i$ where $U\cap J^iV$ modulo $U\cap J^{i+1}V$ contains $S$. If no such layer exists then no image of $U$ contains $S$ as a factor. Otherwise an evaluation sends $U\cap J^iV$ modulo $J^{i+1}V$ to a module without $S$. The remaining quotient of its image modulo $J^{i+1}V$ is a quotient of $U/(U\cap J^iV)$, also without $S$. Thus the first occupied layer strictly increases or disappears. At most $r-1$ layers of $V$ contain $S$ in the first place. This proves the assertion, including the single commutator when $r=2$.

## 2. Why an image has sufficient dimension

For $r=2$ the rank bound follows directly from the commutator minor in [Intrinsic endomorphisms, §§3–4 and 6](Intrinsic.md). For $r\ge3$ first work at side $a$ over a function field of characteristic $p$. By the generic generation argument there the displayed words span the full matrix algebra. Transposing reverses the two powers in a word, preserving the list.

Select $l$ distinct matrix units $D_i=e_{u_i v_i}$, possible because $l\le a^2$. Choose
$$
 E_0=e_{1u_1},\qquad E_i=e_{v_i u_{i+1}}\ (1\le i<l),
 \qquad E_l=e_{v_l1}.
$$
A nonzero product requires every slot to receive its specified unit. Thus (2) is $e_{11}$. The product of $r$ such evaluations is still $e_{11}$. Expand all arguments in the spanning words. Multilinearity shows that one fixed selection of words yields a nonzero product. Its entries are polynomials, and the generic tensor also has nonzero relative invariant $D$.

Take a block sum of $K$ copies of this witness and pad with diagonal singleton tensors to side $n\ge Ka$. On each block the two operators scale by fixed nonzero scalars, by the direct-sum calculation in the companion paper. Every term in the chosen product uses each word slot once, so all terms have the same scaling within a block. The product has rank at least $K$. Thus one $K$-rowed minor is a nonzero polynomial. Under mixing the $Y$ slices it transforms by a determinant power of at most $d_r$, because the word weights are at most $w(18a+4)$. A nonzero product here has positive weight since scalar arguments alone give zero.

The relative invariant lemma of [§4](Intrinsic.md) bounds the failure probability for this minor by
$$
 \sum_{j\ge1}(d_r/q)^j=d_r/(q-d_r).
$$
This use of the lemma is essential. An ordinary bound from total degree would grow with $n$. Under all three basis changes the rank test is invariant.

## 3. Moving a subspace chosen on just one side

Take the first successful image and a composition series of it as a $\mathcal C$-module, using [the module algorithm](Modules.md). Take the first submodule $W$ from the bottom reaching dimension $K$. The jump bound from §1 gives
$$
                   K\le m=\dim W < K+n/r .
$$
We need no canonical choice of composition series.

For a target with operators $A',B'$, try each possible determinant product $\delta\in k^\times$. Solve for the whole vector space $\mathcal L$ of maps $L$ satisfying
$$
       A'L=\delta^{4w}LA,\qquad B'L=\delta^{b_0w}LB
$$
where $b_0=9$ in characteristic two and $5$ otherwise. Compute $W'=\sum_{L\in\mathcal L}L W$ from a basis. Skip the choice if its dimension differs from $m$. Indeed if a transporter with this determinant product exists, $F=f^{-\mathsf T}$ is an invertible solution and $\mathcal L=F\mathcal C$. Hence $W'=F W$ by stability and the identity in $\mathcal C$. Every such transporter sends the selected source space exactly to the computed target space.

## 4. Only a bounded mean number of missed points

Use the projective records from [exact average search, §2](../ExactAverageTensorSearch/ExactAverage.md) with the two refinements below. An occurrence includes the pointed line for recovery, encoded intrinsically in the key by its coordinates in the resulting frames, or by the identity direction for an invertible slice. For any fixed projective point the chance of having no record is at most
$$
                            q^{-n+150}
                            \tag{3}
$$
for all sufficiently large $n$ at fixed $q$. This loose constant is given to specify a field threshold independent of $n$. The number of occurrences and bit cost per point are $q^{O_q(\sqrt n)}$ on every input.

**Invertible slices.** Normalize by the marked matrix, leaving the identity and $n-1$ independent uniform matrices. Use the trace hull $H$ and cap $\lceil2\sqrt n\rceil$ of [invertible recovery, §§2–5](../TensorSearchAndDeterminants/AverageRecovery.md). The events of dependence, identity in the hull and excessive hull dimension together cost at most $q^{-n+5}$. At hull dimension zero use the original inverse Gram record. At dimension one take degree cutoff three in the polynomial projection proof, since the powers of a hull generator through degree three leave at least three dimensions after imposing orthogonality to the hull, provided the minimal polynomial degree exceeds three.

For clarity on constants, the nongeneration probability for two independent uniform square matrices is at most $q^{-n+5}$ for large $n$. In §3 of that proof the two endpoint terms of the subspace sum are at most $8q^{1-n}$ together, the interior is at most $4nq^{-2(n-2)}$, and the extension field terms are at most $4nq^{-n^2/2}$. For zero hull the nonscalar independent case in §4 multiplies this by at most $2q^5$, the scalar projection costs at most $2q^{-n+3}$, and the remaining terms are $q^{-n^2+O(n)}$. For hull dimension one the coefficient union and orthogonality cost at most $q^2$, the minimal polynomial exception is at most $3q^{3-n}$ before that factor, and the polynomial union has at most $q^4$ choices. For each polynomial the projection estimate of §5 gives at most $q^4$ times the nongeneration probability plus $q^{-n+4}+q^{n+2-n^2}$ before the two union factors. These estimates use the joint events in the cited proof, without conditioning further on the actual hull dimension.

For hull dimension at least two within the cap, try every ordered pair from $H$ and keep those generating the full matrix algebra. If the identity is outside $H$, failure implies a nongenerating pair independent modulo the identity. Sum over at most $q^{2n}$ coefficient pairs. For each pair change coefficient basis, keeping the identity first. The two draws are independent uniform before any conditions. When independent as matrices they require each of the remaining $n-3$ draws to be orthogonal to both, at cost $q^{-2(n-3)}$. The loss is at most $q^6$ times the same nongeneration probability. This removes a growing loss from the earlier polynomial union.

**Singular slices.** Follow the [cyclic path](../TensorSearchAndDeterminants/SingularSlices.md) through twelve first-mode vertices, with 33 edges and cap $\lceil2\sqrt n\rceil$. The global cap exception costs at most $12q^{-3n}$. A specified independent prefix of $j$ edges costs at most $q^{-nj+j}$ in probability. In adapted bases only adjacent edges can have intersecting coordinate lines of equations, since a common endpoint is necessary. There are at most $q^{nj}$ possible prefixes with fixed root. At a first dependence there are at most $q^{12}$ choices in the previous span and at least $n-1-j$ fresh equations by the untouched rows or columns of the departing slice. Summing through $j=32$ costs at most $33q^{-n+77}$.

For a fixed independent completed path condition on the edges alone. In the twelve marked matrices each has at most one missing row and one missing column. These prescribed rows are distinct across the matrices, as are the columns. There are also at most eleven additional coordinate zeros per matrix from edges in the other two modes. All remaining entries are independent uniform.

Try two disjoint pairs of marked matrices, for instance the first two and the last two. In each pencil try all scalars from a fixed extension of size greater than $n$. We spell out why both pencils being identically singular costs at most $q^{-2n+O_q(\log n)}$. For one pair, singularity implies an $s$-space $U$ sent by both maps into a common $(s-1)$-space $R$ by taking the span of coefficients of a polynomial kernel vector and using the first nonzero coefficient. See [the pencil lemma, §3](../ExactAverageTensorSearch/Rectangular.md). Put $v=n-s+1$. Before missing data the equation count is $2sv$, against counting exponent $s(n-s)+(s-1)v$, leaving $n+1$. For each missing column whose line is in $U$, save at most $v$ equations. For each missing row whose coordinate hyperplane contains $R$, save at most $s$. Indeed for one matrix the restricted map to the quotient has free block of size $(s-c)(v-b)$ where $c,b$ are the two indicated incidence flags. Distinct forced lines and hyperplanes reduce the subspace counting exponent by $v-1$ and $s-1$ respectively per incidence. Thus the net loss is at most four, apart from at most 22 further zeros. Summing over dimensions and incidence patterns costs at most $256nq^{-n+25}$ for each pair. The two events are independent under the path conditioning.

Use a successful invertible combination and all twelve matrices in the original basis queue. The common-subspace calculation of [§6](../TensorSearchAndDeterminants/SingularSlices.md) costs, for $2\le s\le n-2$, at most $16q^{-s(n-s)+132}$ per dimension. Indeed each matrix pays at least $s(n-s)/4$ equations before the extra zeros, against $2s(n-s)$ for the two spaces. At either endpoint at least eleven matrices pay $n-2$ equations each before the extra zeros. Thus the total is at most $q^{-2n+O_q(\log n)}$. Multiplying both conditional error bounds by the completed path count in probability costs at most $q^{33}$. This proves (3) including the noninjective pencil exception.

## 5. Comparison and acceptance

The expected number of failed projective points in the entire label space is at most $q^{150}$. Except with probability $q^{-80}$ it is below $q^{230}$. This bound on the total applies simultaneously to every subspace in every presentation.

Within $W$ and $W'$ choose arbitrary subspaces of dimension $h=\lceil(m+240)/2\rceil$. Test the source subspace for fewer than $q^{230}$ failures. The inverse image of the target subspace under any relevant transporter meets the source subspace in dimension at least $240$, hence contains more than $q^{230}$ projective points. Some matched point succeeds. Sort and join all records, recover all compatible triples, verify the tensor equations and prescribed determinant product, and remove duplicates. For invertible records include the two free scalars. The occurrence transport and recovery rules of [exact average search](../ExactAverageTensorSearch/ExactAverage.md) prove completeness for each transporter separately.

To bound output and joining costs, let $R_0=q^{O_q(\sqrt n)}$ be a deterministic upper bound on the number of occurrences per point given by the enumeration caps. Decline a source if any key appears more than $R_0$ times on its list. If the source has only scalar automorphisms, equal keys can occur at only one point, since a match gives an automorphism taking one point to the other. By the eigenvalue defect estimate of [§2](../ExactAverageTensorSearch/ExactAverage.md) the chance of any nonscalar automorphism is $q^{-\Omega(n^2)}$. This gives a source-side multiplicity bound even against an arbitrary target, so joining and verification cost $q^{h+O_q(\sqrt n)}$. Combining all exceptions gives (1), and $h\le n/(2r)+O(1)$ gives the time bound. $\square$

### What remains

The rank certificate only tests one bounded family of polynomial expressions. Bounding the probability that **all** useful expressions fail by an exponentially small function of $n$ would address the expected cost of switching to a slower exact algorithm. The present nonvanishing argument does not provide that estimate. In particular it gives no improved bound here for the binary field.
