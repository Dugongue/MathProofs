// Sanity check (not a proof): many-function Steinhaus Hanner inequality in Schatten classes.
// Tests  E_xi || sum_i xi_i A_i ||_p^p  >=  E_xi | sum_i xi_i ||A_i||_p |^p   for 1<=p<=2
// on random complex d x d matrices, with random search plus hill climbing for the minimum ratio.
// Build: g++ -O2 -std=c++17 schatten_hanner.cpp -o schatten_hanner
#include <cstdio>
#include <cmath>
#include <complex>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;
typedef complex<double> cd;
typedef vector<cd> Mat; // row-major d x d

static int D = 2;

// eigenvalues of real symmetric matrix (n x n) by cyclic Jacobi
static void jacobi(vector<double>& a, int n, vector<double>& ev) {
    for (int sweep = 0; sweep < 60; sweep++) {
        double off = 0;
        for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) off += a[i*n+j]*a[i*n+j];
        if (off < 1e-26) break;
        for (int p = 0; p < n; p++) for (int q = p + 1; q < n; q++) {
            double apq = a[p*n+q];
            if (fabs(apq) < 1e-300) continue;
            double theta = (a[q*n+q] - a[p*n+p]) / (2*apq);
            double t = (theta >= 0 ? 1 : -1) / (fabs(theta) + sqrt(theta*theta + 1));
            double c = 1/sqrt(t*t+1), s = t*c;
            for (int k = 0; k < n; k++) {
                double akp = a[k*n+p], akq = a[k*n+q];
                a[k*n+p] = c*akp - s*akq; a[k*n+q] = s*akp + c*akq;
            }
            for (int k = 0; k < n; k++) {
                double apk = a[p*n+k], aqk = a[q*n+k];
                a[p*n+k] = c*apk - s*aqk; a[q*n+k] = s*apk + c*aqk;
            }
        }
    }
    ev.resize(n);
    for (int i = 0; i < n; i++) ev[i] = a[i*n+i];
}

// ||X||_p^p
static double schatten(const Mat& X, double p) {
    int d = D;
    // H = X^* X, Hermitian
    vector<cd> H(d*d);
    for (int i = 0; i < d; i++) for (int j = 0; j < d; j++) {
        cd s = 0;
        for (int k = 0; k < d; k++) s += conj(X[k*d+i]) * X[k*d+j];
        H[i*d+j] = s;
    }
    int n = 2*d;
    vector<double> R(n*n);
    for (int i = 0; i < d; i++) for (int j = 0; j < d; j++) {
        double re = H[i*d+j].real(), im = H[i*d+j].imag();
        R[i*n+j] = re; R[(i+d)*n+(j+d)] = re;
        R[i*n+(j+d)] = -im; R[(i+d)*n+j] = im;
    }
    vector<double> ev; jacobi(R, n, ev);
    double s = 0;
    for (double e : ev) s += pow(max(e, 0.0), p/2);
    return s/2; // each eigenvalue doubled
}

static int NF = 2, Q = 64;

static double ratio(const vector<Mat>& A, double p) {
    int d = D;
    vector<double> nrm(NF);
    for (int i = 0; i < NF; i++) nrm[i] = pow(schatten(A[i], p), 1/p);
    double lhs = 0, rhs = 0; int cnt = 0;
    // xi_1 = 1 w.l.o.g.; average over remaining phases on a grid
    vector<int> idx(NF-1, 0);
    while (true) {
        Mat X(d*d, 0); cd z = nrm[0];
        for (int k = 0; k < d*d; k++) X[k] = A[0][k];
        for (int i = 1; i < NF; i++) {
            cd ph = polar(1.0, 2*3.14159265358979323846*(idx[i-1]+0.5)/Q);
            for (int k = 0; k < d*d; k++) X[k] += ph*A[i][k];
            z += ph*nrm[i];
        }
        lhs += schatten(X, p); rhs += pow(abs(z), p); cnt++;
        int j = 0;
        while (j < NF-1 && ++idx[j] == Q) { idx[j] = 0; j++; }
        if (j == NF-1) break;
    }
    return lhs/rhs;
}

int main() {
    mt19937_64 rng(777);
    normal_distribution<double> g(0, 1);
    D = 2; NF = 3;
    double ps[] = {1.0, 1.5, 1.9, 3.0};
    for (int diag = 0; diag < 2; diag++)
    for (double p : ps) {
        double best = (p <= 2 ? 1e9 : -1e9); vector<Mat> bestA;
        for (int trial = 0; trial < 6; trial++) {
            vector<Mat> A(NF, Mat(D*D));
            auto mask = [&](vector<Mat>& M) { if (diag) for (auto& X : M) { X[1] = 0; X[2] = 0; } };
            for (auto& M : A) for (auto& x : M) x = cd(g(rng), g(rng));
            mask(A);
            Q = 24;
            double r = ratio(A, p), step = 0.3;
            for (int it = 0; it < 40; it++) {
                vector<Mat> B = A;
                for (auto& M : B) for (auto& x : M) x += step*cd(g(rng), g(rng));
                mask(B);
                double r2 = ratio(B, p);
                bool better = (p <= 2) ? (r2 < r) : (r2 > r);
                if (better) { A = B; r = r2; } else step *= 0.97;
            }
            if ((p <= 2 && r < best) || (p > 2 && r > best)) { best = r; bestA = A; }
        }
        Q = 24; double r24 = ratio(bestA, p);
        Q = 200; double r200 = ratio(bestA, p);
        printf("%s p=%.3f  ratio Q=24: %.6f   Q=200: %.6f\n", diag ? "diagonal" : "general ", p, r24, r200);
        fflush(stdout);
    }
    return 0;
}
