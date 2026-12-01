# Recovering the determinant class from an orbitwise score

Fix \(k=\mathbb F_q\), write \(G=\mathrm{GL}_n(k)^3\), and let \(A\) be a cubic tensor whose ordinary stabilizer is the scalar subgroup \(Z=\{(aI,bI,(ab)^{-1}I)\}\). Put
\[
C=(k^\times)^3/\{(a^n,b^n,(ab)^{-n}):a,b\in k^\times\}.
\]
Use additive notation for \(C\) and write \(c(g)\) for the class of a determinant triple. Every ordinary transporter from \(A\) to \(B\) then has the same class \(\lambda\in C\). The special-linear verdict is yes exactly when \(\lambda=0\).

Let \(S(A,B)\in[0,1]\) be a polynomial-time scoring algorithm, with ordinary TI decision calls allowed. Include any internal randomness of \(S\) in expectations. Define the source profile
\[
p_A(c)=\mathbb E_{g\mid c(g)=c}\,[S(A,gA)]
\]
using the uniform distribution on the indicated fibre in \(G\). Suppose for some known \(\delta>0\),
\[
\min_{h\ne0}\max_{c\in C}|p_A(c+h)-p_A(c)|\ \ge\ \delta .
\]
Then for this source, there is a randomized reduction that recovers the whole determinant class against *every* ordinary isomorphic target with probability at least \(1-\epsilon\). It uses one initial ordinary TI test and \(O(|C|\delta^{-2}\log(|C|/\epsilon))\) evaluations of \(S\). The initial test rejects all ordinarily nonisomorphic targets. For an inverse-polynomial \(\delta\), this is a polynomial-time reduction since \(q\) is fixed. When \(|C|=1\), the ordinary test suffices.

## Sampling the two profiles

The group \(C\) and its fibres in \((k^\times)^3\) have constant size and can be enumerated from \(q\) and \(n\). Choose a determinant triple uniformly from the required coset. For each coordinate of that triple with specified determinant \(d\), obtain a uniform invertible matrix \(M\) by rejection from uniform square matrices. Then multiply on the left by \(\operatorname{diag}(d/\det M,1,\ldots,1)\). Every determinant-\(d\) matrix has exactly one preimage for each possible original determinant, so the result is uniform at the specified determinant. The three coordinates sampled independently give a genuinely uniform element of the chosen class fibre in \(G\). The acceptance probability for each invertibility sample is bounded below by \(\prod_{j\ge1}(1-2^{-j})>0\), uniformly in \(n,q\). Capping the attempts logarithmically in the number of draws and the reciprocal error budget gives worst-case polynomial time, with arbitrarily small additional failure probability.

Use independent such samples \(r\) of each class \(c\) to estimate \(p_A(c)\) from \(S(A,rA)\). Use independent fresh samples of the same known class to estimate \(p_A(c+\lambda)\) from \(S(A,rB)\). Indeed, if \(B=g_0A\), then right multiplication by \(g_0\) bijects the fibre of \(c\) with the fibre of \(c+\lambda\). The algorithm never needs to know \(g_0\). With the stated sample count, Hoeffding's inequality and a union bound put each empirical mean within \(\delta/8\) of its true value except with probability at most the prescribed error budget. For a candidate shift \(h\), compare the estimated target profile at \(c\) to the estimated calibration profile at \(c+h\), taking the maximum discrepancy over \(c\). On the good event, the true shift has discrepancy at most \(\delta/4\), and every other shift has discrepancy at least \(3\delta/4\). Returning the shift of least discrepancy gives \(\lambda\).

## What a binary signed classifier would suffice to provide

Take \(S\) to be the acceptance indicator of a candidate signed classifier. It suffices that the probability of its accepting the positive class exceed its probability of accepting *each* negative class by \(\delta\). Compare the two profiles at \(c=0\) for each nonzero shift. It also suffices that \(p_A(0)\ge1-\eta\) and the mean of \(p_A(c)\) over nonzero \(c\) is at most \(\eta<1/|C|\). In that case, each individual nonzero entry is at most \((|C|-1)\eta\), so the separation is at least \(1-|C|\eta\).

If \(|C|\) is prime, a positive-versus-random-negative gap \(p_A(0)-\operatorname{mean}_{c\ne0}p_A(c)\ge\gamma\) alone gives translation separation at least \(\gamma/(|C|-1)\). One negative class has value at least \(\gamma\) below the zero-class value. Each nonzero shift generates \(C\), so that class is reachable from zero in at most \(|C|-1\) shifts. The triangle inequality gives the bound. In particular, for odd \(n\) over \(\mathbb F_3\) there are just two classes and the gap transfers directly.

For a general composite class group, a positive-versus-random-negative gap can coexist with an indistinguishable class shift. For example, the profile equal to the indicator of a nontrivial proper subgroup has a positive gap and is invariant under all translations in that subgroup. The displayed translation-separation condition handles the full class group directly.

If such inverse-polynomial separation holds on a \(1-o(1)\) fraction of uniform sources, the calibration gives the requested average-case reduction with arbitrary targets. The scalar-stabilizer theorem supplies the unique-class premise on a \(1-q^{-n^2+O(n)}\) fraction. This argument proves the reduction from an orbitwise score with the stated separation; constructing that score from ordinary TI remains open here. [Scalar stabilizers](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/LatticeProofTransfers/TensorStabilizers.md)
