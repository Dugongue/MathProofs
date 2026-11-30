#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>

using Graph = uint64_t;
using Perm = std::array<int,9>;

int bit(int i, int j) {
    if (i > j) std::swap(i, j);
    return j * (j - 1) / 2 + i;
}

bool edge(Graph g, int i, int j) {
    return i != j && ((g >> bit(i,j)) & 1);
}

std::array<int,9> degrees(int n, Graph g) {
    std::array<int,9> degree{};
    for (int j = 1; j < n; ++j)
        for (int i = 0; i < j; ++i)
            if (edge(g,i,j)) { ++degree[i]; ++degree[j]; }
    return degree;
}

std::array<int,9> colors(int n, Graph g) {
    auto color = degrees(n,g);
    for (;;) {
        std::array<std::array<int,10>,9> signatures{};
        for (int v = 0; v < n; ++v) {
            signatures[v][9] = color[v];
            for (int w = 0; w < n; ++w)
                if (edge(g,v,w)) ++signatures[v][color[w]];
        }
        Perm p;
        std::iota(p.begin(), p.end(), 0);
        std::sort(p.begin(), p.begin()+n, [&](int i, int j) {
            return signatures[i] < signatures[j];
        });
        std::array<int,9> next{};
        for (int i = 1; i < n; ++i)
            next[p[i]] = next[p[i-1]] + (signatures[p[i]] != signatures[p[i-1]]);
        bool stable = true;
        for (int i = 0; i < n; ++i)
            for (int j = 0; j < i; ++j)
                stable &= ((color[i] == color[j]) == (next[i] == next[j]));
        if (stable) return next;
        color = next;
    }
}

Graph relabel(int n, Graph g, const Perm& p) {
    Graph output = 0;
    for (int j = 1; j < n; ++j)
        for (int i = 0; i < j; ++i)
            if (edge(g,p[i],p[j])) output |= Graph(1) << bit(i,j);
    return output;
}

Graph canonical(int n, Graph g) {
    auto color = colors(n,g);
    Perm p;
    std::iota(p.begin(), p.end(), 0);
    std::sort(p.begin(), p.begin()+n, [&](int i, int j) {
        return std::pair{color[i],i} < std::pair{color[j],j};
    });
    Graph best = ~Graph(0);
    auto run = [&](auto&& self, int start) -> void {
        if (start == n) {
            best = std::min(best,relabel(n,g,p));
            return;
        }
        int end = start+1;
        while (end < n && color[p[start]] == color[p[end]]) ++end;
        do { self(self,end); }
        while (std::next_permutation(p.begin()+start,p.begin()+end));
    };
    run(run,0);
    return best;
}

std::vector<Perm> automorphisms(int n, Graph g) {
    auto color = colors(n,g);
    std::vector<Perm> result;
    Perm p{};
    auto run = [&](auto&& self, int v, unsigned used) -> void {
        if (v == n) { result.push_back(p); return; }
        for (int w = 0; w < n; ++w) {
            if ((used & (1u<<w)) || color[v] != color[w]) continue;
            bool valid = true;
            for (int x = 0; x < v; ++x)
                if (edge(g,v,x) != edge(g,w,p[x])) { valid = false; break; }
            if (valid) { p[v] = w; self(self,v+1,used | (1u<<w)); }
        }
    };
    run(run,0,0);
    return result;
}

uint64_t cycle(int n, const Perm& p) {
    bool seen[9]{};
    uint64_t signature = 0;
    for (int v = 0; v < n; ++v) {
        if (seen[v]) continue;
        unsigned l = 0;
        for (int w = v; !seen[w]; w = p[w]) { seen[w] = true; ++l; }
        signature += uint64_t(1) << (4*l);
    }
    return signature;
}

uint64_t encode(int n, const Perm& p) {
    uint64_t output = 0;
    for (int v = 0; v < n; ++v) output |= uint64_t(p[v]) << (4*v);
    return output;
}

bool conjugate(int n, const std::vector<Perm>& left, const std::vector<Perm>& right) {
    if (left.size() < 2) return true;
    std::unordered_set<uint64_t> codes;
    for (auto& a : right) codes.insert(encode(n,a));
    Perm p;
    std::iota(p.begin(),p.end(),0);
    std::array<unsigned,9> orbit_l{}, orbit_r{};
    for (auto& a : left) for (int v = 0; v < n; ++v) orbit_l[v] |= 1u<<a[v];
    for (auto& a : right) for (int v = 0; v < n; ++v) orbit_r[v] |= 1u<<a[v];
    do {
        bool good = true;
        for (int v = 0; v < n; ++v)
            if (std::popcount(orbit_l[v]) != std::popcount(orbit_r[p[v]])) {
                good = false;
                break;
            }
        if (!good) continue;
        Perm q{};
        for (auto& a : left) {
            for (int v = 0; v < n; ++v) q[p[v]] = p[a[v]];
            if (!codes.contains(encode(n,q))) {
                good = false;
                break;
            }
        }
        if (good) return true;
    } while (std::next_permutation(p.begin(),p.begin()+n));
    return false;
}

void print(int n, Graph g, const std::vector<Perm>& group) {
    std::cout << "graph " << g << " edges";
    for (int j = 1; j < n; ++j)
        for (int i = 0; i < j; ++i)
            if (edge(g,i,j)) std::cout << " " << i << "-" << j;
    std::cout << "\n";
    for (auto& p : group) {
        for (int i = 0; i < n; ++i) std::cout << p[i];
        std::cout << " ";
    }
    std::cout << "\n";
}

int main(int argc, char** argv) {
    int limit = argc > 1 ? std::stoi(argv[1]) : 9;
    if (limit < 2 || limit > 9) return 2;
    std::unordered_set<Graph> graphs{0};
    for (int n = 2; n <= limit; ++n) {
        std::unordered_set<Graph> next;
        for (Graph g : graphs)
            for (int mask = 0; mask < (1<<(n-1)); ++mask)
                next.insert(canonical(n,g | (Graph(mask) << ((n-1)*(n-2)/2))));
        std::map<std::vector<uint64_t>,std::pair<Graph,std::vector<Perm>>> groups;
        std::cout << "n=" << n << " graphs=" << next.size() << std::endl;
        for (Graph g : next) {
            auto group = automorphisms(n,g);
            std::vector<uint64_t> index;
            for (auto& p : group) index.push_back(cycle(n,p));
            std::sort(index.begin(),index.end());
            auto it = groups.find(index);
            if (it == groups.end()) {
                groups.emplace(index,std::pair{g,std::move(group)});
            } else if (!conjugate(n,it->second.second,group)) {
                print(n,it->second.first,it->second.second);
                print(n,g,group);
                return 1;
            }
        }
        std::cout << "cycle indices=" << groups.size() << ", all matched groups conjugate\n";
        graphs = std::move(next);
    }
}
