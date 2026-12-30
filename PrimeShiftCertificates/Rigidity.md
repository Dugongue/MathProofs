# Rigid pairs with high polynomial calculus degree

This section proves the input lemma for [the shift equations](Projection.md). It uses small translation gadgets in the tradition of [Cai, Fürer and Immerman](https://doi.org/10.1007/BF01305232), rigid constructions as in [Neuen and Schweitzer](https://arxiv.org/abs/1705.03283), and disjunction across characteristics as in [Berkholz and Grohe](https://arxiv.org/abs/1607.04287). See also [Berkholz and Grohe on polynomial calculus for GI](https://arxiv.org/abs/1502.05912). The details below give the rigidity and the literal projections needed here.

Polynomial calculus (PC) uses polynomial equations written with right side zero, linear combinations over the field and multiplication by a variable. A refutation derives $1$. Degree is the largest total degree of a line. Size counts monomial occurrences in the lines.

For colored isomorphism use a variable for each color-compatible pair, with all other entries constant zero. Include Boolean equations, row and column sums equal to one, pairwise exclusion within each row and column, and zero products for pairs of assignments disagreeing on adjacency. Write $\operatorname{Iso}(A,B)$ for this system.

## Lemma 3

For $q=2,3$ and arbitrarily large common parameters $s$, there are rigid nonisomorphic colored graphs $A_q,B_q$ of order $\Theta(s)$ with the same color counts and bounded color multiplicity, for which $\operatorname{Iso}(A_q,B_q)$ requires degree $\Omega(s)$ and size $\exp(\Omega(s))$ over **every field of characteristic different from $q$**.

### 1. Sparse equations with no global symmetry

For large $s$ divisible by seven, take $h$ independent uniform partitions of $s$ points into sets of seven, with $h>7$ a sufficiently large absolute constant. Let $M$ be the matrix of all their indicator rows. We need both of the following properties.

* Full column rank over $\mathbb F_2$ and $\mathbb F_3$.
* Every set of $r$ rows with $1\le r\le R=\lfloor\delta s\rfloor$ meets at least $5r$ columns, with $\delta>0$ constant.

Here and below probability is used only for an existence proof. For a vector of support $u$ to lie in the kernel, no part can contain exactly one support point. For $2\le u\le\alpha s$, this forces the support into at most $\lfloor u/2\rfloor$ parts of each partition. For $\alpha$ sufficiently small, the probability in one partition is at most
$$
 {s/7\choose \lfloor u/2\rfloor}
 \left(\frac{7\lfloor u/2\rfloor}{s}\right)^u
 \le (C u/s)^{u/2}
$$
for an absolute constant $C$, by exposing the positions of the support without replacement. Support one is impossible. There are at most $(2es/u)^u$ vectors for either field at size $u$. Even using only six partitions, the union bound is at most $\sum_{u=2}^{\lfloor\alpha s\rfloor}(2e C^3(u/s)^2)^u=o(1)$ by choosing $\alpha$ small and splitting the sum at $\sqrt{s}$.

For larger support some fixed nonzero value occurs at least $\alpha s/2$ times. In each partition expose the first $\lfloor\alpha s/28\rfloor$ parts in a random order. At every step the conditional probability of seven copies of that value is at least $(\alpha/8)^7$ for large $s$. Such a row has nonzero sum in either field. Thus the failure probability for this vector is at most $\exp(-c_\alpha hs)$ for a positive constant $c_\alpha$. Choose $h$ large enough to union bound over both fields and at most $2\cdot3^s$ vectors.

With $h$ fixed, the probability of a failure of the second condition is at most
$$
 \sum_{r=1}^{R} {hs/7\choose r}{s\choose 5r}(5r/s)^{7r}
 \le \sum_{r=1}^{R}(C_h r/s)^r=o(1).
$$
Indeed within each partition the selected rows sample distinct positions, and the partitions are independent. Choose $\delta$ sufficiently small and split the sum as before. This proves simultaneous existence.

At least $3r$ columns occur exactly once among any such $r$ rows, by counting the $7r$ incidences. In particular
$$
       0<|\operatorname{supp} w|\le R
       \quad\Longrightarrow\quad
       |\operatorname{supp}(M^\top w)|\ge3|\operatorname{supp} w|
       \tag{1}
$$
over either field. Choose $b_q$ outside the column space of $M$ over $\mathbb F_q$, possible since $h>7$.

### 2. Translation gadgets

For $b=0,b_q$ make the following undirected colored graph. For variable $j$ use three separately colored sets of points $x_{j,t},y_{j,t},z_{j,t}$ indexed by $t\in\mathbb F_q$, with colors also specifying $j$. Join
$$
                  x_{j,t} - y_{j,t} - z_{j,t} - x_{j,t+1}.
$$
For each row $i$ with support $S_i$ use a separate color containing the assignments $a:S_i\to\mathbb F_q$ with $\sum a_j=b_i$. Join this point to the seven $x_{j,a_j}$ for $j\in S_i$. Each color has size at most $3^6$.

The paths force any color-preserving map on a variable to commute with successor, hence to translate by $t_j$ on all three sets. An assignment has a unique image determined by its neighbors. Thus maps from the zero graph to the $b_q$ graph correspond exactly to $Mt=b_q$. Automorphisms on either side correspond to $Mt=0$. This proves nonisomorphism and rigidity.

### 3. A low-degree invariant over the proof field

Let the proof field have characteristic different from $q$. Enlarge it to contain a primitive $q$th root of unity $\zeta$. A proof over the smaller field remains a proof there. Use the algebra of functions on $\mathbb F_q^s$ with character basis
$$
                  e_a(t)=\zeta^{a\cdot t},\qquad e_a e_d=e_{a+d}.
$$
The basis assertion follows from character orthogonality since $q$ is invertible. For $D=\lfloor R/4\rfloor$, consider characters indexed by vectors of support at most $D$. Identify indices $a,a'$ if
$$
                    a-a'=M^\top w,\qquad |\operatorname{supp}w|\le R .
$$
Every witness actually has weight at most $2D/3$ by (1). Differences of two witnesses and sums for two successive comparisons have weight at most $4D/3\le R$. Thus (1) proves uniqueness of a witness, and addition proves transitivity. Impose the linear identifications
$$
                        e_a=\zeta^{w\cdot b_q} e_{a'}.
$$
They are consistent because the sum of two witness weights is within the permitted range for each two-step composition and the witnesses compose by addition. The quotient vector space has one dimension per class. In particular $e_0$ survives.

An important qualification is that this is only a vector-space quotient. A linear combination supported on indices of weight at most $d\le D$ that vanishes in the quotient is a sum of the indicated binomials **between those same indices**. This follows by collecting each class using a representative drawn from its support. Multiplying it by a character of weight at most $D-d$ preserves vanishing since it translates both ends and keeps the same witness.

Substitute for every isomorphism variable the indicator of the local translation it requires. For the three variable colors this is the condition $t_j=t'-t''$ for mapping index $t''$ to $t'$. For a row color, mapping $a$ to $a'$ requires $t|_{S_i}=a'-a$. These functions have Fourier support on at most seven coordinates. Each Boolean or conflict polynomial vanishes as a function. In particular two local assignments realized by a common translation agree on equality and on every adjacency test. Variable row and column sums are identically one. For an assignment color both sums equal the indicator of $(Mt)_i=(b_q)_i$. Its Fourier expansion is
$$
             q^{-1}\sum_{\lambda\in\mathbb F_q}
                 \zeta^{-\lambda (b_q)_i} e_{\lambda M_i},
$$
where $M_i$ is the row as an index vector. Each summand before division equals $e_0$ in the quotient by a witness supported on that one row. Thus every axiom vanishes there.

A degree-$d$ polynomial maps to characters of weight at most $7d$. For a PC refutation of degree at most $\lfloor D/7\rfloor$, the multiplication rule on a nonzero line of degree $d$ has $7(d+1)\le D$. Apply the translation property termwise to the multiplying indicator. Linear combinations also preserve vanishing. This would kill $e_0$, a contradiction. This proves the degree lower bound without assuming that the quotient supports arbitrary products.

### 4. Size

The restricted colored system contains the Boolean axioms and has $O(s)$ variables since every color has constant size. Its initial degree is at most two. The [Impagliazzo–Pudlák–Sgall size-degree tradeoff](https://doi.org/10.1007/s000370050024) gives size $\exp(\Omega(s))$. For the formulation for polynomial systems with Boolean axioms see also [Conneryd et al., Section 2](https://arxiv.org/pdf/2503.17022). Applying the inequality at this small system, before the graph is enlarged, is essential.
