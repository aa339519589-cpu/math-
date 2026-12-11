// Exact finite histograms. Compile with c++ -O3 -std=c++17 experiments/cubic_counts.cpp
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>

using u64 = uint64_t;
using Counts = std::array<int64_t, 6>;

// z = least integer with z^k > B^j, for the small bounds in this file.
int cutoff(u64 B, int k, int j) {
    using Word = __uint128_t;
    Word limit = 1;
    for (int i = 0; i < j; ++i) limit *= B;
    for (int z = 2;; ++z) {
        Word p = 1;
        for (int i = 0; i < k; ++i) p *= z;
        if (p > limit) return z;
    }
}

int main() {
    constexpr int max_exp = 27;
    constexpr int top = (2 << max_exp) + 2;
    // Store a smallest factor for each odd composite, with index n/2.
    std::vector<uint16_t> factor(top/2+1);
    for (int p = 3; p*p <= top; p += 2)
        if (!factor[p/2])
            for (int n = p*p; n <= top; n += 2*p)
                if (!factor[n/2]) factor[n/2] = p;
    std::cout << "X,d,z,A,N2,N3,Q,N5,R,twice_W,scaled_W_15625\n";
    for (int e = 10; e <= max_exp; ++e) {
        int X = 1 << e;
        int B = 2*X+2;
        const int zs[] = {cutoff(B,5,1),cutoff(B,16,3),cutoff(B,6,1)};
        const char* labels[] = {"5","16/3","6"};
        Counts bins[3]{};
        for (int p = X+1; p <= 2*X; p += 2) {
            if (factor[p/2]) continue;
            int n=p+2, least=factor[n/2] ? factor[n/2] : n;
            if (least<zs[2]) continue;
            int k=1;
            while (factor[n/2]) { n/=factor[n/2]; ++k; }
            assert(k<=5);
            for (int i=0;i<3;++i) if (least>=zs[i]) ++bins[i][k];
        }
        for (int i=0;i<3;++i) {
            auto& c=bins[i];
            int64_t R=0;
            std::cout << X << ',' << labels[i] << ',' << zs[i];
            for (int j=1;j<=5;++j) { R+=c[j]; std::cout << ',' << c[j]; }
            int64_t W2=c[2]+c[3]+c[5]-2*(c[1]+c[4]);
            assert(R-W2==3*(c[1]+c[4]));
            // T_1, T_3 and T_5 at 3/5 in units of 1/15625
            int64_t U=9375*(c[2]+c[3])-14625*(c[1]+c[4])-1185*c[5];
            std::cout << ',' << R << ',' << W2 << ',' << U << '\n';
        }
    }
}
