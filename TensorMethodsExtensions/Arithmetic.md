# Exact local lists and a decoder for mixed observations

In the [four-coordinate arithmetic channel](../TensorMethodsApplications/Arithmetic.md), suppose each check is an arbitrary matrix $B$ over an odd prime field $\mathbb F_p$, with rank-error budget one. A signal residue $h\in\mathbb F_p^4$ fits if $\operatorname{rank}(B-C(h))\le1$, where $C(h)$ is multiplication by $h(x)$ modulo $x^4+1$. The receiver also knows $y\in\mathbb Q^4$ and $R\in\mathbb Q_{\ge0}$, with $\|u-y\|_2\le R$ for the integer signal $u$.

**Local list theorem.** The maximum number of fitting residues for a single check is

$$
\begin{cases}
4p-3 & p\equiv1\pmod8,\\
p+1 & p\equiv3,5,7\pmod8.
\end{cases}
$$

Both maxima are attained. All candidates can be listed in $O(p)$ field operations with inversions counted as operations. The key is to branch on the residual matrix, avoiding a scan of $p^4$ messages.

## Split case

Evaluate at the four distinct primitive eighth roots in the prime field, so that multiplication becomes diagonal. Write $G$ for the conjugated observation and $E$ for its residual. The off-diagonal entries of $E$ are prescribed. If all vanish, at most one diagonal entry may be nonzero, giving exactly $1+4(p-1)$ possibilities, attained by $G=0$. Otherwise fix $G_{ij}\ne0$ with $i\ne j$. Rank one forces

$$
E_{kk}=G_{kj}G_{ik}/G_{ij}\quad(k\ne i,j),\qquad
E_{ii}E_{jj}=G_{ij}G_{ji}.
$$

There are at most $2p-1$ pairs solving the second equation. Test the full residual rank for each candidate.

## Two quadratic components

Otherwise $x^4+1$ factors into two irreducible quadratics, since the order of $p$ modulo 8 is two. The quadratic factors are $x^2\pm ax-1$, $x^2\pm a$, or $x^2\pm ax+1$, with $a^2=-2,-1,2$ for residue classes $3,5,7$ respectively. A linear scan finds the required field elements in both cases.

Change basis by reduction modulo the factors. Multiplication is now block diagonal with two $2\times2$ field-multiplication blocks $M_i(h_i)$. Every nonzero difference within one such block is invertible. Hence a prescribed nonzero row acting on $M_i$, or its action on a prescribed nonzero column, determines the field element uniquely by a linear solve.

If an off-diagonal block of the observation is nonzero, assume it is the upper right after exchanging indices. Either its rank exceeds one, making the list empty, or its column space contains the columns of the upper left residual and its row space contains the rows of the lower right residual. A left annihilator and a right annihilator therefore determine both unknown field elements. At most one candidate survives.

If both off-diagonal blocks vanish, the ranks of the two diagonal residuals add. A block exactly equal to a field multiplication fixes its symbol and admits no other symbol at rank distance one. Thus only one block can fail to be a multiplication matrix. Enumerate the $p+1$ possible left kernel lines for that block. Each determines one symbol, and all are distinct since a residual with two kernel lines would vanish. This attains $p+1$ by taking one block of rank one and the other zero. 

## Combining checks

Accumulate local candidates by the Chinese remainder theorem until the modulus product $M$ exceeds $2R$ or all checks are used. For a combined residue $v$, enumerate the lifts $v+Mz$ inside the coordinate box of radius $R$ about $y$, then test the squared distance and remaining checks. Every feasible signal survives. If $M>2R$, each list entry yields at most one possible lift.

With $k$ checks, processed prefix of length $j$, local list sizes $L_i$, and $H_i=\prod_{a\le i}L_a$, the operation count is

$$
O\left(1+\sum_{i=1}^j(p_i+H_i)
 +(k+1)H_j(1+\lfloor 2R/M\rfloor)^4\right)
$$

using $H_0=1$, unit-cost arithmetic and inversions. Empty lists allow immediate rejection. This can still be exponential in input bit length. A small local list is a useful reason to process that check early.

For $p=3,5,7,17$, one can exhaust all residues for each of three observations. They are zero, the projection onto the first coordinate in the displayed factor basis, and $B_{ij}=(i+1)(j+2)$ with indices starting at zero. List sizes are respectively $(1,4,1),(1,6,1),(1,8,1),(65,65,1)$. For zero observations at 3 and 5, $y=(1,1,1,0)$ and $R=7/4$, the unique output is zero.

[Rank-one completion](https://arxiv.org/abs/1407.3254) and [rank-metric decoding](https://arxiv.org/abs/2203.12384) are established topics. The proposed result concerns the exact worst-case list and its use in this mixed channel. A targeted search did not establish priority.
