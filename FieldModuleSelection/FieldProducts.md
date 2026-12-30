# Reading the last determinant with a product of finite fields

**Research note.** On the promised four-element-field cube, one first-mode algebra can preserve the entire determinant profile. It can be a product of fields with at most twelve factors of each degree. With such an algebra supplied, the determinant test uses polynomial-size ordinary tensor data. The existence proof uses a hidden descent. Selecting suitable data uniformly from the input remains open.

## 1. What to mark

Write $K=\mathbf F_4$, $\bar x=x^2$, and let $\kappa$ be coordinatewise conjugation. Use the independent three-mode unitary action. Let $B$ have a binary presentation, meaning that a unitary triple $U$ exists with $UB$ defined over $\mathbf F_2$. No $U$ is supplied. Put

$$
H=\operatorname{Stab}(B),\qquad \chi(h)=\det h_1,\qquad
D(B)=\{\det g_1:gB=\bar B,\ g\text{ unitary}\}.
$$

On the balanced single-cube promise the other two determinants are already one for every comparison. Here we use only the binary presentation to prove the first-mode statement. Write $V=K^n$ for that mode.

A mark is a unital $K$-subalgebra $R\subseteq\operatorname{End}_K(V)$ isomorphic to a product of finite extension fields, with $V$ free of rank one over $R$. Thus $\dim_K R=n$. Restrict the comparisons by

$$
                     g_1 R g_1^{-1}=\bar R.                 \tag{1}
$$

Write $D_R(B)$ for the restricted set. Equation (1) marks a subspace of the endomorphism space. It places no names on field factors, no generating element on any field and no chosen basis on $V$ over $R$.

**Theorem.** There exists one $R$ with $D_R(B)=D(B)$ such that all field degrees are odd and at most twelve factors have any given degree. The total number of factors is $O(\log(n+2))$. No orthogonality of the field summands is required. If only one prescribed descent must survive and $n$ is odd, one field of degree $n$ suffices.

The same mark preserves the answer to each of the three determinant queries. In particular, when two comparisons differ in determinant, the marked problem still realizes all three values.

## 2. Keeping a descent and one source automorphism

Let $c=U^{-1}\kappa U$ be the conjugate-linear involution stabilizing $B$. Then $g_0=\kappa c$ is a linear comparison and

$$
                       D(B)=\det(g_{0,1})\,\chi(H).
$$

Choose $k\in H$ whose character generates $\chi(H)$. The product $x=kck^{-1}c^{-1}$ belongs to $H$, satisfies $cxc^{-1}=x^{-1}$ and has

$$
                    \chi(x)=\chi(k)/\overline{\chi(k)}.
$$

Conjugation by $c$ conjugates the determinant because $c$ is conjugate-linear. The displayed quotient still generates $\chi(H)$, of order one or three. If $|x|=3^a b$ with $3\nmid b$, put $h=x^b$. Then $h$ has three-power order, $chc^{-1}=h^{-1}$, and $\chi(h)$ still generates $\chi(H)$. In the trivial-image case take $h=1$.

It suffices to find an $R$ normalized by $c_1$ and $h_1$. Indeed $g_0 h^j$ for $j=0,1,2$ then satisfy (1) and realize every element of $D(B)$. We can even put $h_1$ in $R^\times$.

## 3. Building the algebra

Suppress the first-mode subscripts. The operator $h$ is semisimple since its order is odd in characteristic two. For an eigenvalue of order $3^a$ with $a\ge 1$, its degree over $K$ is $e=3^{a-1}$. Indeed $v_3(4^{3^j}-1)=j+1$ by successively factoring the difference of cubes, and raising to a power prime to three does not increase this valuation. The $2\cdot 3^{a-1}$ primitive roots therefore give two irreducible types of degree $e$. The eigenvalue one gives an additional type of degree one. There are at most three types of any degree.

The involution $c$ preserves each isotypic summand. For a primitive eigenvalue $\lambda$ above, the minimal polynomial is $X^e-\epsilon$ with $\epsilon=\lambda^e\in K^\times$. On this summand $h^e=\epsilon I$. Since $chc^{-1}=h^{-1}$ and $\bar\epsilon=\epsilon^{-1}$, $c$ preserves precisely that equation. The fixed space of $h$ is preserved as well.

On one summand the scalar field $E=K[h]$ in its restricted action is $\mathbf F_{4^e}$, and the summand is $E^m$. Conjugation by $c$ on $E$ is the nontrivial involution $\sigma$ given by $z\mapsto z^{2^e}$. There is an $E$-basis of $c$-fixed vectors. For each $v$ the two fixed vectors $v+cv$ and $\omega v+\bar\omega cv$, with $\omega\in K\setminus\mathbf F_2$, span $v$ over $E$. Extract a basis from all such vectors.

Split $m$ into at most four positive odd integers $s$ prime to three. One explicit rule is

| $m\bmod 6$ | Summands |
|---|---|
| $1,5$ | $m$ |
| $0,2$ | $1,m-1$ |
| $3$ | $1,1,m-2$ |
| $4$ | $1,1,1,m-3$ |

For each group of $s$ basis vectors identify $E^s$ with $F=\mathbf F_{4^{es}}$ over $E$ so that $c$ acts as $z\mapsto z^{2^{es}}$. This involution restricts to $\sigma$ since $s$ is odd. The same fixed-basis argument on $F$ gives the required identification. Multiplication by $F$ now supplies one field factor normalized by $c$, containing the scalar action of $h$ on this group.

Take the product over all groups and types. Each resulting degree $d=es$ recovers $e$ as $3^{v_3(d)}$. At most three types can therefore contribute to degree $d$, each with at most four groups. This proves the bound twelve. There are only logarithmically many possible $e\le n$, proving the total bound. For a single prescribed descent, omit $h$ and identify the entire $V$ with $\mathbf F_{4^n}$ in the same way when $n$ is odd. $\square$

## 4. A polynomial-size test with the mark supplied

The following construction works with any field degrees and $r_d=O(\log L)$ factors of each degree $d$, where $L$ is input length. Supply explicit product models and module coordinates as construction data. They are used to write tensors and do not constrain comparisons to fix the chosen coordinates.

Group each degree separately. In common model coordinates for this group let $A=(\mathbf F_{4^d})^r$ with $r=r_d$. In the regular module $A$, every comparison normalizing the algebra has the form

$$
                    y\longmapsto z\phi(y),
          \qquad z\in A^\times,\quad \phi\in\operatorname{Aut}_K(A).
$$

Indeed the map intertwines the multiplication actions through $\phi$, and $z$ is the image of the module generator. The algebra map $\phi$ has determinant one. After extending scalars to an algebraic closure it permutes the primitive idempotents of the split algebra, and signs vanish in characteristic two. The module determinant in these coordinates is therefore

$$
                   \prod_{i=1}^r N_{\mathbf F_{4^d}/K}(z_i).
$$

Here is how to impose that number by ordinary tensors without guessing $z$ or $\phi$. Start with the module $P_1=A$ and introduce copies $P_2,\ldots,P_d$. Use the surjective bilinear maps

$$
 P_j\times P_1\longrightarrow P_{j+1},\qquad
              (x,y)\longmapsto x\, y^{4^j}\qquad (1\le j<d).
$$

The power is componentwise and $K$-linear. The forced map on $P_j$ is $z^{1+4+\cdots+4^{j-1}}\phi$ by induction. On $P_d$ the multiplier is the tuple of norms. Its restriction to the marked subspace $A^{x\mapsto x^4}=K^r$ is a diagonal matrix of norms times a permutation. Its determinant is the required product. This also works for $d=1$.

Attach the graded exterior algebra on this $r$-space by wedge multiplication. Its dimension is $2^r$, and the induced map on its top line is the required scalar. Tensor the resulting lines together with binary products. If $S,S'$ carry the common model bases into the original source and target bases, respectively, multiply by the known ratio $\det S'/\det S$ to recover $\det g_1$. In particular a requested value $\delta$ imposes $\delta\det S/\det S'$ on the product line. This accounts for every basis change, including when the target uses conjugated data.

All these maps are forced by the original comparison and exist for every comparison satisfying (1). The factor twelve in the theorem gives an exterior dimension at most $2^{12}$ for each degree, regardless of $n$.

In fact only $O(\log(d+1))$ copies are needed. Along an addition chain for $d$ use
$$
                 P_a\times P_b\longrightarrow P_{a+b},
                 \qquad (x,y)\longmapsto x\,y^{4^a}.
$$
The exponents add as $(1+\cdots+4^{a-1})+4^a(1+\cdots+4^{b-1})$. Binary doubling and adding one suffices. Mark the algebra through its evaluation $R\times V\to V$, with a separate map on $R$ forced by faithful evaluation. The additional named spaces for this determinant test have total dimension $O(n\log(n+2))$ under the theorem's bound, before packing and excluding the original comparison. This counts dimensions, not entries in the bilinear maps. The usual packing of bounded-order systems into one ordinary tensor comparison applies.

**More flexibility.** A transported filtration suffices if on each quotient the field product acts with free rank $b$ on a group of $r$ equal-degree, equal-rank factors, with both $b,r=O(\log L)$. Group by both parameters. First use the exterior algebra over $A$ of the module $A^b$, of $K$-dimension $rd\,2^b$. Its top module carries $\det_A(M)\phi$ for a map $M\phi$ in model coordinates. Componentwise $\phi$ again has determinant one over $K$. The same norm construction on the top module recovers the determinant. Multiply over groups and successive quotients in adapted bases. Upper triangular changes of lifts are unrestricted.

There is a useful trade within the existence proof. Within each irreducible type, equal summands $s$ in the table can use one common field acting diagonally on $b$ copies. Use identical field models with the same involution. Both $h$ and $c$ still normalize the smaller algebra. Now $b\le4$ and each degree occurs at most three times, since any one type contributes at most one field of a given degree. Thus the largest exterior exponent needed is four if the regular-module requirement is relaxed.

## 5. Why this reaches beyond small invariant subspaces

For odd $n>1$, take $F=\mathbf F_{4^n}$ with Hermitian form

$$
              (x,y)\longmapsto\operatorname{Tr}_{F/K}(x^{2^n}y).
$$

The form is nondegenerate by trace duality. The multiplication group $z^{2^n+1}=1$ is unitary, has order $2^n+1$, and preserves the marked algebra $F$. It acts irreducibly over $K$. A generator cannot belong to any proper intermediate field, whose size is at most $4^{n/3}$ since $n$ is odd. Any invariant subspace is thus an $F$-subspace of an $F$-line. The determinant on this group has image of order three, since the field norm raises a generator to $(2^n+1)(2^n-1)/3$ and $3\nmid 2^n-1$. The determinant is visible even though no proper nonzero subspace is invariant. This example concerns the group of allowed maps on a marked space. It asserts no lower bound for a reduction on unmarked tensors.

## 6. A sufficient target for selection

One can search for a much less rigid object than a product of fields. Suppose a rule supplies a commutative unital algebra $C$ acting on $V$. Mark it as a subspace, allowing arbitrary algebra isomorphisms induced by comparisons. Write $J$ for its nilradical. If $4^k\ge\dim_K C$, the image

$$
                       R=\{x^{4^k}:x\in C\}
$$

is a canonical product of fields mapping isomorphically onto $C/J$. Indeed this power is a $K$-linear ring map killing $J$, and it induces a bijection on the finite reduced quotient. Its kernel is precisely $J$. Any comparison transporting $C$ transports both $R$ and the filtration $J^jV$.

On each layer $J^jV/J^{j+1}V$ group the nonzero field summands by degree $d$ over $K$ and dimension $b$ over their own field. Let $r$ be the number of summands in that group. If both $b$ and $r$ are logarithmic in the input length throughout, Section 4 applies directly with explicit field models. There is no bound on $d$, on the number of radical layers, or on their total dimension apart from the ambient dimension. This condition can hold even when the scalar part of the algebra alone would leave a large repeated space. In the extreme $C=K I$ on a large space the test fails with $b=n$.

This gives a concrete selection target. Construct polynomially many such algebras with their models, retaining at least one desired comparison on positive inputs. The algebras need not be intrinsic under every automorphism. The marking tests themselves enforce soundness.

## 7. Allowing whole orbits

For the decision question it suffices to produce a polynomial list of marks from the input such that some mark retains a determinant-one comparison whenever one exists. Another sufficient target uses whole orbits. Suppose a second copy can be tied to the first so that its map is $g'=u g_1$ with $u$ ranging over a determinant-one group on the target. Impose (1) on that copy only. Every surviving comparison gives the correct determinant. It suffices that one desired comparison carry $R$ into the corresponding orbit of $\bar R$.

For example, let $J$ be a supplied nilpotent associative algebra on $V$ transported to $\bar J$. Mark $K I+J$ and $J$ in the space of maps to the second copy, and mark the class of $I$ in their quotient. Then $g'g_1^{-1}\in I+\bar J$ exactly, since the quotient fixes that class and every such unit preserves both spaces by left multiplication. Its determinant is one by nilpotence. This permits arbitrary changes of splitting along a transported flag when $J$ consists of all strictly flag-lowering maps.

The existence proof does not produce the mark from $B$. It uses both $c$ and a determinant-generating element of the stabilizer, neither supplied. A uniform selection theorem, or another way to bypass that selection, is still needed for the unrestricted reduction. No priority claim is made.
