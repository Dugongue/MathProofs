# A single-graph criterion from mixed powers

All graphs in the graph statements are finite, simple and nonempty. A word distinguishes itself from another if in some coordinate the two letters are distinct and nonadjacent. A code is a set of pairwise distinguished words. Products are strong products, $\alpha$ denotes the independence number and $\Theta(X)=\lim_{k\to\infty}\alpha(X^k)^{1/k}$. The limit equals the supremum by concatenation. Write $mA$ for $m$ disjoint copies of $A$, and $X\vee Y$ for the graph join, with all edges added between the two sides. Logarithms are natural.

We give a sufficient condition on two ordinary graphs that would force transcendental capacities of ordinary graphs. The graph condition remains to be realized. The formulas for joins and unions below hold without that condition.

## 1. A constant-composition bound for joins

**Lemma.** In a code on $(X\vee Y)^{i+j}$ suppose each word uses exactly $i$ letters from $X$ and $j$ from $Y$. The positions may vary with the word. Then the number of words is at most $\Theta(X^iY^j)$.

**Proof.** If either count vanishes the bound follows from the definition. Otherwise write $M$ for the size, $T=X^iY^j$ and $u=(i+j)k$. Concatenate $k$ words of the code. Allocate $(u+k)i$ slots of type $X$ and $(u+k)j$ slots of type $Y$. Each allocation has room for one slot per original position of the concatenation. Put each letter in the corresponding slot of its own type. Two different concatenations have a distinguishing position at which both use the same type, since unlike types are joined.

There are exactly $ui$ and $uj$ unfilled slots of the respective types in each concatenation. In a fixed order within each set of unused positions, insert any word from a maximum code on $T^u$. For equal concatenations the fillings distinguish, and for different concatenations the earlier distinguishing position is preserved. Thus

$$
M^k\alpha(T^u)\le\alpha(T^{u+k}).
$$

Take logarithms, divide by $k$ and let $k$ tend to infinity. The right side contributes $(i+j+1)\log\Theta(T)$ and the filling contributes $(i+j)\log\Theta(T)$. This proves the lemma. $\square$

Define $H$ on rational proportions by

$$
H\left(\frac{i}{i+j}\right)=\frac{\log\Theta(A^iB^j)}{i+j}\qquad(i+j>0).
$$

This is well defined by $\Theta(T^k)=\Theta(T)^k$. Concatenation gives concavity on rational arguments by passing to common lengths. Replacing one factor by a different graph changes log capacity by at most $\log\max(|V(A)|,|V(B)|)$. Indeed adjoining a factor $X$ increases capacity by a factor between one and $|V(X)|$, by fixing the added letters or by partitioning a code according to them. Using a common denominator thus gives a Lipschitz bound on $H$. Write $H$ also for its continuous concave extension to $[0,1]$. Put $h(x)=-x\log x-(1-x)\log(1-x)$ with $0\log 0=0$.

**Theorem 1.** For all positive integers $m,n$,

$$
\begin{aligned}
\log\Theta(mA\vee nB)
 &=\max_{0\le x\le1}\big(H(x)+x\log m+(1-x)\log n\big),\\
\log\Theta(mA\sqcup nB)
 &=\max_{0\le x\le1}\big(H(x)+x\log m+(1-x)\log n+h(x)\big).
\end{aligned}
$$

**Proof.** For a fixed side pattern with counts $i,j$, the corresponding graph is a disjoint union of $m^i n^j$ copies of $A^i B^j$. Its capacity is $m^i n^j\Theta(A^i B^j)$, as seen by taking powers. For the join, fixing a pattern gives the lower bound at every rational proportion by repetition. For the upper bound apply the lemma with $X=mA$, $Y=nB$ to each count pair, summing over at most $i+j+1$ pairs at that length. This polynomial factor disappears on taking roots.

For the disjoint union the fixed-pattern codes add over all $\binom{i+j}{i}$ patterns. This binomial coefficient lies between $\exp((i+j)h(x))/(i+j+1)$ and $\exp((i+j)h(x))$ at $x=i/(i+j)$, by considering a most likely count in the binomial law with parameter $x$. The upper bound follows by replacing each fixed-pattern independence number by its capacity. For the lower bound repeat the count pair $k$ times, using all patterns of counts $ki,kj$ and the factor $\alpha((A^i B^j)^k)$ for each copy. Pass to the limit and then use continuity. $\square$

## 2. Only one sequence of mixed codes is needed

Suppose positive real numbers $a<c$ and $d<b$ give upper bounds

$$
\alpha(A^iB^j)\le\min(a^i b^j,c^i d^j)\qquad (i,j\ge0).
$$

Define

$$
U=\log(c/a),\quad V=\log(b/d),\quad D=U+V,\quad
p=V/D,\quad q=U/D.
$$

At $x=p$ the two affine upper bounds on $H(x)$ coincide. Write $W=p\log a+q\log b$. Consider the following requirement on ordinary graph codes,

$$
\frac{i_\ell}{i_\ell+j_\ell}\longrightarrow p,\qquad
i_\ell+j_\ell\longrightarrow\infty,\qquad
\log\alpha(A^{i_\ell}B^{j_\ell})\ge(i_\ell+j_\ell)W-o(i_\ell+j_\ell).
\tag{1}
$$

Existence of such a sequence is equivalent to $H(p)=W$. The forward implication follows from continuity. Conversely take rational proportions tending to $p$ and repeat each pair sufficiently often that the normalized log independence number is within $1/\ell$ of the corresponding $H$ value, at length at least $\ell$.

**Theorem 2.** Put $K=\log(nb/(ma))$ and $E=\log(p/q)$. In each of the following open ranges equality in the displayed upper bound is equivalent to (1).

$$
\begin{array}{lll}
0<K<D &\Longrightarrow&
\Theta(mA\vee nB)\le J(m,n)=(ma)^p(nb)^q,\\
0<K+E<D &\Longrightarrow&
\Theta(mA\sqcup nB)\le L(m,n)=(ma/p)^p(nb/q)^q.
\end{array}
$$

**Proof.** In Theorem 1 replace $H$ by the smaller of $x\log a+(1-x)\log b$ and $x\log c+(1-x)\log d$. These upper bounds follow by applying the mixed estimates to repeated pairs. After the replacement the join objective has slopes $D-K$ on the left of $p$ and $-K$ on the right. For the union the one-sided slopes at $p$ decrease by $E$ and the objective is concave. Thus in the indicated ranges the unique maximizing point is $p$. Evaluating gives the formulas. Equality holds exactly when the original objective attains the same value at that point, by continuity and uniqueness. $\square$

## 3. Arithmetic of the two answers

This section concerns the expressions $J,L$ themselves, so it applies to any other model producing those same expressions. Assume $a,b,c,d$ are positive real algebraic numbers and $U/V$ is irrational. Let $\mathcal F$ be the field generated over $\overline{\mathbb Q}$ by all real logarithms of positive algebraic numbers.

We explicitly assume **real Schanuel** in Theorem 3. For every rationally linearly independent real tuple $z_1,\ldots,z_s$, the field generated by the tuple and its exponentials has transcendence degree at least $s$ over $\mathbb Q$. This is the real instance of the statement in OpenAI, *Schanuel's conjecture*, December 11, 2026 release. The graph arguments above and Theorem 4 below do not use this assumption.

For a finite list of real numbers $\mathcal R$, define

$$
\rho(\mathcal R)=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(\mathcal R\cup\{D\})-1.
$$

**Theorem 3.** Under real Schanuel, choose any finite list of expressions $J(m,n)$ and $L(m,n)$ with positive integer weights. Form $\mathcal R$ by the following rules.

* For each $J(m,n)$ include $\log(ma/(nb))$.
* If any $L$ occurs, choose one of them, $L(m_0,n_0)$. For each $L(m,n)$ include $\log(mn_0/(nm_0))$.

The transcendence degree of the selected values over $\mathcal F$ is

$$
\rho(\mathcal R)+\mathbf 1_{\{\text{at least one }L\text{ occurs}\}}.
$$

In particular **every $L$ is transcendental**. A single $J$ is algebraic exactly when $K/D$ is rational. Whenever (1) holds there are arbitrarily long lists of algebraically independent capacities among the joins and among the unions, with weights in the respective open ranges.

**Proof.** Take a rational basis $Z$ of the span of the logarithms of the positive algebraic inputs, including the weights. We may include any additional finite set of logarithms of positive algebraic numbers in this span before choosing the basis. Real Schanuel implies that $Z$ is algebraically independent, because its exponentials are algebraic. Thus polynomial identities among rational linear forms in $Z$ are formal polynomial identities. In particular $U,V$ are independent linear forms and $V/U$ is transcendental.

Select $R_1,\ldots,R_r$ from $\mathcal R$ forming a basis modulo $\mathbb Q D$, where $r=\rho(\mathcal R)$. Then $pR_i$ are independent modulo the rational span of $Z$. Indeed if $pR=S$ for a linear combination $R$ of the $R_i$ and a rational linear form $S$ in $Z$, then $VR=DS$. As $V,D$ are relatively prime linear forms, $D$ divides $R$, forcing $R$ to be a rational multiple of $D$. All coefficients of that combination vanish. Schanuel on $Z$ and the $pR_i$ now implies that the $e^{pR_i}$ are algebraically independent over $\overline{\mathbb Q}(Z)$, since the $pR_i$ already belong to $\mathbb Q(Z)$. Every other $e^{pR}$ for $R\in\mathcal R$ is algebraic over the resulting field, because $e^{pD}=e^V$ is algebraic.

For joins use $J(m,n)=nb\exp(p\log(ma/(nb)))$. For unions,

$$
\frac{L(m,n)}{L(m_0,n_0)}
=\frac n{n_0}\exp\left(p\log\frac{mn_0}{nm_0}\right).
$$

It remains to show that $L(m_0,n_0)$ contributes one additional degree of transcendence. Since $e^E=V/U$ is transcendental, $E$ lies outside the rational span of $Z$. Applying Schanuel to $Z,E$ proves that $E$ is transcendental over $\overline{\mathbb Q}(Z)$, since its exponential already belongs to that field. Put

$$
F=\frac{U}{D}\left(E+\log\frac{n_0 b}{m_0 a}\right).
$$

The tuple $Z,E,pR_1,\ldots,pR_r,F$ is rationally linearly independent. Indeed in any relation the coefficient of $E$ after substitution is a rational combination of $1$ and $U/D$, and it must vanish by transcendence of $E$ over $\overline{\mathbb Q}(Z)$. The irrationality of $U/D$ removes both $E$ and $F$ from the relation. Independence of the remaining terms was proved above.

All entries lie in $\mathbb Q(Z,E)$. Schanuel therefore makes $e^{pR_1},\ldots,e^{pR_r},e^F$ algebraically independent over $\overline{\mathbb Q}(Z,E)$. The identity $L(m_0,n_0)=(m_0 a/p)e^F$ proves the lower bound. The ratio formulas give the matching upper bound. Any algebraic relation over $\mathcal F$ would use just finitely many extra logarithms, which were allowed when choosing $Z$.

For arbitrarily large independent lists use the fact that logarithms of rationals in any open interval of positive length in $(0,\infty)$ span an infinite-dimensional rational space. Indeed a finite basis chosen among them would confine prime supports to a finite set, whereas denominators equal to arbitrarily large primes occur in that interval in lowest terms. A translation of these logarithms also has infinite-dimensional span. Thus one can choose the necessary independent forms modulo $D$ successively in either open range. $\square$

## 4. A finite test without Schanuel

**Theorem 4.** Retain positive algebraic $a,b,c,d$ with $U/V$ irrational. If two join expressions have $\log(ma/(nb))$ independent modulo $\mathbb Q D$, at least one is transcendental. If three union expressions have their two log weight ratios relative to the first independent modulo $\mathbb Q D$, at least one is transcendental. Under (1), these choices can be made inside the respective open ranges, giving ordinary finite graphs.

**Proof.** The [six exponentials theorem, Theorem 10 in Waldschmidt's survey](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/SurveyTrdceEllipt2006.pdf#page=4) applies to $1,p$ and $D,R_1,R_2$ with the two indicated logarithms $R_i$. Both lists are rationally linearly independent. The three exponentials with multiplier one and $e^{pD}$ are algebraic. Hence one of the remaining two is transcendental. The join or union ratio identity in Theorem 3 gives the claim. The open-interval choice used only elementary prime support considerations. $\square$

The graph problem here is to supply the pair and codes in (1) for multiplicatively independent endpoint ratios $c/a$ and $b/d$. Merely having two upper bounds whose lines cross at an irrational proportion gives no lower bound there.
