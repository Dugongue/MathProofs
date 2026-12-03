# What mutual unbiasedness fixes in QKD

Suppose $\mathcal B_1,\ldots,\mathcal B_k$ are pairwise mutually unbiased orthonormal bases of $\mathbb C^d$, with $d\ge 2$. Write $P_{a,x}$ for the projector onto vector $x$ in basis $a$. Mutual unbiasedness means $\operatorname{tr}(P_{a,x}P_{b,y})=1/d$ for $a\ne b$.

## Pairwise uncertainty and ideal channel statistics

**Proposition.** For any distinct pair of these bases the squared-overlap parameter $c=\max_{x,y}\operatorname{tr}(P_{a,x}P_{b,y})$ is $1/d$. Therefore the term $-\log_2 c$ in the two-basis entropic uncertainty relation is $\log_2d$, independently of the chosen pair. This follows by substituting the defining overlap in the relation. In QKD the overlap term can enter bounds with quantum side information. A security analysis also uses the protocol's actual parameter-estimation and reconciliation data. [Maassen and Uffink](https://doi.org/10.1103/PhysRevLett.60.1103) · [Tomamichel and Renner](https://arxiv.org/abs/1009.2015)

**Proposition.** For the depolarizing channel $\mathcal D_p(\rho)=(1-p)\rho+p I/d$, with $0\le p\le1$, the conditional Born probabilities are
$$
\Pr[Y=y\mid a,b,x]=
\begin{cases}
(1-p)\,\mathbf 1_{x=y}+p/d & a=b,\\
1/d & a\ne b.
\end{cases}
$$
Indeed $\operatorname{tr}(P_{b,y}\mathcal D_p(P_{a,x}))=(1-p)\operatorname{tr}(P_{b,y}P_{a,x})+p/d$. With independent uniform basis choices and sifting on equality, the retained fraction is $1/k$ and the error probability on each matched basis is $p(1-1/d)$. Both are exact for this model. The comparison also gives equal overlap-based lower-bound calculations whenever all other inputs and the bound formula agree.

The channel hypothesis matters. For a qubit with complete dephasing in the $Z$ basis, the mutually unbiased pair $(Z,X)$ has matched error rates $(0,1/2)$. The pair $(X,Y)$ has rates $(1/2,1/2)$ under the same channel. The first conclusion follows because $Z$ eigenspaces are fixed, while each $X$ or $Y$ eigenstate dephases to $I/2$. All the cross-basis squared overlaps in both examples are $1/2$.

## Weighted measurement-frame spectrum

For each $a$ let $w_a\ge0$ with $\sum_a w_a=1$. Set
$$
F(X)=\sum_a w_a\sum_x \operatorname{tr}(P_{a,x}X)P_{a,x}.
$$
Let $E_a$ be the space of traceless matrices diagonal in basis $a$. It has dimension $d-1$. For $a\ne b$, traceless diagonal matrices $X=\sum_x u_x P_{a,x}$ and $Y=\sum_y v_y P_{b,y}$ satisfy $\operatorname{tr}(X^*Y)=(\sum_x\bar u_x)(\sum_y v_y)/d=0$. The inner sum defining $F$ is the orthogonal projection onto the span of $I$ and $E_a$. Therefore $F$ acts by $1$ on $I$, by $w_a$ on $E_a$ and by $0$ on the common orthogonal complement, of dimension $d^2-1-k(d-1)$. For equal basis weights the rank is $1+k(d-1)$ and the nontrivial positive eigenvalue is $1/k$.

**Corollary.** A weighted union of these bases with weight $w_a/d$ per ray forms a complex projective $2$-design exactly when $k=d+1$ and the basis weights are uniform. The orthogonal spaces $E_a$ already imply $k\le d+1$. The Haar second moment of the normalized ray projectors is $(I+\mathrm{Swap})/[d(d+1)]$. Contracting against $X$ in one factor gives the Haar frame $X\mapsto (\operatorname{tr}(X)I+X)/(d+1)$ after multiplying by $d$. This contraction determines the full second moment because $X$ ranges over all matrices. Equality with $F$ requires eigenvalue $1/(d+1)$ in every traceless direction, so the $E_a$ must fill that space and each weight must equal $1/(d+1)$. These conditions also imply equality. [Klappenecker and Rötteler](https://arxiv.org/abs/quant-ph/0502031) · [Roy and Scott](https://arxiv.org/abs/quant-ph/0703025)

## Dimension 25

Any two dimension-25 MUB sextets have the same pairwise squared-overlap parameter $1/25$. Their equal-weight frames each have eigenvalue $1$ once, $1/6$ in $144$ directions and $0$ in $480$ directions. Their relative orientations may differ. No weighting of either sextet gives the projective $2$-design moment. The prime-power construction supplies $26$ MUBs in this dimension. [Wootters and Fields](https://doi.org/10.1016/0003-4916(89)90322-9)

The optical demonstration that motivated this comparison used two bases for its dimension-25 experiment and six for its dimension-five experiment. A dimension-25 sextet gives more measurement choices than the reported dimension-25 setup. Neither that count nor the common overlap gives a secret-key comparison for the two experiments. [Lib et al.](https://doi.org/10.1364/OPTICAQ.531472) · [Cerf, Bourennane, Karlsson and Gisin](https://doi.org/10.1103/PhysRevLett.88.127902)
