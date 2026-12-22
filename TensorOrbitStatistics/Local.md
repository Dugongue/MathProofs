# A local expansion of the full stabilizer law

Let $G=\mathrm{GL}_n(k)^3$, $S=\mathrm{SL}_n(k)^3$ over $k=\mathbb F_q$. Take a uniformly random trilinear form $T$ on three ordered copies of $k^n$, acting by precomposition. Put
$$
 K=\{(aI,bI,cI):abc=1\},\quad H=\operatorname{Stab}_G(T)/K,\quad
 I=\det\operatorname{Stab}_G(T)\le D=(k^\times)^3.
$$
The splitting number of its ordinary orbit into special-linear orbits is $[D:I]$, by the coset formula. Given $T$, a uniform ordinary change therefore gives a specially equivalent tensor with probability $|I|/|D|$. Drawing a uniform ordinary **orbit** instead reweights $T$ by $|H|$. Two independent arrays conditioned on ordinary equivalence reweight the first by $1/|H|$. These statements follow by counting points per orbit.

## Theorem

For three input subspaces $U=(U_i)$ put $|U|=\sum_i\dim U_i$ and define
$$
 A_U=\{g\in G : \operatorname{im}(g_i-1)\subseteq U_i\ \forall i\}.
$$
These groups preserve each indicated subspace and act trivially on the quotients. Let $H_U$ be the image in $G/K$ of the stabilizer inside $A_U$. Write $\mu$ for the Möbius function of the product subspace lattice, so $\sum_{V\le W\le U}\mu(V,W)=1_{V=U}$.

For every fixed nonnegative integer $m$ and every real statistic on subgroups of $G/K$ satisfying $|f(B)|\le |B|$,
$$
 \mathbb E f(H)=\sum_{|U|\le m}\sum_{V\le U}\mu(V,U)\mathbb E f(H_V)
 +O_m(q^{-(m+1)n^2+O_m(n)}).
$$
The estimate is uniform in $f,q$ for sufficiently large $n$. Each local term uses only entries with at least one input in a designated subspace, at most $mn^2$ coordinates in adapted bases, by multilinearity. Equivalently use finite subgroup inversion in $A_V$, which injects modulo $K$ for $n>m$. The probability of a subgroup fixing the form is $q^{-r}$ where $r$ is the dimension of the sum of the images of $\bigotimes_i g_i-1$ for its members. Subtract the probabilities of strictly larger exact stabilizers in descending order.

Thus the formula controls the whole subgroup law in total variation, also with the weights above after normalization. One can restrict to **concise** tensors, meaning all three contractions are injective. For $n\ge2$ failure is equivalent to the preimage of $H$ containing a nonidentity transvection in just one mode. A kernel vector supplies such a transvection and its difference from identity gives the converse. Conciseness has probability at least $1-3q^{n-n^2}$ by a union bound. The inverse-size weight tends to one in mean by order zero below. All the stated normalizations thus have denominators bounded away from zero. For ordinary orbit counts multiply $\mathbb E|H|$ by $q^{n^3}|K|/|G|$. For special-linear counts insert the extra factor $[D:I]$ inside the expectation, at most $q^3$ and absorbed by the error.

## Proof

Let $d_i$ be $n$ minus the largest geometric eigenspace dimension in mode $i$. The fixed-form codimension is at least $n^2\max d_i$. Flatten in a maximizing mode over an algebraic closure. A fixed form intertwines the tensor product on the other inputs with the inverse transpose in that mode. Each Jordan chain of length $l$ gives at most $l(n-d_i)$ free coordinates by the kernel bound for the $l$-th power of an eigenvalue difference.

Call a coset small when represented by $(1+X_i)$ with $\sum_i\operatorname{rank} X_i\le m$. The representative is unique for $n>2m$ by intersection of the large fixed spaces. The expected number of nonsmall members of $H$ is at most the stated error. Indeed $\max d_i\ge m+4$ is covered by counting all $q^{3n^2}$ possible triples. Otherwise the dominant eigenvalues are unique and rational by dimension and Frobenius. There are $q^{O_m(n)}$ possibilities by factoring differences from scalars through bounded-dimensional spaces. If the dominant eigenvalues have product different from one the loss is at least $(n-m-3)^3$ on the product of their eigenspaces. Otherwise normalize by $K$. For $E_i=\ker X_i$ the tensor difference image contains
$$
 \operatorname{im}X_1\otimes E_2\otimes E_3
$$
and its two permutations. Their sum has dimension at least $(\sum d_i)n^2-O_m(n)$ by choosing bases simultaneously adapted to the two subspaces in each mode and counting overlaps. This proves the estimate.

Even when every member is small, their combined image spans may have total dimension greater than $m$. Choose at most $m+1$ members increasing that total until it first exceeds $m$. The common fixed spaces in each mode have codimension $O_m(1)$. The sum of the tensor difference images contains the same three subspaces with individual images replaced by combined spans and kernels by common fixed spaces. Thus the probability for any such list is at most $q^{-(m+1)n^2+O_m(n)}$. There are $q^{O_m(n)}$ lists. Both exceptional events together have even their $|H|$-weighted mass bounded by the claimed error, since the small part always has size $q^{O_m(n)}$ or less.

Off these events write $W$ for the combined spans. Then $H=H_W$ and $H_V=H_{V\cap W}$ for $|V|\le m$ by uniqueness. Expand $f(H_Z)=\sum_{B\le Z}a_B$ on $Z\le W$ by inversion. Thus $f(H_V)=\sum_{B\le V,B\le W}a_B$. Its Möbius transform vanishes unless $U\le W$, when it equals $a_U$. Summing gives exactly $f(H)$. On exceptional events the approximation costs at most $q^{O_m(n)}$ by counting subspaces, bounded-length chains and members of $A_U$. This proves the theorem.

For explicit evaluations see [the first three orders of determinant splitting](Splitting.md) and [complementary formats](Complement.md). These are counting results, with no worst-case comparison algorithm asserted.
