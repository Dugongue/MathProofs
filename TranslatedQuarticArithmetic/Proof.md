# Arithmetic from a single translated quartic pencil in every positive characteristic

**Research note.** This is a written proof proposal. It has not undergone independent review or formal verification and carries no priority claim.

## Main theorem

Let $k$ be any algebraically closed field of positive characteristic $p$ and positive transcendence degree over its prime field. Fix any transcendental $\theta\in k$. Take the single quartic polynomial of [Q] on the parameter line
$$
(a,b)=(x,x+\theta).
$$
Write $S(x)$ for the guarded condition that this smooth plane quartic has a $k(t)$-point. The guard is $g(x)g(x+\theta)\ne0$ with
$$
g(X)=(32X-7)(16X-3)(4X-1)(9X-2)(64X-17).
$$
It is the parameter open of [Q] also in characteristic two, when $g(X)=X$.

The structure $(k,+,\cdot,0,1,S)$ with this **one unary predicate** has the following properties.

1. It uniformly defines $\overline{\mathbb F}_p$ inside $k$ without parameters. In fact only addition and $S$ are needed for this step.
2. It uniformly presents every finite subfield by a definable family, and codes all finite relations of every fixed arity on $\overline{\mathbb F}_p$. In particular it interprets arithmetic without parameters by formulas independent of $p$ and $\theta$.
3. Its first-order theory has exactly the Turing degree of true arithmetic. For fixed $p$, even the translating constant $\theta$ is definable in this structure without naming it.

The predicate is countable and misses **every algebraic element**. Each quartic it accepts has exactly four rational points, all of the same height. Thus neither an infinite point set on a single accepted curve nor algebraic inputs witnessing acceptance are required. The transcendental coefficient in the pencil is essential to this argument.

## 1. Disjoint finite sets of sections

By the classification in [Q],
$$
S=\bigcup_{n\ge1} S_n,\qquad
S_n=\{x:x^{p^n}-x=\theta\}.
$$
The guard removes no solutions since $x$ and $x+\theta=x^{p^n}$ must both be transcendental. Every $S_n$ is a nonempty translate of $\mathbb F_{p^n}$ by algebraic closedness, and two different $S_n$ cannot meet since such an $x$ would be algebraic over the prime field. The height classification in [Q] therefore gives four points of height exactly $p^n$ for $x\in S_n$.

Write $k_0=\overline{\mathbb F}_p\subset k$. The crucial property is that the images $v_n$ of the sets $S_n$ in the additive quotient $k/k_0$ are linearly independent over $\mathbb F_p$. We give a direct proof.

Let $F$ act by Frobenius on this quotient. Every nonzero polynomial $A(F)$ over $\mathbb F_p$ is injective on the quotient. In fact if $A(F)x$ is algebraic then $x$ satisfies a nonconstant polynomial equation with algebraic coefficients and is itself algebraic. The identities
$$
(F^n-1)v_n=\overline\theta
$$
hold with $\overline\theta\ne0$. For a finite relation $\sum c_n v_n=0$, multiply by the product of the $F^n-1$ for its indices. The resulting polynomial in $F$ must vanish identically by injectivity. Thus
$$
\sum_n\frac{c_n}{T^n-1}=0\qquad\text{in }\mathbb F_p(T).
$$
The least index with nonzero coefficient would give a unique leading term at infinity. This proves independence.

## 2. A definition using addition alone

For $d\in k$ put
$$
A_d=\{x:S(x)\land S(x+d)\}.
$$
Then
$$
d\in k_0
\quad\Longleftrightarrow\quad
\exists x,y,z\in A_d\quad x-y+z\notin A_d.
\tag{1}
$$
All quantification here is over the field, with the displayed membership restrictions. In particular the formula uses no named scalar.

Suppose first that $d$ is algebraic of degree $r$. For every positive multiple $n$ of $r$, all of $S_n$ lies in $A_d$. Choose $x,y,z$ from three such sets with distinct indices. By the independence just proved, $x-y+z$ does not even belong to $S$. This works also in characteristic two.

Conversely let $d$ be transcendental. If $A_d$ is nonempty, each of its elements supplies an ordered pair of distinct indices $i,j$ such that $x\in S_i$, $x+d\in S_j$. In the quotient one has $\overline d=v_j-v_i$. Independence forces the same ordered pair throughout in odd characteristic, and the same unordered pair in characteristic two.

In odd characteristic $A_d=S_i\cap(S_j-d)$ is therefore a translate of the additive subgroup $\mathbb F_{p^i}\cap\mathbb F_{p^j}$. In characteristic two the reverse intersection is also present. It is the translate of the first by $d$, since adding $d$ twice is zero. The union is itself an affine subspace over $\mathbb F_2$, obtained by adjoining the direction $d$ to the common subgroup. In every case $A_d$ is empty or closed under $x-y+z$. This proves (1).

## 3. Finite subfields and recovering the translation

For each $x\in S$ use (1) to define
$$
B_x=\{d\in k_0:S(x+d)\}.
$$
If $x\in S_n$, every shift by $k_0$ remains in the same quotient class. By independence this forces $x+d$ to belong to $S_n$ whenever it belongs to $S$. Consequently $B_x=\mathbb F_{p^n}$. All finite subfields occur, and no extra sets occur.

The minimal $B_x$ under inclusion is the prime field. Thus the subset $S_1$ is definable by minimality. For fixed characteristic $p$, the unique value of $x^p-x$ on this subset is $\theta$, proving the claim about recovering the translating constant.

## 4. Finite relations and arithmetic

We spell out how to code arbitrary finite relations without having to name the characteristic. Fix an arity and a finite product of finite subsets of $k_0$. Choose a linear form $L$ over $k_0$ separating the tuples, by avoidance of finitely many proper hyperplanes. Write $T$ for the set of values of $L$. We need to specify an arbitrary subset of $T$.

In odd characteristic choose a sufficiently large finite subfield $B_x$ containing all the data. In that field the test that $v+z$ is a nonzero square on $z\in T$ realizes every prescribed pattern for a suitable $v\in B_x$. Indeed write $q=|B_x|$, $s=|T|$, and let $\chi$ be the quadratic character extended by zero. For prescribed signs $\epsilon_z$, summing
$$
2^{-s}\prod_{z\in T}(1+\epsilon_z\chi(v+z))
$$
over $v\in B_x$ gives $q/2^s$ with error at most $s\sqrt q$ by the quadratic character estimate [W] for products of distinct linear factors. Discarding the at most $s$ zeros leaves a positive count for large $q$. The square root witness is required to lie in $B_x$.

In characteristic two choose $v\in k_0$ such that the elements $1/(v+z)$ for $z\in T$ are defined and linearly independent over $\mathbb F_2$. Distinct poles show that each nontrivial binary combination excludes only finitely many values of $v$. Choose a finite $B_x$ containing everything. The trace pairing on $B_x$ is nondegenerate since the trace polynomial has degree smaller than $|B_x|$ and is nonzero. Choose $c$ so that $\operatorname{Tr}(c/(v+z))$ is zero on the selected elements and one on the others. Trace zero on $u\in B_x$ is equivalent to $\exists y\in B_x\ (y^2-y=u)$ by inclusion and equality of dimensions.

These two formulas combine by testing $1+1=0$. In each fixed arity this gives a single formula with a fixed number of parameters, independently of the finite sets being coded. To code a finite relation outright, restrict its arguments to any designated finite subfield containing its support and use the formula on the full power of that subfield. The field used for the square or trace test may be larger. In this way every code gives a finite relation, and all finite relations occur.

For the arithmetic interpretation, code natural numbers by finite unary relations modulo equicardinality. Equicardinality is tested by existence of a coded binary relation giving a bijection. For addition require two injections into the output with disjoint images covering it. For multiplication use a coded ternary relation giving a bijection from the product onto the output. Empty and singleton sets define zero and one. All sizes occur, and the graph conditions force the intended cardinality equations. The coding parameters are entries of the interpreted domain or bound variables, so the interpretation uses no external parameters.

One can even recover Frobenius conjugacy on $k_0$ by asking for a finite subfield containing the inputs and a coded automorphism of that subfield taking one input to the other. Every such automorphism is a Frobenius power.

## 5. Theory upper bound

For a countable algebraically closed field of positive finite or countably infinite transcendence degree use a computable algebraic closure of a rational function field over the prime field [R], with $\theta$ chosen as a basis element. This loses no generality since a transcendental element extends to a transcendence basis. The unary predicate is computably enumerable by Section 1. Thus each sentence translates effectively into a sentence of arithmetic, by replacing field operations and the predicate by arithmetical definitions.

In arbitrary infinite transcendence degree the theory agrees with the countably infinite case. Isomorphisms between algebraically closed subfields of finite transcendence degree containing the respective $\theta$ and matching it preserve $S$ by its power equations. Such isomorphisms extend back and forth to include any one additional element by adjoining a transcendental if necessary and taking algebraic closures. This proves the upper bound. Section 4 gives the reverse reduction.

## References

* [Q] *One plane quartic for every Frobenius orbit, including characteristic two*, accompanying note.
* [R] M. O. Rabin, [Computable algebra, general theory and theory of computable fields](https://doi.org/10.1090/S0002-9947-1960-0113807-4), Transactions of the American Mathematical Society 95 (1960), 341–360.
* [W] R. Lidl and H. Niederreiter, *Finite Fields*, second edition, Cambridge University Press, 1997, Theorem 5.41.
