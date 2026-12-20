# Scheme-theoretic linear sections of the smoothable locus

Work over $\mathbb C$. Let $\mathcal S_L$ be the reduced closure of the orbit of the length-$L$ split multiplication table, in the affine space of all bilinear products. For every ideal $I=(f_1,\ldots,f_r)$ in $R=\mathbb C[t_1,\ldots,t_m]$ there is an affine-linear embedding $\mu$ into that space, entirely consisting of associative commutative local products with radical cube zero, such that

$$
\big(F(\mu(t)):F\in I(\mathcal S_L)\big)=I .
$$

No radical is taken on the left. Size is polynomial for polynomial-size algebraic branching programs, including dense input. For arbitrary arithmetic circuits this also gives the abstract scheme by adjoining gate variables and the gate equations.

## The parameter system

Use acyclic linear recurrences in homogeneous unknowns $x_0,x_1,\ldots,x_b$. For each branching program let the source value be $x_0$ and each subsequent value be the sum of earlier values multiplied by affine-linear edge labels in $t$. Require the terminal values to be zero. Add dummy recurrences $y_j=t_j x_0$ to retain every parameter independently. Multiply every linear equation by every homogeneous coordinate to obtain quadrics with affine-linear coefficients. On each projective chart these impose precisely the linear equations. The recurrences force $x_0\ne0$ at every projective point. In its unit chart they eliminate all unknowns, leaving exactly $I$. Thus the projective solution scheme is $\operatorname{Spec}(R/I)$ with its given morphism to parameter space.

Apply [the pencil](Pencil.md). Its coefficient map is affine-linear and injective so this is an affine embedding. Write $J$ for the ideal pulled back from $\mathcal S_L$.

## Inclusion in the prescribed ideal

Use independent coefficients for every quadric on the chart $x_0=1$. The incidence of coefficients and a solution there is an affine space, because the coefficient of $x_0^2$ in each equation can be eliminated. Every smoothability equation evaluated on the pencil vanishes identically on this incidence by the positive direction of [Descent](Descent.md) and reducedness of the incidence. Substitute the parameter coefficients and the solution over $R/I$ to get $J\subset I$. This step works with nilpotent parameters.

## Local extraction on the ambient space

Fix a closed point in the prescribed scheme. We describe holomorphic functions on an ambient neighborhood of its table which vanish on $\mathcal S_L$. The extension off that locus matters for ideal equality.

First project the product to the final graded piece on pairs of vectors of the fixed first graded piece, using the nearby unit in place of the original scalar basis vector. More explicitly, obtain a candidate unit by inverting left multiplication by the old unit on the old unit. Keep the other basis vectors fixed and read the last coordinates in this new basis. On split associative products this is the actual unit, and the chosen affine and quadratic monomials remain a basis locally. Thus these forms come from configurations by [Configurations](Configurations.md). On the pencil the operation is exactly the original form list. If necessary symmetrize and identify the leading metric by a local square root.

The formulas of [Recovery](Recovery.md) give holomorphic candidate extension matrices locally. To specify them even where equations fail, select independent commutator columns, a left inverse by a fixed minor, and express the bivectors in those coordinates by that left inverse on both indices. Use the normalized inhomogeneous subsystems of the metric and intertwiner equations with invertible minors and the square root branch at the prescribed value. Use the full-column minors for the remaining systems. All choices work on a neighborhood by openness. On sufficiently general split tables these operations give a simultaneous conjugate of the diagonal extension, since all relations hold, the affine weights can have nonzero first entries, and the commutator rank is bounded above by the selected rank. Such tables are dense near the point by the configuration argument, or by varying the independent affine generators and output coordinates on a split table. On the entire nearby pencil the formulas give its specified extension exactly, using the fixed auxiliary normalization of $G$ and the continuous sign of $B$.

Take the spectral projector separating the $n$-space by the first operator, projecting its image to the fixed limiting $n$-space. In arbitrary nearby data compress the remaining operators by this projector. On the pencil this returns the corner tuple. On the general split tables it gives simultaneously diagonalizable matrices. Together with the identity they remain independent. This constructs a holomorphic map to $n$-dimensional matrix spaces with the asserted two properties.

## The final point

At our fixed parameter the rank-one section of this matrix space consists of precisely $n$ reduced points. The $n-1$ known points were checked in the pencil proof. The last is the single reduced solution in the fibre of the recurrence system. The argument with a middle pivot in [Descent](Descent.md) removes the identity direction scheme-theoretically.

Near each point use a projective chart in the moving span. Choose $n-1$ minor equations independent in the chart coordinates at that point, possible because its projective tangent is zero. The analytic implicit function theorem gives one candidate point there as a holomorphic function of the ambient table. The remaining minors at this candidate generate the local equations for the existence of the point, since the chosen equations eliminate the chart coordinates. There are no other points outside these disjoint neighborhoods for sufficiently small changes, by projective compactness.

For general nearby split tables the extracted diagonal space has $n$ distinct rank-one points. Each neighborhood therefore supplies one, and all residual equations at the last candidate vanish. By continuity they vanish on the local smoothable locus. The analytic Nullstellensatz puts them in the analytic extension of its defining ideal, since a reduced complex algebraic variety has reduced analytification. On pulling back to the pencil their ideal is exactly the analytic extension of $I$ by the scheme calculation of the pencil and elimination of the recurrences. Thus locally $I\subset J$ after analytification. The algebraic and analytic local rings have the same completion and completion of a Noetherian local ring is faithfully flat, giving the inclusion algebraically. Away from the prescribed scheme $J$ is locally the unit ideal by the negative direction of the pencil theorem. Equality at every closed point proves the assertion.

## A line of exponential contact

There is a smaller special construction. Use homogeneous variables $x_0,\ldots,x_k$ and impose

$$
(x_i-x_0)(x_i+x_0)=0\quad(1\le i\le k),\qquad
x_0\left(\sum_{i=1}^k 2^{i-1}x_i-tx_0\right)=0.
$$

There is no point at $x_0=0$. The $2^k$ possible signed sums are distinct, so any polynomial separating a negative table on this line from the smoothable locus has degree at least $2^k$. For a nonreduced variant instead use $x_1=t x_0$ multiplied by each coordinate, $x_{i+1}x_0=x_i^2$ for $1\le i<k$, and $x_k^2=0$. At infinity the square equations successively kill $x_k,\ldots,x_1$. In the affine chart the scheme is $t^{2^k}=0$. The same incidence and extraction proof gives exactly this ideal on the line.

In both examples one may omit the repeated labels and difference checks whenever a matrix coordinate enters at most a fixed small number of equations. For the first example replace the equal-square conditions by the adjacent chain $x_i^2=x_{i-1}^2$. Now each coordinate affects at most three checks, also in the second example by inspection. Use one label per symmetric coordinate with its full check column, and a separate hyperbolic pair for each supported entry, including entries that can specialize to zero. The frame proof is unchanged. For the inclusion via universal incidence in the second example, keep the sparse supports and add a free $x_0^2$ coefficient to each equation. If this overloads the first column, use one label per supported entry joined by the same difference checks as in the pencil, and a single label for any empty column. There are still only $O(k^2)$ labels. This gives $n=O(k^2)$ and $L=O(k^4)$, so the degree and contact bounds are $2^{\Omega(L^{1/4})}$.