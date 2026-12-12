# A lower-weight test for a third of the label dimension

**Research draft.** We refine the case $r=3$ of [marked-subspace comparison](Operators.md) using [simultaneous pointed recovery](ScalarHull.md) and [descent of witnesses](Descent.md). Fix $k=\mathbb F_q$ of characteristic $p$ and use the matrices of [Intrinsic endomorphisms](../TensorIntrinsicSubspaces/Intrinsic.md) on an ordinary balanced tensor. Write
$$
           A=N_X^{\mathsf T},\qquad B=H_X^{\mathsf T},
           \qquad L=[A,B],\qquad P=[L^2,A].
$$
Brackets denote commutators. Set
$$
 d=\begin{cases}
         30 & p=2,\\
         22(p-1)& p>2,
    \end{cases}
 \qquad \eta=d/(q-1),\qquad h=\lceil\eta\rceil .
$$

**Theorem.** The single test $P\ne0$ suffices for the module step with lower cutoff one and upper cutoff $1+n/3$. Including the pointed tests, the probability of acceptance simultaneously over all source presentations is at least
$$
       q^{-h\eta}\prod_{s=h+1}^\infty
       \left(1-\frac{1+(q-1)(q^\eta-1)}{q^s}\right)
                     - q^{-n+O_q(\sqrt n)}
       \tag{1}
$$
for sufficiently large $n$. The product is positive. The deterministic polynomial-space algorithm lists all transporters exactly on acceptance against every target in time
$$
                   p^n\operatorname{poly}_q(n)+q^{n/3+O_q(\sqrt n)}.
$$
For $q=8$ the constant term in (1) is $8^{-150/7}$ times a positive product. This is a small lower bound and gives no estimate on the cost of completing declined cases.

## 1. Removing large composition factors

Let $\mathcal C$ be the common centralizer algebra of $A,B$ acting on $V=X^*$, with radical $J$. A simple type $S$ of dimension greater than $n/3$ occurs in $V$ with multiplicity at most two. Every word in $A,B$ preserves the filtration $J^iV$ and acts on the copies of $S$ in a semisimple layer by a matrix over the finite field $\operatorname{End}_{\mathcal C}(S)$.

If only one layer contains $S$, these matrices have size at most two on its multiplicity space. Their commutator has trace zero and therefore has scalar square by Cayley–Hamilton in size two. Hence $P$ kills the $S$-part of that layer. Its image contains no $S$ as a composition factor. Indeed if this is layer $i$, then $P(J^iV)$ modulo $J^{i+1}V$ has no $S$, and neither $J^{i+1}V$ nor $V/J^iV$ contains $S$.

If two layers contain $S$, each has multiplicity one. Thus $L$ kills the $S$-part of each. For the first occupied layer $i$, $LV$ modulo $J^{i+1}V$ has no $S$ by the same image and quotient argument. Applying $L$ a second time eliminates the second occupied layer as well. Indeed $LV\cap J^{i+1}V$ has only one possible remaining layer containing $S$, and $L$ kills its $S$-part. The quotient of $LV$ by that intersection already lacks $S$. Hence $L^2V$ has no $S$ as a factor. Since $PV\subseteq L^2V+A(L^2V)$, the same holds for $PV$ by linearity over $\mathcal C$.

Thus if $P\ne0$ a minimal nonzero submodule in its image has dimension at most $n/3$. Use [composition series](../TensorIntrinsicSubspaces/Modules.md) and the linear intertwiner equations of [Short subspaces, §3](../TensorIntrinsicSubspaces/ShortSubspaces.md) to choose and transport it.

## 2. A witness on seven labels

Use the perturbation of [Intrinsic endomorphisms, §§3,6](../TensorIntrinsicSubspaces/Intrinsic.md), with tensor $I+tR$ on seven labels $a,b,c,u,v,y,z$. Set $R$ equal to an indeterminate $\alpha$ on all cyclic rotations of $(a,u,v)$ and $(b,u,v)$, to another indeterminate $\beta$ on all cyclic rotations of $(b,y,z)$ and $(c,y,z)$, and zero elsewhere. Put $\lambda=\alpha^3$ and $\mu=\beta^3$.

In that perturbation the matrix with entries
$$
       M_{ij}=\sum_{s,t'} R_{i s t'}R_{s t' j}R_{t' j s}
$$
is symmetric. Its only off-diagonal pairs are $ab$ and $bc$, with entries $\lambda$ and $\mu$. Indeed the common ordered pair in two supported triples must be $(u,v)$ or $(y,z)$. The diagonal entries at $a,b,c$ are $\lambda,\lambda+\mu,\mu$. By cyclic symmetry the same calculation holds in mode $Y$.

In characteristic two the first nonscalar terms of $A,B$ occur at orders three and six respectively. Their coefficients on the three indicated indices are
$$
 C=\begin{pmatrix}0&\lambda&0\\ \lambda&0&\mu\\ 0&\mu&0\end{pmatrix},
 \qquad
 H=\operatorname{diag}(\lambda^2,\lambda^2+\mu^2,\mu^2).
$$
There are no off-block entries in these coefficients. The commutator $[C,H]$ is the symmetric path matrix with edge entries $x=\lambda\mu^2$ and $y_0=\mu\lambda^2$. Thus the $ab$ entry of $[[C,H]^2,C]$ is
$$
          x y_0\mu+\lambda y_0^2
            =\lambda^3\mu^2(\mu^2+\lambda^2)\ne0.
$$
This is the order-21 coefficient of the corresponding entry of $P$.

In odd characteristic the leading matrices after scalar subtraction are both at order three. On $a,b,c$ the first coefficient $C$ has off-diagonal pairs $-\lambda,-\mu$ and diagonal $H=-4\operatorname{diag}(\lambda,\lambda+\mu,\mu)$, up to adding a scalar matrix. The second coefficient is diagonal with the same $H$ up to a scalar. Again there are no off-block entries. The skew-symmetric path matrix $[C,H]$ has two nonzero edge entries. Its square has nonzero $ac$ entry and zero $ab,bc$ entries. Consequently the $ac$ entry of $[[C,H]^2,C]$ is the nonzero $ac$ entry of the square times $H_{cc}-H_{aa}\ne0$. This proves generic nonvanishing in order 15.

In each case the scalar invariant $D$ has constant term one. Over a finite extension we can therefore specialize to $P\ne0$ and $D\ne0$. Apply [the conjugate block sum and fixed bases of §2](Descent.md) and pad with singleton identities. On a block all terms of $P$ scale by the same nonzero scalar, since each uses three $A$ and two $B$ factors. Thus there is a rational witness in every sufficiently large dimension. At least one entry of $P$ is nonzero on that witness. Under mixing in mode $Y$ its determinant weight is $3\cdot4+2\cdot9=30$ in characteristic two and $(3\cdot4+2\cdot5)(p-1)=22(p-1)$ otherwise.

## 3. A sharper coset estimate for relative polynomials

Let $F$ have determinant weight $d$ under mixing of the $n$ columns as a polynomial identity, and have a rational nonzero witness. A polynomial of total degree at most $D_0$ nonzero somewhere over $k$ is nonzero on at least a fraction $q^{-D_0/(q-1)}$. Indeed reduce by $z^q=z$ in each variable. For positive degree $j<q$ in one variable, the leading coefficient has degree at most $D_0-j$ in the others. Where that coefficient is nonzero the fraction is at least $(q-j)/q\ge q^{-j/(q-1)}$ by concavity of the logarithm between $j=0$ and $j=q-1$. Induction proves the estimate.

Fix an extendible prefix, and write $G$ for the residual polynomial in $s$ columns. Take a rational nonzero completion $w_1,\ldots,w_s$, necessarily independent by invertible mixing and separate homogeneity. In a coset $x+\langle w_1,\ldots,w_s\rangle$, call a prospective next column bad if it leaves no rational nonzero completion. As in [the descent argument](Descent.md), the polynomial
$$
                Q(t)=G(w_1+t_1x,\ldots,w_s+t_sx)
$$
is nonzero at zero and has total degree at most $d$. Indeed along every direction through zero over the algebraic closure a fixed column mixing moves all variation to one column, whose degree is $d$.

Write $b$ for the number of bad vectors $x+\sum_i c_iw_i$ having nonzero coefficient column $c$. For a uniform row $t$ count by $Z$ those of these columns satisfying $tc=1$. Then $\mathbb E Z=b/q$ and $\operatorname{Var} Z\le b(q-1)/q^2$. Distinct nonproportional coefficient columns yield independent tests and distinct proportional ones give disjoint events. If $Q(t)\ne0$ then $Z=0$, since a combination with $tc=1$ could be moved to the first column by invertible mixing. For $b>0$ Cauchy–Schwarz gives
$$
        q^{-\eta}\le\Pr[Z=0]
             \le 1-\frac{(\mathbb E Z)^2}{\mathbb E Z^2}
             \le \frac{q-1}{b+q-1}.
$$
Thus at most $1+(q-1)(q^\eta-1)$ vectors in the coset are bad, including the possible zero coefficient column. The same conclusion is immediate if $b=0$.

For $s>h$ multiply the conditional lower bounds for retaining a rational completion. At the final $h$ columns apply the degree estimate to the remaining polynomial of total degree $hd$. This gives the product term of (1). Each factor is positive because $1+(q-1)(q^\eta-1)<q^{h+1}$, and the losses are summable. Apply this result to the witnessed entry of $P$. Subtracting the simultaneous pointed failure probability proves (1), with no independence assumption. The comparison inside the marked space follows from the cited procedure. $\square$
