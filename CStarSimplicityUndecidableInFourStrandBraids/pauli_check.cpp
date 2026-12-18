// Sanity check: Pauli triple A_i = sigma_x, sigma_y, sigma_z in the three-function Steinhaus Hanner inequality.
// LHS = E[(3+2|v|)^{p/2} + (3-2|v|)^{p/2}], RHS = 2 E|xi1+xi2+xi3|^p, phases on a Q x Q grid (xi1 = 1).
#include <cstdio>
#include <cmath>
#include <complex>
using namespace std;
int main() {
    const double PI = 3.14159265358979323846;
    int Q = 1000;
    double ps[] = {1.0, 1.1, 1.25, 4.0/3, 1.5, 1.75, 1.9, 1.99, 2.0, 2.01, 2.5, 3.0, 4.0, 6.0};
    for (double p : ps) {
        double L = 0, R = 0;
        for (int a = 0; a < Q; a++) for (int b = 0; b < Q; b++) {
            double t2 = 2*PI*(a+0.5)/Q, t3 = 2*PI*(b+0.5)/Q;
            // Im(conj xi_i xi_j) for (1,2),(1,3),(2,3)
            double s12 = sin(t2), s13 = sin(t3), s23 = sin(t3 - t2);
            double v = sqrt(s12*s12 + s13*s13 + s23*s23);
            L += pow(3 + 2*v, p/2) + pow(max(0.0, 3 - 2*v), p/2);
            complex<double> S = 1.0 + polar(1.0, t2) + polar(1.0, t3);
            R += 2*pow(abs(S), p);
        }
        printf("p=%.4f  LHS=%.8f  RHS=%.8f  LHS/RHS=%.8f\n", p, L/(Q*Q), R/(Q*Q), L/R);
    }
}
