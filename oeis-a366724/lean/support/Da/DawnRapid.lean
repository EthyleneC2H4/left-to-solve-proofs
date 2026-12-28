import DawnSound
namespace A366724.Dawn.Code

abbrev Vec := ℕ → ℕ → ℕ
abbrev Raw := ℕ → Vec

def elem (l : List ℕ) (i k j : ℕ) :=
  if j ≤ i+k then ((l.getD i 0 >>> (9*((2*i+k+1)*k/2+j)))%512 : ℕ) else 0

def tot (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => tot f k + f k

def prev (a : Vec) (i j : ℕ) := if j=0 then 0 else a i (j-1)

def product (q : Vec) (i j : ℕ) :=
  tot (fun a ↦ tot (fun b ↦ q a b*q (i-a) (j-b)) (j+1)) (i+1)

def minus (p x : ℕ) := p - x%p

def init (p : ℕ) (q : Vec) (i j : ℕ) :=
  if i=0 then if j=1 then 19041 else 0
  else
    30*prev q (i-1) j +
    if i=1 then
      if j=0 then 1568*43848 else if j=2 then 1568*784 else 0
    else
      prev (product q) (i-2) j + (1568*43848)*q (i-2) j +
      minus p (if i=2 then
        if j=0 then 1568^2*109734912 else if j=1 then 1568^2*613872 else 0
      else 0)

def lift (p n : ℕ) (u v : Vec) (i j : ℕ) :=
  (v 0 n * u (i+1) j + minus p (u 0 (n+1)*prev v (i+1) j))%p

def mp (p : ℕ) (w : Raw) : ℕ → ℕ
  | 0 => 1
  | n+1 => w n 0 n * mp p w n % p

def fold (p : ℕ) (w : Raw) (q : Vec) (i j : ℕ) : ℕ → ℕ
  | 0 => q i j
  | k+1 => (w k 0 k * fold p w q i j k + minus p ((mp p w k*q 0 k)*w k i j))%p

def compute (p : ℕ) (w : Raw) : ℕ → Vec
  | 0 => fun i j ↦ if i=0 ∧ j=0 then 1 else 0
  | 1 => init p (w 1)
  | n+2 => fun i j ↦ fold p w (lift p n (w (n+1)) (w n)) i j (n+2)

def verify (p : ℕ) (w : Raw) (n i : ℕ) :=
  every (fun j ↦ decide (w n i j%p=compute p w n i j%p)) (n+i+1)

def row (p : ℕ) (w : Raw) (N n : ℕ) :=
  every (fun i ↦ verify p w n i) (N+2-n)

def segment (p : ℕ) (w : Raw) (n i m : ℕ) :=
  every (fun a ↦ verify p w n (i+a)) m

end A366724.Dawn.Code
