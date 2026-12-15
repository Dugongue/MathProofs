# Regular inverse Galois over the rationals

**Status on 15 December 2026.** The universal question remains unresolved here. The target is a Galois field extension $F/\mathbf Q(T)$ with group exactly the prescribed finite $G$ and with $\mathbf Q$ algebraically closed in $F$. An affirmative answer would imply the ordinary inverse Galois conjecture by Hilbert irreducibility.

These are research arguments for independent review. No priority claim, formal Lean verification or external peer review is implied.

## Results and reading order

1. [Wreath products and the sign field](Wreath.md) gives a proposed proof of regular realizability of $G^n\rtimes A_n$ and $G^n\rtimes S_n$ for **every finite $G$ and all sufficiently large $n$**, with a refinement prescribing the sum of the coordinates in the abelianization. The main arithmetic step produces maps from any pointed curve over $\mathbf Q$ with a rational sign field. For the full wreath products read §§1–4. Section 5 gives the refinement. Section 6 proves that for fixed nonabelian $G$ and large $n$ the least subgroup index needed to obtain a quotient $G$ is exactly $n$.
2. [Descent and extra constants](Descent.md) replaces the original question for each $G$ by the geometric monodromy problem for a specified larger group with metabelian kernel. This permits arbitrary extra constants in the Galois closure. It also proves restrictions on combining conjugate fields and gives a result for weakly solvable embedding problems after adding symmetric permutations.
3. The explicit example below tests the quadratic construction in genus one. The [computational appendix](Source.md) includes the code, the finite solver and the exact results.

The missing step is significant. In the first construction the required coordinate only becomes available over an intermediate curve. In the second, geometric monodromy for the special larger group has yet to be constructed in general. None of the exclusions proves nonexistence of a regular realization by other methods.

## An explicit example with groups of degree 18

Let $P=x^3-x$, $k=-2520/313$ and take the smooth projective model of $y^2=kP$. Write
$$
 A=1-2x,\quad B=-13x^2/4+2x/3+25/12,\quad Q=x(x-5/6).
$$
Define $U$ by $U(0)=0$ and $U'=2x(A^2+kPB^2)$. The polynomial is expanded in the JSON file. Set
$$
 g=A+yB,\qquad T=F=U+4PyQ=U+(4/k)y^3Q.
$$
Since $PQ'+\tfrac32P'Q=xAB$, differentiation on the curve gives $dF=g^2d(x^2)$. The function $g$ has a pole of order 7 at infinity and $F$ has a single pole of order 18. The old finite critical points at $x=0,1,-1$ have indices $4,2,2$ and values $0,h,h$ respectively, with $h=3587/939$.

The norm $A^2-kPB^2$ is squarefree of degree 7 and coprime to $PB$. Its roots give precisely the seven simple zeros of $g$, with $y=-A/B$. The resultant in $x$ against $(T-U)B+4PAQ$ has degree 7, is squarefree and misses $0,h$. This checks that each new critical value gives a single 3-cycle. The two old finite permutations move at most eight letters in total. The block argument in [§3](Wreath.md) proves primitivity, then the 3-cycle and the odd 18-cycle give geometric group $S_{18}$.

Eliminating $y$ gives the explicit polynomial
$$
               (T-U(x))^2-16kP(x)^3Q(x)^2.
$$
It generates the degree-18 cover because $y=(T-U)/(4PQ)$ generically. The discriminant in $x$ equals $2T$ times an explicit square in $\mathbf Q[T]$. The run checks the expanded identity and saves the square root after division in the JSON. Thus **replacing $T$ by $2Z^2$ gives a regular $A_{18}$ splitting field over $\mathbf Q(Z)$**. These two groups are already known to be realizable. This exercise checks the proposed method.

## Replay and computational scope

Extract the files as described in [the appendix](Source.md), then run the following with Python 3.11 and SymPy 1.14.0.

~~~text
python -B experiment.py
~~~

The script prints a JSON object comparable to the [saved results](Source.md#results). The results include the SHA-256 digest of the supplied solver. SymPy preprocesses exact constraints, and the solver evaluates the finite tables, checks local minima and counts, and rejects a deliberately corrupted count in each run. The discriminant check is independent of the solver.

* The elliptic search sets $A=1+bx$, $Q=x(x+c)$, takes $b\in\{\pm2,\pm3,\pm4\}$ and reduced rational $c$ from numerators of magnitude at most 60 and denominators 1 through 30. Divisibility defines $B$, and $U(1)=U(-1)$ determines $k$. Of 13,278 possible pairs, two pass. Both minimize $|b|+|\mathrm{num}(c)|+\mathrm{den}(c)$ at 13.
* For the color permutations in [Descent §1](Descent.md) the program selects minimum generating sets by enumeration. It applies the solver to the relations on a spanning tree of the right Cayley graph. Their counts are 6, 12, 24 and 60 for $S_3,A_4,S_4,A_5$. All left translations satisfy even the omitted edges, so the upper bound from the tree is attained.
* The solver counts all homomorphisms from $S_n$ using adjacent involutions with the Coxeter braid and commutation relations. This tests the permutation part of the quotient argument. For $n=5,6$ every count equals the number of target elements squaring to the identity. The proof about the base group is in §6 of the main note.

| Target | From $S_4$ | From $S_5$ | From $S_6$ |
|---|---:|---:|---:|
| $S_3$ | 10 | 4 | 4 |
| $A_4$ | 4 | 4 | 4 |
| $S_4$ | 58 | 10 | 10 |

These finite runs do not certify the infinite geometric arguments.

## Literature reviewed and how it affects the question

| Route | Source and relevant distinction |
|---|---|
| Statement in the supplied image | [Demeio and Gvirtz-Chen, Question 2 and Theorem 1](https://arxiv.org/pdf/2512.23615) give regular realizations of $\mathrm{PSL}_2(\mathbf F_{p^2})$ under congruence conditions. The result is restricted to a family. |
| Recent simple groups | [Huang, Jackson, Lee, Poonen, Pries and Zhang](https://arxiv.org/pdf/2608.08538) construct a regular $M_{23}$ extension. Realizing simple factors alone leaves the extension problem. |
| Hurwitz spaces | [Fried and Völklein](https://doi.org/10.1007/BF01459271) and [Dèbes's survey](https://arxiv.org/abs/2601.06532) explain the rational-point route. A component defined over $\mathbf Q$ may lack a rational point on its interior. |
| Absolute monodromy | [Fried, Appendix A.1](https://arxiv.org/pdf/math/0611591#page=38) distinguishes the geometric and arithmetic groups. Our second note constructs an explicit group for which the geometric condition suffices to recover the input group. |
| Patching and auxiliary fields | [Colliot-Thélène](https://arxiv.org/abs/math/0010023) and [Koenigsmann, Theorem 1.1](https://ems.press/content/serial-article-files/31526#page=2) supply realizations after enlarging the base. A pointed parameter curve need not be rational. |
| Other ground fields | [Ye](https://arxiv.org/abs/2610.19689) obtains realizations over certain existentially closed fields avoiding curves. The field condition is crucial. |
| Stable topology | [Landesman and Levy](https://arxiv.org/abs/2503.03861) study stable homology of Hurwitz spaces. Such information alone supplies no arithmetic point on the needed open. |
| Negative results | [Dèbes, Groups with no parametric Galois realizations](https://numdam.org/articles/10.24033/asens.2353/) obstructs a single cover inducing all others by substitution. The requested problem asks for only one cover. |
| Split abelian kernels | [Fried's account](https://webapps.math.uci.edu/~mfried/deflist-cov/RIGP-splitab.html) explains a useful positive closure operation. The multiplication of independent coordinate images is precisely where commutativity enters. |
| Alternating groups | [Artebani and Pirola](https://arxiv.org/abs/math/0312025) study alternating monodromy geometrically. We need control of the rational field of definition and use a quadratic base change. |
| Branch values | [Scherr and Zieve](https://arxiv.org/abs/1310.2555) treat separation in Belyi maps. The extra single-pole condition motivates the polynomial construction in §1. |
| Rational points on quadrics | [Rydin Myerson, Theorems 1.1–1.2](https://arxiv.org/pdf/1512.06003#page=2) give the precise form of the circle method used here. The proof needs high rank throughout the pencil and a smooth local point at every place. |
| Passage to a line | [Serre, Topics in Galois Theory, §4.1](https://www.math.mcgill.ca/~darmon/pub/Articles/Serre/c.pdf#page=50) explains reduction from rational bases of higher dimension. The same step cannot simply be applied to an arbitrary parameter curve. |

No verified proof or counterexample covering all finite groups emerged from this search. The literature comparisons do not establish that the partial results here are new.
