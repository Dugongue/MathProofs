# Forgetting the mark in a class of smoothings

Work over the complex numbers. A smoothing is a flat limit of split algebras of the same length. One can equivalently use converging structure constants in fixed bases, since the split orbit is constructible. A half of a split algebra of length $2n$ means the ideal on any $n$ of its points.

Call a half-dimensional ideal $J$ admissible here if it contains the socle, satisfies $J^2=0$, and the quotient map admits a unital algebra section. These are conditions on the special fibre alone.

**Theorem.** Given only the multiplication table of a local algebra of length $2n$ with radical cube zero, it is NP-hard to decide whether there is a smoothing in which some halves converge to an admissible ideal.

On the reduction family, one can equivalently require that the two complementary halves converge to the same admissible ideal. One can even require this for every admissible ideal, allowing different smoothings. These ideals always exist on the family and form a single automorphism orbit.

The input has no marked subspace. The theorem imposes a condition on the smoothing and leaves unrestricted smoothability open.

## Algebra and rigidity

Write $M=V\oplus Z$ of dimension $n$, and take $U$ of dimension $n-1$ with basis $e_i$. Choose independent rank-one maps $y_i x_i$ from $V$ to $Z$, where $x_i$ is a covector. Extend by zero on $Z$. On

$$
A=\mathbb C1\oplus U\oplus V\oplus Z
$$

use a unit and the sole possibly nonzero radical products $e_i v=v e_i=x_i(v)y_i$. This is associative since triple radical products vanish. Absorb the common kernel of the $x_i$ into $Z$ by choosing a complementary $V$. Now $Z$ is exactly the socle by independence and the common kernel condition. The ideal $M$ is admissible.

**Orbit lemma.** Every admissible $J$ is carried to $M$ by an algebra automorphism.

Indeed write the radical as $B\oplus J$ using the section. Then $B^2=0$ since radical products lie in $Z\subset J$ and $B$ is closed under multiplication. Scaling $J$ and fixing $B$ and the unit gives a one-dimensional torus in the linear algebraic group $\operatorname{Aut}(A)$. Scaling $M$ and fixing $U$ and the unit gives another. By conjugacy of maximal tori in the identity component, we may conjugate the first torus into a maximal torus containing the second. Here we use the standard [maximal torus theorem](https://www.jmilne.org/math/Books/iAG2022.pdf). Consequently the two actions commute after replacing $B,J$ by their images under an automorphism.

Taking simultaneous weight spaces and passing modulo $Z$ yields

$$
U=K\oplus K',\qquad V=L\oplus L',\qquad
J/Z=K\oplus L,\qquad (B+Z)/Z=K'\oplus L'.
$$

Here $KL=K'L'=0$ and $\dim K=\dim L'$ by the half dimension. Consequently projection of each original map $e_i$ to $K$ is exactly its restriction to $L'$ extended by zero on $L$. These projections have rank at most one and span $K$. Choose a basis of nonzero such projections $u_j=w_j f_j$. The $f_j$ span $(L')^*$ since $K'$ kills $L'$ and $U$ has zero common kernel on $V$. They are a basis by dimension. For the dual basis $v_j$ of $L'$ we have $u_j v_h=\delta_{jh}w_j$. All products of these pairs with $K'\oplus L$ vanish. Swapping each $u_j$ with $v_j$ while fixing the remaining summands, socle and unit preserves multiplication and sends $J$ to $M$. This includes the empty swap.

## The limit and the reduction

Use the principal-component hardness theorem of David Ganz, [Minimal border rank of concise tensors is NP-hard in every characteristic](https://hexagonmath.org/pdf/2612.04058v1), Theorem B with the rank-one generators of Lemma 5.6 and the reduction in Section 6. Over $\mathbb C$ it is NP-hard on the above independent rank-one corner maps to decide whether the operators on $M$ are limits of simultaneously diagonalizable tuples. Call this property principality. The marked equivalence is related to Theorem 9.6 there. Here is a direct argument including the two complementary limits.

If a smoothing has halves tending to an admissible $J$, apply the orbit lemma. Now the limit is $M$. Restrict multiplication by the fixed vectors $e_i$ to the varying halves, identifying these planes with $M$ by projection along a fixed complement. The projection is invertible nearby. The restrictions are simultaneously diagonalizable on a split ideal and tend to the given operators. This proves principality.

Conversely approximate a principal tuple by diagonalizable tuples $D_i$. Together with the identity these remain independent near the limit, hence span the whole diagonal algebra in a common eigenbasis. Identify that algebra with $\mathbb C1\oplus U$ by the indicated basis. Its structure constants converge to the square-zero-base constants because the limiting basis stays independent and all operator products tend to zero. Extend by the square-zero module $M$ with action $D_i$. The resulting algebras converge to $A$ and each is a product of $n$ dual-number algebras, one per eigenline.

In each factor replace $t^2=0$ by $t^2=\epsilon t$. The two complementary lines generated by $t$ and $t-\epsilon$ both tend to the module line. For each approximating tuple choose $\epsilon$ sufficiently small in the original coordinates to make both plane errors and the extra multiplication error tend to zero. This gives the required split limit. Transport by the orbit lemma gives the result for every admissible ideal. The table construction has polynomial size and uses just the input coefficients and unit entries.

In particular the same test is NP-hard if admissibility is replaced by the existence of an action of the multiplicative group by algebra automorphisms with weights zero and one, with the limit half as weight-one space and the socle of weight one. The weight decomposition gives the section and forces the square-zero product. The converse is the scaling action above.

The orbit argument uses the section essentially to obtain the torus. It gives no rule forcing an arbitrary smoothing to furnish such a half.