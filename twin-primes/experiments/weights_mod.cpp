// Independent finite-field replay, with no FLINT and no summed partition formulas.
// Input: N, then the 1025 integer triples of the trial, in order.
// Output: I and each D[r] (the unscaled squared erasure), mod 998244353.
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using Vec = vector<int>;
using Triple = array<int,3>;
using Six = array<int,6>;
constexpr int p=998244353, k=37, M=1000000;
int reduce(long long a){ a%=p; return int(a<0?a+p:a); }
int mul(int a,int b){ return int((long long)a*b%p); }
int power(int x,int n){
    int y=1;
    for(;n;n>>=1,x=mul(x,x)) if(n&1)y=mul(y,x);
    return y;
}
void ntt(Vec &a,bool inverse=false){
    int n=a.size();
    if((p-1)%n || (n&(n-1))) throw invalid_argument("invalid NTT length");
    for(int i=1,j=0;i<n;i++){
        int b=n>>1;
        while(j&b){ j^=b; b>>=1; }
        j|=b;
        if(i<j) swap(a[i],a[j]);
    }
    for(int h=1;h<n;h<<=1){
        int w=power(3,(p-1)/(2*h));
        if(inverse) w=power(w,p-2);
        Vec roots(h,1);
        for(int j=1;j<h;j++) roots[j]=mul(roots[j-1],w);
        for(int a0=0;a0<n;a0+=2*h) for(int j=0;j<h;j++){
            int u=a[a0+j],v=mul(a[a0+j+h],roots[j]);
            a[a0+j]=u+v>=p?u+v-p:u+v;
            a[a0+j+h]=u<v?u-v+p:u-v;
        }
    }
    if(inverse){int in=power(n,p-2); for(int &v:a)v=mul(v,in);}
}
// Concatenate coordinate blocks. Each vector stores weighted moments
// (1, u, v, u², uv, v²) of two ADDITIVE statistics u,v.
Six join(const Six &a,const Six &b){
    return {mul(a[0],b[0]),
        reduce(mul(a[1],b[0]) + mul(a[0],b[1])),
        reduce(mul(a[2],b[0]) + mul(a[0],b[2])),
        reduce(mul(a[3],b[0]) + 2LL*mul(a[1],b[1]) + mul(a[0],b[3])),
        reduce(mul(a[4],b[0]) + (long long)mul(a[1],b[2])+mul(a[2],b[1])+mul(a[0],b[4])),
        reduce(mul(a[5],b[0]) + 2LL*mul(a[2],b[2])+mul(a[0],b[5]))};
}
Six moments(Triple t){
    return {mul(t[0],t[0]),mul(t[0],t[1]),mul(t[0],t[2]),
            mul(t[1],t[1]),mul(t[1],t[2]),mul(t[2],t[2])};
}
int main(){
    int N;
    if(!(cin>>N) || N<k || N>131072 || (N&(N-1))) return 1;
    array<Triple,1025> data;
    for(auto &row:data)for(int &x:row){ long long a; if(!(cin>>a))return 2; x=reduce(a); }
    vector<Triple> c(N),F(N),e(N);
    for(int j=0;j<N;j++){
        long long t=2*j+1,n=2*N;
        int G=M*n/(n+178*t),Z=50LL*t*M/(41*n+50*t);
        F[j]={G,mul(G,mul(Z,Z)),mul(G,power(Z,3))};
        if(j+k<=N){
            const int a=1024*(2*j+k)/n,b=1024*(2*j+k)%n;
            for(int s=0;s<3;s++){
                int v=reduce((n-b)*data[a][s]+(long long)b*data[a+1][s]);
                c[j][s]=mul(v,power(M,array<int,3>{3,1,0}[s]));
            }
        }
    }
    // Cross-correlation via cyclic convolution with G at negative indices.
    for(int s=0;s<3;s++)for(int u=0;u<3;u++){
        if(s && u)continue;
        Vec g(2*N),a(2*N);
        for(int j=0;j<N;j++){
            g[(2*N-j)%(2*N)]=F[j][u];
            a[j]=c[j][s+u];
        }
        ntt(g); ntt(a);
        for(int j=0;j<2*N;j++)a[j]=mul(g[j],a[j]);
        ntt(a,true);
        for(int j=0;j<N;j++)e[j][s]=reduce(e[j][s]+a[j]);
    }
    int L=1;
    while(L<=k*(N-1))L<<=1;
    // No wraparound up to degree k*(N-1).
    array<Vec,6> H,J;
    for(int i=0;i<6;i++){
        H[i].resize(L); J[i].resize(L);
        for(int j=0;j<N;j++)H[i][j]=moments(F[j])[i];
        ntt(H[i]);
    }
    for(int j=0;j<L;j++){
        Six b;
        for(int i=0;i<6;i++)b[i]=H[i][j];
        Six t=join(b,b); t=join(t,t); // 4
        Six a=join(t,t); a=join(a,a); a=join(a,a); // 32
        a=join(a,t);
        Six d=join(a,b);
        for(int i=0;i<6;i++){ H[i][j]=a[i]; J[i][j]=d[i]; }
    }
    long long I=0;
    Vec D(N);
    for(int i=0;i<6;i++){
        ntt(H[i],true); ntt(J[i],true);
        int factor=(i==1||i==2||i==4)?2:1;
        for(int j=0;j<N;j++){
            I+=(long long)factor*mul(J[i][j],moments(c[j])[i]);
            D[j]=reduce(D[j]+(long long)factor*mul(H[i][j],moments(e[j])[i]));
        }
    }
    cout<<reduce(I)<<'\n';
    for(int x:D)cout<<x<<'\n';
}
