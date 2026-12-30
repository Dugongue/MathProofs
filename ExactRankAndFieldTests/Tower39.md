# A single family of regular fields representing all enumerable positive tests

For $J\subseteq\mathbb N_{>0}$ a positive test is a condition
$$
               \exists I\in\mathcal W\quad I\subseteq J,              \tag{1}
$$
where $\mathcal W$ is a computably enumerable family of finite sets, including possibly the empty set. There is **no bound** on their cardinalities. These are exactly the effectively open subsets for the Scott topology on the power set, with basic opens given by inclusion of a fixed finite set.

**Theorem.** There are nested fields $K_J$ (in the sense of inclusion of index sets), regular over $\mathbb Q$, for which each of the following classes of predicates on $J$ is exactly the class (1).

* Existence of a field solution to a finite system of rational polynomial equations.
* Representability of a fixed simple rank-three matroid with at most three points on any line and at most six three-point lines through each point.
* Attainment of the first flattening bound by a fixed rational three-way tensor. Equivalently for the constructed tensors, attainment by some positive grouped power, or by all of them.
* A rank upper bound for a fixed absolutely irreducible concise rational cubic, using either ordinary rank of the polarization or weighted Waring rank.
* An upper bound on multiplication cost in a fixed commutative local rational algebra with radical cube zero, using either ordinary or symmetric bilinear algorithms.

The witnesses for the last three bullets have only **two consecutive costs**, with the lower cost on (1). For each of those three models one fixed format suffices for all tests. The program index can enter in just one tensor entry, one cubic coefficient or one product in the commutative multiplication table. Each model has a fixed threshold in that format. Over all algebraic extensions of $\mathbb Q$ and all extensions of completions of $\mathbb Q$ the constructed lower-cost predicates and matroid tests agree with one another, independently of the program.

All fields have countable transcendence degree, which can be taken countably infinite for every $J$, and become mutually isomorphic after adjoining $\sqrt2$. Without padding, finite $J$ gives the function field of a smooth projective variety of dimension $1+|J|$.

The inputs are [Yangcheng Li, Comparing Rank-Three Matroid Representability over All Fields](https://hexagonmath.org/2612.12145v1), especially Lemmas 2.1 and 3.1–3.2 and Proposition 6.1, and the [surface construction](Matroid39.md). The difference from the bounded tuple construction is that a single variable coefficient in a norm equation tests an arbitrarily large finite subset. It need not be a constant in the function field. We force only its residue.

## 1. Independent classes surviving at infinity

Use the curve $C$, function $t$, conics $A,B$ and elliptic data of [the surface construction, §§1–2](Matroid39.md). At infinity on $y^2=3t^6+21845$ the residue field is $k=\mathbb Q(\sqrt3)$ and $s=1/t$ is a uniformizer, by the equation for $y/t^3$.

Take distinct primes $p_i\equiv11\bmod24$ above $257$ in increasing order. They split in $k$ and are inert in $\mathbb Q(\sqrt2)$ by quadratic reciprocity, and there are infinitely many by Dirichlet's theorem. Use the conics
$$
           D_i: \quad X^2-2Y^2=p_i Z^2.
$$
The classes $[D_i]$ are independent in $\operatorname{Br}(k)[2]$. At a place above $p_i$ the quadratic extension is unramified and norms have even valuation while all units are norms. The same argument over $\mathbb Q$ gives independence together with $[A],[B]$, since those classes vanish at all the chosen primes and are independent.

For finite $J$ take
$$
     K_J=\mathbb Q(C\times\prod_{j\in J}D_j),\qquad
     k_J=k(\prod_{j\in J} D_j).
$$
Use the natural projections for field inclusions. By the Brauer kernel for $C$ and successive conic kernels as in the surface proof, $B(K_J)$ is empty. At the generic point over infinity on the product, $K_J$ has residue $k_J$ and uniformizer $s$.

The field $k_J$ is orderable because the conics have real points and over the reals are rational. For $P_I=\prod_{i\in I}p_i$ the conic
$$
                  D(P_I): \quad X^2-2Y^2=P_I Z^2
$$
has a $k_J$-point precisely when $I\subseteq J$. Indeed its Brauer class is the sum over $I$ by multiplicativity of quaternion symbols, and the kernel over $k$ is the span of the classes indexed by $J$ by Amitsur's theorem. In the positive case $D(P_I)$ also has a $K_J$-point by the same norm multiplication.

## 2. A one-sided residue test

Use Li's integer interpretation over $K_J$ with parameters in $\mathbb Q(C)$. It applies since the added factors are conics with real points, geometrically rational. Write $u_m$ for the rational expression in the interpreted integer $m$ given in [§2](Matroid39.md). It belongs to $\mathbb Q(t)$, has no pole at infinity and has residue $m$. For a variable $z\in K_J$ use Li's test
$$
 \exists a,b,w_1,\ldots,w_5\quad
 b^2=a^3+a+1,\qquad (a-t)z^2+2=\sum_{\nu=1}^5w_\nu^2.
$$

Here is the additional observation. Even **without** the promise $z\in\mathbb Q(t)$, success implies $z$ belongs to the maximal ideal of the displayed valuation. Indeed $a$ is rational by Li's Lemma 3.1. If $z$ has order at most zero, the left side has negative odd order $2\operatorname{ord}(z)-1$. A nonzero sum of squares has even order by formal reality of the residue field. Conversely for $z\in\mathbb Q(t)$ of positive order or zero the test succeeds by Li's Lemma 3.2. No converse on general elements is used.

Using the integer Diophantine representation theorem require $m$ to be one of the positive integers $P_I$ with $I\in\mathcal W$. Ask for $x\in K_J$ passing the test on $z=u_m-x$, and a projective point on $D(x)$. If the test succeeds, $x$ is a unit with residue $m$. Scaling projective coordinates to minimum valuation zero and reducing gives a point on $D(m)$ over $k_J$. This forces $I\subseteq J$. Conversely choose $x=m$ for any successful $I$. The test then succeeds by its rational-function converse, and the point exists already over $K_J$. This proves (1) without having to read the prime factors separately.

Remove parameters by existentially choosing a point on the indicated open of $C$ and add the disjunct that $B$ has a point, exactly as in [§3 of the surface proof](Matroid39.md). The constants are $\mathbb Q$, the only embeddings of $\mathbb Q(C)$ come from automorphisms acting on the curve factor, and the extra disjunct is false here. Over the algebraic and completed-constant fields in the theorem the whole test is equivalent to $B$ having a point by Li's Lemma 2.1.

## 3. Transfer, limits and comparison

Use Li's Proposition 6.1 for matroids and the [rank-one boundary construction](../ArithmeticRankAndLocalDimension/Pencil38.md) for tensors, followed by [the symmetric and algebra transfers](Algebra39.md). A universal c.e. relation on the program code and $m$ keeps the integer equations fixed except for pinning the code. To make this precise, interpret the code as one integer variable and constrain its twist representation to the required multiple of the generator. Direct multiplication by a variable-length numeral would not give a fixed format. Instead one can pass the code as **one rational scalar** $e$ and impose Li's residue test on $u_{\rm code}-e$. This is an element of $\mathbb Q(t)$, so the test is exact. In the parameter-removal disjunction the rational input is fixed by every embedding. Pin this scalar with a single equation outside the selectors, as in the rank-one construction. This proves the claimed uniformity.

For infinite $J$ take the directed union over finite subsets. Every finite system with a witness has one at a finite stage. Padding each field with the same countably infinite set of independent variables preserves existential truth by specialization over infinite fields, avoiding finitely many denominator zeros. Over $\mathbb Q(\sqrt2)$ the conics all split and the curve stays geometrically integral, so the padded fields become rational function fields of countably infinite transcendence degree over the same curve field. Conversely every predicate listed in the theorem is existential, and on finite subsets one can enumerate solutions uniformly by field arithmetic in the displayed function fields. For the power predicate enumerate the power as well. Thus the successful finite subsets give a c.e. family witnessing (1).

There are two consequences.

* Field embeddability between these fields is precisely inclusion of the index sets, even after padding. An embedding preserves all the singleton tests, and the converse holds by construction. Any two different indices are thus distinguished by the costs of fixed rational algebras although adjoining the same quadratic irrational makes their fields isomorphic.
* Comparing two lower-cost loci for inclusion or equality on the entire family is $\Pi^0_2$-complete, already on the uniform one-coefficient cubic examples. It suffices to compare on finite subsets, where the predicates are uniformly enumerable. For hardness compare the nonempty-set test with the test of meeting a program's domain. Testing inclusion with nonemptiness on the left, or equality, decides totality. This concerns comparison on this specified family of fields.
