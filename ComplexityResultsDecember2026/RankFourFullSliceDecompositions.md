# Exact decomposition count for full-slice rank-four matrix pencils

**Status:** Informal, for review. This is a finite-geometry count for a rank-four tensor class; no novelty or general rank-four classification claim is made.

Let $T\in A\otimes B\otimes C$ over $k=\mathbb F_q$ have flattening ranks $(4,2,2)$, in some order. Count ordered, parameterized minimal tensor decompositions into four triples of nonzero vectors.

**Theorem.** The tensor rank of $T$ is four, and the number of ordered parameterized minimal decompositions is independent of $T$:
\[
D_4(q)=(q-1)^8q^3(q+1)^2(q^3+5q^2-q+1).
\]
It is computable in deterministic polynomial time in $\log q$. The theorem remains valid when the ambient factor dimensions exceed $(4,2,2)$.

**Proof.** In a minimal decomposition, the rank-one products of the other two modes are linearly independent for each mode; a dependence would eliminate one term. Therefore all factor vectors lie in their corresponding flattening images. We may restrict to $A=k^4$, $B=C=k^2$. Identify $V=B\otimes C$ with the four-dimensional space of $2\times2$ matrices. The first flattening image is all of $V$. Hence rank$(T)\ge4$; expanding $T$ in the four matrix-unit rank-one tensors gives rank$(T)\le4$.

In any four-term decomposition, the four rank-one matrices $R_i=b_i c_i^{\mathsf T}$ form a basis of $V$. Conversely, every ordered basis of $V$ made of nonzero rank-one matrices gives a unique list of nonzero first-mode coefficient vectors $a_i$ with $T=\sum_i a_i\otimes R_i$. Nonzero follows from first-flattening surjectivity. Projectivizing, rank-one matrices form the split smooth quadric $Q\cong\mathbb P^1(k)\times\mathbb P^1(k)$ in $\mathbb P(V)=\mathbb P^3(k)$, with $N=(q+1)^2$ rational points. For each ordered projective basis $(P_1,P_2,P_3,P_4)$ on $Q$, choosing actual nonzero $R_i$ and then splitting each into $b_i,c_i$ contributes $(q-1)^4(q-1)^4=(q-1)^8$ decompositions. It remains to count ordered projective bases.

The first three points must be distinct and noncollinear. The only lines contained in $Q$ are the $2(q+1)$ ruling lines, each with $q+1$ points. Thus the number of ordered noncollinear triples is
\[
T=N(N-1)(N-2)-2(q+1)^2q(q-1)
  =q^2(q+1)^2(q^2+4q+1).
\]
A triple spans a *smooth* plane section of $Q$ exactly when its three first coordinates in $\mathbb P^1$ are pairwise distinct and its three second coordinates are pairwise distinct. Indeed a tangent section is the union of a line from each ruling, and any noncollinear triple on it has two points on a ruling line; conversely a plane containing two points on a ruling line contains that whole line and is tangent. Therefore the smooth-triple count is
\[
T_s=[(q+1)q(q-1)]^2=q^2(q-1)^2(q+1)^2,
\]
and the tangent-triple count is $T_t=T-T_s=6q^3(q+1)^2$.

A smooth plane section has $q+1$ rational points, leaving $N-(q+1)=q(q+1)$ choices for a fourth point outside the plane. A tangent section has $2q+1$ rational points, leaving $N-(2q+1)=q^2$ choices. Consequently the number of ordered projective bases is
\[
T_s q(q+1)+T_tq^2
=q^3(q+1)^2(q^3+5q^2-q+1).
\]
Multiplying by $(q-1)^8$ proves the formula. ∎

**Check.** Over $\mathbb F_2$, the nine rank-one projective $2\times2$ matrices yield 1,944 ordered bases by exhaustive enumeration; the formula gives 1,944. This check is diagnostic only.

**Scope.** The theorem applies to the full-slice $(4,2,2)$ class. Rank-four tensors with smaller flattening image in every mode or with formats such as $(4,3,3)$ require further decomposition-locus analysis.
