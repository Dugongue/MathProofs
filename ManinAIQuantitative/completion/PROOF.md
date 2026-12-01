# Fixed-mask integer matrix completion at latent dimension three

Fix a computably enumerable complete set \(H\subseteq\mathbb N\). There exists one finite rectangular observation mask and a single family of target data \(P_k\), indexed by \(k\in\mathbb N\), with the following properties.

1. The mask and all target entries other than one are fixed. The exceptional target is \(k\), and every other target is \(0\) or \(1\). The observations include a leading \(3\times 3\) identity block.
2. The smallest rank of an integer completion is \(3\) for \(k\in H\) and \(4\) for \(k\notin H\).
3. Among integer factor pairs with latent dimension \(3\), the minimum unnormalized squared error on observed entries is \(0\) for \(k\in H\) and \(1\) for \(k\notin H\). There is an explicitly constructible integer factor pair missing at most one target, by one unit.
4. For every \(k\), there are explicitly constructible rational completions of rank \(3\) with all entries of common denominator dividing \(2\) and \(3\), respectively. Each has integer factors on one side of the factorization. For every \(m\ge 2\), the reduction of the data modulo \(m\) has a completion factoring with latent dimension \(3\).

Integer completion permits arbitrary integers at unobserved locations and unrestricted signs in the factors. The rank of an integer or rational matrix is its rank over \(\mathbb Q\). The modular statement uses matrix factorization over \(\mathbb Z/m\), equivalently the vanishing of all \(4\times 4\) minors in the presence of the identity block. The readout is the ordinary dot product of one row embedding and one column embedding, as in exact low-rank matrix factorization.

## Identity block and the arithmetic compiler

With the identity block in place, write a completion as

\[
\begin{pmatrix}I_3&B\\ A&D\end{pmatrix}.
\]

Over any commutative ring, each entry of \(D-AB\) is the determinant of the corresponding \(4\times4\) submatrix using the identity block. Conversely \(D=AB\) gives the factorization \(\binom{I_3}{A}(I_3\ B)\). The rank-three feasibility question therefore amounts to assigning row and column triples compatible with the specified dot products, with anchor triples \(e_1,e_2,e_3\) on both sides. A coordinate can be pinned to \(0\) or \(1\) by an anchor on the opposite side. All triples below designate distinct rows or columns unless expressly reused, so each observation specifies an entry only once.

For \(i=1,3\), introduce a column \(Q_i=e_i+e_2\) using coordinate pins. Introduce a row \(H_i\) whose second coordinate is \(1\) and whose coordinate outside \(\{i,2\}\) is \(0\), and prescribe \(H_i Q_i=0\). Then \(H_i=-e_i+e_2\). Next introduce a column \(N_i\) having zeros outside coordinate \(i\), and prescribe \(H_i N_i=1\). This forces \(N_i=-e_i\). Introduce a row \(L_i\) having zeros outside coordinate \(i\) and prescribe \(L_iN_i=1\), which forces \(L_i=-e_i\). These rows and columns pin coordinates \(1\) and \(3\) to \(-1\) on the opposite side using an observed \(1\).

Use those pins to form the four fixed columns

\[
K=(1,0,-1),\qquad J=(0,1,-1),\qquad U=(-1,1,1),\qquad O=(1,1,1).
\]

For each scalar wire \(a\), create a row \(R_a\) with middle coordinate \(1\) and prescribe \(R_a K=0\). Denote its common first and third coordinate by \(a\). Add columns \(C_a,D_a\), pin their first and third coordinates to \((1,0)\) and \((0,1)\), respectively, and prescribe \(R_a C_a=R_a D_a=0\). This gives

\[
R_a=(a,1,a),\qquad C_a=(1,-a,0),\qquad D_a=(0,-a,1).
\]

Finally, add a row \(A_a\) whose first and second coordinates are both \(1\) and prescribe \(A_aD_a=0\), so \(A_a=(1,1,a)\). A pin on the first coordinate of \(R_a\) fixes a scalar input to \(0\), \(1\), \(-1\), or the varying input \(k\). Use \(N_1\) and an observed \(1\) for the negative pin. Fixed integer constants can be computed from \(0,1,-1\) by addition and multiplication, so each requires only binary observations.

To impose \(x+y=z\) or \(xy=z\), use a fresh row \(G\) with middle coordinate \(1\) and prescribe \(GC_x=GD_z=0\). This forces \(G=(x,1,z)\). Introduce a fresh column \(E\) with third coordinate \(-1\). For addition pin its first coordinate to \(1\) and prescribe \(A_yE=1\), forcing \(E=(1,y,-1)\). For multiplication pin its second coordinate to \(0\) and prescribe \(A_yE=0\), forcing \(E=(y,0,-1)\). Prescribe \(GE=0\) in either case. These equations yield the intended gate identities over the base ring. Conversely their displayed coordinate expressions give factors for any assignment satisfying the gate identities. In particular, every arithmetic wire and every factor entry constructed so far is an integer polynomial in the unpinned inputs and \(k\).

## One selector on each side

By the Davis–Putnam–Robinson–Matiyasevich theorem, choose one integer polynomial \(f(k,\mathbf{x})\) such that \(k\in H\) exactly when \(f(k,\mathbf{x})=0\) has an integer solution. For example, convert a representation over nonnegative integer witnesses to one over unrestricted integer witnesses by substituting sums of four squares. Take a fixed arithmetic circuit for

\[
F=\bigl((1-s)f(k,\mathbf{x})\bigr)^2+s^2
\]

with \(s\) a fresh free input. Over the integers \(F=0\) forces \(s=0\) and \(f=0\). The assignment \(s=1\) gives \(F=1\) for every \(k\) and every \(\mathbf{x}\). Compile the circuit as above, pin \(k\) in exactly one observation, and introduce a separate scalar wire \(w\).

On the right, add a fixed row \(S\) with first and third coordinates \(-1\) and prescribe \(SO=1\), so \(S=(-1,3,-1)\). Introduce a column \(V=(q,v,-1)\), pinning only the third coordinate and prescribing \(SV=0\). This gives \(q=3v+1\). Introduce a column \(M=(q',0,-1)\) with its second and third coordinates pinned. Use a row \(B'=(1,0,b)\) with its first two coordinates pinned and prescribe \(B'V=B'M=0\), so \(b=q=q'\). Introduce \(G'=(F,1,w)\) via a middle-coordinate pin and the observations \(G'C_F=G'D_w=0\). Prescribe \(G'M=0\), giving \(w=qF\).

On the left, introduce a row \(R\) and prescribe \(RJ=0\) and \(RU=1\). Thus \(R=(p,u,u)\) with \(p=2u-1\). Introduce a column \(T\) with second coordinate \(1\) and third coordinate \(-1\), and prescribe \(A_wT=1\), so \(T=(w,1,-1)\). The last observed entry is \(RT=0\). Since \(RT=pw\), it requires

\[
(2u-1)(3v+1)F=0.
\]

All definitions before the last equation can be satisfied for arbitrary \(k,\mathbf{x},s,u,v\) by taking the indicated triples. Conversely, the observations force precisely those definitions and the last equation. The specified entries are all binary except the one for \(k\).

## Rank, loss and local witnesses

For integer factors both \(2u-1\) and \(3v+1\) are nonzero. The final observation then holds exactly when \(F=0\). The identity-block factorization proves the equivalence for unrestricted integer completions of rank at most \(3\), even if a candidate completion was not supplied as an integral product. The identity block simultaneously gives the rank lower bound \(3\).

Take \(\mathbf{x}=0\), \(s=1\), and \(u=v=0\). The product fits every observation except the last, where it predicts \(-1\) and the specified entry is \(0\). Adding \(1\) at that position is a rank-one update, so the exact integer completion has rank at most \(4\). If \(k\notin H\), the previous lower bound excludes rank \(3\), making rank \(4\) exact. Squared errors of an integer factor pair are nonnegative integers, so this same assignment proves the exact loss gap \(0\) versus \(1\). In particular the family with mean squared loss has a gap \(0\) versus the reciprocal of the number of observations.

For the first rational section keep \(\mathbf{x}=0\), \(s=1\), take \(u=1/2\), \(v=0\). Only the two copies of \(u\) in the row \(R\) are fractional in the factors. Every column factor is integral, so all completed entries have denominator dividing \(2\). For the second take \(u=0\) and \(v=-1/3\), again with \(\mathbf{x}=0\), \(s=1\). Here \(q=w=0\) and only the middle coordinate of \(V\) is fractional in the factors. Every row factor is integral, so the entire completion has denominator dividing \(3\). The identity block and the final zero observation hold in both sections. The two sections are computable from \(k\) via integer polynomials and these fixed fractions. Each denominator is attained in an unobserved position in the corresponding row or column against an anchor.

For an odd prime power divisor of \(m\), reduce the first factors using the inverse of \(2\). For the \(2\)-power divisor, reduce the second factors using the inverse of \(3\). Combine the corresponding entries of the factors using the Chinese remainder theorem. This supplies the stated modular completion, with the identity anchor excluding any smaller factor dimension. Thus even when the rational sections are supplied with the data, exact integral training at dimension \(3\) and distinguishing minimum integer completion rank \(3\) from \(4\) are computably enumerable complete decision problems for the yes cases.

## Sharp algorithmic approximation guarantees on this family

The optimal uniform additive squared-loss guarantee for a total algorithm returning an integer factor pair of dimension \(3\) is exactly \(1\). The displayed one-error factors attain it. A guarantee strictly below \(1\) would recover the exact optimum because each squared loss is an integer. The optimal guarantee for a total algorithm returning only a numerical estimate of the minimum is exactly \(1/2\). The constant estimate \(1/2\) attains it, and a smaller error allows thresholding the estimate at \(1/2\) to decide membership in \(H\). Both guarantees include algorithms given the two rational completions. For mean squared loss, divide both bounds by the number of observed entries.

The optimal uniform additive rank guarantee for a total algorithm returning an exact integer completion is exactly \(1\). The rank-one correction gives the upper bound, and a smaller guarantee would determine the minimum rank since ranks are integers. These comparisons use deterministic algorithms guaranteed to terminate on each member of the family.

There is also no total computable bound, as a function of \(k\), on the largest absolute entry needed for an exact integer factor pair on all feasible inputs. A bound would permit finite exhaustive search and decide membership in \(H\). The same argument works for a bound on the largest absolute completion entry, using the identity block to check the rank constraint.

## Sizes and replay

With \(n\) scalar wires including \(w\), \(g\) arithmetic gates, and \(c\) scalar-input pins, the construction above uses \(11+2n+g\) rows, \(14+2n+g\) columns, and \(66+11n+7g+c\) observed entries. The fixed cost is nine identity observations, twenty-four sign observations, twelve observations pinning \(K,J,U,O\), three for \(S\), and eighteen for the selectors and the final observation. A scalar wire costs eleven observations and a gate costs seven. The universal mask size depends on the fixed arithmetic circuit chosen for \(f\).

The accompanying finite replay uses the example \(f(k,x)=x^2-k\), with \(n=15\), \(g=9\), and \(c=3\). Its mask has \(50\) rows, \(53\) columns and \(297\) observations. It checks the rank-three integer witness at \(k=9\), the rank-four completion and unit-loss factorization at \(k=2\), both rational sections, and modular witnesses for a selection of prime powers and composite moduli. The arithmetic argument \(x^2=2\) has no integer solution certifies the example's lower bound. The finite checks illustrate the construction and supplement the general proof above.

The accompanying `ArithmeticAudit.lean` kernel-checks the wire recovery, both arithmetic gates, the selector readout, and the exact integral zero test. Lean 4.33.0 reports `propext`, `Quot.sound`, and `Classical.choice` across these five declarations. The matrix-size count, rank and approximation reductions, and passage from DPRM use the written proof.

## Relation to prior work

Shitov's Theorem 7 already gives polynomial-time equivalence of rank-three completion and polynomial solvability over commutative ring extensions. The rank-three threshold alone is therefore established prior work. The results here combine one fixed mask, a single varying target, an exact rank and squared-loss gap, and supplied rational sections with coprime denominators. The two selector variables adapt the Manin project's coprime-denominator masking argument. Keeping them on opposite factor sides also bounds the denominators of the completed matrix entries themselves. The project's rank-two geometric universality results over characteristic-zero fields use inverse coordinates to copy nonzero scalars and do not give this integral result. Publication priority for the combined restriction remains provisional. [Shitov, How Hard Is the Tensor Rank?](https://arxiv.org/abs/1611.01559) · [Manin extensions](https://github.com/Dugongue/MathProofs/blob/445a836/PortfolioTop30/ManinExtensions.md) · [Rank-two geometric universality](https://github.com/Dugongue/MathProofs/tree/main/RankTwoGeometricUniversality)

The Davis–Putnam–Robinson–Matiyasevich theorem is the arithmetic input for the fixed undecidable family. The written reduction applies to any choice of universal polynomial. Verification comprises the written proof and the finite replay. [Davis, Hilbert's Tenth Problem Is Unsolvable](https://doi.org/10.1080/00029890.1973.11993265) · [Jones, Universal Diophantine Equation](https://doi.org/10.2307/2273588)
