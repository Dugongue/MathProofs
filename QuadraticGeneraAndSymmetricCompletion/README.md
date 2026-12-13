# The role of quadratic genera in simultaneous symmetric completion

This note gives unconditional constructions and a conditional reduction for the last arithmetic step in *Symmetric rank-two completion reduces to components on six vertices*. The hypothesis below is stated explicitly. It concerns real quadratic orders in specified congruence classes and is stronger than an unrestricted infinitude statement.

Consider a forest with nonzero integer labels and at most one loop in each tree. The problem is to find a **single** nonsingular symmetric integral binary form $B$ and vectors $x_i$ realizing every label as $x_i^{\mathsf T}Bx_j$. The loops impose norms. As in the companion reduction, necessity arguments start with primitive vectors in a primitive form. For sufficiency, arbitrary integral vectors in a common form suffice. Write $\delta=-\det B$.

## 1. Split constructions

If all loop values are even, use the hyperbolic form of norm $2xy$. The vector $(1,a/2)$ is primitive of norm $a$ for each loop.

If all loop values are odd or divisible by eight, use $x^2-y^2$. For odd $a$ take $((a+1)/2,(a-1)/2)$, and for $a=4k$ with even $k$ take $(k+1,k-1)$. These vectors are primitive. Both forms are unimodular, so each tree can be extended recursively from its loop, or any primitive root if there is no loop. For a primitive parent the pairing with a child is a primitive linear functional. A unimodular completion of that row gives a primitive child of any prescribed value by applying the inverse to $(b,1)$.

The second construction still works if some loop labels are $4$ modulo $8$, provided all ordinary edges incident to those roots have even labels. For $a=4k$ with odd $k$, the vector $(k+1,k-1)$ has content two. Use its primitive half to realize half of each outgoing label, then continue as before.

Assume now that some loop value $a_0$ is odd. If a primitive solution has $v_2(\delta)\ge2$, its form over $\mathbb Z_2$ is equivalent to

$$
a_0 X^2-(\delta/a_0)Y^2 .
$$

Indeed extend the vector of odd norm to a basis of determinant one and clear the cross term. An even loop value then requires even $X$, hence is divisible by four, and the dual vector has both entries even. Every incident label is even. Thus the split constructions already cover this case.

## 2. The local test at two

It remains to examine

$$
\delta=2^e s,\qquad e\in\{0,1\},\qquad s\in\{1,3,5,7\}\pmod8.
$$

Only the squareclass of the odd unit matters over $\mathbb Z_2$. Use $s$ in place of its arbitrary lift in the diagonal form above. A loop value $a$ must be primitively represented by that local form. This is an effective finite test modulo $32$. Test pairs not both even, clearing the odd denominator $a_0$. In the variable with odd coordinate the derivative has valuation at most two, so a solution modulo $32$ lifts by Hensel's lemma.

For $e=0$ all vertices have unit dual content at two. If $s=1$, an even primitive value requires two odd coordinates and is divisible by eight, already covered by the split construction. For $s=5$ the even primitive values are $4$ modulo $8$. For $s=3,7$ they have valuation one.

For $e=1$ mark each vertex by the valuation $g\in\{0,1\}$ of the gcd of its two dual coordinates at two. At a loop this is zero for odd values and one for even values, by the diagonal model. For an ordinary edge labeled $b$ with $f=v_2(b)$ require the following.

| Endpoint marks | Condition |
|---|---|
| $0,0$ | $f=0$ |
| $0,1$ or $1,0$ | $f\ge1$ |
| $1,1$ | $f=1$ |

These are necessary and sufficient local conditions for a primitive realization of each ordinary edge. In Smith coordinates the pairing is $x_1 y_1+2 x_2 y_2$. Mark one means the first coordinate is even and the second odd. For sufficiency, use $(1,0)$ against $(b,1)$ if one endpoint has mark zero. If both have mark one use $(0,1)$ against $(0,b/2)$. The local transfer lemma of the path reduction adapts these choices to any given primitive parent of its assigned mark.

## 3. A precise arithmetic hypothesis

For a pair $(e,s)$ let $\mathcal H(e,s)$ denote the following assertion.

> For every finite set $S$ of odd primes there exists an odd prime $p\notin S$, $p\equiv s\pmod 8$, such that $d=2^e p$ is a nonzero square modulo every prime of $S$, and every genus of primitive integral binary quadratic forms of discriminant $4d$ consists of one proper equivalence class.

Here primitivity for the quadratic polynomial means that its three coefficients have gcd one. A genus uses integral local equivalence at every finite place and real equivalence at infinity. Proper equivalence uses determinant-one changes of variables. The hypothesis is a one-class-per-genus condition for the stated discriminant, including the nonmaximal order when $p\equiv5\pmod8$ and $e=0$. See [Kopp and Lagarias, *Unit-generated orders of real quadratic fields I*](https://arxiv.org/abs/2512.11311) for the distinction between narrow class group exponent two and class number one.

**Theorem G.** For any of the six pairs

$$
(e,s)\in\{0,1\}\times\{3,5,7\},
$$

the local test of Section 2 suffices for an integral realization under $\mathcal H(e,s)$. For a particular input it suffices to have one such prime with $S$ the odd prime divisors of the labels. No bound on its height is used. Consequently, under the six assertions, after the split cases the only local type that can still require a global test is $e=1,s=1$.

**Proof.** Choose the indicated $p$ and $d$. Pick $b$ with $b^2\equiv d\pmod{|a_0|}$ by the Chinese remainder theorem and odd-prime lifting. Take the integral matrix

$$
B=\begin{pmatrix}
a_0 & b\\
b & (b^2-d)/a_0
\end{pmatrix}.
$$

Its determinant is $-d$, and its associated polynomial is primitive. Indeed the leading coefficient is odd, and any odd common factor of the three coefficients would have square dividing the squarefree integer $d$. The form is indefinite and has exactly the prescribed integral type at two.

We show that each nonzero loop value $a$ has a primitive representation by this same form. At two this is the local test. At an odd prime $\ell$ dividing any label, $d$ is a square unit. The lattice is then a unimodular hyperbolic plane over $\mathbb Z_\ell$. Indeed reduction is nondegenerate and split, so a primitive isotropic vector lifts, and a unit-pairing partner can be made isotropic by subtracting a suitable multiple of the first vector. Hence every label is primitively represented there. At any other odd prime except $p$ the lattice is unimodular and $a$ is a unit. A nondegenerate binary form over a finite field of odd order represents every nonzero value, by the split model or the finite-field norm. The representation lifts since the gradient is nonzero modulo that prime.

At the real place there is no obstruction. Over $\mathbb Q$ the norm equation in question is $X^2-dY^2=a/a_0$, by completing the square. The product formula for the quadratic Hilbert symbol forces rational local solvability at the one remaining prime $p$. At $p$, $a/a_0$ is a unit and $v_p(d)=1$. The two terms have valuations of opposite parity when nonzero, so a solution must have $X$ a unit and $Y$ integral. The change of variables is invertible over $\mathbb Z_p$. This proves primitive local solvability everywhere.

We include the passage from local primitive representations to the genus to make clear that primitivity is preserved. By the Hasse–Minkowski theorem and Hilbert reciprocity there is a rational vector $v$ of norm $a$. For each finite place carry $v$ to a primitive vector of that norm in the original local lattice by a determinant-one rational local isometry. Such an isometry exists by matching the nonisotropic vector and its orthogonal companion, choosing the sign for determinant one. Take the identity almost everywhere. Pulling back the local lattices gives lattices in which $v$ is primitive. They are the localizations of a single rational lattice. Indeed they all lie between $N\mathbb Z_\ell^2$ and $N^{-1}\mathbb Z_\ell^2$ for one positive integer $N$, so one can combine their images in the finite quotient by the Chinese remainder theorem and take the inverse image. The new lattice contains $v$ primitively and is locally isometric to the original. Its covolume relative to the original is one, since each local change has determinant one. Choose orientation accordingly. This is the integral genus argument of [Proposition 3.1 in *The Hasse principle*](https://www.epfl.ch/labs/tan/wp-content/uploads/2018/10/SPE-Chap3.pdf#page=7) with the primitive local vectors retained.

By the single-class hypothesis the new lattice is integrally isometric to the original, proving the primitive representation of $a$. Repeat independently for every loop, using the same $B$. At two the dual contents of the resulting primitive loop vectors are as in Section 2. At every odd prime their dual contents are zero, since $B$ is unimodular except at $p$ and no label is divisible by $p$.

Finally extend along each ordinary tree. For a tree without a loop choose an initial primitive vector with the desired mark at two and unit dual at $p$. For example, start with local primitive vectors of these types, fix sufficient congruences on both coordinates at two and $p$, choose a nonzero integer first coordinate, and avoid its other prime divisors in the second coordinate by the Chinese remainder theorem. At two use the table and local transfer. At odd primes dividing the labels the form is unimodular and arbitrary primitive parent vectors can take a primitive child for each value. At all other odd primes every label is a unit and the parent has unit dual content, so a solution exists and both child contents are zero. Integral lifting from Section 2 of the path reduction now supplies each child. This proves Theorem G. $\square$

## 4. Why the exceptional type needs its own argument

For $e=1,s=1$ there is no general implication from the displayed local tests to an integral realization. Consider four isolated loops of values $1,-1,2,15$. Over $\mathbb Z_2$ the form $x^2-2y^2$ represents them primitively, using $(1,0),(1,1),(2,1),(\sqrt{17},1)$. At odd primes the hyperbolic plane works. Yet *Three diagonal entries determine a lattice, and a fourth defeats local tests* proves that the three anchors force the integral form $x^2-2y^2$ and that this form cannot represent $15$.

In particular, extending the arithmetic hypothesis to $(1,1)$ would be false. The construction and proof of Section 3 would apply verbatim to these four values with $S=\{3,5\}$ and produce an impossible completion. The theorem asserts neither the six conjectural prime-existence statements nor unconditional decidability of general symmetric completion.
