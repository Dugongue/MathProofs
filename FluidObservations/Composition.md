# A differential dimension bound for composition and a free group of zeta germs

For each integer $m\ge 2$ center the Riemann zeta function at $m$ and put

$$
f_m(t)=\zeta(m+t)-\zeta(m).
$$

These are invertible analytic germs at zero since $\zeta'(m)<0$. We use the coefficient independence asserted in OpenAI's [*Periods, special values, and the choice of arithmetic tensor curve*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIX/paper.pdf) (Paper XXIX, December 30, 2026).

**Free group theorem, conditional on XXIX.** The $f_m$ freely generate a group under composition. The germs represented by **all nonempty reduced words**, using both the $f_m$ and their compositional inverses, are jointly differentially algebraically independent over $\mathbb C(t)$. For any finite set of distinct pairs of a nonempty reduced word and a nonnegative derivative order, the indicated derivatives are algebraically independent over $\mathbb C(t)$.

One can enlarge the base to include every Laurent series for which the transcendence degree of the coefficients through order $N$ over the mixed period field is $o(N)$. The theorem applies even to the two-sided orbit of $t$ under a single generator with the identity omitted.

The general dimension theorem below is independent of the arithmetic input. The difficulty with iteration is that the input to a function can already contain all the coefficients of that very function.

## 1. The formal theorem

Fix a subfield $K\subset\mathbb C$. Put $E=\mathbb C((t))$ with derivation $D=d/dt$, and let

$$
B=\left\{b\in E\mid \operatorname{trdeg}_K K([t^k]b:k\le N)=o(N)\right\}.
$$

This is a differential field containing $\mathbb C(t)$. For any fixed sum, product, reciprocal of a nonzero series, or derivative, the coefficients through order $N$ are rational expressions in the input coefficients through order $N+O(1)$, by factoring off leading monomials. Finite sums of the bounds remain sublinear.

Let $F_\alpha(z)=\sum_{k\ge1}c_{\alpha k}z^k$ be a family with the coefficients **jointly** algebraically independent over $K$. Take $n$ pairs $(\alpha_i,x_i)$ with $0\ne x_i\in t\mathbb C[[t]]$, distinct as pairs, and set $y_i=F_{\alpha_i}(x_i)$. We claim

$$
\operatorname{dtrdeg}_{B} B\langle x_1,y_1,\ldots,x_n,y_n\rangle\ \ge n .
\tag{1}
$$

Angle brackets denote generation as a differential field. The bound is sharp when all inputs are in $B$. Inputs may have arbitrary ramification and tangencies, and can depend on any of the outputs.

## 2. A rank estimate for substitution

For an $E$-valued sequence of columns

$$
A_k=\sum_{i=1}^s p_i(k)u_i^k,\qquad k\ge1,
$$

suppose that the $u_i$ are distinct nonzero series of positive order, and the $p_i\in E[X]$ are nonzero. Then the matrix $([t^j]A_k)_{j\le N,k\ge1}$ has rank at least $cN$ over $\mathbb C$ for all sufficiently large $N$, for some $c>0$. It has only finitely many relevant rows and columns.

Indeed, put $e=\min_i\operatorname{ord}_t u_i$ and $h=\sum_i(1+\deg p_i)$. All columns have order at least $ek-C$. The $h$ consecutive entries $A_{k+\ell}$ for $0\le\ell<h$ recover every coefficient of the polynomials $u_i^k p_i(k+X)$ by a fixed invertible matrix over $E$. Its columns are $(\ell^j u_i^\ell)_{\ell<h}$ for $0\le j\le\deg p_i$. A left null vector would give a polynomial of degree $<h$ killed at $u_i$ by the Euler derivatives of orders zero through $\deg p_i$. Since $u_i\ne0$, the required multiplicities total $h$.

Take the leading coefficient for an index of order $e$. It has order $ek+O(1)$, so at least one of those $h$ columns has order at most $ek+C'$ with $C'$ fixed. Take block starts in an arithmetic progression with spacing greater than $h+(C+C')/e$, increasing the constants if needed. The chosen columns have strictly increasing leading orders. Those with $ek+C'\le N$ are independent after truncation, proving the estimate.

## 3. Taking differentials of the coefficients

Let $\Omega=\Omega_{\mathbb C/K}$ be the vector space of Kähler differentials, with universal derivation $d$. Use $d$ coefficientwise on Laurent series. Its values lie in $\Omega((t))$ and $d$ commutes with $D$. We use two elementary facts in characteristic zero. The dimension of the span of the differentials of a finite set equals its transcendence degree over $K$, and differentials of an algebraically independent family are independent. Both follow by extending a transcendence basis and differentiating separable algebraic equations.

Call an element of $\Omega((t))$ small if the dimension over $\mathbb C$ of the span of its coefficients through order $N$ is $o(N)$. Small series form an $E$-linear subspace stable under $D$, by the same bounded shifts as for products above. In particular $db$ is small for $b\in B$. Work modulo this subspace.

Consider the $n$ series

$$
H_i=dy_i-F'_{\alpha_i}(x_i)\,dx_i
    =\sum_{k\ge1} x_i^k\, dc_{\alpha_i k}.
$$

All the $D^jH_i$, $j\ge0$, are linearly independent over $E$ modulo small series. In a proposed nonzero finite combination $\sum_{i,j}a_{ij}D^jH_i$, select an active label $\alpha$. The columns of coefficients of $dc_{\alpha k}$ are

$$
\sum_{i\,\mid\,\alpha_i=\alpha}\sum_j a_{ij}D^j(x_i^k)
  =\sum_{i\,\mid\,\alpha_i=\alpha}x_i^k p_i(k).
$$

For each active $i$ with highest order $r$ the leading coefficient of $p_i$ is $a_{ir}(Dx_i/x_i)^r\ne0$, by induction on $r$. The rank estimate applies after dropping inactive terms. Since all the $dc_{\alpha k}$ across all labels are independent, projecting to these coordinates gives a lower bound linear in $N$ for the dimension of the span of the coefficient rows. This contradicts smallness.

Now choose a maximal differentially independent sublist $z_1,\ldots,z_r$ of the $2n$ entries $x_i,y_i$ over $B$. Each remaining entry $w$ satisfies a nonzero differential polynomial over $B\langle z\rangle$. Choose one of least order $q$, then least degree in $D^qw$. Its partial derivative with respect to that variable is nonzero at the tuple by minimality and characteristic zero. Clear denominators in the $z$ variables. Applying $d$ now expresses $D^q dw$ modulo small series as a linear combination over $E$ of the lower derivatives of $dw$ and finitely many $D^j dz_\ell$. Differentiating repeatedly therefore bounds the dimension spanned by the differentials of all entries and their derivatives through order $m$ by

$$
r(m+1)+O(1).
$$

Indeed only the first $q$ derivatives starting at order zero of each dependent differential are needed, together with the derivatives of $dz_\ell$ through $m$ plus a fixed offset. The $n(m+1)$ independent vectors $D^jH_i$ through order $m$ lie in this span by the product rule. Letting $m$ grow proves (1).

## 4. Inversion and words

Every $F_\alpha$ has nonzero linear coefficient. Take a finite subtree of the abstract free group tree containing the root and all prefixes of the words of interest, in order of application. Assign $t$ to the root, and apply the indicated series or inverse along each edge. Orient every edge in the direction in which the forward series acts.

Add one vertex at a time, keeping the tree connected. Assume the old values are distinct. At the new edge the pair consisting of its label and its source value is fresh. For an edge pointing away from the old tree this follows from uniqueness of the outgoing edge of that label at its parent. For an edge pointing toward the old tree, duplication would also duplicate the target value, hence the old target vertex, violating uniqueness of the incoming edge of that label. This uses the reduced word tree, where immediate cancellation has already been removed.

With $n$ edges, (1) gives differential transcendence degree at least $n$. There are just $n$ nonroot values and the root belongs to $B$. Consequently all nonroot values are differentially independent, in particular distinct from one another and the root. This proves the induction and the free group assertion for the formal family.

## 5. Arithmetic specialization

Use the field $M$ of XXIX, §131 as $K$. The only independence input is Corollary 131.2 on p. 687, with its conventions immediately above Theorem 131.1. For the Tate objects $\mathbf{1}(m)$ the involution pairs $m$ with $1-m$. We may keep all $m\ge2$ in every degree. Thus the coefficients of positive order in

$$
\log\left(\frac{\zeta(m+z)}{\zeta(m)}\right),\qquad m\ge2,
$$

are jointly algebraically independent over $M$, conditional on that result. Formal exponentiation is triangular with diagonal one. Also $0\ne\zeta(m)\in M$ by the period inclusion used in Lemma 131.3. This gives exactly the independent coefficients of the centered $f_m$ and proves the stated theorem. The analytic inverse function theorem identifies their formal inverses with analytic inverse germs.

More generally, for any selection of one pure simple label from each of any number of distinct two-element reflection orbits in that corollary, divide the corresponding finite-place $L$-germ by its leading monomial and subtract one. The same free group and dimension conclusions follow without any hypothesis on the removed leading scalars. This statement uses ordinary germs throughout.
