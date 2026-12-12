# The negative corner entries of two fixed zero-one matrices

**Theorem.** For every computably enumerable set $K$ of positive integers there are two upper unitriangular zero-one matrices $U,V$ of the same finite size $d$ such that

$$\{ -g_{1d}:g\in\langle U,V\rangle,\ g_{1d}<0\}=K.$$

The group is nilpotent and metabelian. For one fixed pair, deciding whether an input negative integer occurs in the upper right corner is computably enumerable complete. Inverses are allowed and essential. Dimension can depend on the set.

The [projected orbit theorem](../TensorMethodsIntegerOrbits/Branches.md) used signed linear observations. Here both matrices stay zero-one even when one entry alone supplies the answer.

## Encoding positive integers by a sign

Use the ordered word algebra with basis $X^iY^j$ for $i+j\le k$, relations $YX=0$ and truncation above $k$. Let $g$ range over words in $1+X,1+Y$ and their inverses. Write $f_w(g)$ for the integral coefficient of word $w$. The mixed degree-$k$ entries $f_{X^iY^{k-i}}$ for $1\le i<k$ can be prescribed arbitrarily with every lower positive degree zero. Start with the commutator of the generators, bracket on the left with $1+X$ another $i-1$ times and on the right with $1+Y$ another $k-i-1$ times. The leading monomial survives with coefficient one since the reverse product vanishes. At the final degree these elements have no higher terms and their powers add freely.

By [DPRM](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf), choose an integral system $q_j(x)=0$ so that the positive values of $N=x_1^2+x_2^2+x_3^2+x_4^2$ on integer solutions are exactly $K$. Substitute this sum for the input, use four squares for natural witnesses and introduce wires for intermediate operations. Choose $k\ge2$ large enough to use distinct mixed final coefficients as variables.

Put $L=f_X+f_Y$ and expand

$$F=N\left(L^2+\sum_j q_j(x)^2-1\right)=\sum_{m\in P} m-\sum_{m\in T}m$$

with repeated monomials for integer multiplicities. Every term has a mixed final variable as a factor. Replace each negative occurrence $-m$ by

$$ (L-k)m+(k-1)m+L^2m^2.$$

This changes the answer by $(Lm)(Lm+1)$, nonnegative at every integer, and zero when $L=0$. If the modified answer is negative, $F<0$ forces $N>0$, $L=0$ and all equations to hold. Thus every correction vanishes. Conversely all integer solutions can be realized with $L=0$. The negative values are precisely $-K$.

## Realizing a negative coefficient with zero-one generators

Left multiplication on the word algebra reads all coordinates $f_w$ from the initial empty word. Include auxiliary coordinates

$$d_w=(L-|w|) f_w.$$

For a generator $1+Z$, $Z=X$ or $Y$, acting on the left, the exact update is

$$f'_w=f_w+[w=Zu] f_u,\qquad
d'_w=d_w+f_w+[w=Zu]d_u,$$

where the bracketed terms are absent unless the prefix matches. This follows by increasing $L$ by one. Initially only $f_{\emptyset}$ is one. In particular $d_{\emptyset}$ reads $L$. These are unitriangular zero-one matrices if states are ordered by decreasing grade, with grades $|w|$ for $f_w$ and $|w|+1$ for $d_w$.

This is a representation of the original metabelian group on the **whole** space. Indeed, set $h_w=d_w+|w| f_w$. In $(f,h)$ coordinates a group element $g$ acts by

$$(f,h)\mapsto (M_g f,M_g(h+L(g)f)),$$

where $M_g$ is left multiplication and $L$ is additive. The formula agrees on generators and respects multiplication.

Take tensor products to multiply readings. To read $(L-k)m$, replace one selected mixed factor $f_w$ of $m$ by $d_w$. Each summand of the modified expression now uses an ordinary coordinate of a tensor product, with no negative weights required. Every summand vanishes on each single positive generator because a mixed word cannot occur there, even in its auxiliary coordinate.

## One corner

In each summand the source is the last coordinate (the tensor of empty inputs). Put the selected output first by taking the quotient by all coordinates earlier than that output in a triangular ordering. This is an invariant subspace quotient. The two generators remain unitriangular zero-one, and the top-right entries both vanish by the previous paragraph.

Take the direct sum of these representations, restrict to the invariant subspace where all source coordinates are equal, and quotient by the subspace of output vectors whose sum is zero. The latter is invariant since the first coordinate vector of each block is fixed. In the resulting coordinates order the summed output first, all private internal coordinates next, and the common source last. A generator now has the separate output rows concatenated over the internal coordinates, the internal diagonal blocks unchanged, and the separate input columns stacked. The only entry that could accumulate multiple contributions is the direct source-to-output entry. It is zero. This proves the zero-one property for both generators. All products, including those using inverses, have the required corner because restriction and quotient preserve the action. The sum is nonempty since $L^2N$ occurs in the expanded polynomial in the formal variables.

Finally $1+J$ for the positive-degree ideal $J$ is nilpotent by truncation. Its commutators lie in one plus the square-zero mixed-word ideal since the quotient is commutative. Every construction above is a representation or a subquotient, so metabelianity persists. Enumeration of words proves the upper computability bound.

**Context.** The sign test is related to [Diophantine representations of positive polynomial values](https://doi.org/10.1080/00029890.1976.11994142). [Bell and Potapov](https://doi.org/10.1016/j.tcs.2007.10.025) study zero in a corner for matrix semigroups. [Nilpotent group knapsack](https://arxiv.org/abs/1507.05145) constrains products in a different way. Here the matrices are fixed for each set and the requested corner value varies. The auxiliary coordinates and the nonnegative integer correction allow a single corner with no negative generator entries. Priority remains unverified.
