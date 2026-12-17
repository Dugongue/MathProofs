# LaTeX source

Save as TensorOrbits.tex and run pdflatex twice.

```latex
\documentclass[11pt]{article}
\usepackage[letterpaper,margin=1.07in]{geometry}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,microtype,xcolor}
\definecolor{ink}{RGB}{16,77,89}
\usepackage[colorlinks,linkcolor=ink,citecolor=ink,urlcolor=ink,pdfauthor={},pdftitle={Symmetries and orbit counts of rectangular tensors}]{hyperref}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\setlength{\emergencystretch}{3em}
\raggedbottom
\allowdisplaybreaks[2]
\begin{document}
\begin{center}
{\Large\bfseries Symmetries and orbit counts of rectangular tensors\par}
\medskip
{\large Classical groups, trace fibers and random Gram spectra\par}
\medskip
{\small Research note $\cdot$ December 2026 $\cdot$ Informal proofs}
\end{center}
\begin{abstract}
At the boundary $c=ab+1$, the limiting probability of trivial stabilizer
modulo scalars is zero for unitary tensors, positive for symmetric
bilinear forms in characteristic two, and smaller by a factor of $q$
for symmetric forms in odd characteristic at the same formal field size.
We derive the transition law with exponential accuracy by counting fixed points, and use the density estimate of Ganz away from the transition.
Independently, for $c\ge ab$ we count all orbits with exponentially
small relative error and evaluate the leading constant when $c-ab$
diverges. We describe geometric trace fibers by subspaces of the Gram
radical. A dyadic sieve applied to finite-field form counts also gives
a sharper exceptional probability and a quantitative Poisson--Dirichlet
law for characteristic polynomials.
\end{abstract}

\paragraph{Scope and dependencies.}
We consider independent standard isometries on three labeled tensor
factors, acting by the tensor product representation. We list dimensions
in ascending order and group the first two as the domain of a matrix,
identifying duals by the usual coordinates. A uniform tensor has
independent uniform entries. In characteristic two the symmetric
action preserves a bilinear form. The distinction between a uniform
tensor and a uniform orbit is essential: the second sampling rule
weights tensors in proportion to stabilizer size.

The density input in Section 1 is the estimate for condition (6) in
\cite{Ganz}. Section 2 removes this input throughout the transition. Section 3 is also independent of it. Section 4
uses specific intermediate bounds of \cite{Ganz}, treated as hypotheses.
It improves the factor $(1+\log b)^2$ in the numerator of the density
error to $1+\log_q b$. Throughout, an exceptional probability measures
failure of a sufficient condition. Further background on random tensor
isomorphism appears in \cite{CEMQ,Li}. This AI-generated research note
has not been formally verified or peer reviewed.
\section{The transition from rigidity to large stabilizers}

Write $V=K^c$, $N=ab$, $2\le a\le b\le c$, and $Q=|K|$.
Use $Q=q$ for the standard symmetric form and $Q=q^2$ for the standard
Hermitian form over the quadratic extension of $\mathbb F_q$.
In formulas below the three cases, in order, are odd symmetric,
even symmetric and Hermitian. Let $Z$ consist of triples of scalar
isometries whose product is one. For a tensor $A$ set
\[
 H(A)=\operatorname{Stab}(A)/Z .
\]
Call $A$ rigid if $H(A)=1$. This convention removes exactly the kernel
of the action, since a triple acting trivially preserves each factor line
of every nonzero decomposable tensor.

Let $F$ be the $c$ by $N$ flattening, $U=\operatorname{im} F$, adjoining
$e=(1,\ldots,1)^t$ to the span in the even symmetric case only.
Every isometry in that case fixes $e$ since $B(v,v)=B(e,v)^2$.
Write $W=U^\perp$, $d=\dim W$, $R=W\cap U$, $r=\dim R$, and
$D=W/R$, of dimension $m=d-r$. Set $E=V$ except in the even symmetric
case where $E=e^\perp$, and put $h=\dim E$.

\paragraph{Stabilizer structure.}
For precision, write $A_k$ for the $a$ by $c$ slices indexed by the
$b$-factor, $S=FF^*$, and $R_t$ for the $b$ by $b$ matrix with entries
$\operatorname{tr}(A_k(S^t)^{\mathsf T} A_\ell^*)$, where the outer superscript
on the power denotes ordinary transpose. The class (6) of \cite{Ganz}
requires the $R_t$, $0\le t<c$, to generate the full $b$-matrix algebra
and the $A_kA_\ell^*$ to generate the full $a$-matrix algebra.
On this class,
$H(A)$ is isomorphic to the pointwise stabilizer of $U$.
Indeed the full $b$-algebra forces the $b$-isometry to be scalar by
conjugation, then the full $a$-algebra forces the $a$-isometry to be
scalar. Multiplying by a unique element of $Z$ makes both identities.
For every $A$ the pointwise stabilizer still embeds in $H(A)$.
Its order is
\[
 S(W)=|\operatorname{Isom}(D)|\,
 \begin{cases}
 q^{mr+r(r-1)/2} &\text{odd symmetric},\\
 q^{mr+r(r+1)/2} &\text{even symmetric},\\
 q^{2mr+r^2} &\text{Hermitian}.
 \end{cases}
\]
Here $D$ is alternating in the second line. The group splits over
$\operatorname{Isom}(D)$ with a normal subgroup of nilpotency class at
most two.

\paragraph{Proof.}
Lift $D$ to a nonsingular complement of $R$ in $W$ and write
$V=D\perp T$. Extending by the identity on $T$ splits the action on
$W/R$. Choose a complement $Y$ of $U$ in $T$ and dual bases of
$R,Y$ under the perfect pairing between them. In the kernel, a vector
$x\in D$ maps to $x+Lx$ with $Lx\in R$ and $y\in Y$ maps to
$y+Py+My$ with $Py\in D$, $My\in R$, since all displacements lie
in $W$. Pairing $D$ with $Y$ determines $L$ uniquely from the free
matrix $P$. Pairing $Y$ with itself gives
\[
 M+M^*=-P^*J_D P
\]
for the lifted Gram matrix $J_D$. This suffices since the remaining
pairings are automatic. The right side is alternating in the even
symmetric case. The trace onto $\mathbb F_q$ is surjective in the
Hermitian case. Thus each equation is soluble, with homogeneous
solution spaces of dimensions $r(r-1)/2,r(r+1)/2,r^2$ over
$\mathbb F_q$, respectively. Composition adds the $P$ parameters,
and the subgroup with $P=0$ is central in this kernel. This proves
the assertions.

\paragraph{A finite distribution formula.}
For a uniform tensor the law of $|H(A)|$ is within total variation
$O((1+\log b)^2/b)$ of the following experiment, by the source paper's
density estimate for (6). No independence from (6) is needed, since
the two quantities agree on that event. Draw $d$ with probabilities
\[
 p_d=Q^{-Nh}\prod_{i=0}^{h-d-1}
 \frac{(Q^N-Q^i)(Q^h-Q^i)}{Q^{h-d}-Q^i},
 \qquad \max(0,h-N)\le d\le h.
\]
Take a uniform $d$-space $W$ in $E$ and return $S(W)$.
Indeed the column pairings restrict to independent uniform functionals
on $E$ by nonsingularity on $V$. Their common kernel is uniform at
fixed dimension by change of basis. Factoring the corresponding rank
$h-d$ matrix through a space of that dimension and dividing by its
number of ordered bases gives the displayed product.

\paragraph{Rigidity.}
In the last two cases $S(W)=1$ exactly when $d=0$.
For Hermitian $D\ne0$ use scalar isometries and for alternating
$D\ne0$ use a symplectic transvection. If $D=0$ use the displayed
exponents. In odd characteristic $-I$ on any nonzero $D$ precludes
rigidity, leaving precisely $d=0$ or $d=r=1$. Consequently, with
impossible $p_d$ interpreted as zero,
\[
 \Pr(H(A)=1)=
 \begin{cases}
 p_0+p_1\,\dfrac{\#\{0\ne v\in V:B(v,v)=0\}}{q^c-1}
 &\text{odd symmetric},\\
 p_0 &\text{otherwise}
 \end{cases}
 +O((1+\log b)^2/b).
\]
In particular rigidity is impossible even off the algebra class for
$c>N+1$, and already for $c>N$ in the Hermitian case. When
$N-c\to+\infty$ and $b\to\infty$ rigidity holds with probability
tending to one, by a union bound on nonzero kernel vectors.

\paragraph{The entire limiting law at the transition.}
Fix the field, the action and the integer $k=h-N$ as $b\to\infty$.
Put $C_j=\prod_{i=1}^j(1-Q^{-i})$, allowing $j=\infty$.
The limiting law of $|H(A)|$ is obtained by drawing
\[
 \Pr(d=j)=Q^{-j(j-k)}\frac{C_\infty}{C_j C_{j-k}},
 \qquad j\ge\max(0,k),
\]
then using a uniform $j$ by $j$ symmetric, alternating or Hermitian
matrix, respectively, for the Gram matrix of $W$ in the formula
for $S(W)$. In particular for $c=N+1$ the limiting rigidity
probabilities in the three cases are $C_\infty/q$, $C_\infty$, and
zero with the corresponding field size in $C_\infty$.

Indeed the finite products give these pointwise limits with summable
majorant $C_\infty^{-2} Q^{-j(j-k)}$. To see the Gram assertion,
sample $j$ independent uniform vectors in $E$. Their probability of
linear dependence tends to zero, and conditioned on independence they
give a uniform space. In the odd symmetric and Hermitian cases the Gram
matrix is a sum of $c$ independent uniform-row outer products.
The support contains zero and generates the additive group of forms.
For the diagonal entries this follows from differences of squares in
odd characteristic or norm surjectivity, and subtracting diagonal
terms gives every off-diagonal pair. In the even symmetric case
$E$ is alternating with radical dimension at most one. Each hyperbolic
pair in a symplectic basis of its nonsingular part gives an independent
summand $u v^t-v u^t$ with $u,v$ independent uniform columns of length
$j$. Again zero and generators occur, and the number of summands tends
to infinity. In all cases each nontrivial additive character has
expectation of modulus strictly below one on a summand. Taking powers
and Fourier inversion prove convergence to uniformity for fixed $j$.
The summable majorant then gives convergence in total variation.
For odd symmetric $j=1$ the limiting isotropic probability is $1/q$,
which gives the first of the stated boundary values.

\section{Counting all orbits in the wide range}
This section uses only the elementary stabilizer and rank calculations
above and classical group orders. In particular it does not assume
any probability estimate for the algebra tests. Write $G_i$ for the
isometry group in dimension $i$, $z$ for the number of scalar isometries
in one factor, and $\mathcal N$ for the number of tensor orbits.
Let $M=N(N+1)/2$ in the symmetric cases and $M=N^2$ in the Hermitian case.

\begin{theorem}\label{wide}
Uniformly for $2\le a\le b$, $c\ge N=ab$ as $b\to\infty$, for some
absolute $\eta>0$,
\[
 \mathcal N=\frac{z^2 Q^{Nc}}{|G_a||G_b||G_c|}
 \mathbb E S(W)\left(1+O(Q^{-\eta N})\right).
\]
The expectation uses the finite experiment above, with no conditioning.
For a uniform orbit, the probability that the stabilizer acts
nonscalarly on either small factor is $O(Q^{-\eta N})$.
If $q$ is fixed and $c-N\to\infty$, then
\[
 \mathcal N\sim\frac{z^2 q^M}{|G_a||G_b|}
 \sum_{j\ge0}\frac{1}{C_j}
 \begin{cases}
 q^{-j(j+1)/2}&\text{odd symmetric},\\
 q^{-j(j-1)/2}&\text{even symmetric},\\
 q^{-j^2}&\text{Hermitian}.
 \end{cases}
\]
\end{theorem}

\paragraph{Proof.}
Let $\Omega$ be the set of $G_c$-orbits. Orbit-stabilizer gives
$|\Omega|=Q^{Nc}\mathbb E S(W)/|G_c|$. Also $|\Omega|\gg q^M$:
already the Grams of embeddings into the first $N$ coordinates give
$|\operatorname{GL}_N(K)|/|G_N|\gg q^M$ distinct values.
Throughout we use the classical orders (see \cite{Taylor} and
\cite[Eq.~(29)]{Ganz}). For clarity, in dimension $l$ the order divided
by $q^{l(l-1)/2}$ for ordinary symmetric groups tends to
$2\prod_{i\ge1}(1-q^{-2i})$ in odd characteristic and
$\prod_{i\ge1}(1-q^{-2i})$ in even characteristic.
For symplectic groups divide by $q^{l(l+1)/2}$ to obtain the latter limit,
and for unitary groups divide by $q^{l^2}$ to obtain
$\prod_{i\ge1}(1-(-q)^{-i})$. All ratios are bounded above and below
by absolute positive constants, including in small dimensions.

A Gram of nullity $r$ supports at most
$Q^{r^2/4+O(r+1)}$ elements of $\Omega$. Indeed one specifies the
kernel inside the radical, giving at most $\sum_{i=0}^r4Q^{i(r-i)}$
choices by the Gaussian binomial formula. Witt extension suffices
except in even symmetric type. There record also whether $e$ belongs
to the image and if so a preimage modulo the kernel. Such preimages
solve the linear Gram equations with right side the square roots of the
diagonal entries, hence there are at most $q^r$ choices. The resulting
image isometry extends: adjoin $e$ with matching pairings and apply
symplectic Witt extension for $B(x,y)+B(x,e)B(y,e)$, whose radical is
zero or the fixed line $Ke$. In the latter case pass to the quotient,
then adjust the lift by a linear functional times $e$. Fixing $e$ in
even dimension preserves $B(-,e)$ for this alternating form. In odd
dimension choose the lift preserving $B(-,e)$ using the splitting
$Ke\perp e^\perp$ for the original form.

Write $s(X)=l-\max_\lambda\dim\ker(X-\lambda I)$ over the algebraic
closure for an invertible $l$ by $l$ matrix. For $X=P\otimes R$ put
$s=s(X)$, $u=s(P)$, $v=s(R)$. Then $s\ge\max(bu,av)$:
on each Jordan block of one factor triangular elimination bounds
the kernel by its length times the maximum eigenspace dimension of
the other. Assume $s>0$. A fixed element of $\Omega$ has Gram commuting
with $X$. The fraction of all forms commuting with $X$ is at most
$Q^{-A}$, where
\[
 A=\max\{Ns/2,s(N-s)\}.
\]
Indeed the full centralizer dimension $d_X$ is a sum of squares of
column lengths of the Jordan partitions (intertwiners of two blocks
at the same eigenvalue have dimension the smaller length).
The lengths sum to $N$ and have maximum $N-s$, so
$d_X\le\min(N(N-s),(N-s)^2+s^2)$. Hermitian commuting forms have
dimension at most $d_X$ over the fixed field, since fixed vectors of
the semilinear adjoint independent over that field remain independent
over $K$ (split coefficients in a quadratic basis and apply adjoint).
For symmetric forms use invariant bilinear forms in a Jordan basis.
Off-diagonal blocks come in transpose pairs. Each diagonal block
has dimension at most its length by intertwining with inverse transpose.
The dimension of all invariant bilinear forms is $d_X$ since $X$ is
orthogonal, so the symmetric dimension is at most $(d_X+N)/2$.

The fraction of all forms of nullity $r$ is $O(Q^{-r^2/2})$ by
choosing the radical and an arbitrary form on its quotient. Thus
\[
 \frac{|\Omega^X|}{|\Omega|}
 \ll \sum_{r=0}^N Q^{r^2/4+O(r+1)-\max(A,r^2/2)}
 \le Q^{-A/2+O(\sqrt A+\log(N+1))}.
\]
Split at $\sqrt{2A}$ and use quadratic decay above it.

\paragraph{Summing over the two small groups.}
We supply details about nearly half-dimensional eigenspaces to cover
even the case $a=2$. The number of isometries of dimension $l$ with
$s(X)=w$ and a largest eigenspace defined over $K$ is at most
\[
 Q^{lw-w^2/2+O(w+1)}.
\]
Choose its eigenvalue and its space, then use the pointwise stabilizer
bound $Q^{w^2/2+O(w+1)}$ from the splitting calculation above
(adjoin $e$ when required). In general for $w\ge l/2$ one may use
the whole group bound $Q^{l^2/2+O(l)}$. For $w<l/2$ the largest
eigenspace is rational by Frobenius.

In fact for $l/2\le w\le0.51l$ the whole group bound improves to
$Q^{0.45l^2+O(l)}$. Only a nonrational largest eigenvalue needs proof.
Its degree is two and the kernel of its irreducible quadratic has
dimension at least $0.98l$. Put $p=\lfloor l/6\rfloor$. For each such
operator there are at least a constant times $Q^{0.98lp}$ ordered
tuples $x_i$ in this kernel independent over the quadratic extension
acting through $X$, by the ordered basis count. Thus the $2p$ vectors
$x_i,Xx_i$ are independent over $K$. Conversely specifying the
quadratic and these vectors costs at most $Q^{2+2lp}$ choices and
fixes the operator on their span. The remaining choices are at most
$Q^{(l-2p)^2/2+O(l)}$. Dividing gives the asserted improvement since
$2/6+(2/3)^2/2-0.98/6<0.45$.

Consequently for fixed $u,v$ the pair count is at most
$Q^{au+bv+O(u+v+1)}$. If $a\ge3$, then
$au+bv\le Ns(1/b^2+1/a^2)\le 2Ns/9$, strictly below $A/2\ge Ns/4$.
For $a=2$ the first factor costs $Q^{O(1)}$.
If $s\le N/3$, then $A/2\ge Ns/3$ while $bv\le Ns/4$.
Otherwise $Ns/4> b^2/3$. For $v<b/2$ the exponent
$bv-v^2/2$ saves at least $b^2/32$ against $Ns/4$ when $v\ge b/4$,
and $v<b/4$ is immediate. For $b/2\le v\le0.51b$ use the improved
bound, and above that interval use $Ns/4\ge bv>0.51b^2$.
All lower-order errors are $o(Ns)$ uniformly as $b$ grows.
Summing over $u,v$ therefore costs $O(Q^{-\eta N})$ relative to
the identity, after reducing $\eta$. Burnside's lemma for the product
modulo its scalar pairs proves the first formula. Each exceptional
orbit contributes at least half of the effective group order to the
sum of nonidentity fixed-point counts, giving the uniform-orbit claim.

\paragraph{Evaluation far above the transition.}
Set $k=h-N\to\infty$, $d=k+j$. Then
\[
 p_{k+j}=Q^{-(k+j)j}\frac{C_N C_h}{C_{N-j} C_j C_{k+j}}.
\]
Write $f(d)=d(d-1)/2,d(d+1)/2,d^2$ respectively.
The ratio $S(W)/q^{f(d)}$ equals the normalized order for dimension
$d-r$. For fixed $j$ this dimension tends to infinity in probability:
the radical has bounded expected size. Indeed for a uniform $d$-space
in $E$, nonzero ambient radical vectors contribute at most $Q$,
and any other nonzero vector belongs to $W$ with probability
$O(Q^{d-h})$. Conditional on membership, orthogonality to the rest
costs $O(Q^{-(d-1)})$ by counting subspaces in a hyperplane
(or is impossible). Sum over vectors. Thus the normalized order
converges in mean to the same constant as the normalized $|G_c|$.
Finally $Q^{Nc}q^{f(k)}/|G_c|$ is $q^M$ divided by that ambient
normalized order. Multiplying the displayed probabilities by
$q^{f(k+j)-f(k)}$ leaves exactly the summable powers in the theorem
times bounded product ratios tending to $1/C_j$. Dominated convergence
finishes the proof.

\paragraph{A common product formula.}
With $x=q^{-1}$ the three series in Theorem~\ref{wide} equal
$\prod_{i\ge1}(1+x^i)$, $2\prod_{i\ge1}(1+x^i)$ and
$\prod_{i\ge1}(1+x^{2i-1})$, respectively. Indeed in
$\prod_{i\ge0}(1+y t^i)$ the coefficient of $y^j$ is
$t^{j(j-1)/2}/\prod_{i=1}^j(1-t^i)$ by summing over successive
gaps in strictly increasing indices. Substitute $(y,t)=(x,x),(1,x)$
and $(x,x^2)$. The factor two in the second series illustrates how
rank deficiencies of small probability can contribute at leading order.
\begin{corollary}[Exponential accuracy across the transition]
There exist absolute $\delta,\eta'>0$ such that for
$c\ge N-\delta\sqrt N$ the total variation error in the finite
stabilizer experiment of Section 1 is $O(Q^{-\eta' N})$.
In particular the entire fixed-offset limiting law there is independent
of the density hypothesis. For a uniform orbit in the same range one
obtains the corresponding approximation by weighting the experiment
by $S(W)$ and normalizing.
\end{corollary}
\begin{proof}
In the proof of Theorem~\ref{wide}, the absolute sum of nonidentity
fixed counts for the effective group is at most
$q^M O(Q^{-\eta N})$ for every $c$, since the Gram upper bounds
did not require $c\ge N$. For $c<N$ a lower bound for $|\Omega|$
is $Q^{Nc}/|G_c|$, at least a constant times
$q^M Q^{-((N-c)^2+(N-c))/2}$ by the order formulas.
Choosing $\delta$ sufficiently small preserves exponential decay
relative to $|\Omega|$. Let $B$ denote the union in $\Omega$ of the
nonidentity fixed sets. Its relative size is exponentially small.
The same holds under uniform sampling of effective group orbits
by the Burnside argument above. On the complement the effective
action is free, so uniform orbit sampling and uniform sampling in
$\Omega$ agree there after conditioning, for any orbit statistic.
Uniform sampling in $\Omega$ is exactly sampling tensors with
weight $S(W)$, since each $G_c$-orbit has size $|G_c|/S(W)$.
Outside $B$ the stabilizer modulo scalars equals the pointwise group.

For ordinary tensor sampling the exceptional probability is at most
\[
 \frac{|B|}{|\Omega|}\frac{\mathbb E S(W)}{\min S(W)}.
\]
The second factor is absolutely bounded. Indeed let $k=h-N$,
$k_+=\max(k,0)$. The minimum is at least a constant times
$q^{f(k_+)}$. For $k\ge0$ the summable bounds in the evaluation
above are uniform even at $k=0$. For $k<0$ use
$p_d\ll Q^{-d(d-k)}$ and $S(W)\ll q^{f(d)}$, whose product is
summable uniformly. This proves both assertions.
\end{proof}
\section{Trace fibers and their orbit closure order}

We take an algebraically closed field $k$, the standard symmetric bilinear
forms, and $2\le a\le b\le c$. Write $n=ab$, $m=\min(n,c)$.
Use the orthogonal flattening $F:k^a\otimes k^b\to k^c$ of
\cite[Eq.~(3)]{Ganz}, with the $b$-index labeling columns of blocks.
Put $D=F^tF$ and let $\operatorname{Tr}_a$ denote partial trace over the
first factor. Consider the ordered alphabet
\[
 D,\qquad I_a\otimes\operatorname{Tr}_a(D^j)\quad(1\le j\le m).
\]
Let $\tau$ consist of the traces of its words of length at most $2n^2-1$.
These are polynomial invariants of $O_a\times O_c\times O_b$ of degree
at most $2m(2n^2-1)$. The list can be very large.
Let $U$ be the locus where this alphabet generates $\operatorname{Mat}_n(k)$
and the partial traces $\operatorname{Tr}_a(D^j)$ generate
$\operatorname{Mat}_b(k)$.

\paragraph{Theorem.}
In every characteristic $U$ is dense open and contains the locus of
the two full-algebra tests of \cite[Eq.~(6)]{Ganz}. Every fiber of
$\tau$ meeting $U$ lies in $U$ and determines $D$ up to orthogonal
product conjugacy. In characteristic different from two, fix such
a fiber and a representative $D$, put $r=\operatorname{rank}D$,
$L=\ker D$. Its set of orbits is naturally identified, after this choice,
with
\[
 \coprod_{0\le s\le\min(n-r,\lfloor(c-r)/2\rfloor)}
 \operatorname{Gr}_{n-r-s}(L).
\]
The parameter is $K=\ker F$ after aligning the Gram matrix.
The orbit indexed by $K'$ lies in the closure of that indexed by $K$
exactly when $K\subseteq K'$. Thus there is a unique closed orbit,
at $K=L$. For $r=m$ the entire fiber is a single closed orbit.
In odd or zero characteristic the entries of $\tau$ also generate the
field of rational invariants.

\paragraph{Proof of density.}
The partial traces are the ordered contractions $R_{j-1}$ since
$D^j=F^t(FF^t)^{j-1}F$. If $c>n$, Cayley--Hamilton adds at most a
scalar matrix to the span needed for later contractions.
Once $I_a\otimes\operatorname{Mat}_b$ is available, multiplying $D$
between matrix units gives every block $Z_{k\ell}$ tensored with
any matrix unit. This proves the containment. Full generation is open
since words through length $n^2-1$ suffice by successive span growth.

For an explicit witness, write the $a$ slices as $c$ by $b$ matrices
$B_i$. Take $B_1$ with columns $x_j e_j$ for $1\le j\le b$,
$B_2=v e_1^t$ with $v=e_1+\cdots+e_b$, and
$B_i=t e_{i-1}e_1^t$ for $3\le i\le a$.
At $t=0$, $R_0$ is diagonal with entries
$x_1^2+b,x_2^2,\ldots,x_b^2$, distinct for generic nonzero $x_j$.
The off-diagonal entries of $R_1$ are $x_j x_\ell$.
Spectral projectors and $R_1$ give all matrix units, so this test
persists for generic $t$. Meanwhile $Z_{22}=x_2^2 E_{11}$ and
the first columns of $Z_{1j}$, after division by $x_j$, span $k^a$
for $t\ne0$ since the vectors $x_1e_1,v,te_2,\ldots,te_{a-1}$
are independent. Multiplication by $E_{11}$ and transposition give
the second full algebra. Maximal Gram rank is separately dense open,
as witnessed by a rectangular identity matrix.

\paragraph{Alignment.}
Choose a word basis of length at most $n^2-1$ including the identity.
Its trace pairing is invertible, since matrix units are dual to
their transposes. Equal traces therefore give the same basis indices
and the same multiplication by each generator on the left, by pairing
each product with every basis word. The resulting unital algebra
isomorphism is conjugation by some $H$ (the images of the matrix units
give a change of basis by acting with the first column on a generator
of the first idempotent's image). All generators are symmetric, hence
$H^tH$ is scalar.

The partial traces generate the full second-factor algebra on the
entire trace fiber of a point of $U$, since the corresponding subalgebras
are carried to one another by $H$. Thus $H$ normalizes
$I_a\otimes\operatorname{Mat}_b$. Applying the same matrix-unit argument
to its restriction and then taking the commutant gives $H=P\otimes R$.
Both $P^tP$ and $R^tR$ are scalar, and square roots normalize the
factors to isometries without changing conjugation. The projective
class of $H$ is unique by full generation. In particular any product
isometry centralizing $D$ is scalar, by equivariance of the alphabet.

\paragraph{Classification and specialization.}
Assume $2$ is invertible. Fix a complement to $L$ in $k^n$.
Its image is nondegenerate of dimension $r$, while $L/K$ embeds
as a totally isotropic subspace of the orthogonal complement.
Such embeddings exist exactly in the stated dimension range by
hyperbolic decomposition. Equal kernels give an isometry on the two
images, extending to $k^c$ by Witt's lemma. The scalar ambiguity in
alignment preserves each kernel. This proves the parametrization.

For $K\subseteq K'$, choose a basis of the image of $L/K$ adapted
to $K'/K$, and extend it to hyperbolic pairs in the complement.
Multiply the selected isotropic basis vectors by $z$, their partners
by $z^{-1}$ and leave all others fixed. The tensor has a limit at
$z=0$ with kernel $K'$. Conversely, on the fiber the projective
aligner $[H]$ from the fixed alphabet to the varying one is regular.
Indeed it is the unique projective solution of linear intertwining
equations of constant rank, locally given by minors. The condition
$F H K=0$ is closed and holds throughout the orbit indexed by $K$.
This proves necessity even for limits in which the Gram matrix varies.

\paragraph{Consequence.}
For the density witness above the first slice spans the first $b$
coordinates and all images lie there, so $r=b$. If $c\ge b+2$ and
$2$ is invertible, the stratum $s=1$ gives a projective space of
dimension $ab-b-1$ indexing distinct orbits with the same values of
\emph{every} polynomial invariant, since all specialize to the same
closed orbit.

\paragraph{Rational invariants.}
We give the separability detail since point separation alone does not
suffice in positive characteristic. At maximal Gram rank in $U$ let
$F+\epsilon V$ keep all traces fixed modulo $\epsilon^2$.
The trace-pairing argument works over the dual numbers. The conjugator
can be taken to reduce to the identity by choosing the first column
vector in the matrix-unit argument to lift the first standard vector
(apply the lifted first idempotent to it). The partial-trace words still
span the full second-factor algebra by an invertible minor. Factoring
the conjugator as before, scalar normalizations lifting $1$ exist since
$2$ is invertible. After subtracting the two factor orbit directions
we thus have $F^t V+V^tF=0$. For surjective $F$ this forces
$V|_{\ker F}=0$, hence $V=XF$ with $X$ skew. For injective $F$
with nondegenerate image, extend the map $Fu\mapsto Vu$ to a skew
operator by placing the negative transpose of the off-diagonal block
in the opposite block and zero on the complementary diagonal block.
Thus the differential kernel is precisely the orbit tangent space.

In particular a generic geometric fiber is reduced. Indeed its points
form one orbit, and at each point the tangent dimension equals the
dimension of the orbit since the stabilizer consists of scalar signs
on the two domain factors and the prescribed sign on the image, with
arbitrary orthogonal action on its nondegenerate complement. This
description also holds infinitesimally by the full-algebra commutant
argument, so the stabilizer is smooth. Equality of local and tangent
dimensions gives regularity. Put $E=k(F)$ and $B=k(\tau)$.
The ring $E\otimes_B E$ is reduced by localization and base change
of the geometrically reduced generic fiber. For any rational invariant
$f$, the difference $f\otimes1-1\otimes f$ vanishes at every
field-valued point after passage to an algebraic closure by the
single-orbit assertion (both evaluations are defined). It is therefore
zero. Expanding in a $B$-basis of $E$ containing $1$ gives $f\in B$.

\paragraph{A characteristic-two boundary.}
For $c\le n$ and $r=c$ the single-orbit conclusion still holds on
geometric points because both maps are surjective with kernel $L$.
For $c-n$ positive and even it can fail even with $D$ invertible.
Choose a nonalternating invertible $D$ on the dense open above.
Adjoin either a nondegenerate alternating complement or a standard
nonalternating complement of dimension $c-n$. Both ambient spaces
are isometric to the standard form: over $k$ one splits off normalized
lines, and a unit line plus an alternating hyperbolic plane has an
orthonormal basis $e+u,e+v,e+u+v$ for unit vector $e$ and hyperbolic
pair $u,v$. The two resulting embeddings have identical $D$ but
inequivalent orthogonal complements. No trace in the list detects
that distinction.
\section{A shorter exceptional tail and a spectral limit law}
\label{sec:dyadic}
We use the form counts and Gram comparison of \cite{Ganz},
equations (29)--(35), (39) and (54)--(56).
The estimates below are consequences of those inputs. All constants are absolute.
Let $A$ be either a uniform symmetric matrix over $\mathbb F_q$, a uniform
Hermitian matrix over $\mathbb F_{q^2}$, or $XX^*$ for a uniform $n\times m$
matrix $X$ over the corresponding field with $m\ge n$. Here $A$ has size $n$,
and star is transpose or conjugate transpose, respectively. All factors of
$\det(xI-A)$ are taken over $\mathbb F_q$, including in the Hermitian case.
For $2\le t\le n$ put
\[
 D_t=\max(256,\lceil2048\log_q t\rceil).
\]
A simple factor has multiplicity exactly one.

\begin{lemma}[Joint estimates with a short remainder]\label{lem:shortrest}
Outside congruence orbits of total probability $O(t^{-8})$, the following
holds conditionally on each orbit. For distinct monic irreducibles $h_i$ of
degrees $d_i\ge D_t$, $1\le i\le j\le t$, with $v=n-\sum_i d_i\ge 2D_t$,
\[
 \Pr[\text{all }h_i\text{ are simple factors}\mid\text{orbit}]
 =(1+O(t^{-100}))\prod_i q^{-d_i}.
\]
\end{lemma}
\begin{proof}
Both laws are uniform on each orbit for $A\mapsto LAL^*$ with $L$ invertible.
Retain the ordinary quotient types of \cite{Ganz} with radical dimension $u$
satisfying $u\le n/8$ and $q^{\alpha(u)}\le t^{16}$, where $\alpha(u)$ is
$u(u+1)/2$ for symmetric forms and $u^2$ for Hermitian forms.
The excluded mass bound follows from (54)--(56) there with $b=t$,
using (39) for the Gram law. In particular $u\le 16\log_q t\le D_t/128$.
The uniform form probability $p_n$ of a retained orbit is at least
a constant times $t^{-16}$.

For clarity we give the dependence on the remaining dimension in the
conditional count. The orthogonal decomposition count preceding (35) of
\cite{Ganz} has weights $q^{-d_i}$ or $(q^{d_i}-(-1)^{d_i})^{-1}$
in the symmetric or Hermitian case. The product of the weights differs
from $\prod_i q^{-d_i}$ by relative error $O(jq^{-D_t})$.
The ordinary ambient complement contributes a normalized isometry order
ratio $1+O(q^{-(v-1)/2})$ by (29). In odd characteristic the choices of
symmetric block types are averaged with weights $2^{-j}$. In each choice
the prescribed invertible blocks leave the entire radical on the complement.
Before excluding further occurrences of the $h_i$, the complementary
form probability divided by $p_n$ is $1+O(q^{-(v-u-1)/2})$ by (55).
Here the determinant fixes the required odd symmetric quotient type.
In even characteristic a prescribed symmetric block is nonalternating,
so the extra alternating quotient contributes $O(q^{-(v-u)})$ by (54).
Excluding further occurrences costs at most $O(jq^{-D_t}/p_n)$ by (31).
A possible alternating \emph{ambient} complement in even characteristic
contributes at most $O(q^{-v}/p_n)$ by (34) and its following bound.
These estimates use only the remaining dimension $v$, with no bound on
the fraction of degrees already prescribed. Since $q^{D_t}\ge t^{2048}$
they imply the claim.
\end{proof}

\begin{theorem}[Dyadic sieve]\label{thm:dyadic}
Set $L=\lfloor t/8192\rfloor$. Uniformly for the three laws above,
\[
 \Pr[\text{no simple irreducible factor of degree in }[D_t,L]]
 =O\big((1+\log_q t)/t\big).
\]
\end{theorem}
\begin{proof}
Work on a retained orbit, for $t$ sufficiently large. Write $D=D_t$.
Divide the degrees in $[D,L]$ into bands
$(2^{-i-1}L,2^{-i}L]$, $i\ge0$, using only nonempty intersections.
Let $Z_i$ count simple factors in band $i$ and put $k_i=4+2i$.
For nonnegative integers $z$, the even Bonferroni polynomial
\[
 B_i(z)=\sum_{j=0}^{k_i}(-1)^j\binom zj
\]
is nonnegative and majorizes $\mathbf 1_{z=0}$, since for $z>0$
it equals $\binom{z-1}{k_i}$. Every term of $\prod_i B_i(Z_i)$
after expansion into products of distinct indicators uses total degree at most
$L\sum_{i\ge0}2^{-i}(4+2i)=12L$. Thus Lemma~\ref{lem:shortrest} applies,
including to the largest such subsets.

Compare with independent indicators of means $p_h=q^{-\deg h}$ and
corresponding counts $Z'_i$. Write $\mu_i=\sum_{h\text{ in band }i}p_h$.
By the irreducible count in \cite{Ganz} before (37),
$\mu_i\le2$ and $\sum_i\mu_i=\log(L/D)+O(1)$.
The absolute sum of the independent expansion is bounded by
$\prod_h(1+p_h)\le\exp(\sum_i\mu_i)=O(t)$, so the comparison costs
$O(t^{-99})$ in expectation. In each band,
\[
 \mathbb E B_i(Z'_i)\le e^{-\mu_i}
       +\frac{\mu_i^{k_i+1}}{(k_i+1)!},
\]
since the excess on $z>0$ is at most $\binom z{k_i+1}$.
Multiplying uses independence only in the comparison model.
The product of relative corrections is bounded by
$\exp(\sum_{i\ge0}e^2 2^{k_i+1}/(k_i+1)!)=O(1)$.
Hence the upper bound is $O(D/L)$ on every retained orbit.
Adding the discarded mass and enlarging constants for bounded $t$
proves the theorem.
\end{proof}

\begin{corollary}\label{cor:dyadic}
Under the fixed-subspace estimates (16), (19), (26), (40), (43)--(46)
of \cite{Ganz}, the probability of failure of its two algebra tests
for $2\le a\le b\le c$ is $O((1+\log_q b)/b)$.
The same rate holds for the labeled grouping bound there.
\end{corollary}
\begin{proof}
Apply Theorem~\ref{thm:dyadic} at $t=b$ and $n=\min(c,ab)$ to the
smaller Gram. A simple factor in this interval transfers by (40).
For every eligible dimension $d$, the bound $d\le b/64$ required in
(26) holds. For sufficiently large $b$, (19) permits $r\ge2D_b-4$,
so $q^{-r/128}\le q^{-D_b/128}\le b^{-16}$.
Summing the fixed-subspace errors as in (45) adds at most
$O(b(b^{-16}+\sqrt b\,q^{-b/16}))$.
Equation (46) and (16) finish the two tests. The extra failure in the
grouping argument is exponentially small by (63) there.
\end{proof}

\subsection{Ranked factor degrees}
Let $P(A)$ be the decreasing sequence of irreducible degrees, repeated
according to multiplicity, divided by $n$ and padded by zeros.
Write $\mathrm{PD}(1)$ for the decreasing rearrangement of
$(U_i\prod_{j<i}(1-U_j))_{i\ge1}$ for independent uniform $U_i$ on $(0,1)$.
For background on the permutation comparison see \cite{ABT}.

\begin{theorem}\label{thm:pdgrams}
For each of the above laws there is a coupling of $P(A)$ with
$Y\sim\mathrm{PD}(1)$ satisfying
\[
 \mathbb E\|P(A)-Y\|_1
 =O\left(\frac{(1+\log n)(1+\log_q n)}{n}\right).
\]
\end{theorem}
\begin{proof}
Use $t=n$, $D=D_n$, and condition on a retained orbit. Sample factor
copies without replacement, with probabilities proportional to degree.
At remaining mass $r$ record the next degree $d$ only if the factor
is simple in the original polynomial, $d\ge D$ and $r-d\ge 2D$.
Otherwise stop. Compare with a discrete process choosing $d$ uniformly
from $1,\ldots,r$ and stopping at the same degree cutoffs.
For any admissible prefix $d_1,\ldots,d_j$, write $r_i=n-\sum_{k<i}d_k$.
Its probability in the matrix process is
\[
 \prod_{i=1}^j\frac{d_i}{r_i}
 \sum_{\substack{h_i\ \mathrm{distinct}\\ \deg h_i=d_i}}
 \Pr[\text{all }h_i\text{ simple}\mid\text{orbit}]
 = (1+O(n^{-99}))\prod_{i=1}^j r_i^{-1}.
\]
Indeed Lemma~\ref{lem:shortrest} applies and at each choice the number
of available irreducibles is $q^{d_i}/d_i$ up to relative error
$O(d_i q^{-d_i/2}+nd_i q^{-d_i})$ by the irreducible count and the
exclusion of at most $n$ prior choices.
Taking ratios for successive prefixes and summing over admissible next
degrees gives conditional total variation error $O(n^{-99})$, including
the stop symbol by subtraction. Maximal coupling at each step thus
matches the stopped sequences except with probability $O(n^{-98})$.

Continue the discrete process without cutoffs until exhaustion, retaining
the draw that triggered stopping. Its expected number of steps from $n$
is $H_n=\sum_{i=1}^n1/i$ by the recurrence
$H_r=1+r^{-1}\sum_{s=0}^{r-1}H_s$, $H_0=0$.
At any visited $r>0$ the conditional probability of a stopping degree
is at most $3D/r$. Thus the expected mass just before the first stop
is at most $3DH_n$ by summation over steps.
Complete the matrix sample conditionally on its recorded prefix.
Matched prefixes leave at most twice the remaining mass as unnormalized
$\ell^1$ error. Rearrangement in decreasing order can only reduce this
distance by the two-term exchange inequality.

Finally the unrestricted discrete process can be realized by choosing
$\lceil rU_i\rceil$ at each step. Compare the continuous process of total
mass $n$ using the same uniforms. The continuous remainder always
dominates the discrete remainder. If the gap before a step is $g$,
the new gap is $(1-U_i)g+e$ with rounding error $0\le e<1$, and
the absolute piece error is at most $U_i g+e$.
Summing this telescoping bound and adding the continuous tail at discrete
exhaustion costs at most twice the number of discrete steps.
Combining the couplings through their common discrete law, dividing by
$n$, and charging distance at most two on excluded orbits or mismatch
proves the assertion.
\end{proof}
\begin{thebibliography}{9}
\bibitem{ABT} R. Arratia, A. D. Barbour and S. Tavar\'e.
A tale of three couplings: Poisson--Dirichlet and GEM approximations
for random permutations. Combinatorics, Probability and Computing
15 (2006), 31--62.
\bibitem{CEMQ} J. Chizewer, S. Everett, D. Mithal and Y. Qiao.
Random tensor isomorphism under orthogonal and unitary actions.
\href{https://arxiv.org/abs/2603.27128}{arXiv:2603.27128} (2026).
\bibitem{Ganz} D. Ganz. Average-case tensor isomorphism over finite
fields under orthogonal and unitary actions.
\href{https://hexagonmath.org/2612.03146v1}{Hexagon 2612.03146v1} (2026).
\bibitem{Li} T. Li, Y. Li, Y. Qiao, D. Tao and Y. Wang.
On the average-case complexity landscape for Tensor-Isomorphism-complete
problems over finite fields.
\href{https://arxiv.org/abs/2604.00591v2}{arXiv:2604.00591v2} (2026).
\bibitem{Taylor} D. E. Taylor. The Geometry of the Classical Groups.
Sigma Series in Pure Mathematics 9, Heldermann, 1992.
\end{thebibliography}
\end{document}
```
