# Universal point tests on quadratic covers of genus zero

Let $F=\mathbb Q(t)$. There is a computable sequence of degree-two covers $D_i\to\mathbb P^1$ by smooth geometrically integral conics over $\mathbb Q$. Each conic has no rational point and all become rational over $\mathbb Q(\sqrt2)$. Let $F_J$ be the compositum of their function fields over $F$ for $i\in J$, with $F_\varnothing=F$.

**Theorem.** As $Y$ ranges over smooth projective geometrically integral varieties over $F$, the predicates $Y(F_J)\ne\varnothing$ are exactly
$$
              \exists I\in\mathcal W\quad I\subseteq J,
$$
where $\mathcal W$ ranges over computably enumerable families of finite subsets of the positive integers. Each occurs in a fixed one-parameter family. One can require simultaneously that

* $Y$ have ample canonical bundle and a smooth projective model over $\mathbb Q$ with ample canonical bundle mapping onto the parameter line $\mathbb P^1_t$,
* $Y$ have index one and points over all completions of $F$ at nontrivial absolute values and every $\mathbb Q_v(t)$, and
* each closed fibre of the model have a point over its residue field.

In particular a **single** such $Y$ has a complete computably enumerable point problem on the quadratic extensions $\mathbb Q(D_i)/F$. Its base changes there all have index one and points over all completions. Comparing spectra by inclusion or equality is $\Pi^0_2$-complete on the integer parameters of the family, even for singleton tests. The input conics share their splitting extension but carry specified maps to the line. No undecidability assertion about rational points on conics is involved.

The proof combines [the projective construction](Geometry40.md), [ramified twists](Fields40.md) and [the ample canonical bundle construction](../ExactRankAndFieldTests/Arithmetic39.md). In particular it uses the indicated results of [Yangcheng Li](https://hexagonmath.org/2612.12118v1) as preprint inputs.

## 1. Choosing the covers after the marking data

Use the curve $C$, elliptic curve $E$, marks and prescribed elliptic readings of Geometry40, with one scalar mark $Q_*$ requiring $\xi=m$. Use the universal enumerable relation on program codes and **arbitrary** positive integer outputs $m$. The programs will output selected products of primes. This order of choices allows us to fix all curve data before the primes. Take $t=1/(x-x(Q_*))$ in $\mathbb Q(C)$, so $t$ has a simple pole at $Q_*$. Fix also a smooth high-genus curve $H/\mathbb Q$ with a rational point and only finitely many rational points, as in the ample canonical bundle construction.

Choose distinct positive integers $b_i$ so that the two zeros of $g_i=(t-b_i)^2-2$ avoid the branch values of $C\to\mathbb P^1$ and the images of all marks. Only finitely many choices are excluded at each step, and the zero sets are pairwise disjoint. On both bases $C$ and $\mathbb P^1$, the pullbacks of the zero sets are reduced. Pole orders are even.

Take increasing primes $p_i>257$ congruent to $13$ modulo $24$ and to one modulo all earlier primes. Avoid bad reduction of $E,H,C$ and of the following finite list of smooth double covers. For each subset of the earlier indices take the cover on each base with radicand
$$
                   g_i\prod_{j\text{ in the subset}}p_jg_j .
$$
These fixed curves exclude finitely many primes. The choices are effective with the fixed initial data, for example by spreading out smooth projective equations away from an effectively obtainable finite set and using Dirichlet's theorem. By reciprocity all other selected primes are squares modulo $p_i$, whereas two is not.

Take $D_i$ given by $y_i^2=p_i g_i$. It has no rational point, since at a finite rational value this would make $p_i$ a norm from $\mathbb Q(\sqrt2)$, impossible at $p_i$, and the points over infinity require $\sqrt{p_i}$. It splits over $\mathbb Q(\sqrt2)$ by the branch points. The disjoint branch divisors give geometric square-class independence also on $C$. Consequently $F_J$ and $K_J=\mathbb Q(C)F_J$ both have constants exactly $\mathbb Q$, and $\mathbb Q(C)\otimes_F F_J=K_J$.

## 2. Descent and the marked residue

First take finite $J$. Every $K_J$-point of $E$ comes from $\mathbb Q(C)$, and $H(F_J)=H(\mathbb Q)$. Here are details of the descent on either base. The source Jacobian is generated up to isogeny by the base Jacobian and the character parts of the intermediate double covers, by taking invariants in regular differentials. For a nontrivial character take its largest index $i$. Its part is the anti-invariant part of a double cover obtained by twisting a cover with good reduction at $p_i$ by the ramified quadratic character of $p_i$. On that part the covering involution is minus one. Thus on its rational Tate module away from $p_i$ some inertia element acts by minus one, while inertia acts trivially on the target Jacobian by good reduction. Hence there is no nonzero rational homomorphism from that part to the target Jacobian. This uses the anti-invariant part only, since the base here can have positive genus.

It follows that the difference of any map to the target curve and its transform by a generating involution, taken after Abel embedding, is constant. Each generating involution has a geometric fixed point by its own branching, so the constant vanishes. Descent follows. For the base $\mathbb P^1$ the descended map to $H$ is constant. The same conclusions hold at infinite stages by finite presentation.

Over $C$ all marks are unramified in the tower. At each point above a mark the residue is a multiquadratic number field, since all the square roots are of units after removal of square factors. At $Q_*$ the residue is exactly
$$
                        \mathbb Q(\sqrt{p_j}:j\in J)
$$
by $g_j/t^2=1$ in the residue field. The cubic division algebra of Geometry40 stays division in every such residue field by coprimality of degrees. Its chosen noncube $A$ has no cube root there. Moreover choose the auxiliary integer $\delta>0$ there with the prescribed congruences and Eisenstein valuation. Then $Z^4-\delta$ has no root in any multiquadratic field. Its positive real root generates a nonnormal degree-four field because of the nonreal conjugates. A multiquadratic extension has only normal subfields, and all the roots have isomorphic generated fields. Thus the auxiliary factor $h$ is still a unit at every mark.

## 3. The arithmetic equivalence

For a given enumeration output $m=\prod_{i\in I}p_i$ for each listed $I$ and take the associated twelvefold $V/\mathbb Q(C)$ from Geometry40. The prime sequence in that note can be replaced by the present one because the universal program reads only the resulting integers. We claim
$$
                     V(K_J)\ne\varnothing
           \quad\Longleftrightarrow\quad
                     \exists I\in\mathcal W,\ I\subseteq J .
$$
For necessity, the valuation argument of §2 there applies above every mark. The orders of the marked parameters are unchanged by unramifiedness. The noncube and unit checks of §2 above ensure the normalized equations detect vanishing in each residue field. The norm has valuation divisible by three and so cannot have the prescribed pole of order prime to three. In particular the same argument excludes spurious points on the compactification. The elliptic readings all descend, so yield the original common integer witness. The residue of $\xi$ at the selected mark is its output $m$, and the auxiliary conic gives a point on $X^2-2Y^2=mZ^2$ in that residue.

If $i\in I\setminus J$, the residue field embeds into $\mathbb Q_{p_i}$ by the prime choices. The norm would have odd valuation in an unramified quadratic extension, impossible. Conversely when $I\subseteq J$, $m$ is a binary norm in $F_J$ since $p_i=y_i^2/g_i$ and $g_i$ is a norm. The sufficiency proof of Geometry40 now works unchanged. The interpolant is $m$ times a square in the original curve field, and the degree-three norm is solved there before passing to the tower. Only the binary norm uses the extension. This proves the claim for finite $J$ and thus for all $J$ by descent of coordinates to finite stages.

## 4. The common family

Take the Weil restriction from $\mathbb Q(C)$ to $F$ as in Geometry40. Its point test is exactly the claim by the tensor product identity of §1. The same two constant extensions of degrees three and eight give index one, and the local tests persist by the decomposition of finite separable algebras over completions. Passing to each quadratic function field preserves the witnesses at completions by restriction of nontrivial absolute values.

Apply the complete intersection construction of [Arithmetic39, §3](../ExactRankAndFieldTests/Arithmetic39.md) to a projective model over the line of this restriction. Use $H$ as auxiliary curve, interpolating on the finite set $H(\mathbb Q)$ in each factor. By §2, even over $F_J$ there are no other auxiliary points. Thus all the tests are unchanged. The closed embedding of the prescribed model preserves the local points and coprime zero-cycles. Properness supplies points over closed parameters from points over horizontal completions.

For uniformity one may do this last construction over the rational function field of the program parameter. The auxiliary curve has the same rational points over that purely transcendental field by positive genus. Take projective closure over the line, interpolate as above, then spread out over a nonempty open of the parameter line. The closed immersion and prescribed slice equalities persist after shrinking, as do smoothness, geometric integrality and the positivity conditions by the same complete intersection argument. The generic fibre in $t$ of the prescribed model agrees with the Weil restriction outside finitely many parameter values, by spreading the defining isomorphism over a nonempty open in the two parameters. Padding codes avoids the finite exceptional set, which can be hardwired.

Conversely existence is enumerable on finite index sets by search in explicitly presented function fields and every solution occurs at a finite stage. For inclusion and equality it suffices to compare on finite subsets, giving the universal-existential upper bound. Use singleton lists from the domain of a program, comparing with the list of all singletons, to reduce totality to either test. Taking one complete computably enumerable domain proves the assertion on a fixed variety.
