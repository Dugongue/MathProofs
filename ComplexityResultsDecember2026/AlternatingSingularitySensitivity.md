# Exact 1-sensitivity of binary alternating singularity at every even order

**Status.** Self-contained informal proof; no Lean kernel audit. The exact 1-certificate complexity remains separate.

Let \(f_n(A)=1\) iff an alternating \(n\times n\) matrix over \(\mathbb F_2\) is singular, with its \(\binom n2\) upper-triangular entries as input bits. For every even \(n\ge2\),
\[
s_1(f_n)=\left\lfloor\frac{n^2}{3}\right\rfloor.
\]
Here \(s_1\) is the maximum number of one-bit changes from a singular input that produce an invertible matrix.

If a singular alternating \(A\) has nullity at least four, a single edge flip, which has rank two, cannot make it invertible. If \(A\) has nullity two, let \(u,v\) be a kernel basis and label vertex \(i\) by \(\ell_i=(u_i,v_i)\in\mathbb F_2^2\). Flipping the edge \(ij\) makes \(A\) invertible exactly when \(\ell_i,\ell_j\) are linearly independent. For necessity, a nonzero kernel vector vanishing at coordinates \(i,j\) survives the flip. For sufficiency, when the restriction of the kernel to those coordinates is an isomorphism, split the space into the kernel and the coordinate-zero complement. The original alternating form is nondegenerate on the latter, while the flip supplies a nondegenerate two-dimensional alternating block on the kernel. Thus the perturbed form is nondegenerate.

Over \(\mathbb F_2\), the independent label pairs are precisely pairs from different nonzero label classes. If their sizes are \(a,b,c\), then the number of sensitive edges is \(ab+ac+bc\le\lfloor n^2/3\rfloor\). This is the balanced complete-tripartite bound; zero-labelled vertices only decrease the count.

For equality, choose \(n\) coordinate labels from the three nonzero elements of \(\mathbb F_2^2\) with class sizes differing by at most one. Let \(u,v\in\mathbb F_2^n\) be the two vectors whose coordinates are these labels. They are independent. Their span \(K\) has dimension two, and \(n-2\) is even. Extend \(u,v\) to a basis of \(\mathbb F_2^n\) and put a nondegenerate symplectic alternating form on the remaining \(n-2\) basis vectors, with \(K\) as radical. In the standard coordinate basis this is an alternating matrix \(A\) with kernel exactly \(K\). Its three nonzero label classes are balanced, so exactly \(\lfloor n^2/3\rfloor\) edge flips make it invertible.

The cycle-plus-antipode witness provides an explicit circulant equality case when \(12\mid n\); the basis-extension argument supplies equality cases at every even order.

## The 0-side and deterministic query depth

For every even \(n\ge2\), also
\[
s_0(f_n)=C_0(f_n)=D(f_n)=\binom n2.
\]
Let \(A=J+I\), the alternating matrix with every off-diagonal entry one. Over \(\mathbb F_2\), \(J^2=nJ=0\) because \(n\) is even, so \(A^2=I\) and \(A\) is invertible. Its Pfaffian is one. Deleting any two vertices leaves another complete off-diagonal-one alternating matrix of even order, also invertible with Pfaffian one (including the empty matrix). The Pfaffian expansion in a chosen edge variable therefore gives \(\operatorname{Pf}(A+E_{ij})=\operatorname{Pf}(A)+\operatorname{Pf}(A[V\setminus\{i,j\}])=1+1=0\). Every input bit is sensitive at this 0-input. Any 0-certificate at \(A\), and every decision tree on its path to \(A\), must query all \(\binom n2\) bits; querying them all supplies the matching upper bounds.
