# Counting points over arbitrary short local algebras using Gorenstein algebras

Let $k=\mathbb F_q$. All algebras in this note are finite-dimensional commutative local unital $k$-algebras with residue field $k$, and maps are unital $k$-algebra maps. Write
$$
 N_B(A)=|\operatorname{Hom}_{k\text{-alg}}(B,A)|.
$$
It counts the $A$-valued points of $\operatorname{Spec} B$. We call a local algebra Gorenstein when the annihilator of its maximal ideal has dimension one.

**Theorem.** Suppose $\mathfrak m_B^3=\mathfrak m_A^3=0$. Write $m=\dim_k\mathfrak m_B/\mathfrak m_B^2$, $a=\dim_k A$ and $w=\dim_k\mathfrak m_A^2$. Then $N_B(A)$ is determined by $m+1$ ordinary counts $N_B(E_t)$ on local Gorenstein algebras, together with $m$ and $\dim_k B$. The algebras $E_t$ depend only on $A$ and $t$, and satisfy
$$
 \mathfrak m_{E_t}^5=0,\qquad \dim_k E_t=2a+w+1+2t,\qquad 0\le t\le m.
$$
No condition on a map into $E_t$ is imposed. The same conclusion holds in characteristic two.

**Consequence.** Among algebras $B$ of dimension at most $n$ with $\mathfrak m_B^3=0$, the ordinary counts into all local Gorenstein algebras with fifth power of the maximal ideal zero and dimension at most $5n-2$ determine $B$ up to isomorphism. In particular the tests detect nilpotent structure, although all the schemes in this class have just one geometric point.

The first step makes the unwanted directions visible to the cube equations already satisfied by the source. The second step removes a remaining scalar equation for each quadratic relation by interpolation.

## The target algebra

Write $A=k\oplus V\oplus W$, with $W=\mathfrak m_A^2$ and $V$ a complement in the maximal ideal. Multiplication in the ideal is specified by a symmetric bilinear map $\beta:V\times V\to W$. Choose a basis $w_1,\ldots,w_w$ of $W$.

Start with the vector space $A\oplus A^*$ and the usual trivial extension multiplication
$$
 (a,f)(b,g)=(ab,ag+bf),\qquad (ag)(c)=g(ac).
$$
For background on this construction see [Bushell, Chapter 2](https://personalpages.manchester.ac.uk/staff/mike.prest/BushellThesis.pdf#page=44). Write $s\in A^*$ for the residue functional, and $y_i$ for the dual basis of $W$, extended by zero on $k\oplus V$. The other dual directions are $V^*$.

Adjoin vectors $u_i$ for $1\le i\le w$, one vector $z$, and $t$ pairs $h_j,h'_j$. Keep the unit and all original products except as specified below. The table of changes and additions is symmetric, with products of new vectors with radical elements zero unless specified.
$$
 y_i^2=u_i,\quad y_i u_i=w_i,\quad u_i^2=s,\quad
 z^2=s,\quad h_j h'_j=s.
$$
In particular $y_i w_i=s$ already in the trivial extension. Denote the resulting algebra by $E_t$.

Here are checks of the table. For radical triples, associativity involving an altered product $y_i^2$ follows from $u_i y_i=w_i$, $u_i^2=y_iw_i=s$, and the vanishing on all other radical basis vectors of both $u_i b$ and $y_i(y_i b)$. In the latter statement use $y_iV\subseteq V^*$. For a triple involving $u_i$, a nonzero result requires the two other factors to be $y_i,y_i$, since products of old radical vectors have no $y_i$ component and $w_i$ pairs only with $y_i$. Triples involving $z,h_j,h'_j$ vanish. All other triples obey the original multiplication. The space spanned by the nonunit summands is an ideal whose successive powers from the second onward lie in
$$
 W+V^*+\langle u_i\rangle+ks,\qquad W+ks,\qquad ks,\qquad 0.
$$
It is therefore the maximal ideal. The coefficient of $s$ in a product gives a perfect pairing. It pairs $A$ with $A^*$ as before, the $u_i$ and $z$ with themselves, and each $h_j$ with $h'_j$. The annihilator of the maximal ideal lies in its one-dimensional orthogonal complement and contains $s$, proving the Gorenstein assertion.

Every cube-zero element of $E_t$ has zero residue. For a radical element $b$ with $y_i$-coordinates $\lambda_i$, the $W$-component of $b^3$ is
$$
 \sum_i \lambda_i^3 w_i .
$$
Indeed the $u_i$-coordinate of $b^2$ is $\lambda_i^2$ and no other component of $b^2$ can give a $W$-term on multiplication by $b$. Thus all $\lambda_i$ vanish for a cube-zero element. Conversely the subspace
$$
 I_t=V\oplus W\oplus V^*\oplus ks\oplus\langle u_i\rangle
       \oplus kz\oplus\langle h_j,h'_j\rangle
$$
satisfies $I_t^2\subseteq W\oplus ks$ and $I_t^3=0$. Every map from $B$ is therefore forced to take $\mathfrak m_B$ into $I_t$.

## Removing the extra scalar equations

Choose $m$ generators lifting a basis of $\mathfrak m_B/\mathfrak m_B^2$. They generate $B$, since products span the square and the cube vanishes. The relations are all cubic monomials and a linear space $R$ of homogeneous quadratic polynomials. Indeed a relation of degree at most two has zero constant and linear parts by reduction modulo the maximal ideal and its square. Put
$$
 b=\dim R=\binom{m+1}{2}-(\dim B-1-m).
$$
Let $L$ be the number of tuples in $V^m$ satisfying all the quadratic equations in $W$ under $\beta$. Then $N_B(A)=q^{wm}L$.

Set $c_t=\dim I_t-\dim V$. For each one of the $L$ tuples all other coordinates in $I_t^m$ are free except for the $s$-components of the relations. These components are a linear functional on $R$ depending on the chosen coordinates. For a nontrivial additive character $\psi$ of $k$, the indicator that the functional $\eta:R\to k$ vanishes is
$$
 q^{-b}\sum_{Q\in R}\psi(\eta(Q)).
$$
The sum vanishes for nonzero $\eta$ by translation. Average this formula over the remaining $c_t m$ scalar coordinates. The normalized count
$$
 P(q^{-t})=q^{b-c_t m}N_B(E_t)
$$
is a sum over the $L$ tuples and over $Q\in R$ of the averages of the character.

For a pair $h_j,h'_j$ the contribution to the scalar equation for $Q$ is its polarization
$$
 B_Q(x,y)=Q(x+y)-Q(x)-Q(y),\qquad x,y\in k^m.
$$
The average of $\psi(B_Q(x,y))$ is $q^{-\operatorname{rank} B_Q}$, by first summing over $y$. Distinct pairs contribute independently. All other coordinates have distributions independent of $t$. This proves that $P$ is a polynomial of degree at most $m$ in the displayed argument.

Only $Q$ with zero polarization can contribute to the constant term. In odd characteristic this forces $Q=0$. In characteristic two a quadratic polynomial with zero polarization is $\sum_i a_i x_i^2$. If it is nonzero the independent $z$-coordinates give average zero, because squaring permutes the finite field and some $a_i$ is nonzero. Thus in every characteristic $P(0)=L$. The $m+1$ distinct arguments $q^{-t}$ determine $P(0)$ by ordinary polynomial interpolation. Multiplying by $q^{wm}$ proves the theorem. $\square$

## Recovering the algebra

Assume two sources of dimension at most $n$ give equal counts on the specified Gorenstein targets. The dual numbers give $q^m$, determining $m$. For $A=k$ the number $L$ is one, so the constant term obtained from the values $q^{-c_t m}N_B(E_t)$ is $q^{-b}$. Thus $b$ and $\dim B$ are also determined. For all $A$ of dimension at most $n$ with $\mathfrak m_A^3=0$, we have $a\le n$, $w\le n-1$ and $t\le n-1$, so the dimension bound $5n-2$ applies. The theorem gives equality of counts into every such $A$.

Every unital $k$-subalgebra of such an $A$ belongs to the same class. The image of a map is one of these subalgebras. Subtracting, in increasing order of dimension, the numbers of maps onto each proper subalgebra recovers the number of surjections onto $A$. Use as $A$ the first source. Its identity is surjective, so the second source surjects onto it too. The equal dimensions make that surjection an isomorphism. $\square$

This is a finite-field point-counting result. It makes no assertion that a smoothing of the larger Gorenstein algebra yields a smoothing of the input algebra.
