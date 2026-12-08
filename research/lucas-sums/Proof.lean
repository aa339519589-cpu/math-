import Lean
namespace LucasSum

def In (n x : Nat) : Prop := 1 ≤ x ∧ x ≤ n

structure Good (S : Nat → Prop) (n : Nat) (p q : Nat → Nat) : Prop where
  f : ∀ x, In n x → In n (p x) ∧ S (x + p x) ∧ q (p x) = x
  g : ∀ x, In n x → In n (q x) ∧ S (x + q x) ∧ p (q x) = x

def Unique (S : Nat → Prop) (n : Nat) : Prop :=
  ∀ p q r s, Good S n p q → Good S n r s → ∀ x, In n x → p x = r x

def Avoid (S : Nat → Prop) (n I : Nat) : Prop :=
  ∀ p q, Good S n p q → ∀ x, In n x → x + p x ≠ I

def extend (t F : Nat) (p : Nat → Nat) (x : Nat) : Nat :=
  if x ≤ t then p x else F - x

theorem extendGood {S n t F p q} (h : Good S t p q) (hF : S F)
    (ht : t < n) (he : F = n+t+1) :
    Good S n (extend t F p) (extend t F q) := by
  have go : ∀ (u v : Nat → Nat),
      (∀ x, In t x → In t (u x) ∧ S (x + u x) ∧ v (u x) = x) →
      ∀ x, In n x → In n (extend t F u x) ∧ S (x + extend t F u x) ∧
        extend t F v (extend t F u x) = x := by
    intro u v hv x hx
    rcases hx with ⟨hx1,hxn⟩
    by_cases hxt : x ≤ t
    · obtain ⟨⟨hy1,hyt⟩,hs,hinv⟩ := hv x ⟨hx1,hxt⟩
      simp only [extend, if_pos hxt, if_pos hyt]
      exact ⟨⟨hy1,by omega⟩,hs,hinv⟩
    · have hyt : ¬ F-x ≤ t := by omega
      simp only [extend, if_neg hxt, if_neg hyt]
      have hv1 : x+(F-x)=F := by omega
      exact ⟨⟨by omega,by omega⟩,by rw [hv1]; exact hF,by omega⟩
  exact ⟨go p q h.f,go q p h.g⟩

theorem uniqueDown {S n t F} (h : Unique S n) (hF : S F)
    (ht : t < n) (he : F=n+t+1) : Unique S t := by
  intro p q r s hp hr x hx
  have hxt := hx.2
  have hx' : In n x := ⟨hx.1, by omega⟩
  simpa [extend,hxt] using h _ _ _ _ (extendGood hp hF ht he) (extendGood hr hF ht he) x hx'

structure Band (S : Nat → Prop) (n t I H G F : Nat) : Prop where
  ht : t < H
  hgn : G ≤ n
  hih : I < H
  hg : G = H+I
  hf : F = G+H
  he : F = n+t+1
  hF : S F
  hG : S G
  hI : S I
  top : ∀ s, G < s → s ≤ 2*n → S s → s=F
  mid : ∀ s, H < s → s < F → S s → s=G

theorem zones {S n t I H G F p q} (b : Band S n t I H G F)
    (hp : Good S n p q) {x : Nat} (hx : In n x) :
    (G < x → p x = F-x) ∧
    (t < x → x < H → p x = F-x) ∧
    ((x ≤ t ∨ H ≤ x ∧ x ≤ G) → (p x ≤ t ∨ H ≤ p x ∧ p x ≤ G)) := by
  obtain ⟨⟨hy1,hyn⟩,hs,hinv⟩ := hp.f x hx
  obtain ⟨hx1,hxn⟩ := hx
  have hiP : ∀ a, In n a → G<a → p a=F-a := by
    intro a ha h
    obtain ⟨⟨j,k⟩,hs,_⟩ := hp.f a ha
    have he := b.top (a+p a) (by omega) (by have := ha.2; omega) hs
    omega
  have hiQ : ∀ a, In n a → G<a → q a=F-a := by
    intro a ha h
    obtain ⟨⟨j,k⟩,hs,_⟩ := hp.g a ha
    have he := b.top (a+q a) (by omega) (by have := ha.2; omega) hs
    omega
  have lo (a : Nat) (h1 : t<a) (h2 : a<H) : p a=F-a := by
    have hF := b.hf
    have he := b.he
    have hb : In n (F-a) := ⟨by omega,by omega⟩
    have hbq := hiQ (F-a) hb (by omega)
    have hi := (hp.g (F-a) hb).2.2
    have haQ : q (F-a)=a := by omega
    simpa [haQ] using hi
  have loQ (a : Nat) (h1 : t<a) (h2 : a<H) : q a=F-a := by
    have hF := b.hf
    have he := b.he
    have hb : In n (F-a) := ⟨by omega,by omega⟩
    have hbp := hiP (F-a) hb (by omega)
    have hi := (hp.f (F-a) hb).2.2
    have haP : p (F-a)=a := by omega
    simpa [haP] using hi
  refine ⟨hiP x ⟨hx1,hxn⟩,lo x,?_⟩
  intro hxR
  have hF := b.hf
  have he := b.he
  by_cases hh : G < p x
  · have heq := hiQ (p x) ⟨hy1,hyn⟩ hh
    omega
  · by_cases hl : p x<H
    · by_cases hlt : t<p x
      · have heq := loQ (p x) hlt hl
        omega
      · omega
    · omega

def compress (t I : Nat) (p : Nat → Nat) (x : Nat) : Nat :=
  if p x ≤ t then p x else I-x

theorem detour {S n t I H G F p q} (b : Band S n t I H G F)
    (hp : Good S n p q) {x : Nat} (hx : In t x) (hxOut : t < p x) :
    In t (I-x) ∧ t < q (I-x) := by
  have ht := b.ht
  have hgn := b.hgn
  have hg := b.hg
  have hf := b.hf
  have hih := b.hih
  obtain ⟨hx1,hxt⟩ := hx
  have hxN : In n x := ⟨hx1,by omega⟩
  obtain ⟨_,hxS,hxQ⟩ := hp.f x hxN
  have hP := (zones b hp hxN).2.2 (Or.inl hxt)
  have hxy := b.mid (x+p x) (by omega) (by omega) hxS
  have hu : In n (H+x) := ⟨by omega,by omega⟩
  obtain ⟨⟨hv1,hvn⟩,huS,huQ⟩ := hp.f (H+x) hu
  have hz := (zones b hp hu).2.2 (Or.inr ⟨by omega,by omega⟩)
  have hv : p (H+x) ≤ t := by
    by_cases hv : p (H+x)≤t
    · exact hv
    · have hsum := b.top (H+x+p (H+x)) (by omega) (by omega) huS
      have heq : p (H+x)=p x := by omega
      rw [heq,hxQ] at huQ
      omega
  have hvSum := b.mid (H+x+p (H+x)) (by omega) (by omega) huS
  have heq : p (H+x)=I-x := by omega
  rw [heq] at huQ
  exact ⟨⟨by omega,by omega⟩,by omega⟩

theorem compressGood {S n t I H G F p q} (b : Band S n t I H G F)
    (hp : Good S n p q) :
    Good S t (compress t I p) (compress t I q) := by
  have ht := b.ht
  have hgn := b.hgn
  have hg := b.hg
  have hrev : Good S n q p := ⟨hp.g,hp.f⟩
  have go : ∀ (u v : Nat→Nat), Good S n u v →
      ∀ x, In t x → In t (compress t I u x) ∧ S (x+compress t I u x) ∧
        compress t I v (compress t I u x)=x := by
    intro u v hv x hx
    obtain ⟨hx1,hxt⟩ := hx
    obtain ⟨⟨hy1,_⟩,hs,hinv⟩ := hv.f x ⟨hx1,by omega⟩
    by_cases hy : u x≤t
    · have hz : v (u x)≤t := by omega
      simp only [compress,if_pos hy,if_pos hz]
      exact ⟨⟨hy1,hy⟩,hs,hinv⟩
    · obtain ⟨hk,hv⟩ := detour b hv (show In t x from ⟨hx1,hxt⟩) (by omega)
      have hk1 := hk.1
      simp only [compress,if_neg hy,if_neg (show ¬v (I-x)≤t by omega)]
      have hsum : x+(I-x)=I := by omega
      exact ⟨hk,by rw [hsum]; exact b.hI,by omega⟩
  exact ⟨go p q hp,go q p hrev⟩

theorem ifUniqueAvoid {S n t I H G F} (b : Band S n t I H G F)
    (hu : Unique S t) (ha : Avoid S t I) (hrng : 2*t<G) :
    Unique S n ∧ Avoid S n G := by
  have ht := b.ht
  have hgn := b.hgn
  have he := b.he
  have hih := b.hih
  have hg := b.hg
  have hf := b.hf
  have stay : ∀ p q, Good S n p q → ∀ x, In t x → p x ≤ t := by
    intro p q hp x hx
    by_cases h : p x≤t
    · exact h
    · have hd := detour b hp hx (by omega)
      have hxsum : x+(I-x)=I := by have := hd.1.1; omega
      have hab := ha _ _ (compressGood b hp) x hx
      exact False.elim (hab (by simpa [compress,h] using hxsum))
  have shape : ∀ p q, Good S n p q → ∀ x, In n x → t < x → p x=F-x := by
    intro p q hp x hx hxT
    have hrev : Good S n q p := ⟨hp.g,hp.f⟩
    have hz := zones b hp hx
    obtain ⟨⟨hpx1,hpxn⟩,hs,hinv⟩ := hp.f x hx
    by_cases hX : G<x
    · exact hz.1 hX
    by_cases hXL : x<H
    · exact hz.2.1 hxT hXL
    have hZ := hz.2.2 (Or.inr ⟨by omega,by omega⟩)
    have hy : ¬p x≤t := by
      intro h
      have hstay := stay q p hrev (p x) ⟨hpx1,h⟩
      omega
    have hsum := b.top (x+p x) (by omega) (by have := hx.2; omega) hs
    omega
  constructor
  · intro p q r s hp hr x hx
    by_cases hxt : x≤t
    · have hy : In t x := ⟨hx.1,hxt⟩
      have hpT := stay p q hp x hy
      have hrT := stay r s hr x hy
      simpa [compress,hpT,hrT] using hu _ _ _ _ (compressGood b hp) (compressGood b hr) x hy
    · rw [shape p q hp x hx (by omega),shape r s hr x hx (by omega)]
  · intro p q hp x hx
    by_cases hxt : x≤t
    · have hstay := stay p q hp x ⟨hx.1,hxt⟩
      omega
    · have hshape := shape p q hp x hx (by omega)
      have hxn := hx.2
      omega


def exchange (a b x : Nat) : Nat :=
  if x=a then b else if x=b then a else x

theorem exchange_inv {a b} (hab : a≠b) (x : Nat) :
    exchange a b (exchange a b x)=x := by
  by_cases ha : x=a
  · subst x
    simp [exchange,Ne.symm hab]
  · by_cases hb : x=b
    · subst x
      simp [exchange,ha]
    · simp [exchange,ha,hb]

theorem exchange_in {n a b x} (ha : In n a) (hb : In n b) (hx : In n x) :
    In n (exchange a b x) := by
  unfold exchange
  split <;> first | exact hb | (split <;> assumption)

theorem exchange_good {S n p q a b} (hp : Good S n p q)
    (ha : In n a) (hb : In n b) (hab : a≠b)
    (hsa : S (a+p b)) (hsb : S (b+p a)) :
    Good S n (fun x => p (exchange a b x)) (fun x => exchange a b (q x)) := by
  have ff : ∀ x, In n x → In n (p (exchange a b x)) ∧ S (x+p (exchange a b x)) ∧
      exchange a b (q (p (exchange a b x)))=x := by
    intro x hx
    obtain ⟨hr,hs,hi⟩ := hp.f (exchange a b x) (exchange_in ha hb hx)
    refine ⟨hr,?_,by rw [hi,exchange_inv hab]⟩
    by_cases hxa : x=a
    · subst x
      simpa [exchange] using hsa
    · by_cases hxb : x=b
      · subst x
        simpa [exchange,hxa] using hsb
      · simpa [exchange,hxa,hxb] using hs
  refine ⟨ff,?_⟩
  intro x hx
  obtain ⟨hd,_,he⟩ := hp.g x hx
  have hr := exchange_in ha hb hd
  have hi : p (exchange a b (exchange a b (q x))) = x := by rw [exchange_inv hab,he]
  have hsum := (ff _ hr).2.1
  rw [hi] at hsum
  exact ⟨hr,by simpa [Nat.add_comm] using hsum,hi⟩

theorem uniqueImpliesAvoid {S n t I H G F} (b : Band S n t I H G F)
    (hu : Unique S n) : Avoid S t I := by
  intro p q hp x hx hsum
  have ht := b.ht
  have hgn := b.hgn
  have he := b.he
  have hih := b.hih
  have hg := b.hg
  have hf := b.hf
  have hx' : In n x := ⟨hx.1, by have := hx.2; omega⟩
  have hxT := hx.2
  have hp1 := (hp.f x hx).1.1
  have hxt : t < H+x := by omega
  have hb' : In n (H+x) := ⟨by omega,by omega⟩
  have hnt : t<n := by omega
  have hex := extendGood hp b.hF hnt he
  have hsa : S (x + extend t F p (H+x)) := by
    have hs : x + extend t F p (H+x)=G := by
      simp only [extend,if_neg (show ¬H+x≤t by omega)]
      omega
    rw [hs]
    exact b.hG
  have hsb : S (H+x+extend t F p x) := by
    have hs : H+x+extend t F p x=G := by
      simp only [extend,if_pos hxT]
      omega
    rw [hs]
    exact b.hG
  have hn : x≠H+x := by omega
  have hxvar := exchange_good hex hx' hb' hn hsa hsb
  have hpEq := hu _ _ _ _ hex hxvar x hx'
  change extend t F p x = extend t F p (exchange x (H+x) x) at hpEq
  have hswap : exchange x (H+x) x=H+x := by simp [exchange]
  rw [hswap] at hpEq
  simp only [extend,if_pos hxT,if_neg (show ¬H+x≤t by omega)] at hpEq
  omega

theorem bandIff {S n t I H G F} (b : Band S n t I H G F) (hr : 2*t<G) :
    Unique S n ↔ Unique S t ∧ Avoid S t I := by
  constructor
  · intro hu
    exact ⟨uniqueDown hu b.hF (by have := b.ht; have := b.hg; have := b.hgn; omega) b.he,
      uniqueImpliesAvoid b hu⟩
  · rintro ⟨hu,ha⟩
    exact (ifUniqueAvoid b hu ha hr).1

def L : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n+2 => L (n+1) + L n

def W : Nat → Nat
  | 0 => 3
  | 1 => 5
  | k+2 => L (k+5)-1-W k

theorem LposPair (i : Nat) : 0<L i ∧ 0<L (i+1) := by
  induction i with
  | zero => decide
  | succ i ih =>
    exact ⟨ih.2,show 0<L (i+1)+L i from by have := ih.1; omega⟩

theorem Lpos (i : Nat) : 0<L i := (LposPair i).1

theorem Lstep (i : Nat) : L (i+2)=L (i+1)+L i := rfl

theorem Lmono {i j : Nat} (hi : 1≤i) (hj : i≤j) : L i≤L j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases he : i=j+1
    · subst i
      exact Nat.le_refl _
    · have h := ih (by omega)
      have hJ : ∃ z, j=z+1 := ⟨j-1,by omega⟩
      obtain ⟨z,rfl⟩ := hJ
      rw [Lstep]
      omega

theorem Lstrict {i j : Nat} (hi : 1≤i) (hj : i<j) : L i<L j := by
  have hm := Lmono hi (show i≤j-1 by omega)
  have hj2 : ∃ z, j=z+2 := ⟨j-2,by omega⟩
  obtain ⟨z,rfl⟩ := hj2
  have hp := Lpos z
  have he := Lstep z
  have hq : z+2-1=z+1 := by omega
  rw [hq] at hm
  omega

def Wgood (i : Nat) : Prop :=
  L (i+2) ≤ W i ∧ W i < L (i+3) ∧ L (i+3) ≤ 2*W i ∧ 2*W i < L (i+4)

theorem WstepGood (i : Nat) (hi : Wgood i) : Wgood (i+2) := by
  obtain ⟨ha,hb,_,_⟩ := hi
  change L (i+4) ≤ L (i+5)-1-W i ∧ L (i+5)-1-W i < L (i+5) ∧
    L (i+5) ≤ 2*(L (i+5)-1-W i) ∧ 2*(L (i+5)-1-W i) < L (i+6)
  have h3 : L (i+3)=L (i+2)+L (i+1) := Lstep (i+1)
  have h4 : L (i+4)=L (i+3)+L (i+2) := Lstep (i+2)
  have h5 : L (i+5)=L (i+4)+L (i+3) := Lstep (i+3)
  have h6 : L (i+6)=L (i+5)+L (i+4) := Lstep (i+4)
  have p1 := Lpos (i+1)
  have p2 := Lpos (i+2)
  omega

theorem WgoodPair (i : Nat) : Wgood i ∧ Wgood (i+1) := by
  induction i with
  | zero => unfold Wgood; decide
  | succ i h => exact ⟨h.2,WstepGood i h.1⟩

theorem Wbounds (i : Nat) : Wgood i := (WgoodPair i).1

def IsL (s : Nat) : Prop := ∃ j, L j=s

theorem isL_idx (j : Nat) : IsL (L j) := ⟨j,rfl⟩

theorem Lgap {j s : Nat} (hj : 2≤j) (h₁ : L j < s) (h₂ : s < L (j+2))
    (hs : IsL s) : s=L (j+1) := by
  obtain ⟨i, rfl⟩ := hs
  by_cases hzero : i=0
  · subst i
    have hm := Lmono (i:=2) (j:=j) (by decide) hj
    change 3≤L j at hm
    change L j<2 at h₁
    omega
  have hi : 1≤i := by omega
  have hleft : j<i := by
    by_cases h : i≤j
    · have hm := Lmono hi h
      omega
    · omega
  have hright : i<j+2 := by
    by_cases h : j+2≤i
    · have hm := Lmono (i:=j+2) (j:=i) (by omega) h
      omega
    · omega
  have he : i=j+1 := by omega
  rw [he]

theorem findScale (v : Nat) (hv : 4≤v) :
    ∃ i, L (i+3)≤v ∧ v<L (i+4) := by
  induction v with
  | zero => omega
  | succ v ih =>
    by_cases h : 4≤v
    · obtain ⟨i,h1,h2⟩ := ih h
      by_cases keep : v+1<L (i+4)
      · exact ⟨i,by omega,keep⟩
      · have he : L (i+4)=v+1 := by omega
        have ht := Lstrict (i:=i+4) (j:=i+5) (by omega) (by omega)
        refine ⟨i+1,?_,?_⟩
        · change L (i+4)≤v+1
          omega
        · change v+1<L (i+5)
          omega
    · have he : v+1=4 := by omega
      refine ⟨0,?_,?_⟩
      · change 4≤v+1
        omega
      · change v+1<7
        omega

theorem smallGood {n : Nat} (h : n≤1) :
    Good IsL n (fun x => x) (fun x => x) := by
  have step : ∀ x, In n x → In n x ∧ IsL (x+x) ∧ x=x := by
    intro x hx
    have hx1 := hx.1
    have hx2 := hx.2
    have he : x+x=2 := by omega
    exact ⟨hx,⟨0,by simpa [he] using (show L 0=2 by rfl)⟩,rfl⟩
  exact ⟨step,step⟩

theorem boundedExists (n : Nat) : ∀ k≤n, ∃ p q, Good IsL k p q := by
  induction n with
  | zero =>
    intro k hk
    exact ⟨_,_,smallGood (by omega)⟩
  | succ n ih =>
    intro k hk
    by_cases small : k≤1
    · exact ⟨_,_,smallGood small⟩
    by_cases prior : k≤n
    · exact ih k prior
    obtain ⟨i,hlo,hhi⟩ := findScale (2*k) (by omega)
    have hL : L (i+4)=L (i+3)+L (i+2) := Lstep (i+2)
    have hInc := Lstrict (i:=i+2) (j:=i+3) (by omega) (by omega)
    have hf : k<L (i+3) := by omega
    let t := L (i+3)-1-k
    have ht : t<k := by dsimp [t]; omega
    obtain ⟨p,q,hp⟩ := ih t (by omega)
    exact ⟨_,_,extendGood hp (isL_idx (i+3)) ht (by dsimp [t]; omega)⟩

theorem goodExists (n : Nat) : ∃ p q, Good IsL n p q := boundedExists n n (by omega)

theorem twoTargets {n a b : Nat} (ha : n<a) (ha₂ : a≤2*n) (hb : n<b)
    (hb₂ : b≤2*n) (hab : a≠b) (hA : IsL a) (hB : IsL b) :
    ¬ Unique IsL n := by
  intro hu
  obtain ⟨p,q,hp⟩ := goodExists (a-1-n)
  obtain ⟨r,s,hr⟩ := goodExists (b-1-n)
  have haL : a-1-n < n := by omega
  have hbL : b-1-n < n := by omega
  have hpa := extendGood hp hA haL (by omega)
  have hpb := extendGood hr hB hbL (by omega)
  have hEq := hu _ _ _ _ hpa hpb n ⟨by omega,by omega⟩
  simp only [extend,if_neg (show ¬ n≤a-1-n by omega),if_neg (show ¬ n≤b-1-n by omega)] at hEq
  omega

theorem targetUsed {n a : Nat} (ha : n<a) (ha₂ : a≤2*n) (hA : IsL a) :
    ¬ Avoid IsL n a := by
  intro hav
  obtain ⟨p,q,hp⟩ := goodExists (a-1-n)
  have hn : a-1-n<n := by omega
  have hpa := extendGood hp hA hn (by omega)
  have hEq := hav _ _ hpa n ⟨by omega,by omega⟩
  simp only [extend,if_neg (show ¬ n≤a-1-n by omega)] at hEq
  omega

theorem makeBand {i n : Nat} (hi : 1≤i) (hG : L (i+2)≤n)
    (_hF : L (i+3)≤2*n) (hNext : 2*n<L (i+4)) :
    Band IsL n (L (i+3)-1-n) (L i) (L (i+1)) (L (i+2)) (L (i+3)) := by
  have h0 := Lstep i
  have h1 : L (i+3)=L (i+2)+L (i+1) := Lstep (i+1)
  have h2 : L (i+4)=L (i+3)+L (i+2) := Lstep (i+2)
  have hIH := Lstrict hi (j:=i+1) (by omega)
  have hGF := Lstrict (i:=i+2) (j:=i+3) (by omega) (by omega)
  constructor
  · omega
  · exact hG
  · exact hIH
  · exact h0
  · exact h1
  · omega
  · exact isL_idx (i+3)
  · exact isL_idx (i+2)
  · exact isL_idx i
  · intro s ha hb hs
    have hlim : s<L (i+4) := by omega
    exact Lgap (j:=i+2) (by omega) ha hlim hs
  · intro s ha hb hs
    exact Lgap (j:=i+1) (by omega) ha hb hs

theorem oneUnique : Unique IsL 1 := by
  intro p q r s hp hr x hx
  have ha := (hp.f x hx).1
  have hb := (hr.f x hx).1
  rcases ha with ⟨ha1,ha2⟩
  rcases hb with ⟨hb1,hb2⟩
  omega

theorem oneAvoidOne : Avoid IsL 1 1 := by
  intro p q hp x hx h
  rcases hx with ⟨hx1,hx2⟩
  have ha := (hp.f x ⟨hx1,hx2⟩).1.1
  omega

theorem twoNonunique : ¬ Unique IsL 2 :=
  twoTargets (n:=2) (a:=3) (b:=4) (by decide) (by decide) (by decide)
    (by decide) (by decide) ⟨2,rfl⟩ ⟨3,rfl⟩

theorem threeFull (p q : Nat→Nat) (hp : Good IsL 3 p q) :
    p 1=3 ∧ p 2=2 ∧ p 3=1 := by
  have ha : In 3 3 := ⟨by decide,by decide⟩
  obtain ⟨⟨hp31,hp33⟩,hf3,_⟩ := hp.f 3 ha
  obtain ⟨⟨hq31,hq33⟩,hg3,hgi⟩ := hp.g 3 ha
  have hf : 3+p 3=L 3 := Lgap (j:=2) (by decide)
    (by change 3<3+p 3; omega) (by change 3+p 3<7; omega) hf3
  have hg : 3+q 3=L 3 := Lgap (j:=2) (by decide)
    (by change 3<3+q 3; omega) (by change 3+q 3<7; omega) hg3
  change 3+p 3=4 at hf
  change 3+q 3=4 at hg
  have he : q 3=1 := by omega
  rw [he] at hgi
  have hin : In 3 2 := ⟨by decide,by decide⟩
  obtain ⟨⟨h21,h23⟩,_,hi⟩ := hp.f 2 hin
  have hnot1 : p 2≠1 := by
    intro h
    have h31 : p 3=1 := by omega
    have hi3 := (hp.f 3 ha).2.2
    rw [h31] at hi3
    rw [h] at hi
    omega
  have hnot3 : p 2≠3 := by
    intro h
    rw [h] at hi
    omega
  exact ⟨hgi,by omega,by omega⟩

theorem threeUnique : Unique IsL 3 := by
  intro p q r s hp hr x hx
  obtain ⟨ha,hb,hc⟩ := threeFull p q hp
  obtain ⟨hd,he,hf⟩ := threeFull r s hr
  obtain ⟨h₁,h₂⟩ := hx
  have hx' : x=1 ∨ x=2 ∨ x=3 := by omega
  rcases hx' with rfl | rfl | rfl <;> omega

theorem threeAvoidThree : Avoid IsL 3 3 := by
  intro p q hp x hx hs
  obtain ⟨ha,hb,hc⟩ := threeFull p q hp
  obtain ⟨h₁,h₂⟩ := hx
  have hx' : x=1 ∨ x=2 ∨ x=3 := by omega
  rcases hx' with rfl | rfl | rfl <;> omega

def ScaleClaim (i : Nat) : Prop :=
  ∀ n, L (i+3)≤2*n → 2*n<L (i+4) →
    (Unique IsL n ↔ n=W i) ∧ (n=W i → Avoid IsL n (L (i+2)))

theorem claimZero : ScaleClaim 0 := by
  intro n hlo hhi
  change 4≤2*n at hlo
  change 2*n<7 at hhi
  have hn : n=2 ∨ n=3 := by omega
  rcases hn with rfl | rfl
  · constructor
    · constructor
      · intro h; exact False.elim (twoNonunique h)
      · intro h; cases h
    · intro h; cases h
  · exact ⟨⟨fun _ => rfl,fun _ => threeUnique⟩,fun _ => threeAvoidThree⟩

theorem claimOne : ScaleClaim 1 := by
  intro n hlo hhi
  change 7≤2*n at hlo
  change 2*n<11 at hhi
  have hn : n=4 ∨ n=5 := by omega
  rcases hn with rfl | rfl
  · constructor
    · constructor
      · intro h
        exact False.elim (twoNonunique (uniqueDown h (S:=IsL) (F:=7) (t:=2)
          ⟨4,rfl⟩ (by decide) (by decide)))
      · intro h; cases h
    · intro h; cases h
  · have hb : Band IsL 5 1 1 3 4 7 :=
      makeBand (i:=1) (n:=5) (by decide) (by decide) (by decide) (by decide)
    have ho := ifUniqueAvoid hb oneUnique oneAvoidOne (by decide)
    exact ⟨⟨fun _ => rfl,fun _ => ho.1⟩,fun _ => ho.2⟩

theorem advanceClaim (i : Nat) (prev : ScaleClaim i) : ScaleClaim (i+2) := by
  intro n hlo hhi
  change L (i+5)≤2*n at hlo
  change 2*n<L (i+6) at hhi
  have hg : L (i+4)=L (i+3)+L (i+2) := Lstep (i+2)
  have hf : L (i+5)=L (i+4)+L (i+3) := Lstep (i+3)
  have hnxt : L (i+6)=L (i+5)+L (i+4) := Lstep (i+4)
  have inc := Lstrict (i:=i+4) (j:=i+5) (by omega) (by omega)
  have hiH := Lstrict (i:=i+2) (j:=i+3) (by omega) (by omega)
  have hHI : L (i+3)=L (i+2)+L (i+1) := Lstep (i+1)
  have hLower := Lmono (i:=i+1) (j:=i+2) (by omega) (by omega)
  have hPos := Lpos (i+1)
  let t := L (i+5)-1-n
  have fin : n<L (i+5) := by omega
  have tEq : L (i+5)=n+t+1 := by dsimp [t]; omega
  have mid : n=W (i+2) → Unique IsL n ∧ Avoid IsL n (L (i+4)) := by
    intro he
    have hw : Wgood (i+2) := Wbounds (i+2)
    have hnn : L (i+4)≤n := by rw [he]; exact hw.1
    have tt : t=W i := by
      have hW : W (i+2)=L (i+5)-1-W i := rfl
      have hBD : W i<L (i+3) := (Wbounds i).2.1
      have htdef : t=L (i+5)-1-n := rfl
      omega
    obtain ⟨_,_,ht1,ht2⟩ := Wbounds i
    have hp := prev (W i) ht1 ht2
    have bb := makeBand (i:=i+2) (n:=n) (by omega) hnn hlo hhi
    have hU : Unique IsL t := tt.symm ▸ hp.1.mpr rfl
    have hA : Avoid IsL t (L (i+2)) := tt.symm ▸ hp.2 rfl
    exact ifUniqueAvoid bb hU hA (show 2*t<L (i+4) by omega)
  refine ⟨⟨?_,fun h => (mid h).1⟩,fun h => (mid h).2⟩
  intro hu
  have hgn : L (i+4)≤n := by
    by_cases hy : L (i+4)≤n
    · exact hy
    · exfalso
      exact twoTargets (n:=n) (a:=L (i+4)) (b:=L (i+5)) (by omega)
        (by omega) fin hlo (by omega) (isL_idx (i+4)) (isL_idx (i+5)) hu
  have bb := makeBand (i:=i+2) (n:=n) (by omega) hgn hlo hhi
  have htH : t<L (i+3) := by omega
  have hnt : t<n := by omega
  have htU : Unique IsL t := uniqueDown hu (isL_idx (i+5)) hnt tEq
  have htA : Avoid IsL t (L (i+2)) := uniqueImpliesAvoid bb hu
  have htMin : L (i+2)≤t := by
    by_cases hy : L (i+2)≤t
    · exact hy
    · exact False.elim (targetUsed (n:=t) (a:=L (i+2))
        (by omega) (by omega) (isL_idx (i+2)) htA)
  have htMax : 2*t<L (i+4) := by
    by_cases hy : 2*t<L (i+4)
    · exact hy
    · exact False.elim (twoTargets (n:=t) (a:=L (i+3)) (b:=L (i+4))
        htH (by omega) (by omega) (by omega) (by omega)
        (isL_idx (i+3)) (isL_idx (i+4)) htU)
  have tt : t=W i := (prev t (by omega) htMax).1.mp htU
  change n=L (i+5)-1-W i
  omega

theorem claimPair (i : Nat) : ScaleClaim i ∧ ScaleClaim (i+1) := by
  induction i with
  | zero => exact ⟨claimZero,claimOne⟩
  | succ i hp => exact ⟨hp.2,advanceClaim i hp.1⟩

theorem lucas_unique_classification (n : Nat) (hn : 1≤n) :
    Unique IsL n ↔ n=1 ∨ ∃ i, n=W i := by
  constructor
  · intro h
    by_cases h1 : n=1
    · exact Or.inl h1
    · obtain ⟨i,hl,hh⟩ := findScale (2*n) (by omega)
      exact Or.inr ⟨i,((claimPair i).1 n hl hh).1.mp h⟩
  · rintro (rfl | ⟨i,rfl⟩)
    · exact oneUnique
    · obtain ⟨_,_,hl,hh⟩ := Wbounds i
      exact ((claimPair i).1 (W i) hl hh).1.mpr rfl

def ExactlyOne (n : Nat) : Prop :=
  ∃ p q, Good IsL n p q ∧
    ∀ r s, Good IsL n r s → ∀ x, In n x → r x=p x

theorem lucas_sum_permutation_unique_iff (n : Nat) (hn : 1≤n) :
    ExactlyOne n ↔ n=1 ∨ ∃ i, n=W i := by
  rw [← lucas_unique_classification n hn]
  constructor
  · rintro ⟨p,q,hp,h⟩ a b c d ha hc x hx
    exact (h a b ha x hx).trans (h c d hc x hx).symm
  · intro h
    obtain ⟨p,q,hp⟩ := goodExists n
    exact ⟨p,q,hp,fun r s hr x hx => h r s p q hr hp x hx⟩

#print axioms lucas_sum_permutation_unique_iff
#print axioms lucas_unique_classification
#print axioms goodExists

end LucasSum