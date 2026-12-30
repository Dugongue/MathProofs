# A finite decision criterion for joint freeness under symmetric operations

Use [normalized pre-lambda rings in the symmetric convention](../FreeSymmetricOperations/README.md). Thus $\sigma_t$ takes addition to multiplication, has constant coefficient one and linear coefficient the input, and $\sigma_t(1)=(1-t)^{-1}$. No identity on products or iterates is assumed.

**Theorem.** For a finite list of arbitrary integral expressions in a free normalized pre-lambda ring, joint freeness is decidable. The test permits products, signs, constants and arbitrarily nested symmetric operations. If joint freeness fails, a nonzero integral relation can be obtained.

Over $\mathbb Q$ there are further conclusions.

* Every finitely generated subalgebra closed under the operations in a free normalized pre-lambda algebra is finitely presented in this category. A finite presentation on its given generators can be found.
* Membership of a given expression in that subalgebra is decidable. So are inclusion and equality of two such subalgebras given by finite lists.

Here the input consists of expressions in known free generators. For example, the result applies to expressions in a class already proved free in a Grothendieck ring of varieties. It gives no decision test for recognizing freeness of an arbitrary variety from its equations. The membership and presentation assertions are rational. Clearing denominators for the joint freeness test does not imply an integral membership test.

## 1. Additive coordinates

On a rational algebra define
$$
 \psi_m(a)=m[t^m]\log\sigma_t(a)\qquad(m\ge1).
$$
The $\psi_m$ are $\mathbb Q$-linear, $\psi_1$ is the identity and $\psi_m(1)=1$. Conversely arbitrary linear operators with these properties define the structure by
$$
 \sigma_t(a)=\exp\left(\sum_{m\ge1}\psi_m(a)t^m/m\right).
$$
The two constructions are inverse coefficientwise. In particular these operators need not be multiplicative or commute with one another. All their actions on rational constants are fixed.

The free rational algebra $\mathcal F$ has a convenient polynomial description. Start with indeterminates called leaves. For each $m\ge2$ and each nonconstant monomial $M$ in indeterminates already constructed insert a new indeterminate $[m,M]$, once for that pair. Continue through finite stages and take the polynomial algebra on all these indeterminates. Define
$$
 \psi_m(M)=[m,M]\quad(M\ne1),\qquad \psi_m(1)=1
$$
and extend linearly. Given any images of the leaves in a rational normalized pre-lambda algebra, evaluation of all indeterminates is forced recursively and the resulting homomorphism commutes with each operator by linearity. This proves freeness. In particular modulo constants the different $m$ use disjoint independent indeterminates.

The rationalization of the integral free ring has this same universal property. On the integral ring take the logarithmic coefficients in its rationalization and extend additively to the rationalization by fractions. The exponential recovers the given operations on the original elements. A map out of the integral free ring to a rational algebra extends uniquely and commutes with these linear operators. The integral forest model is torsion free, so injectivity of a substitution on integral free rings is equivalent to injectivity on their rationalizations. Conversion between the two polynomial models uses only finitely many operations on any fixed expression.

## 2. A finite polynomial subalgebra

Let $P_1,\ldots,P_r\in\mathcal F$ be the given expressions, and let $\mathcal A$ be the rational subalgebra they generate under all operations. Choose a finite set $T$ of indeterminates supporting these expressions and closed under descent. This means that whenever $[m,M]\in T$ all variables in $M$ are in $T$. We can include any further finite set of expressions before closing under descent. Write
$$
 R=\mathbb Q[T],\qquad
 D_m=\operatorname{span}_{\mathbb Q}\{M\mid [m,M]\in T\},\qquad
 U_m=\mathbb Q\,1\oplus D_m .
$$
Throughout §§2–4 the operator index $m$ ranges over integers at least two. Each $D_m$ is finite dimensional in $R$, and only finitely many are nonzero. For any $a\in\mathcal F$,
$$
 \psi_m(a)\in R\quad\Longleftrightarrow\quad a\in U_m .
 \tag{1}
$$
Indeed $\psi_m(a)$ is an affine linear expression in distinct indeterminates indexed by the nonconstant monomials of $a$. There is no cancellation between different such monomials.

Construct ordinary polynomial subalgebras of $R$ by
$$
 B_0=\mathbb Q[P_1,\ldots,P_r],\qquad
 B_{i+1}=B_i\big[\psi_m(B_i\cap D_m)\mid m\ge2\big].
$$
At each stage it suffices to adjoin images of bases. All these algebras lie in $\mathcal A\cap R$. The subspaces $B_i\cap D_m$ form increasing chains of total dimension bounded by $\sum_m\dim D_m$. Once unchanged in a step, the next adjoining adds nothing. Write $B$ for the resulting stable algebra and $E_m=B\cap D_m$. Thus
$$
 B=\mathbb Q[P_i,\psi_m(E_m)\mid 1\le i\le r,\ m\ge2],
 \qquad B\cap U_m=\mathbb Q\,1\oplus E_m .
 \tag{2}
$$
For an empty list one simply has $B=\mathbb Q$.

### Finite polynomial tests

Here and below a finitely generated ordinary subalgebra is given by polynomials $g_i(X)$ in the finitely many variables $X$ of $T$. Use the graph ideal
$$
 (Y_i-g_i(X))_i\subset\mathbb Q[X,Y]
$$
with an elimination order making any monomial involving $X$ larger than every pure $Y$ monomial. An element $f(X)$ belongs to $\mathbb Q[g_i]$ exactly when its reduced remainder modulo a Gröbner basis of this ideal involves only $Y$. Indeed the quotient evaluates $Y$ at $g(X)$. If $f$ is represented by a pure $Y$ polynomial, the two have the same normal form, and reduction of a pure $Y$ polynomial stays pure by the elimination order. The converse follows by substitution. Normal forms are linear over $\mathbb Q$, for instance by the basis of standard monomials. Thus intersecting a subalgebra with any specified finite dimensional span amounts to cancelling the finitely many terms involving $X$ in a linear combination of the remainders. The pure remainders give expressions in the generators too. Finally elimination onto $\mathbb Q[Y]$ gives the ideal of all ordinary polynomial relations of the $g_i$.

These are finite polynomial ideal procedures by the Gröbner basis and elimination theorems. They require no finite basis of leading monomials for the subalgebra. In particular there is no finite SAGBI basis assumption.

## 3. Why no further elements enter the finite ring

We prove that
$$
 \mathcal A\cap R=B .
 \tag{3}
$$
More precisely $\mathcal A$ is the free extension of the ordinary algebra $B$ in which only the values of $\psi_m$ on $\mathbb Q\,1\oplus E_m$ are specified, using (2). We prove the precise universal property below.

Start with $C_0=B$ inside $\mathcal F$. To form $C_1$, for each $m\ge2$ choose a vector space complement to $\mathbb Q\,1\oplus E_m$ in $C_0$ and adjoin $\psi_m$ of its basis vectors. At stage $i\ge1$ choose a vector space complement to $C_{i-1}$ in $C_i$ and adjoin the images of its basis under all $\psi_m$, giving $C_{i+1}$. These bases may be infinite and are used only in the proof. Each step adjoins all operator images of the previous algebra, since those on the excluded subspaces have already been included. Consequently $\bigcup_i C_i=\mathcal A$.

All elements adjoined in these stages are algebraically independent together **over $R$**. We prove this by induction, maintaining $C_i\cap R=B$. Through the step from $C_i$ to $C_{i+1}$, for fixed $m$ the arguments of the adjoined elements form a basis modulo $\mathbb Q\,1\oplus E_m$ of $C_i$, by successive complements. By the induction hypothesis
$$
 C_i\cap U_m=B\cap U_m=\mathbb Q\,1\oplus E_m .
$$
Thus the arguments are independent modulo $U_m$. The parts of their images linear in indeterminates outside $T$ are linearly independent by the coefficient description in (1). Different $m$ use disjoint sets of indeterminates. For any finite list of the images, these outside linear parts have a nonzero minor over $\mathbb Q$. An invertible linear change in the outside indeterminates followed by translations by elements of $R$ exhibits the list as independent polynomial variables over $R$. This proves the joint assertion, including all earlier stages. It also gives $C_{i+1}\cap R=B$ because $C_{i+1}$ is precisely the polynomial algebra over $B$ in the variables adjoined so far. This completes the induction and proves (3).

In particular if a target expression was included when choosing $T$, membership in $\mathcal A$ is ordinary polynomial subalgebra membership in $B$. Testing each generator against the other subalgebra suffices for inclusion, giving both claimed decision tests.

For the universal property let $D$ be any rational normalized pre-lambda algebra and $\phi:B\to D$ an ordinary algebra homomorphism satisfying
$$
 \phi(\psi_m(e))=\psi_m(\phi(e))\qquad(e\in E_m).
 \tag{4}
$$
On each newly adjoined variable $\psi_m(v)$ the image must be $\psi_m(\phi(v))$, using the homomorphism already extended to the preceding stage. The polynomial description makes this assignment possible and unique. By linearity, normalization and (4) it respects the operators on the entire preceding stage. This gives the unique extension to $\mathcal A$.

## 4. Finite presentation and the freeness test

For each $m\ge2$ choose a basis $e_{mj}$ of $E_m$. There are only finitely many pairs $(m,j)$. Write
$$
 Q_{mj}=\psi_m(e_{mj}).
$$
Each $Q_{mj}$ belongs to $R$. Use ordinary algebra generators $P_i,Q_{mj}$ for $B$ and their finite ideal presentation by elimination. Express each $e_{mj}$ as a polynomial in those generators and add the finitely many relations that applying $\psi_m$ to that polynomial gives $Q_{mj}$. The universal property just proved says that this presents $\mathcal A$ as a rational normalized pre-lambda algebra. In particular no relations involving unrestricted operator values are needed.

One may choose the bases compatibly with the increasing chains $B_i\cap D_m$. When a new basis element first occurs in $B_i$, it has a polynomial expression using the $P_i$ and only the operator images from earlier stages. Its defining relation thus eliminates its new $Q_{mj}$ in terms of the original generators and earlier eliminated expressions. This gives a finite presentation on the given list alone.

**Decision criterion.** The list $P_1,\ldots,P_r$ generates freely under the normalized pre-lambda operations if and only if the finite combined list
$$
 (P_i)_i,\qquad (Q_{mj})_{m,j}
 \tag{5}
$$
is algebraically independent over $\mathbb Q$ in the ordinary polynomial ring $R$.

If (5) is independent, there are no ordinary polynomial relations in the preceding presentation. The remaining relations simply eliminate the auxiliary generators successively, proving freeness. Conversely lift each $e_{mj}$ to an expression $f_{mj}$ in the rational free algebra on formal leaves $y_i$. For each $m$ the lifts are linearly independent modulo constants because their images $e_{mj}$ are. Hence the linear parts of the $\psi_m(f_{mj})$ in the formal non-leaf variables are independent, by the same coefficient argument as (1). Distinct $m$ have disjoint supports in those variables. Consequently the $y_i$ and all these formal operator images are algebraically independent. Any nonzero polynomial relation on (5) yields a nonzero formal relation after that substitution, proving necessity. This includes constant or zero input expressions, which already fail ordinary independence.

For integral inputs such a rational relation can be expressed in the rationalized integral forest model using the logarithm and exponential formulas of §1. Clearing the finitely many denominators in that polynomial gives a nonzero integral expression vanishing on the inputs, since the ambient integral free ring is torsion free. This completes the decision theorem.

## 5. A sharp test for polynomials in direct symmetric powers

Let $x$ freely generate, write $x_1=x$ and $x_j=\sigma^j(x)$ for $j\ge2$. For a family of at least two integral polynomials $P_i$ in these variables, **joint freeness is equivalent to**
$$
 \text{ordinary algebraic independence of the }P_i
 \qquad\text{and}\qquad
 x\notin\mathbb Q[P_i].
$$
For a finite list choose $d\ge1$ bounding all indices used. By the triangular change of coordinates the polynomial ring $R=\mathbb Q[x_1,\ldots,x_d]$ is exactly the ring on $T=\{x,\psi_2(x),\ldots,\psi_d(x)\}$. Its only nonzero $D_m$ are $\mathbb Q x$ for $2\le m\le d$. If $x$ is absent from the initial subalgebra, no adjoining occurs and (5) is precisely ordinary independence. Otherwise (5) contains all $d-1$ non-leaf variables together with at least two given expressions, more than the transcendence degree of $R$. The argument for an infinite family follows by finite support of any relation and any polynomial witness to membership.

For a singleton the test reduces to nonconstancy. Indeed if $x$ is a polynomial in a single nonconstant $P$, ordinary total degree in the variables of $T$ forces the polynomial expressing $x$ to have degree one, so $P$ is a nonconstant affine linear polynomial in $x$. The combined list is again independent.

For example $x^2$ and $\sigma^2(x)$ generate freely together. They are algebraically independent and their polynomial subalgebra misses $x$ by parity in the independent coordinates $x_1,x_2$. Replacing $x^2$ by $x$ preserves ordinary independence and destroys joint freeness.

## 6. Invertible substitutions

For a free rational normalized pre-lambda algebra on finitely many leaves, it is decidable whether a given endomorphism is an automorphism. It suffices to test whether every leaf belongs to the subalgebra generated by the proposed images. Moreover every surjective endomorphism of the integral finite-rank free ring is injective.

Here is a proof of the latter implication first over $\mathbb Q$. Precompose with a translation of the leaves by rational constants so that their images have zero constant term. In the additive polynomial model give leaves weight one and $[m,M]$ weight $m$ times the weight of the monomial $M$, adding weights on products. Substitution now preserves the decreasing filtration by minimum weight, since $\psi_m$ multiplies the weight of every positive homogeneous part by $m$. The induced map in weight one is surjective, hence invertible by finite rank. The associated graded substitution is exactly substitution by those linear images of the leaves, by recursive construction of the indeterminates. It is an automorphism since the inverse linear map gives its inverse substitution. The first nonzero homogeneous part of every nonzero polynomial therefore survives, proving injectivity. For an integral surjection pass to the rationalization, and then use torsion freeness. An integral endomorphism can likewise be tested for invertibility. First test rational invertibility. In the affirmative case membership in §3 supplies the inverse expressions for the leaves, uniquely by injectivity. Convert these to the rationalized integral forest model of §1. The inverse is integral exactly when each of those finitely many polynomials has integer coefficients. Indeed the integral free ring is the polynomial ring over the integers in that model, and an inverse on the leaves gives an inverse on the whole ring by freeness. This special test uses uniqueness of the rational preimages.
