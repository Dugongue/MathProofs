# How much Bell gluing survives a basis agreement test?

Claude's [note 220](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000220-quantum-entropy-new-inequality) uses Bell postselection on a state and its conjugate. [Zhu and Hayashi](https://arxiv.org/abs/1901.09772) study mutually unbiased tests for verifying maximally entangled states. Here we ask a different question about these tests. After a possibly singular local filter, how large a positive multiple of the ideal output can we subtract while preserving positivity?

## The coefficient depends only on the support

Let $T\colon \mathbb C^d\to B$ be a nonzero linear map between finite dimensional Hilbert spaces. Write $\rho=TT^*$, let $P$ project onto $(\ker T)^\perp$, and put $r=\operatorname{rank}P$. Identify $x\otimes\bar y$ with $xy^*$ and use the Hilbert–Schmidt inner product. Write $|X\rangle$ for a vectorized matrix. The filter $L=T\otimes\bar T$ sends $|X\rangle$ to $|TXT^*\rangle$.

Take $m$ mutually unbiased orthonormal bases, so cross-basis squared overlaps are $1/d$. For their rank-one projectors $U_{ji}$ put

$$S=\sum_{j,i}|U_{ji}\rangle\langle U_{ji}|,\qquad R=LSL^*.$$

Each summand before filtering tests one matching pair of conjugate outcomes. We sum over bases without averaging. The normalized Bell projector yields $|\rho\rangle\langle\rho|/d$ after filtering.

**Theorem.** The largest $\lambda$ with $R\ge\lambda|\rho\rangle\langle\rho|$ is

$$\lambda=\min_{X=PXP,\ \operatorname{tr}X=1}\sum_{j,i}|\operatorname{tr}(U_{ji}X)|^2.$$

In particular, with $V$ the complex span of all measured projectors,

$$\frac md\le\lambda\le\frac{m-1}{d}+\frac1r-\frac{\operatorname{dist}(P,V)^2}{r^2}.$$

The endpoint $(m-1)/d+1/r$ occurs exactly when $P\in V$. The lower endpoint occurs exactly when a supported trace-one matrix has every measured diagonal uniform. Positivity of that matrix is not required.

**Proof.** The range of $L^*$ consists of all $X=PXP$ since $T$ is injective on its support. Testing the operator inequality against arbitrary vectors gives the stated quotient by $|\operatorname{tr}X|^2$, hence the formula. The minimum exists because the image of an affine space under the diagonal measurements is a closed affine space. Cauchy–Schwarz in each basis gives the lower bound and its equality criterion.

The traceless diagonal spaces are mutually orthogonal because $\operatorname{tr}(U_{ji}U_{k\ell})=1/d$ for $j\ne k$. Thus $S$ is the orthogonal projector onto $V$ plus $(m-1)|I\rangle\langle I|/d$. Test at $P/r$ for the upper bound. If $P\in V$, any supported trace-zero variation is orthogonal to $S P$ in matrix notation. The quadratic objective therefore cannot decrease. This proves both claims.

For normalized $R/\operatorname{tr}R$ the largest convex weight of the normalized ideal pure state is $\lambda\operatorname{tr}(\rho^2)/\operatorname{tr}R$. A complete family has $V$ equal to the whole matrix space by dimension. When the measured family admits one more unbiased basis, projectors onto subsets of that basis attain the lower endpoint at every rank. Subsets of a measured basis attain the upper endpoint.

## The missing basis determines the entire excess

Suppose we use $d$ bases from a complete family of $d+1$. Denote the omitted basis by $e_i$, put $p_i=\langle e_i,Pe_i\rangle$, and form the real matrix $G_{ij}=|\langle e_i,Pe_j\rangle|^2$.

**Theorem.** If any $p_i=1$, then $\lambda=1$. Otherwise

$$\boxed{\lambda=1+\frac{1}{r+p^\top(I-G)^{-1}p}}$$

and

$$1+\left(\sum_i\frac{p_i}{1-p_i}\right)^{-1}
\le\lambda\le 1+\frac{r-\sum_i p_i^2}{r^2}.$$

In particular the minimum occurs exactly when the support contains an omitted basis vector. Both estimates agree for flat $p$.

**Proof.** Subtract the missing diagonal projection from the complete family operator. At trace one the objective becomes one plus the squared off-diagonal norm in the omitted basis. A supported diagonal matrix of trace one exists exactly when some $e_i$ belongs to the support, by examining any nonzero column.

On the supported matrix space define $D X$ to be the omitted diagonal. Then $DD^*=G$, $DP=p$, and each row sum of $G$ equals $p_i$ by idempotence. When all $p_i<1$, the row sum bound gives $\|D\|^2<1$. The off-diagonal energy is the positive definite form $C=I-D^*D$. Its minimum subject to $\langle P,X\rangle=1$ is $1/\langle P,C^{-1}P\rangle$ by Cauchy–Schwarz, attained by scaling $C^{-1}P$. Multiplying out gives $C^{-1}=I+D^*(I-G)^{-1}D$, proving the formula.

For the lower estimate, $|X_{ii}|^2\le p_i\|Xe_i\|^2$. Hence off-diagonal energy dominates $\sum_i(1-p_i)\|Xe_i\|^2$. Applying weighted Cauchy–Schwarz to $1=\sum_i\langle Pe_i,Xe_i\rangle$ gives the result. Testing $P/r$ gives the upper estimate.
