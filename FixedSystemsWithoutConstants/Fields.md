# Which fields can a bilinear map see?

Let $B:U\times V\to W$ be nonzero between finite free abelian groups. Use the same letter over $\mathbb Q$. Call a number field $L$ visible if there are rational linear maps $X,Y,h$ from $L$ to the three rational spaces with

$$
 B(Xa,Yb)=h(ab),\qquad h(1)\ne0.
$$

The output map can have a kernel. The input maps are injective by testing against inverses. The rational field is visible. More sharply, each visible degree is bounded by the maximum matrix rank of $\lambda B$ over rational linear functionals $\lambda$ on the output. Choose $\lambda h(1)\ne0$ and use inverses again.

## Exact finite test

For a finite polynomial system $F$ over the integers in $k$ variables put $d=\max(2,\deg F)$ (ignore zero equations). Remove the two rational radicals of $B$ when computing the smaller input dimension $r$. Put $D=d+r-1$. The following are equivalent.

1. The system has a point over some visible field.
2. There are integral vectors $X_a,Y_b$ for multiindices of total degree at most $D$ satisfying
   * $B(X_a,Y_b)=M_{a+b}$, with one common value for each sum,
   * $M_0\ne0$,
   * $M(q f)=0$ for $f\in F$ and every monomial $q$ of degree at most $D$.

Here $M$ extends linearly from monomials through degree $2D$. Each value is shorthand for any one representing pair. Thus the test uses only homogeneous sums of values of the original map, equality and one inequation. For the forward direction evaluate the monomials at the point, apply $X,Y$ and clear two common denominators. All outputs scale together.

### Recovering multiplication

Write $P_j$ for rational polynomials through degree $j$. Let $H_j$ send $p\in P_j$ to the function $q\mapsto M(pq)$ on $P_j$. Its rank is nondecreasing by restriction and lies between 1 and $r$. Indeed it factors through the left input modulo the radical, and symmetry also gives the right bound. Among the $r$ steps from $d-1$ to $D$ one has equal ranks at $i$ and $s=i+1$.

Let $E=\operatorname{im}H_s$ and $\pi=H_s$. Then $\pi(P_i)=E$ and restriction of $E$ to $P_i$ is injective, since the composite already has the full rank. Hence

$$
 [\pi p,\pi q]=M(pq)
$$

defines a symmetric vector-valued pairing with zero radical. For each variable $t$, define $T_t\pi p=\pi(tp)$ using $p\in P_i$. If $\pi p=0$, test $tp$ against $q\in P_i$ by moving $t$ onto $q$. Restriction injectivity proves well-definedness. The same shift proves self-adjointness. For $p,q\in P_i$,

$$
 [T_tT_u\pi p,\pi q]=M((up)(tq))=M((tp)(uq))=[T_uT_t\pi p,\pi q].
$$

This proves commutation with just one flat step. For $\deg p\le s$, induction gives $\pi p=p(T)\pi1$. The algebra $A=\mathbb Q[T_t]$ maps bijectively onto $E$ by evaluation on $\pi1$. Surjectivity follows from the formula, and a commuting operator killing a cyclic vector kills every vector. Each $f(T)$ vanishes because $\pi f=0$ by the tests and $s\ge d$.

### Keeping the original output

Identify $E$ with $A$. Self-adjointness gives $[a,b]=c(ab)$ where $c(z)=[z,1]$. Choose a linear section of $P_i\to A$ and combine the original input vectors linearly along it. The resulting maps $X',Y'$ satisfy $B(X'a,Y'b)=c(ab)$ and $c(1)=M_0$. This step retains every output coordinate.

Decompose the finite commutative algebra into Artinian local factors. Some factor has unit $e$ with $c(e)\ne0$. Its residue field $L$ contains a solution by projection. It also embeds back into that factor with unit $e$. Indeed lift a primitive element, then correct the lift $z$ by $z-g(z)/g'(z)$ for its separable minimal polynomial $g$ in the local ring. The derivative is a unit and the error squares into successively higher powers of the nilpotent maximal ideal. Restricting $X',Y',c$ to this embedded field proves visibility. The original solution need only descend to the residue field. This proves the equivalence.

## Selecting a single field

Fix any visible $K$ maximal under embedding, for example one of largest degree. Encode its primitive element by its irreducible polynomial and all coefficients by polynomials in that element, clearing denominators. Append the primitive equation to the input system. Any field returned by the test now contains a copy of $K$, hence equals that copy by maximality. Transport back along the chosen embedding. Thus Hilbert's tenth problem over **each** such $K$ reduces to the test for this one $B$. This is a fixed-map assertion, with the choice of $K$ made once. The unpinned test itself is uniform.

Over fixed $B,K$ the translation is polynomial in circuit input size. Introduce gate variables first to make $d=2$, including repeated squaring for binary powers. Then $D=r+1$ is fixed and there are $\binom{k+D}{D}$ indices per side. A nonzero condition on a polynomial over a field can be imposed by adjoining an inverse.

For scalar-valued maps of rank $r$, every field of degree at most $r$ is visible. The pairing $(a,b)\mapsto\operatorname{Tr}(ab)$ is nonsingular and occurs by rational row and column operations. Thus the unpinned test detects exactly points of degree at most $r$. At the opposite extreme, multiplication on a number field $K$ sees precisely its subfields up to isomorphism. Dividing $h(a)$ by $h(1)$ gives a unital field homomorphism since $h(a)h(b)=h(ab)h(1)$. These examples explain why scalar projection alone can give false positives.

The flat step is related to [Laurent and Mourrain's flat extension theorem](https://arxiv.org/abs/0812.2563). Here one needs a factorization back through the given bilinear map even after residue-field extraction. No positivity assumption enters.