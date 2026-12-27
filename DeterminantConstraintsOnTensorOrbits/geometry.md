# Maximal orientation loss at a balanced tensor

A single degeneration can erase all the orientation data of a real tensor, even at positive capacity. The same construction works over finite and imperfect fields when degeneration means specialization along a polynomial curve.

## Theorem

Let $d=m+1\ge5$, $n\ge2$, and let $K$ be a field with at least $n$ elements. Write $G=\mathrm{GL}_n(K)^d$, $S=\mathrm{SL}_n(K)^d$, and $D=\sum_{i=1}^n e_i^{\otimes d}$. There is a concise tensor $T$ with the following properties.

1. Its entire $G$-stabilizer consists of scalar tuples of product one.
2. Among the translates $gT$ with $\prod_j\det g_j=1$, the $S$-orbits are parametrized by $(K^\times/K^{\times n})^{d-1}$. Each admits a polynomial specialization to $D$ through its own $S$-orbit. For odd $d$ the same specialization holds for product $-1$ as well.
3. Over $\mathbb R$, for every even $n$ and odd $d$ in this range, the fixed-capacity part of $GT$ at capacity $n$ consists of exactly $2^d$ distinct $S$-orbits, the largest possible number for this format at positive capacity. All have $D$ in their Euclidean closure. Thus every continuous $S$-invariant on the positive-capacity locus agrees on all of them.

Over a finite field the specialization is a statement about a morphism over the field, with the orbit condition over the punctured parameter line. It does not assert density of the rational points. Polynomial invariants for the algebraic group agree under this specialization.

## Construction and rigidity

Set $y=e_n$ and choose distinct nonzero $c_i$ for $1\le i<n$. Write $[x^{m-r}y^r]$ for the sum of all distinct words with the indicated multiplicities in $m$ tensor positions. In particular there are no factorial denominators. Put

$$
F_i=e_i^{\otimes m}+c_i\big([e_i^{m-2}y^2]+[e_i^{m-3}y^3]\big),\qquad
T=\sum_{i<n}F_i\otimes e_i+y^{\otimes m}\otimes y.
$$

The last slices are independent. In any two of the first $m$ positions, contraction in all remaining positions gives a space of symmetric matrices containing every $e_i e_i^t$ and every $e_i y^t+y e_i^t$ for $i<n$. Indeed the last slice gives $yy^t$. In slice $F_i$, fixing the remaining letters to $m-2$ copies of $e_i$ gives $e_i e_i^t+c_i yy^t$, and fixing them to $m-3$ copies and one $y$ gives $c_i(e_i y^t+y e_i^t+yy^t)$. This also proves conciseness.

If $A,B$ are the two mode maps of a stabilizer, $AMB^t$ is symmetric for each such contraction $M$. Hence $CM$ is symmetric for $C=B^{-1}A$. The diagonal tests make $C$ diagonal, and the mixed tests equate each entry with the last. Consequently the first $m$ maps are proportional to a single $h$, and $h^{\otimes m}$ preserves $W=\langle F_i,y^{\otimes m}\rangle$.

The only line of pure powers in $W$ is $K y^{\otimes m}$. Indeed a power supported on two or more letters has a nonzero word with $m-1$ copies of some $e_i$, $i<n$, and one different letter, impossible in $W$. No $e_i^{\otimes m}$ for $i<n$ lies in $W$ either. Thus $hy=b y$. Modulo $Ky$, the pure powers in the image of $W$ are precisely the coordinate lines, by the same word test. Hence $he_i=a_i e_{\pi(i)}+u_i y$. The coefficient with just one $y$ in $h^{\otimes m} F_i$ gives $a_i^{m-1}u_i=0$. Comparing the words with two and three copies of $y$ now gives

$$
c_i(b/a_i)^2=c_{\pi(i)}=c_i(b/a_i)^3.
$$

Thus $a_i=b$ and $\pi(i)=i$. The final map is forced by independence of the slices, proving the stabilizer assertion.

## The common specialization

On each of the first $m$ modes use $L(t)=\operatorname{diag}(t^{-1},\ldots,t^{-1},t^{n-1})$, and on the last use $L(t)^{-m}$. This tuple $\lambda(t)$ belongs to $S$ for $t\ne0$. It fixes every diagonal summand and multiplies the two corrections by $t^{2n}$ and $t^{3n}$, respectively. Hence $\lambda(t)T$ extends polynomially to $D$ at zero.

Every determinant tuple of product one occurs in the stabilizer of $D$ by scaling the first coordinate in each mode. When $d$ is odd, simultaneous transposition of two basis vectors adds product $-1$. For a translate as in the theorem choose $r$ stabilizing $D$ with the same determinants as $g$. Then $r\lambda(t)g^{-1}\in S$, and $r\lambda(t)T$ specializes to $D$.

Since $S$ is the kernel of the determinant tuple map, its orbits on $GT$ correspond precisely to determinant tuples modulo those of the stabilizer. On product-one tuples these stabilizer determinants are exactly the tuples of $n$th powers of product-one scalars. The first $d-1$ entries are free and the last is forced. This proves the parametrization.

## Capacity and sharpness

Over the reals let $\operatorname{cap}(X)=\inf_{s\in S}\|sX\|^2$. Each one-mode Gram matrix of $D$ is the identity, so $D$ is balanced. In fact $\operatorname{cap}(T)=n$ follows directly. By Gram–Schmidt factor each mode map as an orthogonal matrix times a triangular matrix with positive diagonal, using reverse column order on the first $m$ modes to obtain lower triangular factors and ordinary order on the last to obtain an upper triangular factor. Discard the orthogonal factors when taking the norm. Each transformed correction word still has a $y$ among the first $m$ letters and a non-$y$ last letter. Each diagonal word contributes to its own diagonal entry alone among diagonal entries. The resulting $n$ diagonal coefficients have product one, so their squared sum is at least $n$. The specialization gives the opposite bound. The same proof applies to $D$.

For any real tensor $X$, factoring each map into a positive scalar, an orthogonal map and a determinant-one map gives
$$
\operatorname{cap}(gX)=\left|\prod_j\det g_j\right|^{2/n}\operatorname{cap}(X).
$$
Here orthogonal maps normalize $S$. At fixed positive capacity the absolute determinant product must be one. Two tuples with identical signs then differ in determinants by positive $n$th powers of product-one scalars, which stabilize every tensor. This gives the universal bound $2^d$. For our $T$ and even $n$, stabilizer determinants are all positive, so every sign tuple gives a distinct orbit. When $d$ is odd the preceding specialization covers them all.

In particular, even a complete collection of continuous invariants on the positive-capacity locus cannot recover a single nonconstant function of these signs. This obstruction concerns nonclosed orbits and does not preclude separation on the balanced locus.
