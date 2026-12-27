# Unique factorization for integral products of imaginary quadratic trace tensors

Fix one imaginary quadratic field $K$ of discriminant $D<-4$, its integers $O$, and an ordered integral basis. Let $d\ge3$. For a tuple of fractional ideals $I=(I_1,\ldots,I_d)$ with product $O$ and each of absolute norm one, define
$$
T_I(x_1,\ldots,x_d)=\operatorname{Tr}_{K/\mathbb Q}(x_1\cdots x_d)
$$
in positively oriented integral bases of the respective ideals. Write $h(I)=([I_1],\ldots,[I_d])$ in the additive ideal class group. The tensors are integral. All are rationally special-linearly equivalent since the basis determinants are one. They are also special-linearly equivalent over every $\mathbb Z_p$. Indeed the ideals locally have norm-one generators, using $(p^a,p^{-a})$ at split primes and one elsewhere. Choose the last generator by the product rule.

## The theorem

Compare two ordered lists of $r$ such tensors by forming the Kronecker product along each of the $d$ modes. Allow arbitrary integral unimodular changes in the resulting modes of dimension $2^r$. In particular the changes need not respect the given products.

**Ordinary equivalence holds exactly when the multisets of class tuples agree up to independent signs.** Each factor may reverse all its ideal classes simultaneously. For special-linear equivalence one must be able to choose a matching subject to the following additional conditions.

* For $r=1$ the sign must be positive.
* For $r=2$ the matching must preserve the order of the two factors.
* For $r\ge3$ there is no further condition.

Consequently, for every $r\ge2$,
$$
T_I^{\otimes r}\sim_{\mathrm{SL}(\mathbb Z)} T_L^{\otimes r}
\quad\Longleftrightarrow\quad
h(I)=\pm h(L).
$$
In particular no nonzero class tuple ever merges with the standard tuple under powering, even under ordinary equivalence. These assertions use the actual tensor product lattices, which can differ essentially from their extensions to the maximal order.

## 1. External ideal products remember every factor

Put $A_r=O^{\otimes_{\mathbb Z}r}$ and $E_r=K^{\otimes_{\mathbb Q}r}$. Products of fractional ideals pulled back from individual factors are invertible fractional $A_r$-ideals. We prove that
$$
\operatorname{Pic}(O)^r\longrightarrow\operatorname{Pic}(A_r)
$$
by external product is injective. Here $\operatorname{Pic}$ denotes invertible modules up to isomorphism.

First suppose the external product of $U$ and $U^{-1}$ is principal in $A_2$. Under the two evaluations $x\otimes y\mapsto(xy,x\bar y)$ the rational algebra becomes $K\times K$. A generator has first entry an $O$-unit, so we may multiply by a unit from the first factor to write it as $(1,b)$. Then
$$
bO=U/\bar U,\qquad b\bar b=1,
$$
the second equality by positivity of the field norm. Choose $t\in K^\times$ such that $b=t/\bar t$, taking $1+b$ unless $b=-1$, when $\sqrt D$ works. Replacing $U$ by $W=t^{-1}U$ changes the generator to $(1,1)$ by multiplication by $t^{-1}\otimes t$. Thus
$$
W\otimes W^{-1}=O\otimes O
$$
as lattices in $E_2$. In particular $W$ is a rational multiple of $O$. Indeed at each rational prime $p$, diagonalize the two lattices $W_p,W_p^{-1}$ separately relative to $O_p$ by elementary divisors over $\mathbb Z_p$. Every pairwise sum of their exponents must be zero, so both exponents of $W_p$ coincide. Multiplying the corresponding rational prime powers gives the asserted rational multiple. Hence $U$ is principal.

Now suppose an external product of $r\ge2$ ideals is principal. Multiplying all tensor positions together shows their ordinary product is principal. Multiplying all positions except a chosen one together gives a principal external product of that chosen ideal and the product of all others. The latter is in its inverse class. The two-factor argument proves the claim for each position. These operations are extension of scalars on invertible modules along the indicated ring maps, so do not require flatness. The case $r=1$ is immediate.

## 2. Rigidity of the integral order

Every ring automorphism of $A_r$ permutes the factors and independently conjugates some of them. To see this, write $O=\mathbb Z[\omega]$ with $2\omega=b+\sqrt D$ for $b=0$ or $1$. Write $s_i$ for $\sqrt D$ in position $i$. Evaluate on all $2^r$ embeddings into $\mathbb C$, indexed by the signs of the $s_i$. In the expansion of an element $x\in A_r$ in the integral basis of squarefree monomials in the $\omega_i$, suppose a highest-degree term has degree $k\ge2$ and coefficient $a\ne0$. Its sign character in the evaluations has coefficient of absolute value
$$
|a|\left(\sqrt{|D|}/2\right)^k.
$$
No other term contributes to that character, by maximal degree.

If $x$ is the image of $\omega_i$ under an automorphism, its evaluations are among the two roots of the minimal polynomial of $\omega$. Subtracting $b/2$ makes each absolute value $\sqrt{|D|}/2$, bounding every nonconstant character coefficient by the same number by averaging. This contradicts the displayed formula because $|D|>4$. Hence $x$ is affine linear. Exactly one variable occurs, since each nonzero linear coefficient gives a distinct nonconstant sign character and the sum of their squared absolute values is at most $|D|/4$ by orthogonality. The coefficient is $\pm1$, and the two root values force $x$ to be $\omega_j$ or $\bar\omega_j$. Invertibility forces distinct indices. Conversely all these maps preserve the order.

## 3. Recovering the order from the tensor

The product form is the trace of the product in $E_r$, on external ideal lattices $M_1,\ldots,M_d$. This follows from multiplicativity of traces on tensor products of linear maps. Any rational equivalence between two such presentations consists in the respective modes of maps
$$
x\longmapsto u_i\sigma(x),\qquad \prod_i u_i=1,
$$
where $\sigma$ is one common rational algebra automorphism of $E_r$. Indeed after splitting, the form is a sum of diagonal products. In each mode the nonzero vectors whose contraction has flattening rank one are precisely the punctured coordinate axes, since the remaining tensor has at least two modes. Thus the matrices are monomial, with common permutation by the diagonal support. The multipliers are the images of the unit, and dividing by them descends the common permutation to a rational algebra automorphism.

An invertible fractional $A_r$-ideal $M$ has multiplier ring exactly $A_r$, as is seen by multiplying $xM\subseteq M$ by $M^{-1}$. Therefore an integral equivalence carries $A_r$ to itself under $\sigma$. Section 2 describes $\sigma$, and Section 1 applied in every mode shows the matched factor classes must agree, with simultaneous negation in each conjugated factor since $[\bar I]=-[I]$.

Conversely a matching gives the corresponding order automorphism. In each matched factor, for the first $d-1$ modes the ratios of target ideals to transformed source ideals are principal, with generators of norm one by the ideal norms. Use their inverse product in the last mode. These multiplications after the order automorphism give the required integral equivalence.

Finally $E_r$ is a product of copies of $K$, so every invertible multiplication has positive rational determinant. All basis determinants are one. Each integral mode thus has determinant sign equal to that of $\sigma$. A conjugation in one factor has determinant $(-1)^{2^{r-1}}$, and exchanging two factors has determinant $(-1)^{2^{r-2}}$ for $r\ge2$, by counting the swapped pairs in a tensor basis. This proves the exact special-linear conditions.

## 4. A square whose obstruction disappears upon normalization

Take $D=-39$. The prime two splits, and the element $(5+\sqrt{-39})/2$ has norm $16$ and is not divisible by two. Its ideal is $P^4$ for one prime above two. The ideal $P^2$ is nonprincipal since the only elements of norm four are $\pm2$, by the norm equation. Thus $U=P/\bar P$ has nonzero class of order two.

Take the tuple $(U,U^{-1},O)$ and compare with the standard tuple. Their powers are inequivalent over $\mathbb Z$ at every positive exponent. Yet extending the square lattices to the normalization $O\times O$ of $A_2$ sends the first ideal to $(U^2,U\bar U)=(U^2,O)$. It is principal, with a generator of norm one in each component. The second ideal is its inverse and the third is standard. Hence the two extended trace products are special-linearly equivalent in positively oriented bases. Passing to the maximal order loses exactly the kind of integral information needed to distinguish these squares.
