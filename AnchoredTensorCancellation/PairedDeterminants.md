# Determinant characters of duplicated arrays over arbitrary fields

We extend the duplicated-matrix criterion of [Determinant restrictions](DeterminantProducts.md) to every field and prove a stabilizer result for duplicated arrays of any order. The argument uses the paired endomorphism algebras in [Anchored columns](AnchoredColumns.md) and an elementary device for returning their labelled projections to their original positions. It does not require division by leg dimensions in the coefficient field. The tensor product groups corresponding sites, as in the [weighted sample framework](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean) of the anonymous project *gln*. We consider invertible linear maps on labelled legs throughout.

## 1. Statement

Let $K$ be any field and $\mu(K)$ the roots of unity in it. Write brackets for passage to the additive rational vector space
$$
 W=K^\times\otimes_{\mathbb Z}\mathbb Q .
$$
Thus $[xy]=[x]+[y]$ and $[x]=0$ exactly when $x\in\mu(K)$, by rational localization. For a tuple of invertible maps $g_i$ on spaces of dimensions $n_i$, put
$$
 d(g)=\sum_i\frac{[\det g_i]}{n_i}\in W.
$$
Say a nonzero tensor $C$ has property (D) if $d(g)=0$ for every stabilizer of $C$ over $K$. This is the determinant property equivalent in characteristic zero to the linear trace condition of [Determinant restrictions](DeterminantProducts.md). It is automatic if $K^\times$ is torsion. We retain this case in the statements.

Let $A=(A_x)$ be a nonzero array on $\prod_{i=1}^a X_i$, $a\ge1$, with $m_i=|X_i|$. Duplicate each label by putting
$$
 T(A)=\sum_x A_x\bigotimes_{i=1}^a(e_{x_i}\otimes e_{x_i}).
$$
Consider the rational system on its support
$$
 \sum_{x : \,x_i=j} w_x=1/m_i
 \quad(i=1,\ldots,a,\ j\in X_i),\qquad w_x=0\text{ if } A_x=0.
 \tag{1}
$$
Both signs of $w_x$ are allowed. For any nonzero tensor $C$ with $2a$ legs we have
$$
 \boxed{
 T(A)\boxtimes C\text{ has (D)}
 \iff
 C\text{ has (D) and either (1) is solvable or } W=0 .
 }
 \tag{2}
$$

For necessity, a stabilizer of either factor acts on the product with the same $d$ by the Kronecker determinant identity. If (1) is inconsistent, rational linear elimination and clearing denominators give integers $b_{ij}$ such that
$$
 \sum_i b_{i,x_i}=0\quad(A_x\ne0),
 \qquad \sum_{i,j} b_{ij}/m_i\ne0 .
$$
On the first copy of label $j$ at site $i$ act by $t^{b_{ij}}$. This fixes $T(A)$ but has nonzero $d$ if $t$ has infinite order.

The reverse implication must control arbitrary stabilizers of the product, including ones mixing the labels of $A$ with spaces of $C$.

## 2. Returning a family of idempotents

Let $R$ be any finite-dimensional unital $K$-algebra, $\sigma$ a $K$-algebra automorphism, and $e_1,\ldots,e_m$ pairwise orthogonal nonzero idempotents summing to one. For $f_j=e_1+\cdots+e_j$ call $f_j u f_j$ the $j$-th leading corner of $u$, viewed in the algebra with identity $f_j$.

**Lemma.** For some nonzero integer $N$, the element
$$
 u=\sum_i e_i\sigma^N(e_i)
$$
is a unit, all its leading corners are units in their corner algebras, and
$$
 u\sigma^N(e_i)u^{-1}=e_i\quad\text{for every }i.
 \tag{3}
$$

For two lists $x,y\in R^m$, write $f_j(x)=\sum_{i\le j}x_i$ and $U=\sum_i x_i y_i$. Form the polynomial
$$
 P(x,y)=\prod_j\det L_{\,f_j(x)U f_j(x)+1-f_j(x)}
$$
using left multiplication in $R$. In a finite-dimensional algebra invertibility is equivalent to nonvanishing of this determinant for the element in question. When $f$ is idempotent, $fUf+1-f$ is invertible precisely when $fUf$ is invertible in its corner, as is seen by commuting the inverse with $f$.

Set $x(t)=(\sigma^t(e_i))_i$ for nonnegative integers $t$. We have $P(x(t),x(t))=1$. Since $P$ is a finite sum of products of a function of $x$ and a function of $y$, the matrix $P(x(s),x(t))$ has finite rank. Hence some off-diagonal entry is nonzero. Apply $\sigma^{-s}$ to the corresponding units and take $N=t-s$. Orthogonality gives $e_i u=u\sigma^N(e_i)$, proving (3). $\square$

Ordinary block elimination writes such a $u$ as a product of elements of the two forms
$$
 1+e_i x e_j\quad(i\ne j),\qquad
 1-e_i+v,\quad v\in(e_i R e_i)^\times .
 \tag{4}
$$
Indeed eliminate the first row and column off the pivot using its inverse in $e_1Re_1$. On every leading corner of larger size these eliminations amount to left and right multiplication by units, producing the invertible pivot and the corresponding leading corner of the Schur complement. Thus the next elimination is allowed. Induction proves the assertion. This proof works without assuming that the corner algebras are matrix algebras.

## 3. Applying the lemma to the paired legs

Assume (1) has a solution and $C$ has (D). Put $S=T(A)\boxtimes C$. At a given pair of legs of $S$ take the algebra
$$
 R=\{(P,Q):P^{[1]} S=Q^{[2]} S\},
 \qquad (P,Q)(P',Q')=(PP',Q'Q),
$$
where the brackets indicate action at the first and second legs of this pair alone. The multiplication rule follows by commuting actions on separate legs. Each unit induces the stabilizer acting by $P,Q^{-1}$ on the indicated legs. Every stabilizer $g$ of the whole tensor acts on this algebra by conjugation in both coordinates using the two maps of $g$.

Let $i$ be the site indexing this pair and $n_1,n_2$ the corresponding two dimensions of $C$. For each $j\in X_i$ the pair of projections onto label $j$ gives an idempotent $e_j$ of $R$. They are orthogonal and sum to the identity.

All the units in (4) induce stabilizers with $d=0$. For the off-diagonal elements this holds because each added block squares to zero. For a unit supported on label $j$ apart from the identity on its complement, write $P_j,Q_j$ for its two invertible blocks. Some supported tuple has $x_i=j$, by (1). Reading the defining equation of the algebra at its array labels gives
$$
 P_j^{[1]}C=Q_j^{[2]}C .
$$
Hence $P_j,Q_j^{-1}$ applied to these legs alone stabilize $C$. Property (D) gives
$$
 [\det P_j]/n_1-[\det Q_j]/n_2=0 .
$$
On the product the contribution to $d$ is this same quantity divided by $m_i$.

Given $g$, apply the lemma to its conjugation automorphism and multiply $g^N$ on the left by the stabilizer supplied by $u$. The new stabilizer preserves every label block on the chosen pair by (3), and its $d$ is $N d(g)$. Repeat on the other pairs. Previously obtained block preservation persists under powers and the new corrections act on disjoint legs. Thus we have a stabilizer $h$ respecting every paired label and with $d(h)$ a nonzero integral multiple of $d(g)$.

For each site $i$ and label $j$, denote by $b_{ij}\in W$ the sum of the two determinant classes of the corresponding blocks of $h$, each divided by the **original** dimension of that leg of $C$. On every supported array tuple the blocks together give a stabilizer of $C$, since the array entry is a nonzero scalar. Therefore
$$
 \sum_i b_{i,x_i}=0\qquad(A_x\ne0).
$$
Take the linear combination with the rational weights in (1). It gives $d(h)=\sum_{i,j}b_{ij}/m_i=0$. Thus $d(g)=0$ as claimed. The case $W=0$ is automatic, completing (2). $\square$

## 4. Exact special linear cancellation after adjoining auxiliaries

Take two nonzero matrices $A,B$ and duplicate their two labels as above. Then over every field the following conditions are equivalent.

1. For some $s\ge1$ and some nonzero four-leg $C$ with (D),
$$
 T(A)^{\boxtimes s}\boxtimes C\simeq_{\rm SL}
 T(B)^{\boxtimes s}\boxtimes C .
 \tag{5}
$$
2. The same holds with $s=1$ and $C$ a shared diagonal.
3. The two matrices have the same size $m\times n$ and, after row and column permutations,
$$
 B_{ij}=\lambda_i\mu_j A_{ij}
$$
for nonzero scalars. If every support component with $a'$ rows and $b'$ columns satisfies $a'/m=b'/n$, require also
$$
 z=\left(\prod_i\lambda_i\right)^{L/m}
       \left(\prod_j\mu_j\right)^{L/n}\in\mu(K),
 \qquad L=\operatorname{lcm}(m,n).
 \tag{6}
$$

Here isolated vertices are included. The component condition is exactly (1), by summing in each component for necessity and eliminating leaves of a spanning tree for sufficiency. The shared diagonal satisfies (D) by (2) using a diagonal array and scalar auxiliary.

For necessity in statement 3 use [general linear cancellation](AllMatrices.md) to get the monomial comparison. Its lift $g$ to the duplicated matrices permutes both copies of each label and scales just one copy. Thus $d(g)=[z]/L$, with permutation signs contributing zero. Under (1), repeated application of (2) makes the source in (5) satisfy (D). Hence the obvious product comparison, with $d$ equal to $s d(g)$, differs from the special linear comparison by a stabilizer with $d=0$. This proves (6).

For sufficiency, if (6) holds and $z^b=1$, take $Lb$ direct copies of $g$. On one copy multiply the leg maps by the scalars $(\det g_i)^{-Lb/n_i}$ where $(n_i)=(m,m,n,n)$. Their product is $z^{-b}=1$ since the permutation signs occur twice each with equal exponents. The accumulated determinants are one, giving statement 2.

If (1) fails, the integer weights of Section 1 supply a stabilizer $\tau(t)$ of $T(A)$ whose leg determinants are $t^{e_i}$ with $w=\sum_i(L/n_i)e_i$ a positive integer after a sign choice. Take $Lw$ direct copies of $g$. On one copy precompose with $\tau(z^{-L})$ and multiply the leg maps by
$$
 (\det g_i)^{-Lw/n_i}z^{L e_i/n_i}.
$$
Their product is $z^{-w}z^w=1$ and the determinants on all copies together equal one. This is a special linear comparison after adjoining a shared diagonal, proving the equivalence. $\square$

No vanishing trace test in positive characteristic was needed. In particular, the divisions in (1) and in the determinant classes take place over the rationals even when the dimensions vanish in $K$. These proofs are informal.
