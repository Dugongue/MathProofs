# Tensor transporters from the lower tail of contraction ranks

Fix a finite field $k=\mathbf F_q$. The slice rank of a tensor is the least number of terms in an expression in which each term is supported on a line in one position and arbitrary in the other two. The position can vary from term to term.

**Theorem.** Let $T\in X\otimes Y\otimes Z$ and $n=\max(\dim X,\dim Y,\dim Z)$. Suppose that over $k$ one can write

$$
 T=\sum_{i=1}^h x_i\otimes y_i\otimes z_i+A+B+C,\qquad n-h\le a,
$$

with each of the three indexed families independent, and

$$
 A\in X_E\otimes Y\otimes Z,\quad
 B\in X\otimes Y_E\otimes Z,\quad
 C\in X\otimes Y\otimes Z_E,
 \qquad \max(\dim X_E,\dim Y_E,\dim Z_E)\le a .
$$

In particular any error of slice rank at most $a$ is allowed. Given only the tensor and $a$, a randomized Turing reduction to ordinary three-tensor isomorphism decision over $k$ finds generators of the full stabilizer and a transporter to any equivalent target. It tests ordinary equivalence exactly by querying the decision oracle first. With probability at least $1-\delta$ it succeeds in the searches, at cost

$$
 q^{O_q(a)}(n+1)^{O_q(1)}(1+\log(1/\delta))^{O(1)}
$$

for $0<\delta<1$. Every reported map can be checked directly. In particular testing for a prescribed determinant triple has one-sided error and polynomial cost at $a=O(\log(n+1))$ and constant error.

The result concerns a promised class of [Chen, Grochow, Qiao, Tang and Zhang's Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). It gives no polynomial bound for arbitrary tensors. No decomposition, error supports or coordinates of the independent vectors are required.

## A signal in every large quotient

Let $P\le X$ be arbitrary, put $U=X/P$, and for $\lambda\in U^*$ let $r(\lambda)$ be the matrix rank obtained by contracting $T$ with the pullback of $\lambda$. Set $b=a+1$. For each integer $0\le j\le n$ use the function

$$
 F_j(\lambda)=\max(0,j-r(\lambda)).
$$

Fix a nontrivial additive character $\chi$ of $k$. Use the Fourier convention

$$
 \widehat F_j(u)=\mathbf E_{\lambda\in U^*}
        F_j(\lambda)\overline{\chi(\lambda(u))}.
$$

**Lemma.** If $\dim U>18b$, some $F_j$ has a coefficient at a nonzero $u\in U$ of magnitude at least $\theta=q^{-17b}/(n+1)$.

**Proof.** For analysis restrict $\lambda$ to the annihilator $W$ in $U^*$ of the image of $X_E$. Put $u_i=x_i+P$. For $\lambda$ uniform on $W$ consider

$$
 w(\lambda)=|\{i: \lambda(u_i)\ne0\}|.
$$

On $W$ we have $|r-w|\le2a$. Indeed $A$ vanishes there, the independent $y_i,z_i$ give rank exactly $w$ for the leading sum, and the two remaining contractions each have rank at most $a$. The $u_i$ need not be independent in this quotient.

The restrictions to $W$ of the evaluations at the $u_i$ span a space of dimension at least $\dim U-2a$, since the original $x_i$ span a subspace of codimension at most $a$ and $W$ has codimension at most $a$. Choose $16b$ independent evaluations. Let $D$ be the event that all these evaluations vanish. It has probability $q^{-16b}$ on $W$.

Conditioning on $D$ lowers the expected weight by at least $(1-1/q)16b\ge8b$. Each chosen evaluation goes from uniform to zero, and every other evaluation stays uniform or becomes identically zero, or was already zero.

Write $\mu=\mathbf E_W w$ and take $j=\lfloor\mu-3b\rfloor$. The algorithm tries all thresholds so this hidden mean need not be known. Then

$$
 \mathbf E_W[r\mid D]\le \mu-8b+2a,\qquad
 j-\mathbf E_W[r\mid D]\ge8b-2a-3b-1\ge b.
$$

Thus the chosen $j$ is in range and $\mathbf E_W F_j\ge b q^{-16b}$. Moreover $F_j>0$ implies $w\le r+2a<\mu-3b+2a\le\mu-b$. Consequently

$$
 \mathbf E_W[(\mu-w)F_j]\ge b^2 q^{-16b}.
$$

For each nonzero evaluation on $W$ the centered contribution to $\mu-w$ is

$$
 \mathbf1_{\lambda(u_i)=0}-1/q
   =q^{-1}\sum_{c\in k^\times}\chi(c\lambda(u_i)).
$$

All identically zero evaluations contribute zero. The sum of the absolute weights of these terms is at most $h\le n$. Hence some nonzero frequency on $W$ has coefficient magnitude at least $q^{-16b}/(n+1)$. The Fourier coefficient of a restriction to a linear subspace is the sum of the ambient coefficients extending that frequency, by character orthogonality. There are at most $q^a$ extensions and none is zero. This proves the lemma. $\square$

## Obtaining the Fourier tables

On an $N$-dimensional space, given evaluation access to a real function bounded by $n$, we can estimate **all** Fourier coefficients to absolute error $\epsilon$ in time polynomial in $N,n,1/\epsilon,\log(1/\delta)$, with probability at least $1-\delta$. The table is sparse and all unlisted estimates are zero. Take $n\ge1$, treating the empty format directly.

For each frequency prefix $u$ the sum of the squared absolute values of all coefficients extending it is

$$
 \mathbf E_{b,c,c'} F(c,b)F(c',b)
             \overline{\chi\big(u\cdot(c-c')\big)} .
$$

Here $c,c'$ are independent on the prefix coordinates and share the same independent uniform suffix $b$. This is Parseval on the suffix. Starting from the empty prefix, estimate these energies for extensions by one symbol with fresh samples to error $\epsilon^2/4$, retaining estimates at least $\epsilon^2/2$. At most $4n^2/\epsilon^2$ survive any level and every coefficient larger than $\epsilon$ survives. Estimate the surviving coefficients by direct averaging. Stop with failure if the width bound is exceeded. All averages are bounded in absolute value by $n^2$. Standard bounded-variable concentration on the real and imaginary parts gives the cost by assigning equal failure budgets over the capped number of estimates. The fixed roots of unity can be approximated with error small compared to the requested tolerance divided by $n^2$, reserving half the tolerance for rounding.

## From Fourier coefficients to marks

Estimate each table to simultaneous error at most $\epsilon=\theta/8$. On the source take any nonzero frequency with estimated magnitude at least $3\theta/4$ in any one table. On the target use every nonzero frequency in the corresponding table with estimated magnitude at least $\theta/2$. For small quotients of dimension at most $18b$, take any nonzero vector and try the entire target quotient. A zero quotient needs no further work.

For matched quotients, every transporter induces a map $g:U\to U'$ that preserves contraction ranks by dual change of variables. Therefore $\widehat F'_j(gu)=\widehat F_j(u)$. The source choice exists by the lemma and every transporter sends it into the target list when estimates are accurate. The chosen frequency itself need have no special relation to any particular hidden coordinate. The two distinct thresholds ensure coverage even in self-comparisons.

Use [ordinary decision queries with marks](../TensorSliceImages/LowRankSlices.md), which allow prescribing vectors and vectors modulo matched subspaces. First test ordinary equivalence. Start with $P=0$. Once the map on $P$ is known, use the preceding construction to select one new nonzero quotient vector and a lift in $X$. Try each target candidate modulo the matched subspace, retaining a choice that admits an extension under all preceding marks. Use a complete descending flag in the matched subspace to refine the image of the lift, trying $q$ possibilities at each step. This enlarges $P$ by one dimension. Repeat until $X$ is mapped, then repeat separately in $Y$ and $Z$ while retaining all marks. The contraction ranks for a new position always use the full original tensor in the other two positions. Thus the lemma applies at every stage independently of earlier choices.

For generators do the same on the source compared to itself, even if no transporter to the target exists. Keep a chain of marks with identity images. For each attainable next mark above the preceding identity marks, complete one witness by the search just proved. Every automorphism can be made to fix successively more marks by composing on the left with inverse representatives. At the end all basis images are fixed. Hence the witnesses generate the group.

The width cap in the table procedure bounds every list size by a polynomial in $n+1$ and $\theta^{-1}$, including the exhaustive small cases. A chain has polynomial length. Each step requires at most one completion per candidate, and an individual completion only follows one path. Thus there is a fixed upper bound polynomial in $n+1,\theta^{-1}$ on the number of tables needed. Use fresh samples for each adaptive call and divide the total failure budget $\delta$ by this bound. Conditional accuracy and a union bound suffice, without any union over transporters. If the algorithm has no candidate or an expected extension fails, it can report search failure. Retain only directly verified witnesses. Compute the determinant image by closing the generators' triples under multiplication in $(k^\times)^3$ and keeping products of witnesses. Compose with one verified transporter to obtain the attainable triples. Even an incomplete list supplies only true positive answers. This proves the theorem. $\square$
