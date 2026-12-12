# Deterministic composition series in fixed characteristic

**Lemma.** Given a list of matrices on a finite-dimensional space $V$ over a finite field of fixed characteristic $p$, a composition series for the module they define is computable in deterministic polynomial bit time. The field is given in explicit coordinates. The algorithm uses elementary linear algebra and the structure theory of finite-dimensional algebras.

First, polynomial factoring over any of the finite fields below takes deterministic polynomial time. For a square-free polynomial, the elements fixed by the $p$th power in its quotient ring form one copy of $\mathbb F_p$ per irreducible factor. Find them by prime-field linear algebra. A nonscalar fixed element splits the polynomial by taking gcds after subtracting the $p$ possible scalars. Dimension one certifies irreducibility. Repeated factors are handled by gcd with the derivative and, for zero derivative, extracting the polynomial $p$th root using inverse Frobenius. All extension fields used below are represented by bases with multiplication tables.

## 1. The radical

Compute the unital image algebra $A\subseteq\operatorname{End}(V)$ by closing a basis under multiplication by the given generators. Write $J$ for its Jacobson radical. By Artin–Wedderburn and the finite division ring theorem, $A/J$ is a product of full matrix algebras over finite extensions of the ground field. Each corresponding simple module occurs in $V$ with positive multiplicity. Indeed, if a factor were absent, the preimage of its simple ideal would lower a composition series of $V$ at every step and so be nilpotent by faithfulness, contradicting its nonzero semisimple image.

Write $S$ for a simple type, $m_S$ for its multiplicity and $\operatorname{tr}_S$ for the ordinary ground-field trace on its simple module. The following algorithm needs none of these types or multiplicities as input. Start with $I_0=A$. At step $j$, $I_j$ is the ideal acting by zero on every type with $v_p(m_S)<j$. For $a\in I_j$ take the coefficient of $t^{p^j}$ in $\det(1+t a\mid V)$ and apply inverse $p^j$th powering to obtain $\lambda_j(a)$. Then
$$
 \lambda_j(a)=\sum_{v_p(m_S)=j}(m_S/p^j)\operatorname{tr}_S(a).
$$
Indeed the determinant factors along a composition series. The contributing powers are multiples of $p^j$, and Frobenius gives the displayed first coefficient. In particular the resulting functional is linear.

Set $I_{j+1}=\{a\in I_j\mid \lambda_j(ab)=0\text{ for all }b\in A\}$ by testing a basis. On each simple matrix algebra the ground-field trace pairing is nondegenerate, by the matrix units and the separable field trace pairing. The simple components can be varied independently in $A/J$, proving the required induction. Stop when $p^j>\dim V$, at which point $I_j=J$.

If $JV\ne0$, it is proper by nilpotence, so split into this submodule and its quotient and recurse. If $JV=0$, the module is semisimple.

## 2. Splitting a semisimple module

Compute the commuting algebra $E=\operatorname{End}_A(V)$ by linear equations. It is a product of matrix algebras over finite fields, and $V$ is simple exactly when $E$ is a field. A nonzero zero divisor in $E$ gives a nonzero proper invariant image, yielding a recursive split.

Here is a deterministic procedure to find such an element or certify that $E$ is a field. If the center is a product of multiple fields, the fixed space of $p$th powering on the center supplies a nonconstant element with components in $\mathbb F_p$. Subtract one of those scalars to get a nonzero zero divisor. Otherwise the center is a field $K$. Return the field verdict if $E=K$.

Now $E$ is abstractly a full matrix algebra over $K$. Choose a noncentral $x$ and find its minimal polynomial over $K$. If this factors, a nonconstant proper factor evaluated at $x$ is a nonzero zero divisor. Otherwise $L=K[x]$ has degree $m>1$ over $K$. Its centralizer in $E$ is a matrix algebra over $L$, as seen by viewing the underlying column module as an $L$-space. Recurse on this strictly smaller algebra. A zero divisor there works in $E$. If the centralizer is a field, it is $L$, and $E$ is abstractly $\operatorname{End}_K(L)$ with $L$ acting by multiplication.

Put $Q=|K|$. Solve for a nonzero $y\in E$ with $y\ell=\ell^Q y$ for all $\ell\in L$, testing a $K$-basis. Such a map exists by Frobenius. In the abstract model it acts by $v\mapsto c v^Q$ for some $c\in L^\times$. Thus $y^m=a\in K^\times$ is the norm of $c$. Find any $u\in L^\times$ of norm $a$ by the next paragraph. The element $y-u$ is a nonzero zero divisor. Indeed $u/c$ has norm one and is therefore $v^{Q-1}$ for some $v\in L^\times$ by cyclicity, giving a nonzero kernel. Nonzero follows from the nontrivial Frobenius action. The abstract coordinates and $c,v$ are never needed by the algorithm.

## 3. Norm preimages

Put $h=(Q^m-1)/(Q-1)$. Factor the small integer $m$ by trial division. Split $a$ multiplicatively by Chinese remainder powers using the prime-power parts of $Q-1$ at primes dividing $m$ and the remaining cofactor. On the cofactor part the norm has a preimage already in $K$ by inverting $m$ modulo that cofactor. For a prime $\ell\mid m$ dividing $Q-1$, let $a_\ell$ be the corresponding component and write $h=\ell^t h'$ with $\ell\nmid h'$. Take
$$
 z^{\ell^t}=a_\ell^{\, (h')^{-1}\bmod \ell^{v_\ell(Q-1)}}
$$
using $t$ successive extractions of $\ell$th roots in $L$. They exist at every step since the $\ell$-part of $|L^\times|$ has exponent $\ell^{v_\ell(Q-1)+t}$ and each extraction increases the order by at most a factor $\ell$. Every choice at each step works. Then $z^h=a_\ell$. Multiply the preimages of the separate parts.

All dimensions, polynomial degrees, prime-factor trials for $m$, and exponent bit lengths used here are polynomial in the input size. Centralizer recursion decreases dimension. Module recursion splits the dimension additively, and lifting a series from a quotient by taking preimages completes the construction.
