# Deterministic square-root search for ordinary and special-linear three-tensor isomorphism

## 1. Statement

Write a cube over $k=\mathbb F_q$ as a trilinear form $A:X\times Y\times Z\to k$ on three copies of $k^n$. We seek
$$
                   A(x,y,z)=B(fx,gy,hz)
$$
with all three maps invertible. Special-linear comparison imposes determinant one on all three maps.

**Theorem 1.** There is a deterministic source test and algorithm with the following properties.

* On a uniform source the test accepts with probability at least $1-q^{-n/2+O(\sqrt n+\log^2 n)}$.
* On every accepted source and **every** target the algorithm determines the entire set of attainable determinant triples and gives one witness for every attained triple.
* The test and algorithm together cost at most
$$
             q^{n/2+O(\sqrt n\log(n+1))}\operatorname{poly}(n,\log q)
$$
in bit operations in standard field coordinates. They make no isomorphism oracle calls. On a failed source test the algorithm may report inconclusive.

This is a partial result on [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). The exponent is still linear in $n$. Earlier [square-root enumeration with an ordinary decision query](../AverageSpecialLinearTensorIso/Covariants.md) found matched slices by random collisions after deciding ordinary isomorphism. Here a dimension argument forces a collision even for a worst-case change of basis. It needs a much smaller exceptional probability per slice. We use [the companion invertible-slice estimate](AverageRecovery.md) and prove the needed singular-slice estimate below. No assumption on the stabilizer is needed.

## 2. Pointed lists and the two subspaces

A point is a line in $X$. Regard $M(x)=A(x,-,-)$ as a map $Y\to Z^*$. A noninjective slice map $M$ is given empty lists everywhere. The probability of this defect on a uniform cube is at most $q^{n-n^2}$ by a union bound.

For each point we construct a list of records, each with extra data allowing recovery of maps. A pointed isomorphism induces a bijection of choices giving identical records. For each **fixed** source line $\ell$ the key estimate is
$$
     \Pr[\text{empty list at }\ell]\le q^{-n+O(\sqrt n+\log^2 n)}.
     \tag{1}
$$
The work per line will be $q^{O(\sqrt n\log(n+1))}\operatorname{poly}(n,\log q)$ on every input.

Fix coordinate subspaces of the first modes of dimensions $d=\lceil n/2\rceil$ on the source and $n+1-d$ on the target. Enumerate all their projective points. Require a nonempty list at **every** enumerated source point. This is the source test, with the asserted probability by (1) and a union bound. Empty lists on the target side can just be skipped.

Any isomorphism $f,g,h$ carries some enumerated source line to an enumerated target line, since the image of the first subspace intersects the second in dimension at least one. Thus every attainable determinant triple occurs among the matches of equal records. We distinguish two record types.

* For invertible $M(x)$ use every successful pair and word basis on $M(x)^{-1}M(X)$ from [the companion paper, §§1 and 6](AverageRecovery.md). Conditional on a fixed invertible value of $M(x)$, that paper gives (1). Within an equal-record group take a reference occurrence and recover one map triple from it to each occurrence. For a fixed matching of word bases the ambiguity is exactly the ineffective scalar triples. In the companion convention $P M(x)=M_B(fx)Q$, the translation here is $g=Q,\ h=P^{-\mathsf T}$. Hence store the determinant coset modulo $\{(a^n,b^n,(ab)^{-n}):a,b\in k^\times\}$ with each occurrence.
* For singular slices we will obtain actual ordered bases of the three spaces. Record the tensor in those bases and keep the basis matrices separately. The first $X$ vector will be on the pointed line. Equal records give a map triple by taking the target basis matrices times the inverses of the source basis matrices. Store the three determinants of the basis matrices with each occurrence.

Sort by type and record. Within each group retain one representative with its recovery data per side per determinant label. The ratios of labels, expanded by the scalar ambiguity in the invertible case, give exactly the attainable determinants for the group. Compose maps through the reference or use the basis matrices and adjust by scalars as needed. Each group costs at most a polynomial in $q,n$ beyond the processing of its individual occurrences. Sorting and all these operations stay within the theorem's bound.

## 3. Walking through singular slices

Take $e=2+\lceil\log_q n\rceil$, $m=4e$ and assume $n$ sufficiently large. Bounded dimensions can be handled by exhaustive search. Starting at $[x_1]=\ell$ with singular slice, build a path of projective points
$$
          x_1,y_1,z_1,x_2,y_2,z_2,\ldots,x_{m-1},y_{m-1},z_{m-1},x_m
$$
in cyclic mode order. An edge means that the contraction on its two endpoints is identically zero on the third space. Always take **all** choices in the next kernel. These kernels are nonzero. Each vertex reached has a nonzero kernel on its previous side, hence on the other side too by squareness.

Discard a branch when the kernel to be enumerated has dimension above $t=\lceil2\sqrt n\rceil$ or a new line is dependent on earlier lines of its mode. For each completed path try every nonzero scaling of its vectors. Write $M_i=M(x_i)$.

Use an extension $K/k$ of degree $e$ with a fixed ordered basis, common to both inputs. It can be constructed deterministically in $q^{O(e)}$ time up to polynomial factors by trying monic polynomials and testing irreducibility. After the path scalings are chosen try every invertible $D$ among the $q^{em}$ combinations of the $M_i$ over $K$. Expand each $D^{-1}M_i$ in the fixed field basis into $e$ matrices over $k$, giving an ordered list of operators on $Y$. Start with $y_1$ and greedily adjoin independent images under these operators, processing retained vectors in queue order and applying operators in list order. If they do not span, skip this choice.

For each vector of this basis of $Y$ take its $D$ image and expand it into $e$ vectors in $Z^*$ over $k$. Keep the first independent vectors in this order to form a basis of $Z^*$. They span since already the $K$-span contains the whole image of $D$. Take the dual basis of $Z$. In these coordinates choose the $X$ basis starting at $x_1$, extending its slice by the first independent vectors of the reduced echelon basis of $M(X)$ in a fixed entry order, and pulling back by $M$. All the choices as a family commute with pointed isomorphisms. Indeed the operators transport by conjugation with $g$, the $D$ images transport by $h^{-\mathsf T}$ and the slice coordinates agree in the transported bases. The branching bound gives at most $q^{O(mt+em)}$ choices times polynomial work, including failed paths. It remains to bound the probability that no choice works.

## 4. Cost of a path

All probabilities here concern the uniform tensor with the initial line fixed. Across all nonzero directions in all three modes, the chance of any slice of nullity greater than $t$ is at most $12q^{n-t^2}$. For a fixed slice the union bound over $t$-dimensional kernel subspaces gives $4q^{t(n-t)-nt}$ using the Gaussian product formula.

For a specified path of $j$ edges with independent vertices within each mode, complete the vertices to bases. Each edge forces a coordinate line of $n$ tensor entries to vanish. Different such lines meet in at most one entry. Thus the edge event has probability at most $q^{-nj+\binom j2}$. There are at most $q^{nj}$ choices for the vertices following the first.

Consider a first dependence at the next step. There are at most $q^{j+1}$ possible new lines in the earlier span. The current endpoint is a fresh basis vector of its mode. Its only previous incident edge was to the other mode than the one just chosen for the dependent vertex. In the matrix slice of this endpoint, the preceding incident edge kills one row or column. Every earlier edge not using the endpoint kills at most one entry in the slice. Thus the new edge to any specified nonzero vector on the opposite side imposes at least $n-1-j$ fresh independent conditions, by considering all untouched rows or columns. The initial step has no possible dependence. Summing over prefixes bounds the probability of any first dependence by $q^{-n+O(m^2)}$.

It therefore suffices to show that, **conditional on the edges of any fixed independent completed path**, the chance of failing to construct bases is at most $q^{-n+O(m^2)}$. Multiplying by the sum of path probabilities costs only $q^{O(m^2)}$. This conditioning imposes just the stated zero entries, with every remaining entry independent uniform. In particular we never condition on a path being selected by a search order.

Use coordinates in which the marked vectors are initial basis vectors. On every $M_i$ the edges $y_j,z_j$ impose zeros in the first $m-1$ diagonal positions. In addition $M_i$ kills $y_i$ if $i<m$, and has zero row at $z_{i-1}$ if $i>1$. There are no other restrictions on these $m$ matrices. They are independent.

## 5. An invertible combination despite the forced zeros

Put $Q=q^e$ and $Y_0=\langle y_1,\ldots,y_{m-1}\rangle$. A bar denotes projection to $Y/Y_0$ or its extension to $K$. It will suffice to try $n$ particular combinations over $K$. Choose $n$ distinct $c_j\in K$ and let $u$ be the row of the $e$ field basis elements. Use coefficient rows
$$
                  a_j=(u,c_j u,u,c_j u),\qquad D_j=\sum_i a_{ji}M_i.
$$
Write $\pi$ for deletion of any one coordinate. For each $j$ the map
$$
               K\longrightarrow k^{m-1},\qquad
               b\longmapsto \operatorname{Tr}_{K/k}(b\pi(a_j))
$$
is injective and the image spaces for distinct $j$ meet only at zero. Indeed one of the two copies is intact, and on it equality forces $b=b'$ and $bc_j=b'c_{j'}$ by nondegeneracy of the field trace pairing.

The probability that some $D_j$ kills a nonzero vector of $(Y_0)_K$ is at most $n Q^{m-1}Q^{-(n-m+1)}$. For any fixed such vector choose a nonzero coordinate. Outside the first $m-1$ rows the free coefficients in this column range independently over $k$ with at most one slice missing. Their weighted sum is uniform on $K$ by the intact copy of $u$. Rows are independent.

Suppose every $D_j$ is singular and choose a projective kernel vector $[v_j]$ over $K$ for each. We may assume $\bar v_j\ne0$. For each deletion $\pi$ consider the $k$-linear maps
$$
       L_{j,\pi}(b)=\operatorname{Tr}_{K/k}
                      \big(b\,\pi(a_j)\otimes\bar v_j\big),
       \qquad b\in K,
$$
where trace acts entry by entry in the chosen coordinates. Each is injective by looking at one nonzero coordinate of $\bar v_j$. Their image spaces are unchanged by rescaling the $v_j$.

Call a prefix of length $s$ independent if for each deletion these $s$ image spaces form a direct sum over $k$. For any fixed independent prefix, its kernel equations have probability exactly $Q^{-ns}$. Indeed, in each row look only at columns outside $Y_0$. There is at most one slice with a forced zero row. Delete that slice, or any one if none is forced. The coefficients of the $es$ scalar equations in that row are precisely the trace expressions above on a basis of $K$, hence have full rank. Different rows use independent variables.

The number of projective vector choices per index is $P=(Q^n-1)/(Q-1)$. Consequently the probability of a full independent sequence of kernel witnesses is at most $(P Q^{-n})^n\le (Q-1)^{-n}$. Passing to the extension here avoids the loss from $q-1=1$ in the binary field.

It remains to bound the first failure of independence, after $s$ successful indices. For some deletion, some nonzero tuple $(b_1,\ldots,b_s)\in K^s$ satisfies
$$
          \sum_{j\le s} L_{j,\pi}(b_j)\in
          U_{s+1}\otimes_k(Y/Y_0),
          \qquad U_{s+1}=\{\operatorname{Tr}_{K/k}(b\pi(a_{s+1})):b\in K\}.
$$
This necessary condition does not involve the next kernel vector. Fix the deletion and the tuple. At any index $j$ with $b_j\ne0$, a $k$-linear functional annihilating $U_{s+1}$ can be chosen nonzero on the image space associated with $a_j$, by disjointness. Apply it in the first tensor factor. For independent uniform vectors $v_i$ in $K^n$ this gives a uniform vector in $Y/Y_0$, since at index $j$ each remaining coordinate is a nonzero linear functional of one uniform field element. The probability of zero is $q^{-(n-m+1)}$.

Union over the at most $Q^s$ tuples before passing to projective vectors, so that the resulting event is invariant under all rescalings. Conditioning the vectors to be nonzero costs at most $(1-Q^{-n})^{-s}\le2$. Thus the probability that some independent prefix of kernel witnesses admits this first failure is at most
$$
             2m (P Q^{-n})^s Q^s q^{-(n-m+1)}
          \le 2m (1-1/Q)^{-s} q^{-(n-m+1)} .
$$
Here the count of eligible projective prefixes was multiplied by the exact kernel probability for each independent one. Since $Q\ge4n$, the extra factor is bounded for $s\le n$. Summing over $s$ proves failure probability at most $q^{-n+O(m^2)}$ for finding an invertible combination.

## 6. Why the ordered basis spans

We show that except with probability $q^{-n+O(m^2)}$ under the same edge conditioning, there are no subspaces
$$
            U\subset Y,\qquad W\subset Z^*,\qquad
            0<\dim U=\dim W=s<n,\qquad M_i U\subseteq W\ \text{for all }i .
            \tag{2}
$$
All subspaces in this assertion are over $k$. For fixed $U,W$ a free matrix subject only to one missing column and one missing row pays at least $(s-1)(n-s-1)$ independent equations. Indeed one projects $U$ off the missing column and maps the remaining output hyperplane to $Z^*/W$. Requiring the additional diagonal zeros can reduce the cost by at most $m-1$ for each matrix.

For $2\le s\le n-2$ the product bound before this loss is at least $s(n-s)/4$. For $s=1$ the line $U$ can be the missing column line for at most one matrix. For all others the cost before diagonal loss is at least $n-2$. For $s=n-1$ at most one missing-row hyperplane can be $W$, and again the remaining costs are at least $n-2$ each. The matrices are independent. There are at most $16q^{2s(n-s)}$ choices of $U,W$ at dimension $s$. Since $m\ge12$, summing these bounds gives the claim.

Now fix any invertible combination $D$ over $K$. If the queue construction stops early, its nonzero proper span $U$ over $k$ is invariant under every coefficient matrix of $D^{-1}M_i$. Thus $M_i U_K\subseteq D U_K$ for every $i$. But the extension of $W=\sum_i M_i U$ contains $D U_K$ by the defining combination, so $W_K=D U_K$. This gives (2), a contradiction. This argument is why a basis over the original field is recovered even when invertibility was obtained over an extension.

Sections 4–6 establish the required bound on singular initial slices jointly with failure, without any division by the probability of singularity. Together with §2 this proves Theorem 1. $\square$

## 7. What would improve the exponent?

There is an elementary limit to the two fixed lists of points. If predetermined sets $L,R$ of points are required to meet under every unknown linear change of basis, the average of $|f(L)\cap R|$ over $f\in\mathrm{GL}_n(k)$ is $|L||R|/|\mathbb P^{n-1}(k)|$. Hence their product must be at least $|\mathbb P^{n-1}(k)|$. The larger list needs at least its square root. This bound concerns only the fixed-list strategy. It leaves open input-dependent selection and the requested $q^{o(n)}$ regime.
