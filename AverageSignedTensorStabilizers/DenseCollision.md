# A high-density square-root comparison for special-linear tensor isomorphism

Fix a finite field \(k=\mathbb F_q\). There is a family of source classes of density \(1-o(1)\) in the uniform distribution on \(k^{n\times n\times n}\) such that, for every source in the class and every target, special-linear tensor isomorphism is decidable with one same-field ordinary TI decision query and Las Vegas expected \(q^{n/2}\operatorname{poly}_q(n)\) additional work. The procedure can also return a special-linear transporter on positive instances in this class. This upgrades the density of the earlier square-root algorithm from a positive fraction to \(1-o(1)\). The expected-work guarantee is exponential in \(n\). [Earlier pointed records and square-root enumeration](https://github.com/Dugongue/MathProofs/blob/bba4cd5/AverageSpecialLinearTensorIso/Covariants.md) · [Random scalar stabilizers](https://github.com/Dugongue/MathProofs/blob/bba4cd5/LatticeProofTransfers/TensorStabilizers.md)

## 1. Marked candidates and their first moment

Write a tensor as a matrix pencil \(A:k^n\to M_n(k)\) and put \(N=n^2\). If \(A\) is injective and \(A(x)\) is invertible, the pointed space at \([x]\in\mathbb P(k^n)\) is \(S_x=A(x)^{-1}A(k^n)\). It contains \(I\) and is independent of the representative. Let \({\cal C}\) be the bank of projective matrix lines \([C]\) with squarefree characteristic polynomial and \(\operatorname{tr} C=\operatorname{tr}(C^2)=0\). Fix one representative per line for counting. These conditions are independent of the representative. Take \(n\ge 4\), so \(I,C\) are independent. Define \(Z_x(A)\) as the number of lines in \({\cal C}\) contained in \(S_x\cap S_x^\perp\), using the trace pairing \((U,V)\mapsto\operatorname{tr}(UV)\). If the pencil is noninjective or the anchor matrix is singular, set the count to zero.

The bank has size \(\Theta_q(q^N)\). For the lower bound, impose zero first two nonleading coefficients on the monic characteristic polynomial in odd characteristic and zero first coefficient in characteristic two. These are the trace conditions by the first two Newton identities and \(\operatorname{tr}(C^2)=(\operatorname{tr}C)^2\) in characteristic two. Write \(s=2\) or \(1\) for the number prescribed. For an irreducible of degree \(d\le(n-s)/2\), the fraction of these \(q^{n-s}\) polynomials divisible by its square is \(q^{-2d}\), by prescribing the first \(s\) coefficients of the quotient successively. The remaining degrees up to \(n/2\) have the crude bound \(q^{s-2d}\). Since there are at most \(q^d/d\) monic irreducibles of degree \(d\), the total nonsquarefree fraction is at most \(\sum_{d\ge 1}q^{-d}/d+o(1)\le\log 2+o(1)\). Each squarefree polynomial gives one similarity class, with a centralizer group of order at most \(q^n\), so contributes at least \(|\mathrm{GL}_n(k)|/q^n\) matrices. Dividing by \(q-1\) gives the lower bound.

Set \(p_n=|\mathrm{GL}_n(k)|/q^N=\prod_{j=1}^n(1-q^{-j})\). For a uniform pencil, fix \([x]\) and put its representative first in a coefficient-space basis. Conditional on its invertibility, its normalized slice is \(I\) and the other slices are independent uniform matrices. Conditioning further on independence gives a uniform \(n\)-space through \(I\), and costs a factor \(1-o(1)\) in probability. The probability such a space contains \(C\) and lies in \(C^\perp\) is
\[
  \frac{{N-3\brack n-2}_q}{{N-1\brack n-1}_q}=(1+o(1))q^{-N+2}.
\]
Here \({L\brack K}_q\) denotes the number of \(K\)-subspaces of an \(L\)-space. Its ratio to \(q^{K(L-K)}\) is bounded above and below by positive constants depending only on \(q\), and tends to \(\big(\prod_{j=1}^\infty(1-q^{-j})\big)^{-1}\) if both \(K\) and \(L-K\) tend to infinity. Thus
\[
 \mu_n:=\mathbb E Z_x=p_n|{\cal C}|q^{-N+2}(1+o(1))=\Theta_q(1).
\]

## 2. Two-anchor incidence

For two distinct lines \([x],[y]\), place their representatives first in the coefficient basis. Conditional on both slices being invertible, normalize by \(A(x)^{-1}\), obtaining \(I,R\) where \(R\) is uniform in \(\mathrm{GL}_n(k)\). The other matrices are still independent uniform draws. A scalar \(R\) forces the pencil to be noninjective, so contributes zero. Given any nonscalar \(R\), the probability the list remains independent is \(1-o(1)\), uniformly in \(R\), and conditional on this event its span \(S\) is a uniform \(n\)-space through \(I,R\).

For independent uniform candidate lines \([C],[D]\in{\cal C}\), the corresponding incidences are exactly
\[
I,R,C,RD\in S,\qquad S\subset C^\perp\cap(DR^{-1})^\perp .
\]
Indeed the normalized space at the second anchor is \(R^{-1}S\). The conditions on the four mandatory vectors reduce to four new equations
\[
\operatorname{tr}(CR)=\operatorname{tr}(CRD)=
\operatorname{tr}(D R^{-1})=\operatorname{tr}(D R^{-1}C)=0.
\]
The other equations are the trace conditions of the candidate bank.

For every fixed pair \(C,D\), the probability of these four new trace equations over uniform \(R\in\mathrm{GL}_n(k)\) is \(q^{-4}(1+o(1))\), uniformly. To see this, Fourier-expand the four indicators using a nontrivial additive character of \(k\). Each nontrivial term averages \(\psi(\operatorname{tr}(UR+VR^{-1}))\), with
\[
 U=(a I+bD)C,\qquad V=(cI+d C)D
\]
for a nonzero coefficient tuple \((a,b,c,d)\). If \((a,b)\ne(0,0)\), then \(U\) has rank at least \(n-2\) since each nonzero linear polynomial in a squarefree matrix has nullity at most one. Likewise for \(V\) if \((c,d)\ne(0,0)\). It suffices to bound the case of high-rank \(U\), because substitution \(R\mapsto R^{-1}\) interchanges the two matrices. Fix a nonzero vector \(u\) and average also over the right multiplication \(R\mapsto R(I+u\varphi)\) where \(\varphi(u)=0\). Its inverse factor is \(I-u\varphi\). Orthogonality of characters leaves a term only if
\[
URu-R^{-1}Vu\in ku.
\]
Write \(w=Ru\), a uniform nonzero vector. The event \(Uw\in ku\) has probability at most \(q^3/(q^n-1)\). On its complement, conditional on \(w\), the vector \(R Uw\) is uniform off \(kw\). The required condition says it lies in \(Vu+kw\), of size \(q\), and therefore has conditional probability at most \(q/(q^n-q)\). The absolute character average is their sum at most, proving the uniform trace estimate.

For nonscalar \(R\), let \(a=\dim\langle I,R,C,RD\rangle-2\) and \(b=\dim\langle C,D R^{-1}\rangle\). If the mandatory four vectors belong to both hyperplanes, then the probability of the incidence in a uniform \(S\) through \(I,R\) is
\[
\frac{{N-2-a-b\brack n-2-a}_q}{{N-2\brack n-2}_q}
=(1+o(1)) q^{-aN+(a-b)n+b(2+a)} .
\]
It is zero when containment of the mandatory vectors fails. The formula follows by taking the quotient of the common hyperplane intersection by the space of mandatory vectors. For \((a,b)=(2,2)\) it is \((1+o(1))q^{-2N+8}\).

All other values of \((a,b)\) contribute \(o(q^{-2N})\) to the joint incidence probability when averaged over \(R,C,D\). The following probability bounds are over independent candidate lines \(C,D\), for each fixed nonscalar \(R\). Each candidate pool has size \(\Theta_q(q^N)\).

| \((a,b)\) | Probability bound | Incidence bound once fixed |
|---|---:|---:|
| \((1,2)\) | \(O_q(q^{-N})\) | \(O_q(q^{-N-n})\) |
| \((0,2)\) | \(O_q(q^{-2N})\) | \(O_q(q^{-2n})\) |
| \((2,1)\) | \(O_q(q^{-N})\) | \(O_q(q^{-2N+n})\) |
| \((1,1)\) | \(O_q(q^{-N-n})\) | \(O_q(q^{-N})\) |
| \((0,1)\) | \(O_q(q^{-2N})\) | \(O_q(q^{-n})\) |

For \(a\le 1\), either \(C\in\langle I,R\rangle\) or \(RD\in\langle I,R,C\rangle\). For \(a=0\), both \(C,RD\) lie in \(\langle I,R\rangle\). These give the first two probability bounds. If \(b=1\), the line \([D]\) is forced to be \([CR]\), of probability at most \(1/|{\cal C}|\) conditional on \(C\). In the \(a=0\) case there is also the probability bound \(O_q(q^{-N})\) on \(C\) from its small span. In the \(a=1\) case, if \(C\notin\langle I,R\rangle\), then \(R C R\in\langle I,R,C\rangle\). For fixed \(c\in k\) the linear matrix map \(X\mapsto R X R-cX\) has rank at least \(n\). Choose a vector \(v\) with \(v,Rv\) independent, which exists for every nonscalar \(R\). Evaluation of the output at \(v\) is surjective because \(Xv\) and \(XRv\) can be specified independently. Consequently the preimage of \(\langle I,R\rangle\) has dimension at most \(N-n+2\); a union over \(c\in k\) gives probability \(O_q(q^{-n})\) on \(C\). This proves the table.

The scalar \(R\) case and all the deficient span cases have total pre-incidence probability \(o(1)\), so the generic probability of the four trace equations remains \(q^{-4}(1+o(1))\). It follows that
\[
\mathbb E[Z_x Z_y]=p_n^2 |{\cal C}|^2 q^{-2N+4}(1+o(1))=(1+o(1))\mu_n^2
\qquad([x]\ne[y]).
\]

For completeness, \(\mathbb E Z_x^2=O_q(1)\). The diagonal candidate terms contribute \(\mu_n\). For distinct candidate lines, the two normal equations are independent. If \(I,C,D\) are independent, the probability that a uniform space through \(I\) contains \(C,D\) and lies in their two hyperplanes is at most \(O_q(q^{-2N+6})\) by the same Gaussian-binomial count. There are \(O_q(q^{2N})\) candidate pairs. If \(I,C,D\) are dependent there are at most \(O_q(q^N)\) candidate pairs, each contributing at most \(O_q(q^{-N-n+4})\), since at most one extra vector is forced while two independent hyperplanes remain. These estimates are upper bounds regardless of the mandatory-vector tests.

Let \(M=(q^n-1)/(q-1)\) be the number of anchors. The variance of \(M^{-1}\sum_{[x]}Z_x\) is \(o(1)\), by the diagonal bound and the two-anchor estimate. Its mean is bounded below by a positive constant depending on \(q\). Hence with probability \(1-o(1)\) the mean candidate count across anchors is bounded below by such a constant.

## 3. An efficiently usable candidate

Take \(L=\lceil 4+2\log_q(n+1)\rceil\). At an invertible anchor with injective pencil, compute the trace hull \(H=S_x\cap S_x^\perp\) and allow it only if \(\dim H\le L\). For every candidate line \([C]\subset H\), visit all its nonzero representatives. Put \(E=k[C]\), \(F=E^\perp\), and \(K=S_x\cap F\). Allow it only if \(\dim K\le L\). Enumerate all \(X\in K\) and retain pairs \((C,X)\) that generate \(M_n(k)\) as a unital algebra. An anchor is acceptable if some pair is retained. These steps take \(\operatorname{poly}_q(n)\) time.

For a fixed candidate incidence in \(S_x\), uniformly over \(C\), the conditional probability that this candidate fails the caps or yields no retained pair is \(o(1)\). To prove this, squarefreeness makes the trace pairing nondegenerate on \(E\): over an algebraic closure it is the standard form on all diagonal matrices in an eigenbasis. Hence \(F\) is nondegenerate, with dimension \(N-n\). Generate \(S_x\) using \(I,C\) and \(n-2\) independent uniform draws \(Z_i=e_i+v_i\) from \((E\cap C^\perp)\oplus F\), conditioning on the full list being independent. That last event has probability \(1-o(1)\) uniformly, so it suffices to prove the tail and generation statements before this conditioning.

The projected span of \(I,C,e_i\) has dimension at most \(n-1\) because it lies in \(E\cap C^\perp\). The images of the \(e_i\) in its quotient by \(\langle I,C\rangle\) are independent uniform samples in dimension \(n-3\). The probability of a rank deficit at least \(L-1\) is \(q^{-\Omega(L^2)}\), by counting codimension-\(L-1\) subspaces and requiring all \(n-2\) vectors to land in one. This gives \(\dim K\le L\) with high probability after conditioning on independence. The projected span necessarily has a relation. Choose one nonzero relation among \(I,C,e_i\) before inspecting the \(v_i\). It has a nonzero coefficient on at least one \(e_i\), since \(I,C\) are independent. The corresponding matrix \(X\), formed with the same relation on \(I,C,Z_i\), is therefore uniform in \(F\).

In an eigenbasis of \(C\) over an algebraic closure, \(F\) is the full off-diagonal space. The matrices \(C,X\) generate \(M_n(k)\) whenever the directed graph of nonzero entries of \(X\) is strongly connected: diagonal projectors are polynomials in \(C\) over the closure, and the isolated matrix units along edges generate all matrix units by paths. The dimension of an algebra generated by finitely many matrices is invariant under scalar extension. A fixed set of \(a\) vertices with no outgoing edge gives \(a(n-a)\) independent linear vanishing conditions on the off-diagonal space over the closure, so its \(k\)-points have codimension at least that large. A union bound over \(1\le a<n\) gives probability at most \(\sum_a\binom na q^{-a(n-a)}=q^{-\Omega_q(n)}\) of failing this sufficient condition.

For the hull bound, condition on the \(e_i\). The Gram matrix of the \(v_i\) is near uniform in the symmetric matrix space in odd characteristic, or the alternating space in characteristic two. In characteristic two the trace form restricted to \(F\) is alternating because \(I\in E\) and \(\operatorname{tr}(V^2)=(\operatorname{tr}V)^2\). Write \(d=n-2\) and \(f=N-n\). In odd characteristic a nontrivial Fourier coefficient of the Gram distribution is the character average of a nonzero symmetric coefficient matrix against the Gram form. Diagonalize this coefficient matrix and the nondegenerate trace form to obtain a quadratic character sum of absolute value at most \(q^{-f/2}\), by the elementary nontrivial quadratic Gauss sum. In characteristic two split the alternating trace form on \(F\) into \(f/2\) hyperbolic planes. On each plane the character sum for a nonzero alternating coefficient matrix has absolute value at most \(q^{-1}\) by orthogonality for a nonzero bilinear pairing. Multiplying gives the same bound. The Cauchy–Schwarz Fourier bound on distance from uniform is at most \(q^{d(d+1)/4-f/2}/2=o(1)\).

The Gram matrix of the \(Z_i\) therefore has the same tail bounds up to \(o(1)\) as a uniform symmetric or alternating matrix plus the fixed Gram matrix of the \(e_i\). A prescribed \(r\)-dimensional radical subspace imposes at least \(rd-r(r+1)/2\) independent affine conditions in either model, as is seen by moving it to the first \(r\) coordinate lines. Counting these subspaces gives corank at least \(r\) probability at most \(O_q(q^{-r(r-1)/2})\). The full list Gram has corank at most two larger than that of the \(Z_i\) block, as its rank dominates the rank of the block. Taking \(r=L-2\) proves that \(\dim H\le L\) with high probability. All three estimates were uniform conditional on a fixed candidate incidence, and a union bound suffices for their joint success.

Let the bad count at each anchor be the number of its candidate lines failing these extra tests. Its expectation is \(o(1)\), uniformly in the anchor, because \(\mu_n=O_q(1)\) and the conditional bad probability is \(o(1)\). By Markov the mean bad count over anchors is \(o(1)\) in probability. Subtracting it from the concentrated total count of §2 shows that with probability \(1-o(1)\), usable candidates contribute a mean count bounded below by a positive constant. Each acceptable anchor has at most \(q^L\) candidate lines. Thus for a \(1-o(1)\) fraction of source pencils, at least \(n^{-O_q(1)}\) of all anchors are acceptable. Here the fraction counts projective anchors and does not require certifying the density of an individual input in polynomial time.

The same argument applies to any preassigned list of \(s(n)\to\infty\) distinct source anchors. The variance on that list is \(O_q(1/s(n))+o(1)\) by the uniform two-anchor estimate. The mean filtered loss is still \(o(1)\), so at least one anchor on the list is acceptable with probability \(1-o(1)\). A list of polynomial length therefore finds a usable source anchor in polynomial time. This assertion concerns source-anchor availability. The birthday algorithm below finds a shared record between the two inputs.

## 4. Exact comparison with one ordinary query

For each retained pair \((C,X)\), start with the identity and build an ordered basis of \(M_n(k)\) by retaining the first linearly independent words encountered by successive right multiplication by \(C\) and \(X\) in that order. Record the multiplication operators of \(C\) and \(X\) in that basis and the reduced row echelon coordinates of \(S_x\) in the same basis. Take the lexicographically least record over all retained pairs and store a witnessing basis. Conjugation permutes the retained pairs and preserves these records. Conversely, equality of records gives a linear bijection of the two matrix algebras preserving the identity and both right multiplication operators. By applying it to all words and using their span, it is an algebra isomorphism that takes one space to the other. Recover its conjugating matrix in polynomial time from the images of the elementary matrix units: choose a nonzero vector in the image of \(E_{11}\) and act on it by the images of \(E_{i1}\), obtaining the columns of a conjugator. This is the earlier pointed record construction with the enlarged hull and projection caps.

Under the ordinary tensor action, existence of a transporter matching \([x]\) to \([y]\) is equivalent to conjugacy of \(S_x,S_y\). Indeed an ordinary transporter of the pencils yields the conjugacy by division by the matched invertible slices. Conversely the conjugator and those invertible slices determine the two endpoint maps, and the label-space map is determined by the resulting identification of the two injective pencils. This also recovers the full transporter in polynomial time. Thus equal records yield a verified ordinary transporter.

Use one ordinary TI query on the raw pair and reject on a negative answer. On a positive answer, the source promise is the stated inverse-polynomial acceptable anchor fraction together with scalar stabilizer. By the random-stabilizer theorem this intersection still has density \(1-o(1)\). The unique projective transporter identifies the two acceptable sets and their records, and different acceptable anchors on one side have different records, since their identification would give a nonscalar self-transporter. Take the explicit lower bound \(\eta_0=n^{-3}\) on the acceptable fraction, valid for all sufficiently large \(n\) at each fixed \(q\) by \(q^L=O_q(n^2)\) and the positive lower bound on mean usable count. Independently sample \(s=\lceil 10\sqrt{M/\eta_0}\rceil\) uniform projective anchors on each side and sort the acceptable records. The count of accepted source occurrences is at least \(\eta_0 s/2\) with probability \(1-o(1)\), by binomial variance. The expected number of duplicate sample pairs is \(O(s^2/M)=O(1/\eta_0)\), so with probability \(1-o(1)\) the number of distinct accepted source labels is at least \(\eta_0 s/4\). The conditional probability of missing that many corresponding target labels is at most \(\exp(-\eta_0 s^2/(4M))\). Thus a batch finds a match with probability bounded below by an absolute positive constant. Repeat until a match. All recovered transporters can be checked on the raw tensors.

For a recovered transporter with determinant tuple \((d_1,d_2,d_3)\), all possible determinant tuples differ by \((a^n,b^n,(ab)^{-n})\), since the stabilizer consists of the product-one scalar triples. Test whether the desired correction exists by enumerating \(a,b\in k^\times\). The answer is exact whenever the source lies in the stated class, against every target. This completes the density upgrade for the square-root algorithm.
