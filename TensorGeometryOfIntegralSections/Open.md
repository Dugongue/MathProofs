# Smooth families with arithmetic in their integral fibers

Fix any computably enumerable relation $P\subseteq\mathbb N^a$. All dimensions and coefficients below can be fixed once for $P$. In particular one may take the universal relation $n\in W_e$, or a complete set in one variable containing zero.

## The open family

There is a principal open $X\subseteq\mathbb A^a_{\mathbb Z}\times\mathbb A^m_{\mathbb Z}$ with the following properties.

1. For natural inputs $b$, the fiber $X_b$ has an integral point exactly for $b\in P$.
2. For **each** prime $p$ the entire family has a section over $\mathbb Z[1/p]$ constant in the witness coordinates. The same holds with inverse coordinates for the defining open.
3. The projection is smooth and surjective with nonempty geometrically integral rational fibers, including in every finite characteristic.

Use the Davis–Putnam–Robinson–Matiyasevich theorem in its [integer polynomial form](https://math.mit.edu/~poonen/papers/aws2003.pdf), expressing natural variables by four squares as necessary. Let $F(b',x)=0$ define the relation upon projection. With independent variables $u_1,\ldots,u_4,t$ put

$$
 k=2+\sum u_i^2,\qquad h=kt-1,\qquad
 G_0=hF(b',x),\qquad G_i=h(b_i-b'_i).
$$

Take the principal open where $\prod_{i=0}^a(1+3G_i)$ is invertible. Over the integers every factor must be a unit congruent to 1 modulo 3, hence 1. Since $k\ge2$, $h$ cannot vanish. Thus the input copies agree and the polynomial vanishes. Every original solution lifts, for instance with $t=0$.

Over $\mathbb Z[1/p]$ represent $p-2$ by four integer squares, set $t=1/p$ and take the internal copies and $x$ zero. All factors are identically 1. The opens for 2 and 3 already cover the base. Every geometric fiber is a nonempty open in affine space, proving the remaining claims.

## Consequences for the base ring

For any unital subring $A$ of $\mathbb Q$ strictly containing $\mathbb Z$, a reduced nonintegral fraction and Bézout give $1/p\in A$ for some prime $p$. Thus the same family splits over **every** such $A$. In contrast, extending to any commutative ring admitting a unital map to $\mathbb Z$ preserves every integer answer by specialization. This includes polynomial and formal power series extensions. For a proper relation there is no global section over $\mathbb Z$.

The local sections give one compatible choice modulo all positive integers. Use the section for 2 at all odd primes and the one for 3 at 2, then take the product. This is an assertion about existence on a cover. It makes no assertion that the two sections agree on the overlap.

## A family over a number ring

Let $K$ have degree $d$ and ring of integers $\mathcal O$. Use [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768) to express ordinary integers by polynomial equations over $\mathcal O$. Include these tests on the internal arithmetic variables of the original integer system. Multiply each of its equations and each input tie by $h$. Keep the integer tests on the four $u_i$ **outside** this multiplication. For a section at $p$, use actual integral witnesses for the chosen four integers. The other guarded integer tests require no witnesses beyond arbitrary assignments when $h=0$.

For every resulting residual $G$, require the following factors to be units:

$$
 1+3jG,\qquad j=1,\ldots,d.
$$

Indeed the polynomial $N_{K/\mathbb Q}(1+3TG)$ takes values $\pm1$ at these $d$ arguments and is 1 modulo 3, hence takes value 1 there and at zero. Its degree is at most $d$, so it is constant. The coefficient of $T^d$ forces $G=0$. This elementary interpolation avoids any ineffective bound on units.

More generally one can work over any order $O\subseteq\mathcal O$. For each internal $\mathcal O$ variable use a sum $\sum \beta_i z_i$ in an integral basis, with independent $z_i\in O$. All values of $\mathcal O$ are obtained. Keep external inputs as elements of $O$. Clear fixed denominators into $O$ in each residual before applying the unit tests. In particular, for an input tie use a fixed positive integer $c$ with $c\mathcal O\subseteq O$ and write the residual as

$$
 (ch)b_i-c(hb'_i).
$$

Compute both coefficients in $O$ using the internal variables before introducing $b_i$. This ensures every intermediate quantity except the external inputs is constant on the chosen sections, including the product $(ch)b_i=0$. Arbitrary integral witnesses of the integer tests lift using ordinary integer coefficients in the basis.

An element of the finite free order over a commutative base is invertible exactly when the determinant of its multiplication matrix is a unit. Thus, in additive coordinates, the construction again gives a principal open over $\mathbb Z$. Even at ramified primes the determinant criterion is valid, and the sections guarantee nonempty fibers. The norm argument for recovering equations is required only on integral points.

## How much can be read from sections?

For a binary universal family freeze $e$. Each of the following properties is equivalent to $W_e=\mathbb N$ **if** inputs in the first property are restricted to natural numbers and witnesses in the second are allowed to vary without regularity:

* every natural fiber has an integral point,
* there is a total computable rule selecting an integral witness on natural inputs.

The implication to a rule uses exhaustive search, which terminates at each input by the first property. Hence these properties are $\Pi^0_2$-complete as $e$ varies, even though a single pair of explicit localized sections handles all $e$. Completeness follows by encoding $\forall n\,\exists t\,R(e,n,t)$ for a recursive predicate as total coverage by an enumerator. No polynomial integral selection is inferred.