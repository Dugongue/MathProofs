# Pure order ideals across a flat with a paving contraction

ProofAtlas 440 asks whether every finite matroid independence $h$-vector counts a finite divisor-closed set of monomials whose maximal monomials have equal degree. We extend the [flat construction, §§1–3](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/flat/) in a direction complementary to its [laminar version](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/laminar/). Here the integer attached to each monomial can vary with the complex. We bound its change by one. The hyperplanes may cross.

**Theorem.** Let $M$ have rank $r$, let $F$ be a flat of rank $a$, and write $N=M/F$ on $E$, of rank $s=r-a\ge3$. Suppose $N$ is paving (all circuits have size at least $s$) and is the truncation to rank $s$ of a rank $s+1$ matroid represented over a field. No representability is required of $M$. Write $b=r-1$ and $K=\lfloor(b+2)^2/4\rfloor$. Any of the following suffices for the conjecture for $M$.

* $a=1$ and $F$ contains at least $r$ nonloops.
* $a\ge2$ and $M|F$ has cogirth at least $4b^4K^b$.
* $a\ge2$ and some $S\subseteq F$ has size greater than $K$ and satisfies $K|S\cap H|<|S|$ for every hyperplane of $M|F$.

For instance truncate the four coordinate vectors and the sums of the first with the second and of the first with the third to rank three. The two triangles intersect and neither spans the other.

## Input from the flat construction

Write $\rho$ for rank in $N$ and $u=t/(1-t)$. For each $M$-independent $J\subseteq E$ put $P_J=(M/J)|F$, of rank $q_J=a+\rho(J)-|J|$. Use order ideals $U_J$ with counts through degree $q_J$ given by

$$
(1-t)^r\sum_{I\text{ independent in }P_J}u^{|I|},
$$

and zero thereafter. For $a\ge2$ these are the compressed ideals of §1 of the cited flat argument, which uses only the restriction hypotheses in constructing them. For $a=1$ use just the unit when $q_J=0$, and the unit and $|F\setminus\operatorname{loops}(M)|-r$ fixed variables when $q_J=1$. In the latter case $J$ is independent over $F$ so the restriction is unchanged. Enlarging $J$ shrinks the ideal, with equality on rank-increasing additions in $N$.

For $v\in U_\varnothing$ put $B=a-\deg v$ and let $\Delta_v$ consist of the independent $J$ with $v\in U_J$. This complex is closed under additions increasing $\rho$. With $T_d$ denoting truncation through degree $d$, the independence polynomial normalized by $(1-t)^r$ at $u$ is

$$
H_M(t)=\sum_v t^{\deg v}\sum_{J\in\Delta_v}
(1-t)^{s-\rho(J)}T_{B+\rho(J)}
\left(\frac{u^{|J|}}{(1-t)^{s-\rho(J)}}\right).
$$

Indeed the contribution of $J$ before splitting into monomials is $t^{|J|}(1-t)^{s-\rho(J)}H_{P_J}(t)$. Recover $H_{P_J}$ by dividing the counts polynomial by $(1-t)^{r-q_J}$ and truncating through $q_J$.

## Two simultaneous quotients

Extend the field to an infinite field. Write a representation of the lift as rows $\theta_1,\ldots,\theta_s,z$ of linear forms in variables $x_e$ after a generic row change. The first $s$ rows represent $N$ by avoidance of finitely many vanishing minors. On every hyperplane $H$ of $N$ the full rows and first $s$ rows both have rank $s-1$ since a rank below the truncation threshold is unchanged.

For any nonempty complex $\Delta$ closed under rank-increasing additions, let $R_\Delta$ be its face ring and $D_\Delta=R_\Delta/(\theta_1,\ldots,\theta_s)$. Use the polynomial ring modulo those linear forms with $z$ as last variable. In graded reverse lexicographic order multiples of $z$ are smaller than words without $z$ in each degree. The standard monomials $A_\Delta$ of $D_\Delta$ are nested under inclusion. Let $Q_\Delta$ be the image of simultaneous restriction

$$
D_\Delta\longrightarrow \prod_H D_H,\qquad
D_H=R_{\Delta|H}/(\theta_1|H,\ldots,\theta_s|H).
$$

Its standard monomials form a subideal $L_\Delta$ of $A_\Delta$ containing no multiple of $z$.

Recall the regularity argument of §3 of the flat construction. For a face $J$ remove all coloops of $N|J$ to get its cyclic part $C$. Faces with this part are exactly $C$ together with an independent set of $N/C$ by rank increase. Filter the face ring by these parts, larger parts first, since multiplication can only enlarge them or give zero. Each layer is a degree-$|C|$ shift of a polynomial ring on $C$ tensored with the independence ring of $N/C$. It is Cohen–Macaulay by the matroid face-ring theorem. The parameters have full rank on each facet since the facet spans. Thus they are regular on each layer and on the full ring. This works on each hyperplane with $s-1$ independent restricted rows. Each raw restricted ring is free over those parameters, by lifting a graded basis of its reduction and comparing Hilbert series.

For $m\in A_\Delta$ of degree $d$ define

$$
g_\Delta(m)=
\begin{cases}
d&d<s,\\
s-1&d\ge s,\ m\in L_\Delta,\\
s&\text{otherwise}.
\end{cases}
$$

Then

$$
\sum_{m\in A_\Delta}t^{\deg m}w^{g_\Delta(m)}
=\sum_{J\in\Delta}u^{|J|}((1-t)w)^{\rho(J)}(1-tw)^{s-\rho(J)}. \tag{1}
$$

At $w=1$ this follows from regularity. For $d<s$ only independent faces contribute and all terms have matching degrees in $w,t$. For $d\ge s$ independent faces contribute only at $d=s$ with weight $w^s$. Dependent faces of rank less than $s$ have rank $s-1$ by paving and lie in a unique hyperplane. Their $w^{s-1}$ contribution is precisely the sum of the degree-$d$ dimensions of $D_H$, by regularity there, since independent faces there contribute only through degree $s-1$.

In degrees $d\ge s$ simultaneous restriction is onto. Indeed in $D_H$ the degree-$d$ piece is spanned by monomials with support of size at least $s-1$. When support is smaller, a repeated factor can be replaced using a parameter row combination isolating it on that independent support, increasing support size. Every support of size at least $s-1$ in $H$ spans it, so the lifted monomial vanishes on every other hyperplane. This proves the required count for $L_\Delta$ and (1).

## One raising variable

Whenever $g_\Delta(m)<s$, the word $zm$ is standard and its value rises by one. Below degree $s-1$ this follows because there are no nonfaces of size less than $s$. For degree $s-1$, the relations in degree $s$ modulo parameters are spanned by the products of variables of missing $s$-circuits. Their span meets $(z)$ trivially. Restrict to each hyperplane in the polynomial ring modulo restricted parameters, before imposing nonfaces. Within $H$ the products of all $s$ distinct variables are linearly independent. For a chosen $s$-set evaluate on a nonzero relation of its columns supported on that set. Every coefficient there is nonzero by paving, and every other product vanishes. Since $z$ vanishes on each restriction, this proves the trivial intersection. Every smaller word than $zm$ in that degree is divisible by $z$, proving standardness.

For the remaining case we prove

$$
zf=0\text{ in }D_\Delta\quad\Longrightarrow\quad f=0\text{ in }Q_\Delta.
$$

Fix $H$. Change the first $s$ rows so the last is supported outside $H$ and the first $s-1$ restrict to independent parameters there. Subtract a combination of the first $s-1$ from $z$ to make it supported outside too. Its outside coefficients are independent of the last row by full rank. Substitute $x_e=c_e\varepsilon$ outside $H$, where $\varepsilon^2=0$, choosing the coefficients so the last row becomes zero and the modified $z$ becomes $\varepsilon$. Inside $H$ use the raw restricted face ring with the first $s-1$ restricted parameters set equal to the negatives of their outside contributions. This defines a homomorphism from $D_\Delta$. Nonfaces with two outside factors vanish, and a nonface with one outside element must already be a nonface inside by rank increase. The target is free over the dual numbers by the freeness established above and reduces modulo $\varepsilon$ to $D_H$. Thus $\varepsilon f=0$ forces the restriction of $f$ to vanish.

If $m\in L_\Delta$ and $zm$ were nonstandard, a leading relation for $zm$ would be divisible throughout by $z$. Dividing gives a relation in $Q_\Delta$ with leading word $m$, impossible. Also $zm$ lies outside $L_\Delta$. This proves the claim.

## Assembly

For fixed $\Delta$, multiplying within $A_\Delta$ changes $g$ by zero or one since $L_\Delta$ is divisor-closed. Across complexes the values on a surviving word differ by at most one. Introduce $s$ fresh variables and let $p$ range over their monomials. Take all words

$$
vmp,\qquad m\in A_{\Delta_v},\qquad
\deg m+\deg p\le B+g_{\Delta_v}(m).
$$

Dividing $v$ by a variable enlarges the complex and raises $B$ by one, paying for any loss in $g$. Division in the other factors preserves admissibility too. With slack one can multiply by a fresh variable. At equality below degree $r$ the raising claim applies. Hence the finite ideal is pure of degree $r$.

Finally divide (1) by $(1-t)^s$ and replace each coefficient of $w^l$ by its truncation through $B+l$, dropping $w$. On the left this counts exactly the permitted $mp$. On the right each power of $tw$ increases both degree and cutoff equally, giving the inner sum in the formula for $H_M$. This completes the proof.

For general contractions dependent sets can span flats of several different lower ranks, and the two quotients above give no corresponding bound on changes across complexes. The general conjecture remains open here.
