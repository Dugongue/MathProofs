# Rank loss under families of short linear tests

Let $D=2^{kn}$ for $k\ge1$ and take one distinguished leg of $X_D$. Put $N=D^3$, $E=\langle e_i\otimes I_D\rangle_{i=1}^D\subset\mathbb Q^N$. Let $U$ be the joint slice span of $J$ ternary list images as in [integral-relation duality](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md), with one-letter helper outputs omitted. Choose a matrix $A$ of $r$ integral basis columns selected from these slices, of sup norm at most $Q=\|T\|_1^n$. Write $\lambda=\lambda(U,E)$ for the least length of an integral functional killing $U$ but detecting $E$.

**Proposition.** Let $P$ be any integral matrix with $N$ columns and row lengths in $\ell^1$ at most $K\ge1$. Suppose $PA$ is within entrywise distance $\zeta$ of a real matrix of rank $h$. Put $m=\dim PE$. If
$$
 \lambda>N\lceil 2\sqrt N/\delta\rceil,\quad 0<\delta\le1,
 \qquad \omega=D(K\delta+2r\zeta)<1,
$$
then
$$
       m\ \le\ h\left(1+
         \frac{\log_2(DK(2rQ+1))}{\log_2(1/\omega)}\right).
$$
This holds simultaneously for all such projections with the same list.

**Proof.** Assume $m>0$. Retain $m$ rows of $P$ independent on $E$ and choose $m$ real vectors in $E_{\mathbb R}$ mapping to the standard basis there. They need no height bound. Apply the finite approximation lemma at accuracy $\delta/2$ modulo one to half of each vector. Reducing the coefficients of the integral basis into $[0,1)$ and doubling gives, after applying the retained rows,
$$
                I_m=PA B+2Z+L,\qquad
   0\le B_{ij}<2,\qquad Z\text{ integral},\quad\|L\|_\infty\le K\delta .
$$
Here $P$ denotes the retained rows. The odd determinant of $I_m-2Z$ has modulus at least one. Every singular value is at most $DK(2rQ+1)$. Those past the first $h$ are at most $\omega$ by replacing $PA$ with its approximant and using $m\le D$. Take products. $\square$

## A structural criterion for (QX)

Suppose the full matrix of the ternary list slices (possibly with dependent columns) becomes block diagonal after deleting $h_0$ rows and $h_1$ columns and permuting coordinates. Assume every remaining block has rank at most $s\ge1$, allowing isolated rows. This condition places no bound on the number or sizes of the blocks.

On each block take a row basis and $r'$ pivot columns, where $r'\le s$ is its rank. Each remaining row gives one integral linear dependence on that basis, supported on at most $s+1$ positions, by minors. Its length is at most
$$
               K=(s+1)^{1+s/2} Q^s
$$
by Hadamard's inequality, using a coordinate functional for an isolated zero row. Extend all these tests by zero on deleted coordinates and stack as $P$. They span the left kernel on the retained rectangle. Thus $PA$ has rank at most $h_1$. Also $\ker P$ is contained in $U$ plus the $h_0$-dimensional deleted coordinate subspace, since on retained rows it is exactly the column span of the retained rectangle. It follows that
$$
             \dim(E\cap U)\ge D-h_0-
 h_1\left(1+\frac{\log_2(DK(2rQ+1))}{\log_2(1/(DK\delta))}\right)
$$
whenever the proposition applies with $\zeta=0$.

In particular suppose for arbitrarily small copy rates $\epsilon\le1$ there are fixed $s$ and $\alpha>0$ such that for every fixed $C$ one can find lists of length at most $2^{\epsilon n}$ with $\lambda>2^{Cn}$ and $h_0+h_1\le(1-\alpha)D$ as above along unbounded lengths. Then $X_{2^k}\lesssim T$. Indeed $r\le JD$ and $K,Q$ are at most exponential with fixed exponents. Choose $\delta=2^{-bn}$ with $b$ large enough to make the extra ratio smaller than $\alpha/2$, then choose $C$ large enough for the proposition. The intersection has dimension at least $\alpha D/2$. Freely combining the distinguished-leg slices and changing basis on its mate gives $I_{\dim(E\cap U)}\otimes I_D$. A bounded number of translates tiles the target. Use the infimum characterization of the copy exponent.

The column deletions matter here. A relation valid on the retained rectangle need not annihilate a deleted column. Replacing that assertion with the rank estimate is what permits many exceptional columns. The [chains in the counterexamples to list reuse](Lists.md) explain why an unrestricted replacement argument still needs more.
