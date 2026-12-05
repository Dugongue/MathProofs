# ShortestBadPath.cpp

<!-- proof-file: ShortestBadPath.cpp -->
<!-- proof-sha256: 6c31b4080608fa1d8398a65847287b0ce75a2f4446bbd331ef345cc17d047f7d -->

~~~~cpp
#include <algorithm>
#include <array>
#include <bit>
#include <bitset>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string_view>
#include <utility>
#include <vector>

namespace {
#ifndef BRIDGE_N
#define BRIDGE_N 8
#endif
constexpr int n = BRIDGE_N, rows = 1 << n, start = 0, target = 3, first = 4, tail = 11;
using Mask = std::bitset<rows>;
using EdgeMask = std::bitset<n*rows/2>;
using Labels = std::array<int8_t, rows>;
std::array<int, rows> path{};
std::array<Mask, rows> nbr;
std::array<Mask, rows> sphere2;
std::array<Mask, n> facets;
std::array<int, rows> no_joint;
std::array<uint64_t, rows> prefix_count{};
std::array<uint64_t, rows> output_count{};
int minimum = 2*n-2, limit = rows - 2;
int second = -1;
uint64_t progress = 0;
bool check_bfs = true;
bool check_inward = true;
bool check_local = false;
bool check_future = true;
bool check_core = false;
bool opposite_required = false;
std::array<int,4> ports_left, ports_right;
Mask all_left, all_right;
std::array<EdgeMask,rows> avoids;
constexpr int face_count = n*(n-1)*(n-2)*(n-3)/24*(1<<(n-4));
std::array<std::vector<std::pair<int,int>>,rows> through;
std::vector<uint8_t> local_patterns;

bool four_good(unsigned phase) {
    auto color = [phase](int x) {return bool(phase & (1<<x));};
    for (int x=0; x<16; ++x) for (int a=1; a<16; a<<=1)
        for (int b=a<<1; b<16; b<<=1) {
            const bool c = color(x);
            if (color(x^a)!=c && color(x^b)!=c && color(x^a^b)!=c) {
                for (int k=1; k<16; k<<=1)
                    if (k!=a && k!=b && color(x^k)==c) return false;
            }
        }
    for (int x=0; x<16; ++x) {
        const bool c = color(x);
        unsigned component = 1<<x, pending=component;
        while (pending) {
            const int y = std::countr_zero(pending);
            pending &= pending-1;
            for (int k=1;k<16;k<<=1)
                if (!(component&(1<<(y^k))) && color(y^k)==c)
                    component |= 1<<(y^k), pending |= 1<<(y^k);
        }
        for (unsigned rest = component; rest; rest &= rest-1) {
            const int y = std::countr_zero(rest);
            const unsigned diff = x^y;
            if (y<=x || std::popcount(diff)!=2) continue;
            const int a = diff&-diff, b = diff^a;
            if (color(x^a)==c || color(x^b)==c) continue;
            bool good = false;
            for (int k=1;k<16;k<<=1)
                if (!(k&diff) && color(x^k)==c && color(y^k)==c &&
                    (color(x^a^k)==c || color(x^b^k)==c)) good = true;
            if (!good) return false;
        }
    }
    return true;
}

bool prepare_local() {
    std::array<int,16> p3;
    p3[0]=1;
    for (int i=1;i<16;++i) p3[i]=3*p3[i-1];
    const int codes=3*p3.back();
    const int half=3*p3[7];
    std::vector<int> first_unknown(half);
    for(int p=0;p<half;++p) {
        int t=p, place=1;
        while(place<half && t%3) t/=3, place*=3;
        first_unknown[p]=place;
    }
    local_patterns.resize(codes);
    int good=0;
    for (int phase=0; phase<(1<<16); ++phase) if (four_good(phase)) {
        ++good;
        int code=0;
        for (int i=0;i<16;++i) code+=p3[i]*(phase&(1<<i) ? 1 : 2);
        local_patterns[code]=true;
    }
    if(good!=1528) {
        std::cerr << "invalid four-face count " << good << '\n';
        return false;
    }
    for(int t=codes-1;t>=0;--t) {
        int step=first_unknown[t%half];
        if(step==half) step*=first_unknown[t/half];
        if(step<codes) local_patterns[t]=local_patterns[t+step]||local_patterns[t+2*step];
    }
    int faces=0;
    for (unsigned free=0; free<rows; ++free) if(std::popcount(free)==4)
        for (int base=0; base<rows; ++base) if(!(base&free)) {
            std::array<int,16> corners{};
            for(int i=1;i<16;++i) {
                int x=base, k=0;
                for(unsigned pending=free;pending;pending&=pending-1,++k)
                    if(i&(1<<k)) x^=pending&-pending;
                corners[i]=x;
            }
            corners[0]=base;
            for(int i=0;i<16;++i) through[corners[i]].emplace_back(faces,p3[i]);
            ++faces;
        }
    return faces==face_count;
}

struct Phase {
    Labels value{};
    Mask positive;
    Mask negative;
    std::array<int,face_count> local_code{};
    int assigned = 0;

    bool set(int x, int sign) {
        if (value[x]) return value[x] == sign;
        value[x] = static_cast<int8_t>(sign);
        ++assigned;
        if (check_local) {
            const int digit = sign > 0 ? 1 : 2;
            for (auto [face,power] : through[x]) {
                local_code[face] += digit*power;
                if (!local_patterns[local_code[face]]) return false;
            }
        }
        if (sign > 0) {
            positive.set(x);
            const int mate = no_joint[x];
            return mate < 0 || set(mate, -1);
        }
        negative.set(x);
        for (int a = 1; a < rows; a <<= 1)
            if (!set(x ^ a, 1)) return false;
        return true;
    }
};

bool inward(Phase& phase, int last) {
    int seen;
    do {
        seen = phase.assigned;
        for (int j=0; j+5<=last; ++j) {
            const int x = path[j];
            for (int k=j+5; k<=last; ++k) {
                const int y = path[k];
                const unsigned diff = x^y;
                const auto dist = std::popcount(diff);
                if (dist < 3 || dist > 4) continue;
                unsigned xplus=0, yplus=0, missing=0;
                for (unsigned ds=diff; ds; ds&=ds-1) {
                    const unsigned a = ds&-ds;
                    if (phase.value[x^a]>0) xplus |= a;
                    if (phase.value[y^a]>0) yplus |= a;
                    if (phase.value[x^a]<0 || phase.value[y^a]<0) missing |= a;
                }
                if (dist==3) {
                    if (xplus && yplus) return false;
                    if (!xplus && !yplus) continue;
                    const int far = xplus ? y : x;
                    for (unsigned ds=diff; ds; ds&=ds-1)
                        if (!phase.set(far^(ds&-ds),-1)) return false;
                } else if (xplus && yplus) {
                    if (std::popcount(xplus|yplus)>1) {
                        if (missing) return false;
                        for (unsigned ds=diff; ds; ds&=ds-1) {
                            const unsigned a = ds&-ds;
                            for (unsigned js=ds^a; js; js&=js-1)
                                if (!phase.set(x^a^(js&-js),-1)) return false;
                        }
                    } else if (missing) {
                        for (unsigned ds=diff^xplus; ds; ds&=ds-1) {
                            const unsigned a = ds&-ds;
                            if (!phase.set(x^a,-1) || !phase.set(y^a,-1)) return false;
                        }
                    }
                } else if (missing && std::popcount(xplus|yplus)>1) {
                    const int far = xplus ? y : x;
                    for (unsigned ds=diff; ds; ds&=ds-1)
                        if (!phase.set(far^(ds&-ds),-1)) return false;
                }
            }
        }
    } while (seen != phase.assigned);
    return true;
}

Mask expand(Mask current) {
    Mask result;
    for (int i=0; i<n; ++i) {
        const int a = 1 << i;
        result |= ((current & facets[i]) << a) | ((current >> a) & facets[i]);
    }
    return result;
}

bool forced_phase_contradiction(const Phase& phase, int endpoint, int step, int lower) {
    Mask seen, frontier;
    seen.set(0);
    frontier.set(0);
    for (int d = 1; d < lower && frontier.any(); ++d) {
        frontier = expand(frontier) & phase.positive & ~seen;
        if (frontier.test(target) || (d < step && frontier.test(endpoint))) return true;
        seen |= frontier;
    }
    return false;
}

bool radial_contradiction(const Phase& phase, int endpoint, int step, int lower) {
    if(!check_core) return false;
    if(endpoint!=target) {
        Mask seen = all_left, frontier = all_left;
        for(int d=1; d<step && frontier.any(); ++d) {
            frontier=expand(frontier)&phase.positive&~seen;
            if(frontier.test(endpoint)) return true;
            seen|=frontier;
        }
    }
    for(int i=0;i<2;++i) for(int value=0;value<2;++value) {
        Mask source, dest;
        for(int j=0;j<4;++j) {
            if(bool(j&(1<<i))==value) source.set(ports_left[j]);
            else dest.set(ports_right[j]);
        }
        Mask seen=source, frontier=source;
        for(int d=1;d<lower && frontier.any();++d) {
            frontier=expand(frontier)&phase.positive&~seen;
            if((frontier&dest).any()) return true;
            seen|=frontier;
        }
    }
    return false;
}

bool port_propagation(Phase& phase,int y,int length,int left_to_go) {
    if(!check_core || y==target) return true;
    for(int side=0;side<2;++side) {
        const auto& ports=side ? ports_right : ports_left;
        const int distance_lower=side ? left_to_go : length;
        for (int u:ports) {
            const unsigned diff=u^y;
            const int d=std::popcount(diff);
            if ((d<=1 && distance_lower>d) || (d==2 && distance_lower>4)) return false;
            if (d==2 && distance_lower>=4) {
                const unsigned a=diff&-diff;
                if(!phase.set(y^a,-1) || !phase.set(y^diff^a,-1)) return false;
            }
        }
    }
    return true;
}

bool proper_shortcut(const Phase& phase) {
    if(check_core) {
        for(int i=0;i<n;++i) for(int b=0;b<(i<4 ? 2 : 1);++b) {
            const Mask allowed=phase.positive&(b ? ~facets[i] : facets[i]);
            Mask frontier=all_left&allowed, dest=all_right&allowed, seen=frontier;
            while (frontier.any()) {
                frontier = expand(frontier) & allowed & ~seen;
                if ((frontier&dest).any()) return true;
                seen |= frontier;
            }
        }
        return false;
    }
    for (int i=2; i<n; ++i) {
        Mask seen, frontier;
        seen.set(0);
        frontier.set(0);
        const Mask allowed = phase.positive & facets[i];
        while (frontier.any()) {
            frontier = expand(frontier) & allowed & ~seen;
            if (frontier.test(target)) return true;
            seen |= frontier;
        }
    }
    return false;
}

bool could_reach_tail(const Phase& phase, int x, int step, Mask disallowed) {
    if (!check_future || x==tail || x==target) return true;
    const Mask allowed=~(disallowed|phase.negative);
    if(!allowed.test(tail)) return false;
    Mask seen, frontier;
    seen.set(x);
    frontier.set(x);
    for (int d=1; d<limit-step && frontier.any(); ++d) {
        frontier=expand(frontier)&allowed&~seen;
        if(frontier.test(tail)) return true;
        seen |= frontier;
    }
    return false;
}

void emit(const Phase& phase, int step) {
    if (proper_shortcut(phase)) return;
    ++output_count[step];
    for (int p=0; p<=step; ++p) std::cout << path[p] << (p==step ? '|' : ' ');
    for (int x=0; x<rows; ++x) if (phase.value[x] > 0) std::cout << x << ' ';
    std::cout << '|';
    for (int x=0; x<rows; ++x) if (phase.value[x] < 0) std::cout << x << ' ';
    std::cout << '\n';
}

void dfs(const Phase& phase, int step, int x, int used, Mask forbid, const EdgeMask& opposite) {
    ++prefix_count[step];
    if (step == 2) std::cerr << "start second row " << x << '\n';
    if ((++progress & ((1<<20)-1)) == 0) {
        std::cerr << "progress " << progress << " prefixes at depth " << step
                  << " second row " << path[2] << '\n';
    }
    if (x == target) {
        if (step >= minimum && used == rows-1) emit(phase, step);
        return;
    }
    // The terminal two rows are fixed by a coordinate permutation, so any
    // shortest continuation from a neighbor of the penultimate row uses it next.
    const bool go_to_tail = nbr[tail].test(x);
    for (int a=1; a<rows; a<<=1) {
        const int y = x ^ a;
        if (step == 1 && second >= 0 && y != second) continue;
        if (check_core && y<16 && y!=tail && y!=target) continue;
        if (y == target && x != tail) continue;
        if (x == tail && y != target) continue;
        if (go_to_tail && y != tail) continue;
        if (a == 2 && !(used & 1)) continue;
        if (a >= 32 && !(used & (a>>1))) continue;
        const int length = step+1;
        const int new_axes = used | a;
        const int unseen = (~new_axes) & (rows-1);
        const int min_finish = std::popcount(unsigned(y ^ target)) +
            2 * std::popcount(unsigned(unseen & (~(y ^ target))));
        if (length + min_finish > limit) continue;
        if (y != target && nbr[target].test(y) && y != tail) continue;
        if (phase.value[y] < 0) continue;
        const EdgeMask new_opposite = opposite_required ? opposite & avoids[y] : opposite;
        if(opposite_required && new_opposite.none()) continue;
        bool valid = true;
        Phase next = phase;
        if (!next.set(y, 1)) continue;
        if (!port_propagation(next,y,length,min_finish)) continue;
        for (int j=step-1; j>=0; --j) {
            const int diff = y ^ path[j];
            const int dist = std::popcount(unsigned(diff));
            const int gap = length-j;
            if (dist < 2 ||
                (dist == 2 && gap >= 6 && !(j==0 && y==target))) {
                valid = false;
                break;
            }
            if (dist == 2 && gap >= 4) {
                const int bit = diff & -diff;
                if (!next.set(y ^ bit, -1) || !next.set(y ^ diff ^ bit, -1)) {
                    valid = false;
                    break;
                }
            }
        }
        if (!valid) continue;
        path[length] = y;
        if (check_inward && !inward(next, length)) continue;
        if (check_bfs && forced_phase_contradiction(next, y, length, length+min_finish)) continue;
        if (radial_contradiction(next, y, length, length+min_finish)) continue;
        Mask future = forbid | nbr[x];
        if (length >= 5) future |= sphere2[path[length-5]];
        if (!could_reach_tail(next,y,length,future)) continue;
        dfs(next, length, y, new_axes, future,new_opposite);
    }
}
}

int main(int argc, char** argv) {
    if (argc > 1) minimum = std::atoi(argv[1]);
    if (argc > 2) limit = std::atoi(argv[2]);
    if (minimum < 6 || limit < minimum || limit >= rows) return 1;
    for(int i=3;i<argc;++i) {
        if(std::string_view(argv[i]) == "--geometry") {
            check_bfs = false;
            check_inward = false;
        } else if(std::string_view(argv[i]) == "--local") {
            check_local = true;
        } else if(std::string_view(argv[i]) == "--no-future") {
            check_future = false;
        } else if(std::string_view(argv[i]) == "--second" && i+1<argc) {
            second=std::atoi(argv[++i]);
            if(second!=5 && second!=12 && second!=20) return 1;
        } else if(std::string_view(argv[i]) == "--core") {
            check_core = true;
        } else if(std::string_view(argv[i]) == "--opposite-edge") {
            opposite_required = true;
        } else return 1;
    }
    if(check_local && !prepare_local()) return 2;
    no_joint.fill(-1);
    for (int a=4; a<rows; a<<=1) {
        no_joint[a] = a ^ 3;
        no_joint[a^3] = a;
    }
    for (int x=0; x<rows; ++x) {
        for (int i=0; i<n; ++i) {
            const int a = 1 << i;
            nbr[x].set(x^a);
            if (!(x&a)) facets[i].set(x);
        }
        for(int i=0;i<n;++i) for(int j=i+1;j<n;++j)
            sphere2[x].set(x^(1<<i)^(1<<j));
    }
    for(int i=0;i<4;++i) {
        ports_left[i]=first^(1<<i);
        ports_right[i]=tail^(1<<i);
        all_left.set(ports_left[i]);
        all_right.set(ports_right[i]);
    }
    EdgeMask opposite;
    opposite.set();
    if(opposite_required) {
        int id=0;
        for(int x=0;x<rows;++x) for(int a=1;a<rows;a<<=1) if(!(x&a)) {
            const int y=x^a;
            const Mask nearby=nbr[x]|nbr[y]|sphere2[x]|sphere2[y];
            for(int v=0;v<rows;++v) if(!nearby.test(v)) avoids[v].set(id);
            ++id;
        }
        for(int x=0;x<16;++x)
            if(x==first || x==tail || all_left.test(x) || all_right.test(x))
                opposite &= avoids[x];
    }
    Phase init;
    if (!init.set(start,1) || !init.set(target,1) || !init.set(first,1) || !init.set(tail,1) ||
        !init.set(1,-1) || !init.set(2,-1)) return 2;
    if(check_core && (!init.set(13,-1) || !init.set(14,-1))) return 2;
    path[0] = start;
    path[1] = first;
    dfs(init, 1, first, first, nbr[start], opposite);
    uint64_t prefixes = 0, paths = 0;
    for (int d=1; d<rows; ++d) {
        prefixes += prefix_count[d];
        paths += output_count[d];
        if (prefix_count[d]) {
            std::cerr << d << " prefixes " << prefix_count[d] << " candidates " << output_count[d] << '\n';
        }
    }
    std::cerr << "total " << prefixes << " prefixes " << paths << " candidates\n";
}
~~~~
