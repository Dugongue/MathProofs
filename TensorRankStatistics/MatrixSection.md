# Finding a hidden matrix section using orbit spans

Let $G\le\mathrm{GL}(X)$ be the projection of the automorphism group of a trilinear form to one mode over $k=\mathbb F_q$. Suppose $G$ preserves a flag $F\subseteq E\subseteq X$, with
$$
            \dim F+\operatorname{codim}_X E=d.
$$
In some coordinates on $E/F=\mathrm{Mat}_{m\times b}(k)$, assume the induced group satisfies
$$
    \{u\mapsto A u:A\in\mathrm{SL}_m(k)\}
        \le G_{E/F}\le
    \{u\mapsto A u B:A\in\mathrm{GL}_m(k),\ B\in\mathrm{GL}_b(k)\}.
    \tag{1}
$$
Assume $m>3b+d$.

**Theorem.** The deterministic reduction of [A hidden matrix quotient with arbitrary lifts](MatrixQuotient.md) extends to this setting, with the same bound $q^{O(b+d)}\operatorname{poly}(L)$ on nonoracle work and query count. It recovers one transporter for every attainable determinant triple using ordinary three-tensor isomorphism decision. Neither the flag nor any of the parameters or coordinates are given. It is exact on arbitrary inputs.

The point is that a sufficiently large orbit supplies the span of every translate of the hidden matrix space. This determines intrinsic subspaces even when the original flag is nonunique.

## Two splittings

Apply the splitting argument of the quotient paper to the action on $E$ with invariant subspace $F$. It yields $E=Y\oplus F$ such that the split left special linear subgroup on $Y$ is present in the restriction to $E$. In particular the subgroup of $G$ preserving $Y$ induces at least the left special linear group there.

Now pass to its contragredient action on $X^*$, with invariant subspace $Y^\perp$ of dimension $d$. The quotient $Y^*$ again carries the left special linear group, since inverse transpose sends this group onto itself. A second application of the same splitting yields, upon dualizing back,
$$
                X=Y\oplus U
$$
with the full left special linear group acting on $Y$ and fixing $U$ pointwise. Necessarily $F\subseteq U$. For a vector of $F$, the differences under this subgroup lie in $F\cap Y=0$, so its $Y$-component is fixed and therefore zero.

## Orbit spans

Only the existence of the split left subgroup on $Y$ with complement $U$ is needed in this step. Use the trace list $\mathcal L$ in $X$ with error $\epsilon=q^{-10(b+d)}/16$ on affine subspaces. For each list vector $x$ identify all entries in $Gx$ by marked comparisons. Keep the orbit if the fraction of entries in it exceeds $q^{-d}/2$. For each retained orbit take the span of its list entries, and select one of smallest dimension. Repeat using the dual list on $X^*$.

To justify the test, call a vector full if its component in $Y$ has rank $b$. In the list or under uniform sampling, the fraction of nonfull vectors is at most
$$
              \frac{q^b-1}{q-1}(q^{-m}+\epsilon)<q^{-d}/4
$$
by a union bound on kernel lines. The estimate holds after any invertible linear change of coordinates. Every orbit containing a full vector $y+u$ with $u\in U$ contains
$$
           \{y'+u:y'\in Y,\ \operatorname{rank}(y')=b\}
$$
by the split subgroup. This set and every translate by $g\in G$ have list fraction at least $q^{-d}-\epsilon-q^{-d}/4$. Their affine spans on the list are $Y+u$ and $g(Y+u)$, respectively, since an affine hyperplane therein has fraction at most $q^{-d-1}+\epsilon$. Hence the orbit test is equivalent both to containing a full vector and to exceeding the same fraction under the uniform distribution.

In particular the computed span of any retained orbit contains
$$
                         E_0=\sum_{g\in G}gY .
$$
The orbit of any full vector in $Y$ attains this span and occurs on the list by the same argument with $u=0$. Thus the algorithm returns $E_0$. The dual computation similarly yields the annihilator of
$$
                         R_0=\bigcap_{g\in G} gU .
$$
Both subspaces are intrinsic for this trial. Indeed $E_0$ is the least span of a full orbit in the sense of the uniform size threshold above, which is invariant under any transporter. The same applies to the dual.

Under the original assumption, $Y\subseteq E_0\subseteq E$ and $F\subseteq R_0\subseteq U$. Therefore with $F_0=E_0\cap R_0$ the natural map
$$
                          E_0/F_0\longrightarrow E/F
$$
is a $G$-equivariant isomorphism. Indeed its kernel is zero because $E\cap U=F$, and $Y$ maps onto $E/F$.

## Trials and certificates

Try mode and sizes as in the quotient algorithm. Compute the candidate flags $F_0\subseteq E_0$ at both ends by the orbit procedure, rejecting absent candidates or dimensions inconsistent with the trial. Using self-comparisons preserving these flags, run [matrix coordinate recovery](MatrixLinear.md) on $E_0/F_0$. All vectors and maps required in that procedure are available by subquotient marks.

With these coordinates carry out both splitting computations on the candidate flag. For the first, work in the projected restriction to $E_0$ of the subgroup preserving the flag. For the second require preservation of the flag and of the first computed complement $Y\subseteq E_0$, and use dual marks. The affine computations of the quotient paper use only the availability of the indicated left special linear subgroup on the corresponding quotient and the size bound on the invariant kernel. In both computations one can restrict the quotient action to the individual elementary matrices being tested.

Reject failures and explicitly verify, by prescribing full first matrices, that the final split left special linear generators belong to the projected automorphism group. This certifies the entire orbit argument even in an early trial for which the original assumption is unknown. In particular all transporters respect the computed flags. Check the upper inclusion on the source subquotient by the rank-one to rank-two tests of the matrix algorithm. Seek a flag-preserving comparison with the normalized left factor and variable right factor. Reject if none succeeds. A successful comparison and the certified source properties imply that all comparisons act by products on the subquotient. The split target group suffices for determinant-preserving normalization.

For each feasible normalization complete the right factor and the basis images on $F_0$, then specify the lifts of the prescribed subquotient images inside $E_0$. For the remaining basis vectors first pin images modulo $E_0$, then refine them along a matched complete flag in $E_0/F_0$ and lift through $F_0$. Since $\dim F_0+\operatorname{codim} E_0=d$, each step needs at most $q^{b+d}$ choices. The same chain for self-comparisons with identity left factor and the fixed-matrix lifts of [the special linear block algorithm](../TensorQuotientSearch/HiddenBlock.md) give the determinant image and witnesses as before.

Keep the same bounded searches and unnormalized fallback as in the quotient theorem. The orbit-span tests use polynomially many comparisons in the list length. They and the other steps fit the asserted bound. $\square$
