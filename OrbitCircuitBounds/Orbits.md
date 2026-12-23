# Two orbits, constant proof degree and superlinear circuits

We use the sparse distribution and circuit model of [Canonization, Section 1](Canonization.md), conditional on the cited [mean-square proposition of Claude](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/systems.tex). All vector spaces below are binary. The inputs are $2n$ **variable coefficients** in polynomial-time constructible fixed sparse templates. Each family below has dimension $O(n)$ and $O(n)$ possible nonzero entries, and each entry is a constant, an input bit or its complement. Template positions are known at each length. No lower bound in the length of a dense table or an indexed coordinate list is inferred.

## Theorem 1. Simultaneous orbit classification

For each row of the table the distribution meets just two isomorphism types for all sufficiently large $n$. Label them by the two possible values of the bit in the second column's construction. At size at most $\tfrac14 n(\log n)^c$ the absolute correlation with that bit is at most $\varepsilon_n$ from the companion proof, even with quantum advice. In particular testing isomorphism to **one fixed object** has superlinear bounded-error complexity.

| Object and action | Distinguishing statistic |
| --- | --- |
| Binary matrix under independent row and column changes | rank |
| Square-zero endomorphism under conjugation | number of length-two Jordan blocks |
| Alternating bilinear form under congruence | radical dimension |
| Alternating three-form under one common change of variables | radical dimension |
| The same three-form as an ordinary three-tensor under independent changes | first flattening rank |
| Commutative associative algebra with cube zero | annihilator dimension |
| Class-two Lie algebra | center dimension |

**Proof.** Write $D=A_n+\operatorname{diag}(u)$ and draw $(u,v)$ from $\mathcal D_n$. Set $m=n+1$ and

$$
C=\begin{pmatrix}D&v\\e_1^T&0\end{pmatrix},
\qquad b=e_1^TD^{-1}v.
$$

Eliminating the last row against the first $n$ rows gives $\operatorname{rank}C=n+b=:r$. Rank classifies matrices under the indicated action. The endomorphism $(x,y)\mapsto(Cy,0)$ on two copies of the $m$-space has square zero and rank $r$. A basis of its image, preimages of that basis and a complement of the image in its kernel give its Jordan basis.

On $V=\mathbb F_2^m\oplus\mathbb F_2^m$ put

$$
B((x,y),(x',y'))=x^TCy'+{x'}^TCy.
$$

It is alternating of rank $2r$ and determined up to congruence by $r$, already by separate basis changes on the two summands. Extend by one new vector $h$ with dual coordinate $\eta$ killing $V$. Take $T=\eta\wedge B$ with $B$ extended by zero on $h$. This tensor has slice rank at most three by expanding the wedge. For a vector $ah+v$ its contraction on two arguments in $V$ is $aB$, forcing $a=0$ for any radical vector. Testing next on $h$ and an arbitrary vector of $V$ gives precisely $v\in\operatorname{rad}B$. Thus the first flattening has rank $1+2r$. This separates even the larger independent action, while congruences of $B$ extend to common changes of basis of $T$. In fact **every** action by invertible separate changes containing the diagonal general linear group has the same two classes here.

Finally use $V\oplus\mathbb F_2 z$ with product $xy=B(x,y)z$ for $x,y\in V$ and all products with $z$ zero. Associativity follows from vanishing triple products, as does Jacobi. Alternation makes this a Lie bracket in characteristic two. Both annihilator and Lie center equal $\operatorname{rad}B\oplus\mathbb F_2z$. The square of the algebra and the derived Lie algebra have dimension one. Congruences again extend by fixing $z$.

All constructions only duplicate, complement or fix coefficient bits. The overhead is $O(n)$ even charging for complements. Section 1 of the companion proof therefore applies. A constant predictor also has correlation at most $\varepsilon_n$, proving both types occur. Standard representatives use $C=\operatorname{diag}(I_r,0)$.

## Theorem 2. Complete invariants and rank-one changes

Every exact complete invariant in Theorem 1 needs superlinear circuit size, regardless of its output length. The same holds for bounded-error computation of a fixed complete invariant. Both types already occur for a common parameter $u$ by varying only the last column of $C$.

**Proof.** On these two classes the two correct labels disagree at some bit position. Hardwire that position and its polarity, using only the single output wire. The same argument applies to any fixed canonical form. For the last assertion the mean absolute conditional estimate in Section 1 excludes a label constant in $y$ for every fixed $(\theta,z)$, since on invertible seeds that would give conditional absolute correlation one for the constant circuit. Two right sides at one seed therefore suffice. Their bordered matrices differ by rank one.

## Theorem 3. Exact degree three for the conjugacy test

We use the conjugacy equations of [Galesi, Grochow, Pitassi and She, Question 7.3](https://arxiv.org/html/2305.19320#S7.SS3). Write $S$ for the square-zero endomorphism above and $H$ for the fixed square-zero endomorphism of rank $m$ on the same space. For every negative instance the Polynomial Calculus degree over $\mathbb F_2$ of

$$
XS=HX,\qquad XY=YX=I
$$

is exactly three. This concerns proof degree on a fixed instance. Deciding whether such a refutation exists on the distribution still has the correlation bound of Theorem 1.

**Proof.** In the common splitting take

$$
S=\begin{pmatrix}0&C\\0&0\end{pmatrix},\qquad
H=\begin{pmatrix}0&I\\0&0\end{pmatrix},\qquad
X=\begin{pmatrix}P&Q\\R&U\end{pmatrix},\qquad
Y=\begin{pmatrix}L&J\\K&W\end{pmatrix}.
$$

The linear equations give $R=0$ and $U=PC$. The inverse equations then yield $UW=I$, $KP=0$, $KQ+WU=I$. Hence $KU=0$ at degree two. Multiplying $UW=I$ on the left by $K$ and $KU=0$ on the right by $W$ gives $K=0$ at degree three. Thus $WU=I$, impossible since $Ua=0$ for a fixed nonzero $a\in\ker C$. Matrix products here abbreviate sums of entrywise Polynomial Calculus steps.

For the lower bound change bases so $C=\operatorname{diag}(I_{m-1},0)$, which is allowed by conjugating $S$ and changing $X,Y$ by inverse linear substitutions. Substitute $R=0,U=PC$. Give a linear functional on polynomials of degree at most two value one on the constant one and zero on every nonconstant monomial except the following mixed moments, where $1\le i\le m$:

$$
\Lambda(P_{ii}L_{ii})=1,\qquad
\Lambda(P_{i1}W_{1i})=1,\qquad
\Lambda(Q_{1i}K_{i1})=1-m[i=1].
$$

Then $PL$ and $LP$ have mean $I$, $UW$ has mean $I$, and $WU$ has mean $mE_{11}$. The means of $QK$ and $KQ$ are respectively zero and $I-mE_{11}$. All required off-diagonal blocks have zero mean. Thus every substituted inverse equation has mean zero. Their span consists of homogeneous quadratics plus constants, and contains no nonzero polynomial of degree below two since a constant of mean zero vanishes. Consequently in a degree-two derivation every multiplication of a line of degree at most one maps to zero after substitution, by induction. Every line stays in that span and one cannot be derived. This proves exactness for the stated equations without extra field axioms.
