# A repair that uses only missing parity gradings

Keep all $nk$ row factors in $P_n^{\otimes k}$, and put $D=k(n-1)$. Index non-anchor labels by the $D$ pairs $(b,j)$ consisting of a copy and a label $j\ge2$. In the common $e_1$ chart let $R$ be the polynomial ring on the non-anchor row coordinates $x_{bij}$. The anchor coordinate in each row is one. A monomial has label weight in $\mathbb N^D$ by counting its variables of each label, including repetitions in one row. Its parity is that weight in $E=(\mathbb Z/2)^D$. Let $\beta=(1,\ldots,1)$.

**Theorem.** Suppose a finite homogeneous evaluation algebra $A=R/I$ for $P_n^{\otimes k}$ has an evaluating functional concentrated in degree $D$. Let $U\le E$ have dimension $t$. Assume only that the subspace $I_D\subset R_D$ respects the quotient grading by $E/U$. Then there is a fully torus-invariant apolar scheme of length at most $2^t\dim_K A$. This holds in every characteristic. In particular $t=o(k)$ gives subexponential overhead at fixed $n$, even if the permanent weight has a face of linear dimension on the starting scheme.

**Proof.** Give $A_D$ its induced grading by $E/U$. Replace the evaluating functional by its component on the coset of $\beta$ and extend it by zero outside degree $D$. This does not change its evaluations on actual tensor coordinates. Every permutation tuple has degree $D$ and parity $\beta$. All other word evaluations were zero and remain zero, as each word has one parity.

Choose a linear map $L:E\to H=(\mathbb Z/2)^t$ whose restriction to $U$ is injective. Use the group algebra $K[H]$, with basis $[h]$ for $h\in H$ and multiplication $[h][h']=[h+h']$. It has dimension $2^t$ in every characteristic. In the algebra $A\otimes K[H]$ replace each variable of label $j$ in copy $b$ by

$$
x_{bij}\otimes [L(e_{bj})].
$$

Evaluate by the projected functional on $A$ and by the coefficient of $[L(\beta)]$ in the group algebra. Every surviving degree-$D$ coefficient must have parity congruent to $\beta$ modulo $U$ and the same $L$ value as $\beta$. Injectivity of $L$ on $U$ forces parity exactly $\beta$. A nonnegative weight of total degree $D$ with all its $D$ entries odd has every entry one. Hence the new functional on $R$ is supported exactly on the permanent label weight. It evaluates all actual words as desired.

Take the quotient of $R$ by the radical of the associative pairing of this functional. Its dimension is at most $\dim(A\otimes K[H])$, since the coordinate homomorphism has kernel inside that radical. The radical is invariant under the full label torus because the new functional is a weight vector. It also contains all degrees above $D$, so the quotient gives the claimed punctual scheme. $\square$

One way to verify the hypothesis is to use a homogeneous generating set for $I$. If the differences between the parities of monomials in each generator span a binary space of dimension $t$, then every generator is homogeneous modulo that space. The hypothesis in degree $D$ can hold even when the analogous condition on generators below that degree fails.

## A full face with one missing parity condition

Assume $D\ge2$ is even. Start with the Boolean square-zero algebra on $z_1,\ldots,z_D$ and write $y=z_1\cdots z_D$. Attach $D$ mutually orthogonal chains $K[w_h]/(w_h^{D+1})$, identifying the chain socles $w_h^D$ with $y$. Concretely take the fiber product over the common residue field and impose the relations $w_h^D-y$. All products of positive-degree elements in different factors are zero. The quotient is standard graded, has one-dimensional degree-$D$ part and length $2^D+D(D-1)$.

For each label $h$ put $z_h$ in all rows of its own copy except the reserved last row, where it is $z_h+w_h$. Take the coefficient of $y$ as the evaluation functional. Each actual row word can use $w_h$ at most once. If such a word contains any other non-anchor factor, the term involving $w_h$ vanishes, and a lone $w_h$ has coefficient zero. Thus the scheme evaluates the external permanent just as the Boolean algebra does.

A visible permutation word using only nonreserved positions evaluates to $y$. The pure power of the reserved coordinate for label $h$ also evaluates to $y$:

$$
(z_h+w_h)^D=w_h^D=y .
$$

Every evaluating functional therefore has nonzero coefficients at the $D$ pure weights $D e_h$. Their simplex contains the permanent weight in its relative interior, so the smallest weight face has dimension $D-1$. Changing any anchor chart covector to another one with value one at $e_1$ divides the row coordinates by a unit congruent to one modulo the maximal ideal. All products of degree $D$ are unchanged because the $(D+1)$-st power of that ideal vanishes. The same full face persists in all these charts.

On the other hand, assigning parity $e_h$ to both $z_h$ and $w_h$ gives a grading modulo $U=\langle\beta\rangle$. Indeed $w_h^D$ has parity zero and $y$ has parity $\beta$, while every other defining relation already respects parity. The theorem therefore applies with $t=1$ over any characteristic. This provides a bounded-cost change of scheme even when all evaluating functionals on the fixed scheme have a full weight face.

## Testing only the parities that occur

An evaluating functional can admit a small tagging algebra even when there is no suitable grading on $I_D$. For such a functional let $B$ be the set of parities of its nonzero coefficients in degree $D$. If a binary linear map $L:E\to(\mathbb Z/2)^t$ sends every member of $B\setminus\{\beta\}$ to a value different from $L(\beta)$, the same group-algebra proof works directly with the given functional. No projection on $A_D$ is required.

This can use one bit even with exponentially many supported weights. For even $D$ use the same Boolean algebra and only two attached chains $u,v$ with $u^D=v^D=y$. Modify the reserved coordinate for label one to $z_1+u$ and for every other label $h$ to $z_h+v$. Actual row words still evaluate the permanent. A chain can contribute through at most $k$ reserved rows. If $n\ge3$, then $k<D$; if $n=2$, each of the two chains occurs in fewer than $D=k$ copies. Thus no chain contributes to a visible coefficient.

In degree $D$, besides $\beta$, the functional has precisely the supported weights $D e_1$ and every weight whose first coordinate is zero. To see the latter, use only reserved coordinates from labels $2,\ldots,D$, with any multiplicities totaling $D$. Their chain part evaluates to $v^D=y$, while the Boolean part lacks label one. A mixed product containing label one and another label has zero chain contribution, so its only possible nonzero weight is $\beta$. The permanent weight lies in the interior of the full degree-$D$ simplex, and the face contains at least $\binom{2D-2}{D}$ supported weights. All the nonpermanent weights have even first coordinate and $\beta$ has odd first coordinate. The single parity test of the first coordinate therefore yields an invariant replacement with overhead at most two, starting from length $2^D+2(D-1)$.
