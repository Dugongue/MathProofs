# Descent with literal supports and no coefficient bounds

Allow both literals $z_i,1-z_i$ of every bit. A real span program has a nonzero target and vectors labelled by literals. It accepts when vectors with true labels span the target. Size counts vectors. We treat constant functions separately.

On multisets of negative words $y$ and positive words $x$ for a Boolean promise problem, take nonnegative real factors $u_j(y),v_j(x)$ for $1\le j\le r$. Each term has a literal $\ell_j$. Require $u_j(y)=0$ if $\ell_j(y)=1$ and $v_j(x)=0$ if $\ell_j(x)=0$, including on bad cells. A good cell satisfies

$$
\sum_j u_j(y)v_j(x)=d_H(y,x)-\sigma
$$

for some common $\sigma>0$. The shift, labels and factors may change on each sample.

**Theorem.** Fix $\varepsilon>0$. Polynomial-size real span programs are equivalent to polynomially bounded $r$ for which all sample pairs admit such fits with bad fraction at most $1/(r+1+\lceil\varepsilon n\rceil)$. It suffices to test one polynomial sample size specified below. Good cells are exact. Neither magnitudes nor precision are bounded.

## From programs to fits

For a positive word express the target using available vectors. For a negative word choose a functional taking value one on the target and vanishing on available vectors. Pairing gives $1=\sum_j a_j(y)b_j(x)$ with the required supports, now with signs allowed. This is the factorization behind [Gál's characterization](https://web.vu.lt/mif/s.jukna/boolean/Gal-span-programs.pdf). By inverse rescaling take $|b_j|\le1$.

For a fixed literal write $A=1-\ell(y)$ and $B=\ell(x)$ and restrict the sums to that label. With $a_j^\pm=\max(\pm a_j,0)$,

$$
AB-\sigma\sum_j a_j b_j
=(A-\sigma\sum_j|a_j|)B
+\sigma\sum_j\big(a_j^+(B-b_j)+a_j^-(B+b_j)\big).
$$

Choose $\sigma>0$ sufficiently small for every first factor to be nonnegative, possible by the supports and finiteness. The products respect the label, and summing over literals gives the required exact fit in at most $2n$ plus twice the program size terms.

## A prefix span program

Use $h=\min(n,\lceil\varepsilon n\rceil)$, $s=r+h+1$, $\eta=1/(4s)$ as in [affine descent](descent.md). In an affine space $F$ of dimension $d$ with Boolean origin $o$ and orthonormal direction matrix $U$, use the exact rows

$$
a_y=(u(y),U^\top(2y-\mathbf1),1).
$$

For $x=o+Uw$ the distance is $d_H(y,o)-(2y-\mathbf1)^\top Uw$. All functions $1-\ell(y)$ and $d_H(y,o)$ are linear in the last $d+1$ components of the row because $y\in F$. Thus a good cell means that $a_y$ pairs to zero with a vector $(v(x),w+c,c_0)$ for fixed $c,c_0$ determined by the constant and linear terms of $\sigma-d_H(y,o)$ in those components.

Order by row error and select independent rows. For a nonempty selected prefix through an error threshold use its indices as coordinates, with target $\sigma\mathbf1$. Give each literal the vector of its values $1-\ell(y)$ on these rows. Also give each term the vector of its $u_j(y)$ values with label $\ell_j$.

An all-good positive column on the prefix passes by using coefficient one for available literal vectors and $-v_j(x)$ for term vectors, since Hamming distance is the sum of $(1-\ell(y))\ell(x)$. Any negative word in the threshold prefix, selected or otherwise, has its row in the selected span. The coefficients expressing it sum to one and reproduce each indicated vector entry at that negative. They define a functional giving $\sigma$ on the target and zero on every available vector. Thus it rejects. The empty prefix may use constant acceptance.

The error allocation argument of Section 1 of [affine descent](descent.md) now gives advantage at least $\eta$ or $s-1$ independent rows on which more than $\eta$ of the columns are good simultaneously. To see the dimension drop directly, write $p_y=U^\top(2y-\mathbf1)$ and $\sigma-d_H(y,o)=p_y^\top c+c_0$. For these rows the equations are

$$
u(y)^\top v(x)+p_y^\top(w+c)+c_0=0.
$$

The orthogonal complement has dimension $d-h+1$. Its affine slice at final coordinate $c_0$, followed by projection, translation and the isometry, contains all the indicated columns. Their affine span has dimension at most $d-h+1$. We allow the loss of one dimension here since $c_0$ can vanish. For all sufficiently large $n$, $h\ge2$ and each descent still drops at least $h-1$ dimensions.

## Implementing the conditioning

Every affine space $F'$ has a system $Lz=b$ of linear equations. Use the target $(\mathbf1,b)$ and, for each $i$, the vectors $(e_i,0)$ and $(e_i,L e_i)$ labelled by the negative and positive literals respectively. The first block forces coefficient one on the unique available choice at each bit. This tests membership with $2n$ vectors.

Complementation costs the same size up to constants. Map a functional to its evaluations on the target and then on the vectors. In the quotient by this image use the first coordinate vector as target, with the other coordinate vectors labelled by the opposite literals. Membership is equivalent to the existence of a functional giving one on the original target and zero on all originally available vectors. A zero quotient target gives a constant. This is where having both polarities matters.

To see that polynomial samples suffice even for unbounded real entries, let $S=2n+r+2$. Put $P=(S+1)^2$ and $H=4^{S+1}$. Programs with at most $S$ vectors fit into a square matrix of size $S+1$ including the target, by padding in the joint span. Its at most $H$ square minors determine all answers for fixed labels by the rank test. For each realized set of nonvanishing minors take the product of its members. Evaluating at one representative per set in increasing order of cardinality gives a triangular matrix with nonzero diagonal by set inclusion. These polynomials are independent, of degree at most $(S+1)H$ in $P$ parameters. Thus at most

$$
2^B,\qquad B=\left\lceil\log_2\left(2+(2n)^S\binom{P+(S+1)H}{P}\right)\right\rceil
$$

truth tables occur including constants. In particular $B$ is polynomial in $S$.

Use $\lceil128\eta^{-2}(B+1)\rceil$ samples per side. The concentration, conditioning and minimax argument of Section 2 of [affine descent](descent.md) applies with the dimension decrement $h-1$. If a smaller flat has positive probabilities $a,b'$ on the two sides, a conditional advantage $u$ gives advantage at least $au-|a-b'|$ after intersecting with the flat, or $|a-b'|$ by the flat test or its complement. Thus the advantage after at most $\lfloor n/(h-1)\rfloor$ restrictions remains inverse polynomial. Intersections use direct sums and the sum of targets. The final threshold uses the Vandermonde construction in [Section 1 of the information proof](entropy.md), with additive size. This proves the theorem.

The same equivalence holds if each product merely has a polynomial-size real span program accepting the words with nonzero column factor and rejecting the words with nonzero row factor. In the prefix program enable its term vector by this inner program. If that vector is nonzero, send the inner target to it and the complementary directions into a separate private summand. A combination can supply a nonzero multiple of the vector with zero private component exactly when the inner program accepts. Omit zero term vectors. With inner size bound $w\ge1$ replace $S$ by $2n+rw+2$ in the sample bound. The row selection, error denominator and dimension drop are unchanged. In the forward direction a single literal already suffices.
