# Uniform Gram certificates and disconnected symmetric completion

This extends Theorems B and C of *Symmetric rank-two integer completion with free diagonal entries*. We keep the notation and the paired shear bounds of that proof.

**Theorem D.** With the nonsingular symmetric integral binary form $B$ supplied as part of the input, the one-family prescribed Gram problem is NP-complete, including for indefinite forms.

**Theorem E.** Symmetric integer completion of rank at most two, without positivity, is NP-complete on each of the following classes.

1. The active graph has at most two nonbipartite connected components, with arbitrarily many other components allowed.
2. There is a prescribed zero between active vertices, possibly a zero on the diagonal.

Here active means incident with a prescribed nonzero value. In particular, the second assertion applies whenever an active vertex has prescribed diagonal entry zero.

## 1. A single binary quadratic certificate per nonbipartite component

For bipartite components use Section 4 of the companion proof. Consider a nonbipartite component with a solution minimized as in Section 3 there. Both the determinants and the pairings of every two of its vectors have polynomial bit length. Pick any observed pair with nonzero value. At least one of its vectors or their sum has nonzero norm under $B$, by polarization. Call this vector $w$, and put

$$
a=w^{\mathsf T}Bw,\quad c_i=w^{\mathsf T} Bx_i,\quad d_i=[w,x_i].
$$

All these integers have polynomial bit length. Since $[w,Tw]=a$, $w^{\mathsf T}B(Tw)=0$, and $T^{\mathsf T}BT=(\det B)B$, we have

$$
x_i=(c_i w+d_i Tw)/a,\qquad
x_i^{\mathsf T}B x_j=(c_i c_j+(\det B)d_i d_j)/a.
$$

Guess $a\ne0$, all $c_i,d_i$, and a residue pair $r$ for $w$ modulo $|a|$. Check every required value by the second identity and check $c_i r+d_i Tr\equiv0\bmod |a|$ for all $i$. The remaining condition is a single binary quadratic Diophantine equation

$$
(r+a y)^{\mathsf T}B(r+a y)=a,\qquad y\in\mathbb Z^2 .
$$

By [Lagarias, Theorem 1.2(iii)](https://arxiv.org/pdf/math/0611209#page=5) solvability has an NP certificate. Conversely any solution gives $w=r+a y$, and then the first identity defines integral $x_i$ with the required pairings. This proves Theorem D since hardness already holds with $B=I$.

## 2. Small discriminant suffices for an NP certificate

Any nonsingular symmetric integral binary form with $L=|\det B|$ is unimodularly equivalent to a matrix with entries bounded by $2L+1$. If there is a rational isotropic line, extend a primitive isotropic vector to a basis. The matrix has shape $\left(\begin{smallmatrix}0&b\\b&c\end{smallmatrix}\right)$ with $b^2=L$. Reduce $c$ modulo $2b$ by adding a multiple of the first basis vector to the second.

Otherwise choose a nonzero integral vector of least absolute norm $|a|$ under the form. It is primitive. Extend it to a basis and reduce the cross term $b$ to $|b|\le|a|/2$. The second norm $c$ is nonzero and satisfies $|c|\ge |a|$. Consequently

$$
L=|ac-b^2|\ge 3a^2/4,\qquad |c|\le L/|a|+|a|/4 .
$$

This gives the claimed bound.

Hence any class whose positive instances admit realizations with $\log(2L)$ polynomial in input length has an NP verifier. Guess a reduced-size matrix and use Theorem D, with the same matrix in all components. Rank one is covered by padding as in the companion proof. In class 2 of Theorem E we have $L\le D^2$ by the primitive orthogonal direction argument of Section 2 there.

## 3. Two loop labels suffice

It remains to treat class 1 of Theorem E when $L>2nD^3$. Apply the forest argument of Section 2 of the companion proof separately on each connected component. For each nonbipartite component the collapsed graph is connected, so has at most one loop. For a bipartite component, retain two copies of every primitive direction, one for each side, placing each original vector on its actual side. The resulting quotient graph, after omission of absent copies, is a subgraph of the doubled quotient forest. It has no loops. Thus the resulting forest of ordinary edges has at most two looped roots in total and at most one per tree.

Write their signed labels as $a,c$, using dummy labels $1$ for missing roots. Let $P$ be the product of $|ac|$ and all absolute ordinary edge labels in the quotients. All factors are positive and have polynomial total bit length. Choose an integer $b_0$ modulo $P$ so that

$$
b_0^2\not\equiv ac\pmod p
$$

for each prime $p\mid P$. This is possible by the Chinese remainder theorem. For $p\mid ac$ take $b_0\equiv 1$, and otherwise take $b_0\equiv0$. When $P=1$ use zero. Choose $0\le b_0<P$ and put $b=b_0+(|ac|+1)P$. Then $b^2>ac$.

The new matrix

$$
B'=\begin{pmatrix}a&b\\b&c\end{pmatrix}
$$

is nonsingular with polynomial bit length and determinant coprime to $P$. Assign the first looped root the vector $e_1$, the second $e_2$, and use $e_1$ for any other root. Their duals under $B'$ are primitive because $\gcd(a,b)=\gcd(c,b)=1$. Lift every child recursively as in Section 2 of the companion proof, using coprimality of the determinant to all ordinary labels. Restore the signed multiples of each direction at the original vertices. This realizes all data with polynomial-bit $B'$. Section 2 above finishes the upper bound. No factoring is required of the verifier.

The connected bipartite hardness construction in Section 5 of the companion proof lies in both classes. It has a zero edge for each graph edge, and every endpoint of such a zero edge also has an incident nonzero label. Restrict the source graphs to connected graphs with an edge, which leaves the coloring problem NP-complete. $\square$

## Scope

For indefinite completion the remaining unrestricted case has no active prescribed zero and at least three nonbipartite components. The large-discriminant reduction then concerns the simultaneous realization of several looped roots, potentially with different norms, in one integral binary form.
