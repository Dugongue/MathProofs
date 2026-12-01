#include <algorithm>
#include <iostream>
#include <random>
#include <tuple>
#include <vector>

using Mat = std::vector<std::vector<int>>;
using Term = std::tuple<int, int, int>;

int residue(long long x, int p) {
    x %= p;
    return x < 0 ? x + p : x;
}

int inverse(int x, int p) {
    int a = 1;
    for (int e = p - 2; e; e /= 2, x = x * x % p)
        if (e % 2) a = a * x % p;
    return a;
}

int eliminate(Mat& matrix, int columns, int p) {
    const int height = matrix.size();
    const int width = matrix[0].size();
    int row = 0;
    for (int j = 0; j < columns; ++j) {
        int i = row;
        while (i < height && matrix[i][j] == 0) ++i;
        if (i == height) continue;
        std::swap(matrix[i], matrix[row]);
        int v = inverse(matrix[row][j], p);
        for (int c = j; c < width; ++c) matrix[row][c] = (matrix[row][c] * v) % p;
        for (i = 0; i < height; ++i) {
            if (i == row || !matrix[i][j]) continue;
            int a = matrix[i][j];
            for (int c = j; c < width; ++c)
                matrix[i][c] = residue(matrix[i][c] - a * matrix[row][c], p);
        }
        ++row;
    }
    return row;
}

void check(int n, int p) {
    int k = n / 2;
    std::vector<int> domain, range_at(1 << n, -1);
    int current = 0;
    for (int mask = 0; mask < (1 << n); ++mask) {
        if (__builtin_popcount((unsigned)mask) == k) domain.push_back(mask);
        if (__builtin_popcount((unsigned)mask) == k + 1) range_at[mask] = current++;
    }
    int dim = (int)domain.size() * n;
    int variables = n * n * n;
    std::vector<std::vector<Term>> supports(variables);
    for (int i = 0; i < n; ++i) {
        for (int b = 0; b < n; ++b) for (int c = 0; c < n; ++c) {
            for (int d = 0; d < (int)domain.size(); ++d) {
                int mask = domain[d];
                if ((mask >> i) & 1) continue;
                int sign = (__builtin_popcount((unsigned)(mask & ((1 << i) - 1))) % 2) ? -1 : 1;
                int r = range_at[mask | (1 << i)] * n + c;
                supports[(i*n+b)*n+c].emplace_back(r, d*n+b, sign);
            }
        }
    }
    std::mt19937 gen(189379 + n*50 + p);
    for (int trial = 0; trial < 3; ++trial) {
        Mat augmented(dim, std::vector<int>(2 * dim));
        for (auto const& support : supports) {
            int entry = gen() % p;
            for (auto [r,c,s] : support)
                augmented[r][c] = residue(augmented[r][c] + entry*s, p);
        }
        for (int r = 0; r < dim; ++r) augmented[r][dim+r] = 1;
        if (eliminate(augmented, dim, p) < dim) continue;
        Mat hessian(variables, std::vector<int>(variables));
        for (int a = 0; a < variables; ++a) {
            for (int b = 0; b <= a; ++b) {
                long long entry = 0;
                for (auto [r,c,s] : supports[a])
                    for (auto [u,v,t] : supports[b])
                        entry -= s*t*augmented[c][dim+u]*augmented[v][dim+r];
                hessian[a][b] = hessian[b][a] = residue(entry, p);
            }
        }
        int rank = eliminate(hessian, variables, p);
        std::cout << n << " " << p << " " << trial << " " << rank
                  << "/" << variables << "\n";
    }
}
int main() {
    for (int n : {3,5,7}) for (int p : {11,101}) check(n,p);
}
