# Noncommuting polynomial systems from multiplication tensors

Let $B=M_s(D)$ for a division algebra $D$ finite-dimensional and central over $\mathbb Q$. Use an order in $B$ as integral lattice, with the multiplication tensor as a bilinear map. Write $\mathcal P(B)$ for the finite systems of noncommuting rational polynomial equations admitting a simultaneous solution in $M_t(D)$ for some $1\le t\le s$. Constants there are scalar multiples of the identity. Equivalently the presented rational algebra acts unitally on a nonzero right $D$-space of dimension at most $s$ by $D$-linear maps.

## Exact finite test

Given $F$ of maximum degree at most $d\ge1$, put $N=sd$. For every word of length at most $N$, including the empty word, use two unknown order elements $X_u,Y_v$. Impose

$$
 X_uY_v=M_{uv},\qquad M_{\emptyset}\ne0,\qquad
 M_{ufv}=0\quad(f\in F,\ |u|,|v|\le N,\ |u|+d+|v|\le 2N).
$$

Here $M$ denotes a common value for every concatenation with the same spelling, extended rationally to linear combinations. Clear all scalar denominators. Every word through length $2N$ can be split into two permitted pieces. This is a homogeneous integer linear system in tensor values with one output inequation. It passes exactly for $F\in\mathcal P(B)$.

Given a representation, evaluate in an upper corner, sending the empty word to the corner identity. Multiply both families by common positive integers to clear denominators. All equations persist, proving completeness.

For soundness select one entry $(a,b)$ of $M_\emptyset$ that survives and write $m_w=(M_w)_{ab}\in D$. Set $H_i=(m_{uv})_{|u|,|v|\le i}$. Its right column rank over $D$ is at most $s$, using row $a$ of $X_u$ and column $b$ of $Y_v$. It is nondecreasing and at least one. Among the $s$ successive blocks of $d$ steps from zero to $sd$, at least one has no increase. Write $i$ and $l=i+d$ for its endpoints.

Let $E$ be the right column space at level $l$, with columns $c_v$. The short columns through $i$ span $E$, and restriction to rows through $i$ is injective, since the shorter square block has full rank. For each letter $z$ set $T_z c_v=c_{zv}$ on the short columns and extend right linearly. If $\sum c_v a_v=0$, test the proposed images on a short row $u$. The sum equals the old relation on row $uz$, hence vanishes. This proves well-definedness.

In fact the shift rule holds on every column of length less than $l$. Express such a column in short columns. On each short test row the shifted relation again follows by reading the old relation on row $uz$. Injectivity gives the assertion. Therefore for every short column $c_v$ the vector $f(T)c_v$ has on each short row $u$ precisely the entry $m_{ufv}=0$. The longest word needed has length at most $2i+d\le2N$ and meets the stated testing condition. Since short columns span, $f(T)=0$. This is the desired nonzero representation. The argument never interchanges two letters or two division-ring coefficients.

For fixed $B$ the translation has polynomial size in an arithmetic circuit presentation. Add gate variables first, so $d=2$ suffices and $N=2s$ is constant. Even the list of all words up to length $2N$ then has polynomial size in the number of letters.

## Exact commutative specialization

Include all pairwise commutation equations. The image is now a finite-dimensional commutative rational algebra of right $D$-linear operators. Choose a minimal nonzero invariant right $D$-subspace. The image on this subspace is a field, since the kernel and image of each commuting operator are invariant and every nonzero such operator is invertible there, with inverse polynomial in it. The resulting number field $F$ embeds in $M_t(D)$ for $t\le s$, and the polynomial system has an $F$-point. Conversely any point over such a field gives a representation.

Thus for this family of tensors the commutative systems detect exactly points over fields admitting a corner embedding. The noncommutative systems detect all small representations, and can distinguish targets with exactly the same commutative tests. See [comparison](Contexts.md).