# One polynomial for all function fields over a number field

Fix a number field $K$. There is **one integer polynomial** $P_K(N,T,\mathbf W)$ such that for every finitely generated field $F$ with constant field $K$, for every sufficiently large integer $n$ depending on $F$, and for every unital subring $R\subseteq F$,

$$
x\in\mathbb Z\quad\Longleftrightarrow\quad
\exists \mathbf w\in R^m\quad P_K(n,x,\mathbf w)=0
\qquad (x\in R).
$$

The degree and number of variables stay fixed as the dimension and geometry of the function field vary. The [proof](Proof.md) also gives a sufficient local condition to choose an individual prime parameter using good reduction. A fixed parameter value cannot work over every $F$.

The same elliptic curve supplies rational witnesses and excludes nonconstant solutions. A test for poles of odd order forces an unramified double cover of a curve section. Such covers have only finitely many elliptic quotients up to isogeny. The family $Y^2=X^3-3X+n^2+2$ eventually leaves every finite collection of isogeny classes.

| Result | Scope |
|---|---|
| A single existential test gives a set containing $\mathbb Q$ and contained in the constant field | The test is independent of $K$ for all sufficiently large $n$ |
| The constants themselves are Diophantine | Fixed formula per $K$, with one varying integer parameter |
| The ordinary integers are Diophantine in every subring | Fixed polynomial per $K$, with integer witnesses at integers |
| Undecidability with bounded degree and number of unknowns | Both bounds depend only on $K$ for a fixed complete computably enumerable set |

**Status.** Written proof using [Jaswal and Ryan, Lemma 2.10(b) and Theorem A](https://hexagonmath.org/pdf/2612.01489v1) as named inputs. The assertions about constants use only the rational predicate of Lemma 2.10(b). The assertion about integers uses the number-field theorem as well, including its stated abc input. No formal verification or independent audit is claimed.
