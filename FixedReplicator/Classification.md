# The computational degree of the repelling corner's complementary attractor

Consider rational bimatrix games on the product $X$ of two simplices, with at least two actions per player. Use the forward replicator flow $\phi_t$ and suppose the preference graph has a sink containing all vertices except one corner $c$. Edges include weak improvements. Write $p,q$ for the probabilities of the two actions at $c$, and $K=\{pq=0\}$ for the sink content. Distances below use the sup norm. We use the strict integer subclass for every hardness statement.

A compact invariant set attracts if convergence in distance is uniform on some neighborhood. Distinguish the **pointwise promise** that every forward orbit other than $c$ approaches $K$. Only the decision criterion below needs this promise. The quantitative invariant will be defined on the entire class.

## 1. A canonical attractor and an effective criterion

**Theorem 1.** One can effectively construct a rational polytope $B$ containing $K$ in its relative neighborhood in $X$, strictly trapped at every positive time, such that
$$
A=\bigcap_{n\ge0}\phi_n(B)
 =X\setminus\{z: \phi_{-t}(z)\longrightarrow c\}.
$$
This attractor is independent of the chosen cutoff below. Its basin is $X\setminus\{c\}$. Under the pointwise promise, attraction of $K$, Lyapunov stability of $K$, and $A=K$ are equivalent. Each therefore has a uniform $\Pi^0_2$ test on that promise.

**Proof.** Every unilateral alternative strictly improves at $c$, since an edge back to $c$ would leave the sink. By linearity of payoff differences in the opponent's probabilities, choose rational $0<r<1$ and $a>0$ such that all these advantages over the corresponding corner actions exceed $a$ whenever $u=2-p-q\le r$. One can test the inequalities at vertices of this rational cap and halve the radius until successful. There
$$
\dot u\ge a[p(1-p)+q(1-q)]\ge a(1-r)u.
$$
Take $B=\{u\ge r\}$. The boundary inequality gives strict trapping, and each noncorner point outside enters in finite time. A point outside $A$ is outside $B$ at some negative integer time or at time zero, hence converges backward to the corner by the same inequality. The converse is immediate. Nested compactness gives uniform convergence of $\phi_t(B)$ to $A$ in Hausdorff distance, and the backward description gives invariance. Since $K\subseteq A\subseteq\phi_1(B)\subseteq\operatorname{int}_X B$, both sets have a neighborhood in $B$.

Attraction implies stability by uniform convergence for large times and continuity on bounded time intervals. Given stability and the promise, for each tolerance choose an open neighborhood of $K$ whose future stays within tolerance. Every point of $B$ enters it, and finitely many inverse images cover $B$ by compactness. After the largest of these entry times all images are within tolerance. Thus $A=K$, which suffices for attraction.

Put $d_n=\max_{z\in B}\operatorname{dist}(\phi_n z,K)$. These are uniformly computable reals. For detail, on the compact product of simplices compute bounds $M,L>0$ for the field and its Lipschitz constant from the polynomial coefficients. Euler steps of sufficiently small size preserve the simplices by the multiplicative form and bounded payoff differences. The one-step error is at most $LMh^2/2$ at step size $h$, amplified per step by at most $1+Lh$. Rational nets in $B$ with mesh tending effectively to zero come from rational convex combinations of its vertices, and the time-$n$ Lipschitz factor is at most $e^{Ln}$. Distance to $K$ uses two linear programs. Thus $d_n$ decreases to
$$
d=\max_{z\in A}\operatorname{dist}(z,K)=d_H(A,K).
$$
Here and below decreasing permits equality. The test $\forall k\ \exists n\ d_n<2^{-k}$ has the claimed form since each strict comparison has a finite positive certificate. This gives an upper bound on the promise, without settling the exact level for unrestricted attraction. $\square$

## 2. Exact information content

**Theorem 2.** Computing the complementary attractor $A$ uniformly by finite rational Hausdorff approximations has exactly the Turing degree of the halting problem $0'$. The same holds for computing just $d$, even restricted to games with the pointwise promise. More precisely, $0'$ suffices and every oracle implementing either approximation task on the promised strict integer games computes $0'$.

**Proof.** For $m\ge n$ the distance $d_H(\phi_n B,\phi_m B)$ is computable using the nets above. The existence of $m\ge n$ making it greater than $2^{-k-2}$ is computably enumerable. With $0'$ find an $n$ for which this fails. Hausdorff convergence ensures termination and the same bound against $A$. Approximate $\phi_n B$ by a finite rational net to within $2^{-k-2}$. This also computes $d$ by the triangle inequality.

For the lower bound, Ganz [1, Theorem 8.13] gives a machine immortal precisely on nonhalting of the original index $e$. Apply Yuan and Sun [2, Theorem 1.3 and Section 9] and clear denominators by common positive scaling. The resulting strict integer game $G_e$ has the pointwise promise. Halting gives attraction, while nonhalting gives instability. Consequently
$$
d(G_e)>0\quad\Longleftrightarrow\quad e\text{ does not halt}.
$$
An approximation oracle semidecides positivity. Run this in parallel with the original computation to decide halting. In particular the lower bound uses neither an equality oracle for real numbers nor a supplied separation gap. $\square$

## 3. A single mean retains the full degree

**Theorem 3.** Enumerate without repetitions all strict integer games in the class in any effective order $H_0,H_1,\ldots$. For every uniformly computable sequence of strictly positive probabilities $w_i$ summing to one, the single number
$$
D=\sum_i w_i d(H_i)
$$
is right computably enumerable and has Turing degree exactly $0'$. This also holds for the sequence $(G_e)$ of Theorem 2, allowing repetitions. In particular one can use $w_i=2^{-i-1}$ and games all satisfying the pointwise promise.

**Proof.** The graph conditions are decidable. All defects are in $[0,1]$ and uniformly approximable from above by Theorem 1. Tails of the probabilities are effectively small by searching for a finite partial sum certified greater than $1-\epsilon$. Finite upper approximations plus these tail bounds give upper approximations of $D$ to the limit. A halting oracle decides the strict upper cut of any such real, hence computes it.

Conversely for each $j$ the sum omitting $j$ is uniformly right computably enumerable by the same argument. Subtracting it from an oracle approximation of $D$ with certified errors tending to zero yields lower approximations to $w_jd(H_j)$. This recovers positivity, since every weight is positive. Given $e$, locate $G_e$ by exact finite comparison in the enumeration, or simply use its own index in the second version. The parallel decision in Theorem 2 applies again. $\square$

## 4. Two sharp index sets for sequences

**Theorem 4.** For primitive recursive selectors $f$ returning indices of ordinary empty-input machines, consider the sequence $G_{f(n)}$. Attraction of the content in every game is $\Pi^0_2$-complete. Attraction in all but finitely many is $\Sigma^0_3$-complete. The same classifications hold with stability or minimal attraction. The input is a selector description, with the game compiler fixed.

**Proof.** On the compiled sequence each property is precisely halting by [2] and Theorem 1, giving the upper bounds. For a predicate $\forall n\exists t\ R(e,n,t)$ with computable matrix, output a selector assembling the program that searches for $t$ at the specified $e,n$. In a standard syntactic coding, inserting constants is primitive recursive.

For $\exists i\forall j\exists t\ R(e,i,j,t)$ construct a computably enumerable set $W_e$. At stage $s$ let $l_i(s)$ for $i\le s$ be the longest prefix of length at most $s$ of the $j$'s with successful witnesses $t\le s$ for each. Treat earlier undefined lengths as zero. Maintain distinct reserved integers for indices $0,\ldots,s$. When $l_i$ increases, release into $W_e$ every old reservation of index at least $i$. Fill all missing reservations with fresh integers greater than $s$ and every previously used reservation. Enumerate all unreserved integers at most $s$.

If some $l_i$ is unbounded, every reservation of index at least $i$ is eventually released and at most $i$ integers stay out. Otherwise each index changes its reservation only finitely often, leaving infinitely many distinct permanent omissions. Thus $W_e$ is cofinite precisely in the affirmative case. Use the selector assembling a program waiting for $n$ to enter $W_e$. This proves hardness without changing the game construction. $\square$

## References

1. D. Ganz, [Polynomial equations at the top of the analytical hierarchy](https://hexagonmath.org/pdf/2612.00734v1), Theorem 8.13.
2. R. Yuan and Z. Sun, [Undecidability of attraction in bimatrix replicator dynamics](https://hexagonmath.org/pdf/2612.05984v1), Theorem 1.3 and Section 9.

**Fixed preferences corollary.** Use the [F3 compiler](README.md) throughout Theorems 2–4. The lower bounds then hold with one fixed strict preference pattern and one fixed phase space. For the first version of Theorem 3 enumerate only tables of this pattern. This restriction is decidable and the proof still locates every compiled table.
