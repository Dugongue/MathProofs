# Polynomial mean time for algebra canonization and transporter listing

**Research draft**

Let $V=\mathbb F_q^n$. Draw $a:V\times V\to V$ uniformly from all bilinear multiplications, or uniformly from the commutative ones. No associativity or unit is imposed. Write $xy=a(x,y)$.

**Theorem.** A deterministic algorithm produces a canonical multiplication table together with a realizing basis. Another lists all isomorphisms to an arbitrary target without duplicates. Both are exact on every pair and use polynomial working space with streamed output. For sufficiently large $n$, uniformly in prime powers $q$, their bit costs in standard field coordinates satisfy
$$
 \mathbb E_a\max_{a'\simeq a,\,b}T(a',b)\le\operatorname{poly}(n,\log q).
$$
For canonization drop the target. For fixed $q$ this includes all dimensions by changing the constant. For small $n$ we make no field-uniform listing claim.

The unrestricted law is the algebra problem of [Li, Li, Qiao, Tao and Wang, Theorem 1.1](https://arxiv.org/pdf/2604.00591#page=7), up to dualizing the underlying space. Their stated polynomial-time algorithm covers a fraction of order $1/q$ for fixed $q$. The mean here includes the entire exceptional set. The algorithm needs a single basis change on an algebra. Independent changes in three tensor modes need not preserve the traces below.

## 1. Turning a tuple into a table

Read the tuple in order and retain independent vectors. Repeatedly scan ordered products of the current list in a fixed order and append independent results until the span stops growing. Use a snapshot at each pass. This yields an ordered basis of the generated subalgebra equivariantly in polynomial time. If it fills $V$, record the table and the coordinates of the original tuple in that basis. Matching equal records yields the unique isomorphism taking one generating tuple to the other.

For canonization minimize the record lexicographically over an intrinsic nonempty set of generating tuples, using the field encoding, and return its table and a realizing basis. For listing fix one such source tuple and scan the corresponding target family. Every map gives a unique match. It suffices to use the same family rule on the target as selected on the source, since on isomorphic inputs all selection criteria agree.

## 2. A short intrinsic list

Form
$$
 \tau(x)=\operatorname{tr}(y\mapsto xy),\qquad B(x,y)=\tau(xy).
$$
If $\tau=0$ take the empty list. Otherwise let $R$ be the left radical of $B$ and $r=\dim R$.

* For $r=0$ take the unique $x$ with $B(x,-)=\tau$.
* For $r=1$ with $\tau|_R\ne0$ take the unique $x\in R$ with $\tau(x)=1$.
* Otherwise take every nonzero vector in $R$.

Use this list if it contains a generator. Check the trace zero status, radical dimensions and list types for agreement before scanning a target. Thus arbitrary targets have no greater scan size.

The trace is uniform. Varying $a$ by $hC$ for fixed nonzero $h$ and scalar bilinear $C$ changes the trace by $C(-,h)$, which fills $V^*$ even with symmetric $C$. Fix $\tau\ne0$, put $H=\ker\tau$ and split the output into a vector with trace one and $H$. Before imposing the trace equations, the coefficient in the former direction is a free scalar form. The $H$ component still supplies every trace correction by choosing $h\in H\setminus0$. Thus given $\tau$, $B$ is a uniform matrix, symmetric in the commutative law.

In either law $\Pr(r\ge j\mid\tau)\le4q^{-j(j+1)/2}$ by counting $j$-spaces and imposing zero rows, with $jn-\binom j2$ independent positions in the symmetric case and $jn$ otherwise. Given $r$, the radical is uniform by congruence invariance. The extra cost of enumerating the unnormalized line is at most $q\Pr(R\subset H\mid r=1,\tau)\le1$. Larger dimensions cost at most $4\sum_{j\ge2}q^{j-j(j+1)/2}=O(1)$. This proves bounded mean list length.

## 3. Probability of missing every generator

Condition on $\tau\ne0$ and $B$. For analysis choose one vector $x$ from the list by a rule depending only on those two data, favoring vectors outside $H$. Set $b_s=s(s+1)/2$. For a fixed $s$-space $U$ containing $x$, $1\le s<n$, bound the conditional probability of $UU\subseteq U$ as follows.

* If $U\not\subset H$, use $q^{-(n-s)b_s}$. Indeed $H$ maps onto $V/U$, so prescribing the products modulo $U$ gives at least $(n-s)b_s$ independent tests on the $H$ component. Trace remains freely adjustable without changing these products. Choose $h\in H\setminus U$ and prescribe $C(-,h)$ arbitrarily while $C$ vanishes on $U\times U$.
* If $U\subsetneq H$, use $q^{-(n-1-s)b_s}$ by projecting the $H$ component onto $H/U$ and applying the same trace correction. Drop the additional necessity $B(U,U)=0$.
* For $U=H$ charge the probability, conditional only on $\tau$, of $B(H,H)=0$, at most $q^{-b_{n-1}}$.

The Gaussian coefficient bounds in the quotient by $kx$ give at most $4q^{(s-1)(n-s)}$ spaces of the first kind and $4q^{(s-1)(n-1-s)}$ of the second. The latter require $x\in H$. In the regular case, before conditioning on regularity, sum over nonzero $x\in H$. Each event $B(x,-)=\tau$ has probability $q^{-n}$, so the joint probability with regularity is at most $1/q$. For a positive radical dimension the probability that the entire radical lies in $H$ is at most $1/q$.

For $m=n$ or $n-1$ the resulting saving in the exponent is
$$
 (b_s-s+1)(m-s),\qquad 1\le s<m.
$$
It is $m-1$ at $s=1$ and at least $2(m-2)$ for $s\ge2$ and large $m$. For $s=2$ this is equality, for $3\le s\le m/2$ use $b_s-s+1\ge4$, and above $m/2$ use quadratic growth. Summing and using the extra $O(1/q)$ for the second kind bounds the probability of list failure with $\tau\ne0$ by $O(q^{1-n})$. The selection of $x$ was only for analysis. Failure of the whole list is invariant.

## 4. Paying for the full search

If the list fails try all nonzero single vectors. For $\tau\ne0$ keep only those with trace zero or one, since scaling preserves generation. This costs $O(q^{n-1})$ trials. For $\tau=0$ use all nonzero vectors at cost $q^n$, paid by probability $q^{-n}$. If necessary try all ordered tuples of lengths $2,3,\ldots,n$ in turn, stopping at the first length admitting a generating tuple. For listing, scan the target tuples of that length against a single generating source tuple. For canonization finish the source scan of that length.

**Lemma.** Uniformly for $1\le d<n$ and sufficiently large $n$, the probability $P_d$ that no $d$-tuple generates is $O(q^{-(d+1)n})$.

For $d=1,2,3$ first exclude any proper subalgebra of dimension $8\le s<n$. The probability is at most
$$
 4\sum_{s=8}^{n-1}q^{-(b_s-s)(n-s)}=O(q^{-6n})
$$
by the Grassmannian count and independent products. For $s\le n/2$ use $b_s-s\ge28$, and otherwise use quadratic growth. On the remaining failure event each subalgebra $U_i$ generated by one of the first eight basis vectors has dimension at most seven. Write $E$ for their eight initial vectors' span and $l_i=\dim((U_i+E)/E)$. Specifying the spaces costs at most $q^{n\sum_i l_i+O(1)}$ choices by choosing quotient bases, lifts and intersections with $E$.

For each $i$ use the square of $e_i$ and its products with $l_i$ lifts in $U_i$. The input tensors are independent even in the symmetric square. In a splitting of $E$ the mixed products project to independent tensors in the summands indexed by $e_i$ against a complement of $E$, and the eight squares are independent. The corresponding outputs are independent uniform vectors and must belong to $\sum U_i$ of dimension at most 56. The union bound gives $q^{-8n+O(1)}$.

For $d\ge4$ first exclude proper subalgebras of dimension $d\le s\le n-3$. The probability is at most
$$
 4\sum_{s=d}^{n-3} q^{-s(s-1)(n-s)/2}.
$$
For $s\le n/10$ the exponent saved is at least $0.45s(s-1)n\ge (d+1.4)n$. On $[n/10,n-3]$ the saving is minimized at an endpoint by log concavity and exceeds $n^2$ by order $n^2$ for large $n$.

On the remaining failure event every $d$-space lies in a subalgebra of codimension one or two. Three such subalgebras admit independent choices of annihilating functionals. Indeed after fewer than three choices take a $d$-space on which the chosen functionals remain independent by including dual vectors. Any nonzero functional annihilating a covering subalgebra is then new. The three spaces and functionals have $q^{O(n)}$ choices. For fixed choices the three output coordinates are independent and vanish on the corresponding input squares at a cost of at least $3b_{n-2}$ equations. This gives $q^{-3n^2/2+O(n)}$ and proves the lemma.

Reaching length $d+1$ costs at most $q^{(d+1)n}$ trials times a polynomial and requires the event of the lemma. Summation proves the theorem. All scans use polynomial working space. Each transporter appears once because it determines the image of the fixed generating tuple. $\square$
