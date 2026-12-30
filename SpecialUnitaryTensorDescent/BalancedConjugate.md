# A balanced embedding commuting with conjugation

Over $k=\mathbf F_4$ with $\bar x=x^2$, the determinant-profile embedding (1) in *Balanced special unitary comparison over the four-element field* can additionally be chosen to satisfy
$$
 \overline{S(T)}=S(\bar T).
$$
The inputs are concise and have dimensions divisible by three, as in that formula. We give the changes, retaining linear side length, balance, equal dimensions and the same exact profile on every input pair.

## 1. Paired sheets

Keep the notation and construction of the balanced embedding. Identify the nine labels with $(a,b)\in(\mathbf Z/3)^2$ according to $X^a Z^b$ on the full set. Put $\pi(a,b)=(a,-b)$. Choose numbers $w_l$ from $0,\ldots,5$, constant on each of the six $\pi$-orbits and distinct across them. Use
$$
 r_{i,S}=R+2\sum_{l\in S}w_l
$$
on triples and keep the original full-set multiplicities. Thus triple multiplicities remain even and coincide on $S,\pi S$.

For each triple $S$ use two sheets of equal multiplicity $r_{i,S}/2$. On the first sheet use $I,X,Z$ in any fixed order on its three labels. On the second sheet at label $l$ take the entrywise conjugate of the first sheet's matrix at label $\pi l$ on $\pi S$. In particular this rule applies to triples fixed by $\pi$. Other terms are unchanged.

All balance calculations apply sheet by sheet. The triple rank bound applies to conjugate triples in any order. The single-label rank now equals
$$
 2n_i+3r_{i,*}+3\left(28R+42w_l+14\sum_j w_j\right),
$$
where the sum is over the nine labels. Every contraction using at least two labels has rank at least $98R$, greater than every displayed rank. Thus a comparison can only permute tag labels inside $\pi$-orbits. The support intersections still identify the full paired private blocks, which use all labels, and take each combined triple block to the corresponding permuted triple block.

## 2. No additional determinants

On the full block the label of $I$ is fixed, so comparison gives conjugation up to scalars as in Section 4 of the balanced embedding. The label of $X$ is also fixed. Therefore commutation with $X$ preserves the second index $b$ of every label, by $ZX=\omega XZ$. Since the first index $a$ is already fixed, all labels are fixed individually. The full block therefore still gives determinant one on both private sides and total tag determinant one.

We verify the same private determinant assertion on a combined triple, allowing possible mixing of the sheets. Denote its three block matrices by $L_0,L_1,L_2$ in a common order on the labels. The comparison equations on its two private sides are
$$
 \lambda_j A L_j B^t=L_j .
$$
Consequently $A$ conjugates $P=L_1 L_0^{-1}$ and $Q=L_2 L_0^{-1}$ to fixed scalar multiples of themselves. In each three-dimensional copy they are Weyl matrices up to third-root scalars with independent exponent pairs. Indeed the three original pairs were noncollinear, also after conjugation. Thus $P^3=Q^3=I$ and $QPQ^{-1}P^{-1}$ has scalar value $\xi=\omega$ or $\omega^2$ on each copy.

The two eigenspaces for this commutator are preserved by $A$. Within either nonempty eigenspace we have $QP=\xi PQ$. Take a basis of the $1$-eigenspace of $Q$ there and its images by $P,P^2$. These form a basis since $P$ cyclically permutes the three eigenspaces of $Q$. Thus $P,Q$ are the usual shift and diagonal pair with root $\xi$, tensored with an identity. As in the balanced embedding, every required scaling is realized by a power product of this pair, and every element of the remaining centralizer has determinant a cube. Both determinants are one. This proves $\det A=1$ and the equation at label zero gives $\det B=1$ by divisibility of the dimension by three. The proofs for all other spaces and the lift of each input comparison are unchanged.

## 3. Descent of the coordinates

Write $S_0(T)$ for the construction so far. In each mode use a permutation matrix $J$ relabeling tags and copy spaces by $\pi$, and exchanging each first sheet of $S$ with the second sheet of $\pi S$ on both paired private sides. Fix the full private spaces and the original $H_i$ pointwise. These permutations are involutions. Because $\overline{X^a Z^b}=X^aZ^{-b}$ and the payload embedding is defined over the prime field,
$$
 J\,\overline{S_0(T)}=S_0(\bar T)
$$
with all three permutations acting.

In each mode choose a unitary matrix $C$ with $J\bar C=C$. Indeed the fixed vectors of $v\mapsto J\bar v$ include all fixed coordinate axes and, on each exchanged pair, the vectors $(\omega,\omega^2)$ and $(\omega^2,\omega)$. This pair consists of isotropic vectors $u,v$ with pairing one. There is a fixed coordinate axis of norm one to start. Given an orthogonal unit vector $e$, replace $e,u,v$ by $e+u,e+v,e+u+v$. They are orthonormal fixed vectors. Iterate over the pairs to obtain the columns of $C$. Taking determinants also gives $\det C=1$.

Finally take $S(T)=C^{-1}S_0(T)$ with all three basis changes. They preserve balance and the profile, and $\bar C^{-1}=C^{-1}J$ gives the asserted coefficientwise equality.
