# Rank loss in tensor powers of an ordinary cube

**Research note for review.** A tempting way to compare three-tensors is to make a square matrix from several copies, invert it and use crossed contractions to recover the original bases. The theorem below rules out a class of such inversions over every finite field. It gives a uniform quantitative obstruction on every input. Obtaining a subexponential comparison algorithm for ordinary cubes remains open.

## 1. The lift and its rank

Let $V_1,V_2,V_3$ be $n$-spaces over a field $F$, let $G=\prod_i\mathrm{GL}(V_i)$ and write $U=V_1\otimes V_2\otimes V_3$. For a triple of nonnegative integers $\alpha$ put
$$
             R_\alpha=\bigotimes_{i=1}^3 V_i^{\otimes\alpha_i}.
$$
Take $\alpha_i+\beta_i=k$ for each $i$, with $1\le k\le n/2$. Fix arbitrary nonzero equivariant quotients
$$
         R_\alpha\twoheadrightarrow L,\qquad
         R_\beta\twoheadrightarrow M.
$$
These include identities, ordinary symmetric and exterior powers, tensor products of those powers, and quotients identifying or combining orders of the slots. No semisimplicity is assumed. A lift is
$$
         P(T)=\Phi(T^{\otimes k})\in L\otimes M,
$$
where $\Phi$ is any fixed $G$-equivariant linear map. Its matrix is the map $M^*\to L$. We allow the finite group itself for finite fields.

**Theorem.** Put $d=|\alpha|$ and suppose $d\ge 3k/2$, interchanging the two sides if necessary. For every $T$,
$$
 \frac{\operatorname{rank}P(T)}{\dim L}
 \ \le
 \frac{\binom{6n+k}{k}}
      {\prod_i\binom n{\alpha_i}}
 \ \le\  (7\mathrm e)^k(k/n)^{d-k}
 \ \le\ (364 k/n)^{k/2}.                 \tag{1}
$$
In particular all square lifts with $k=o(n)$ have rank fraction tending to zero, uniformly in the field. For sufficiently large $n$, every square lift with a chance of being invertible and $k\le n/2$ requires $k>n/8$ and has side at least $2^{3n/16}$. At fixed field size this already precludes explicitly assembling that matrix in $q^{o(n)}$ time.

The estimate even holds for the dimension of the span of images over **all** $\Phi$ simultaneously, with $T,L,\alpha,k$ fixed. Thus repeating the construction and concatenating columns cannot fill the larger side. On that side the proof gives a common containing space depending on $T$ and the chosen quotient alone.

In §4 we prove the same statements for all degree-at-most-$k$ equivariant polynomial maps when one mode retains its ordinary tensor slots. In §5 we address extra identity wires in the uncompressed case.

## 2. Finite-field multilinear components

For one $n$-space $V$ with basis $e_i$, let $r\le n/2$. Given two disjoint ordered lists $A=(a_j)$ and $B=(b_j)$ of $r$ distinct indices each, use the group algebra operator
$$
      \Delta_{A,B}=\prod_{j=1}^r\big[(I+E_{b_j,a_j})-1\big].
$$
Here the terms in brackets act as the transvection on the entire representation minus its identity. On $V^{\otimes r}$, the product kills every basis word missing any $a_j$. The remaining words are exactly permutations of $A$, which it sends to the corresponding permutations of $B$. This follows by expanding one difference at a time. Each named letter has to appear and there are exactly $r$ slots. Use the identity for $r=0$ and products across modes.

Write $\pi$ for the quotient to $L$. For each choice of $\alpha_i$-subsets $A_i$ let $L_A$ be the span of the images of words permuting each of those subsets. Their dimensions have one common value $f$, by basis permutations. Their sum is direct. Indeed $\Delta_{A,B}$ kills all the other summands and acts on $L_A$ like a basis permutation, hence injectively. Consequently
$$
                  \dim L\ \ge\ f\prod_i\binom n{\alpha_i}.        \tag{2}
$$
Also $f>0$. Distinct-letter tuples in the orbit of a fixed word span the entire tensor power when arbitrary basis changes are allowed. To see this, express a dependent pure tuple as a difference of two tuples of larger span by adding a fresh vector at a redundant slot and subtracting the version having just that vector there. Iterate. Thus killing one entire orbit makes the quotient zero.

The span of maps $\pi\sigma$, with $\sigma$ running through all within-mode slot permutations, has dimension at most $f$. Indeed evaluation at one distinct-letter word is injective on equivariant maps by the same orbit argument and these evaluations belong to $L_A$.

Finally, every $\Phi$ in §1 is a sum of permutations of the $k$ slots in each mode followed by rearrangement to the two sides and the quotients. To prove this, take a distinct-letter word using sets $B_i$ of size $k$. It is the image of another word by $\Delta_{A,B}$ with fresh disjoint lists $A_i$. Its $\Phi$ image therefore lies in the image of this operator on $L\otimes M$. By surjectivity from $R_\alpha\otimes R_\beta$ that image is spanned by images of all reordered $B_i$ words. Match the value on the single word by a linear combination of the indicated maps and conclude by the orbit argument.

Together, these arguments use only transvections and basis changes defined over $F$. They also work when the characteristic divides $k!$.

## 3. Sorting equal types of factors

Fix a permutation and flatten $T^{\otimes k}$. Each of the $k$ copies supplies to the $L$ side some subset $S\subseteq\{1,2,3\}$ of its three slots. Write $m_S$ for the counts. For each such vector use a fixed standard order of the copies and slots before applying any $L$-side permutation.

* An empty subset supplies only a scalar.
* A singleton contributes one of $n$ basis vectors.
* A pair contributes one of the $n$ slices of $T$ obtained by fixing the third index.
* A full subset contributes just $T$ itself.

These choices span the column space before quotienting, as seen by contracting with all pure coordinate functionals on the other side. A further quotient on that side only restricts the available functionals. For each of the six singleton or pair types, sort the chosen indices into weakly increasing order. Permuting entire copies within a type is realized by slot permutations on the $L$ side. Thus any cost of undoing these sorts is already included by allowing all maps $\pi\sigma$.

There are at most
$$
     \prod_{1\le |S|\le 2}\binom{n+m_S-1}{m_S}
                    \ \le\ \binom{6n+k}{k}
$$
sorted choices. In fact the bound on the right counts choices across all count vectors at once. Collect the multiplicities of all $6n$ possible items with total at most $k$. They give all six singleton and pair counts. The other two counts are then determined by $d$ and $k$, since the full subsets contribute three slots each and the empty ones none. For each sorted choice all images under $\pi\sigma$ span at most $f$ dimensions by §2. Dividing by (2) gives the first bound, even on the common span. Use $\binom{6n+k}k\le (7\mathrm e n/k)^k$ and $\binom n{\alpha_i}\ge (n/k)^{\alpha_i}$ for the rest. To sharpen the resulting threshold, let $x=k/n$ and $H(u)=-u\log u-(1-u)\log(1-u)$, extended continuously at the endpoints. For $x\le1/8$, taking logarithms of the first bound in (1) gives at most
$$
        -n g(x)+O(\log n),\qquad
        g(x)=H(x)+H(x/2)-(6+x)H(x/(6+x)).
$$
Indeed $\log\binom ab=aH(b/a)+O(\log(a+1))$ by comparing the peak term of the binomial distribution at parameter $b/a$ with its sum. For the denominator the minimum of $\sum_i H(\alpha_i/n)$ under the stated bounds is achieved at $(x,x/2,0)$ up to permutation, by monotonicity on $[0,1/2]$ then concavity. The function $g$ vanishes at zero and is strictly concave on this interval since
$$
 g''(x)=-\frac1{x(1-x)}-\frac1{2x(1-x/2)}+\frac6{x(6+x)}<0.
$$
Moreover $g(1/8)>0$, equivalently $8^{16}16^{16}48^{96}>7^{14}15^{15}49^{98}$. Hence the upper bound is negative for all $1/364\le x\le1/8$ at sufficiently large $n$. Smaller $x$ already force singularity by (1). Finally (2) gives $\dim L\ge 2^d$. This proves the theorem.

## 4. Polynomial lifts retaining one whole mode

Suppose, for instance, $L=V_1^{\otimes\alpha_1}\otimes L'$ and $M=V_1^{\otimes\beta_1}\otimes M'$ where $L',M'$ are quotients for the remaining two modes alone. Allow **any** equivariant polynomial function $P:U\to L\otimes M$ of total degree at most $k$. Its equivariance need only hold at ground-field points. We show it has the form in §1.

Read the output coefficient at the ordered first-mode indices $1,\dots,k$, leaving an $L'\otimes M'$-valued function $H$. If any corresponding input slice $i$ vanishes, $H=0$. Indeed the input is fixed by the transvection taking $e_i$ to $e_i+e_j$, for a fresh $j$ outside that list. Compare the output coordinate having $j$ in place of $i$ before and after that transvection. Its difference is exactly $H$.

Over a finite field reduce polynomial functions by $x^q=x$, which never increases degree. The reduced representation is unique by repeated univariate interpolation. Over an infinite field use ordinary polynomials. The vanishing just proved forces every monomial of $H$ to involve at least one entry from each selected slice. The degree bound implies it uses exactly one from each and no other entries. Therefore $H$ is multilinear in these $k$ matrices. Its linearization is equivariant in the remaining modes. Apply this linear map to the remaining modes of $T^{\otimes k}$, leaving the ordered first-mode legs unchanged. The result agrees with $P$ at our chosen coefficient. By first-mode equivariance they agree on every independent tuple of dual vectors, hence everywhere by the orbit spanning argument. This avoids polarization by division by a factorial.

## 5. Extra identity wires on ordinary tensor powers

Consider a separate class of matrices. On either side the slots may now be $V_i$ or $V_i^*$. Allow sums of placements of copies of $T$ and canonical identity tensors in $V_i\otimes V_i^*$ among these slots. There are no quotients. Let $s$ be the common number of slots per side, so the matrices are $n^s$ square. Assume each term uses a positive number of copies of $T$. Then every such matrix is singular for $s\le n/8$ and sufficiently large $n$.

Indeed one can always use **the left side alone**. With $k$ copies and $b$ identities, $s=3k/2+b>k+b$. Thus at least one factor has two slots there.

On the left form the family of local spaces obtained by allowing a pair of positive slots of different modes to lie in the slice space of $T$ on that pair, or a dual pair of the same mode to lie in the identity line. All other slots are free. A triple on the left belongs to the corresponding pair space by expanding its remaining index. Every placement therefore has image in the sum of these local spaces. The annihilators of these spaces have a nonzero common intersection by the following dimension argument.

In the dual ambient tensor product let $H_i$ be the annihilator associated with a pair $i$. The relative codimension is at most $1/n$. Join pairs sharing a slot, of maximum degree $D\le 2s$. Write $H_S=\bigcap_{j\in S} H_j$. We claim for $i\notin S$
$$
           \dim H_{S\cup\{i\}}\ \ge\ (1-2/n)\dim H_S.
$$
Induct on $|S|$. Remove the neighbors of $i$ from $S$ to obtain $B$. In $H_B$ the slots of $i$ are completely free, so intersecting with $H_i$ loses at most $\dim H_B/n$. This bounds the absolute loss in its subspace $H_S$ too. Reinstating the neighbors using the inductive estimates gives $\dim H_S\ge (1-2/n)^D\dim H_B\ge\frac12\dim H_B$ by Bernoulli's inequality. If there are no neighbors the direct estimate suffices. The claim follows. Thus the intersection has relative dimension at least $(1-2/n)^{\binom{s}{2}}>0$, proving singularity.

This last argument is a tensor-space version of the local lemma dimension induction. It gives a common obstruction even when the placement coefficients depend arbitrarily on the input. The quotient argument in §§1–3 instead gives a much stronger rank loss when all factors come from the cube.

## 6. Scope

Neither bound rules out extracting information from the large kernels, using intermediate quotients depending on the input, or assembling small objects from degrees comparable with or larger than $n$. In particular a determinant construction at degree $n$ is outside (1). The obstruction concerns direct inversion. It supplies no lower bound on ordinary tensor comparison itself.
