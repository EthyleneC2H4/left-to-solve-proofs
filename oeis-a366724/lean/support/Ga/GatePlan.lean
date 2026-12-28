import GateSweep

/-! Certificates for a fixed base to an arbitrary positive exponent.
    Every step specifies its own checked cycle on positive powers. -/
namespace A366724.Bay.Check

structure Sheet where
  p : ℕ
  code : ℕ

def Sheet.Sound (s : Sheet) : Prop :=
  2 < s.p ∧ s.p ≤ 50000 ∧ s.p.Prime ∧ Book s.p s.code

abbrev Atlas := ℕ → Sheet
def Sound (a : Atlas) := ∀ i, (a i).Sound
def catalog (l : List Sheet) (z : Sheet) : Atlas := fun i ↦ l.getD i z

structure Test where
  card : Sheet
  cycle : ℕ
structure Plan where
  period : ℕ
  tests : List Test
  rest : ℕ

def token (s : Atlas) (bank idx : ℕ) : Test :=
  let j := (bank >>> (15*idx))%32768
  ⟨s (j/512),j%512⟩

def series (s : Atlas) (bank : ℕ) : ℕ → ℕ → List Test
  | 0,_ => []
  | n+1,w => token s bank (w%512)::series s bank n (w/512)

def decode (s : Atlas) (bank w : ℕ) : Plan :=
  let h := w%128
  if h ≤ 101 then
    let q := token s bank h
    ⟨q.cycle,[q],w/128⟩
  else
    let m := h-101
    ⟨(w/128)%16384,series s bank m (w/2097152),w >>> (21+9*m)⟩

def index (j : ℕ) := if j%6 < 4 then j%6 else j%6-3
def side (j : ℕ) := if j < 6 then 1 else 0
def scale (j : ℕ) :=
  if j < 6 then if j < 4 then 8 else 2 else if j < 10 then 1 else 2

def skip (b j : ℕ) :=
  decide ((j=0 ∧ b=2) ∨ (4 ≤ j ∧ j < 6 ∧ b%4≠3) ∨ (6 ≤ j ∧ b=2))

def Needed (b j k : ℕ) : Prop :=
  (b=3 ∧ j=6 → k%2=0) ∧ (b=5 ∧ j=10 → k%1404≠0)
instance (b j k : ℕ) : Decidable (Needed b j k) := by unfold Needed;infer_instance

def fits (b j n : ℕ) :=
  decide ((b=3 ∧ j=6 → 2 ∣ n) ∧ (b=5 ∧ j=10 → 1404 ∣ n))

def cycleOK (b n : ℕ) (v : Test) :=
  decide (v.cycle ∣ n ∧ b^(v.cycle+1)%v.card.p=b%v.card.p)

def observed (b j k : ℕ) (s : Sheet) :=
  s.code.testBit (position s.p (index j) (side j) (b^k*scale j%s.p))

def flag (b j k : ℕ) (v : Test) := observed b j (k%v.cycle+1) v.card

def checked (b j : ℕ) (r : Plan) :=
  if skip b j then true
  else
    decide (0 < r.period) && fits b j r.period && r.tests.all (cycleOK b r.period) &&
      run (fun k ↦ !(decide (Needed b j (k+1)) && r.tests.all (flag b j k))) 0 r.period

def line (s : Atlas) (bank b : ℕ) : ℕ → ℕ → ℕ → Bool
  | _,0,_ => true
  | j,n+1,w =>
    let q := decode s bank w
    checked b j q && line s bank b (j+1) n q.rest

def tryBase (s : Atlas) (bank b w : ℕ) :=
  if w < 256 then decide (1 < w ∧ w < b ∧ w ∣ b) else line s bank b 0 12 w

def batch (s : Atlas) (bank : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | b,w::l => tryBase s bank b w && batch s bank (b+1) l

def Survive (b j k : ℕ) :=
  ∀ s : Sheet, s.Sound → observed b j k s=true

def Excluded (b : ℕ) : Prop :=
  ∀ j < 12, skip b j=false → ∀ k : ℕ, 0 < k → Needed b j k → Survive b j k → False

end A366724.Bay.Check
