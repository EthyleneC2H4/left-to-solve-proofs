import Coverage
/-! Compact storage of the finite certificates. The decoder need not
be trusted. Its output is passed to the proved checker unchanged. -/
namespace A366724.RowTest

def unpackFrame (n : ℕ) : Frame :=
  ⟨n / 16384 % 512, n/4096%4+1, n/1024%4+1, n/512%2+2, ((n%512:ℕ):ℤ)-256⟩

def unpackMany (n : ℕ) : ℕ → List Frame
  | 0 => []
  | r+1 => if n = 0 then [] else unpackFrame n :: unpackMany (n/8388608) r

def frameHeight (k : ℕ) (w : Frame) (ws : List Frame) :=
  ws.foldl (fun z v ↦ max z (v.ceiling k)) (w.ceiling k)

def unpackRuler (k n : ℕ) : Ruler :=
  if n = 0 then .full else if n < 512 then .broad n else
  let w := unpackFrame n
  let ws := unpackMany (n/8388608) 12
  .frames (frameHeight k w ws) w ws

def unpackSet (k : ℕ) : List ℕ → List Interval
  | h::s::t::ns =>
    ⟨h/512,h%512,unpackRuler k s,unpackRuler (k-1) t⟩ :: unpackSet k ns
  | _ => []

def unpackSlab (k : ℕ) : List (List ℕ) → List (List Interval)
  | [] => []
  | ns::ss => unpackSet k ns :: unpackSlab (k+1) ss

theorem slab {k u : ℕ} {ns : List (List ℕ)} (h : atlas k (unpackSlab k ns))
    (e : k+(unpackSlab k ns).length=u) : Banned k u := atlas_sound h e
end A366724.RowTest
#print axioms A366724.RowTest.slab
