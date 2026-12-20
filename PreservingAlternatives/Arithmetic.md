# Positive arithmetic on finite alternatives

Write $+$ for sumset and $\vee$ for union of finite subsets of the nonnegative integers. Write $\bar n=\{n\}$. Inclusions abbreviate union equalities. All definitions below use existential conjunctions of equations with just $\varnothing,\bar0,\bar1$ as constants. A singleton always denotes a **set**, including $\bar0$.

**Theorem.** Singletons, their natural multiplication graph and the total decoder $U\mapsto\overline{\max(U\cup\{0\})}$ are definable in this language. For $k$ alternating blocks of finite-set variables ending existentially, truth of conjunctions is complete at the corresponding $\Sigma^0_k$ or $\Pi^0_k$ level according to the first block. A trailing universal block can be eliminated effectively. With unrestricted prefixes the degree is that of true arithmetic.

The point is to enforce a number chosen by an earlier player. An existential reduction of one decision problem alone would not supply this.

## 1. Isolating an unbounded set of singletons

A set $X$ is nonempty exactly when a finite $P$ satisfies

$$
\bar0\subseteq P,\qquad P+\bar1\subseteq P\vee(X+\bar1).
$$

Indeed take the maximum of $P$, or conversely the prefix ending at any member of $X$.

Use the four families of powers from [Jeż, as presented by Jeż and Okhotin, Example 1](https://ii.uni.wroc.pl/~aje/prace/CSR2009.pdf#page=3). Only underapproximations are needed. Require $P_i\subseteq\bar1+Y_i$ for positivity. In each row require $P_i$ contained in **both** right columns.

| $i$ | First bound | Second bound |
|---|---|---|
| 1 | $\bar1\vee(P_2+P_2)$ | $\bar1\vee(P_1+P_3)$ |
| 2 | $\bar2\vee(P_6+P_2)$ | $\bar2\vee(P_1+P_1)$ |
| 3 | $\bar3\vee(P_6+P_6)$ | $\bar3\vee(P_1+P_2)$ |
| 6 | $P_3+P_3$ | $P_1+P_2$ |

Then $P_i\subseteq\{i4^a:a\ge0\}$. Induct strongly on the member, since all splits are positive. In the first row unequal exponents on the left give two base-four digits 2, whereas the right has either a single 1 or digits 1 and 3. In the second row unequal exponents in $6\cdot4^a+2\cdot4^b$ give digit sum 5, since $6$ has digits $12$ and any overlap is with the leading 1. The other column has digit sum at most 2. In the third row unequal exponents give digit sum 6, even when the digits overlap, against 3. In the last row unequal exponents again give 6 against 3. Equal exponents in the first bound give the stated forms.

Conversely the simultaneous truncations by any common numerical bound satisfy all rows. With $t=4^a$ the decompositions are

$$
4t=2t+2t=t+3t,\quad 8t=6t+2t=4t+4t,\quad
12t=6t+6t=4t+8t,\quad 6t=3t+3t=4t+2t.
$$

Thus a nonempty $Q\subseteq P_1$ with $Q+Q\subseteq P_2$ is exactly a singleton power of four, with every such singleton attainable. Two different powers would give a forbidden mixed sum. Finally $X$ is a singleton exactly when $X+Y=Q$ for some $Y$ and such a $Q$. Both summands must be nonempty, and translation is injective. For completeness choose a power at least as large as the desired integer.

## 2. Multiplication without negative exponents

Use singleton registers. Addition is sumset, and $x\le y$ means $x+d=y$ with a natural register $d$. For a positive step $s$ and endpoint $b$, the constraints

$$
\bar0\subseteq C,\qquad C+\bar s\subseteq C\vee\overline{b+s},
\qquad C\subseteq\bar0\vee(C+\bar s)
$$

force exactly $C=\{0,s,\ldots,b\}$ with $s$ dividing $b$. Every element descends to zero and the maximum equals $b$. Conversely this progression works. Step one supplies the exact interval $[0,b]$ of integers.

Here is the window argument of [Ganz, Lemma 12.6](https://hexagonmath.org/pdf/2612.00860v1#page=166) adapted to these forward progressions. Choose $a\ge x,y,z,1$ and $m>2a$. Take a progression $Q$ of step $m$ with a freely chosen endpoint. Let $W=[0,a]+Q$. Choose a register $b$ and a progression of step $m+1$ ending at $b+x$, and another of step $m+y$ ending at $b+z$. Require both progressions inside $W$ and $\bar b\subseteq Q$.

For step $m+d$ with $0\le d\le a$, the $j$th point has $jd\le a$ by induction. Indeed the next residue before reduction is at most $2a<m$, and window membership bounds it by $a$. Hence the quotient and remainder at the endpoint are $j,jd$. The first progression gives $b=xm$, and the second gives $z=xy$. Conversely for $z=xy$ take $b=xm$ and $Q$ ending at $b$. All expressions with variable products in this paragraph are consequences or witness choices. The tests themselves only add registers and compare sets.

## 3. Games and the last universal block

Require the singleton $\bar n$ contained in $U\vee\bar0$ and $U\subseteq[0,n]$. This uniquely decodes the maximum after adjoining zero, and every number is forced by some raw move. Thus each natural move can be replaced by a finite-set move, for either player. All decoding and circuit witnesses go in the last existential block. To reduce a complete predicate at a fixed level, apply the Davis–Putnam–Robinson–Matiyasevich theorem to its recursive terminal relation and implement the resulting natural arithmetic with these gates. Surjectivity and uniqueness preserve strategies. Membership follows by coding finite sets and computing the terminal tests. The same construction for prenex arithmetic sentences, appending an existential block if needed, gives the unrestricted degree.

For a final universal tuple $U_j$, formally expand each side by distributivity. Collect the coefficient sets $C_\alpha$ of the repeated sumsets with exponent vector $\alpha$, using the empty set for absent coefficients. For any fixed earlier assignment, equality for all $U_j$ is equivalent to coefficientwise equality. For necessity take $U_j=\{M D^j\}$, indexing from zero, with $D$ greater than all exponents and at least two, and $M$ greater than every coefficient member. Distinct base-$D$ codes translate coefficients into disjoint blocks. Sufficiency is distributivity. The bound $M$ is only a separating witness in the proof. The algorithm just equates the formal coefficients.

## 4. Finite languages

The hierarchy for blocks ending existentially persists for finite languages over any fixed nonempty finite alphabet with union and concatenation, with letters and the empty word named as singletons. Choose a letter $a$. Restrict an auxiliary language $X$ to powers of $a$ by $X\subseteq\{\epsilon\}\cup aX$. Descent on length proves exactness. All the scalar constructions above therefore work.

For an arbitrary language move $U$, extract its pure part $X$ by requiring the restriction, $X\subseteq U$, and

$$
U\subseteq X\cup\bigcup_{b\ne a}Y_b\{b\}Z_b.
$$

Every impure word admits such a split, and finitely many words need only finite witnesses. Decode $X$ as above. For alphabets with two distinct letters $a,b$, final universal elimination also works by formal expansion into words in letters and variable symbols. Substitute the singleton code $ba^{M+j}b$ for variable $j$ with $M$ longer than any literal word in the finite expansion after earlier assignments. The long runs of $a$ identify boundaries and distinguish variables, so the substitution is injective on these words. For a unary alphabet use the previous coefficient argument. The empty alphabet gives only two languages and ordinary finite Boolean games.