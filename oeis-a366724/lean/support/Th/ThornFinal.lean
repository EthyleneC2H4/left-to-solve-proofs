import ThornBatch5
namespace A366724.Thorn
def table0 := book0p0++book0p1++book0p2++book0p3
theorem validate0 : Book true table0 := (join (join (join ok0p0 ok0p1) ok0p2) ok0p3)
def table1 := book1p0++book1p1++book1p2++book1p3++book1p4++book1p5++book1p6++book1p7++book1p8++book1p9++book1p10++book1p11++book1p12++book1p13++book1p14++book1p15++book1p16++book1p17++book1p18
theorem validate1 : Book false table1 := (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join (join ok1p0 ok1p1) ok1p2) ok1p3) ok1p4) ok1p5) ok1p6) ok1p7) ok1p8) ok1p9) ok1p10) ok1p11) ok1p12) ok1p13) ok1p14) ok1p15) ok1p16) ok1p17) ok1p18)

set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem reaches20 : ∀ i : Fin 21, ∀ j : Fin 100, all_cases table0 table1 i.val j.val=true := by decide +kernel

theorem verified {u v : ℕ} (l : 2 ≤ u) (t : u ≤ 20) (p : 0 < v) (o : u.Coprime v) (m : 10*v < 43*u) : clear u v :=
  cover validate0 validate1 reaches20 l t p o m

theorem bounded {u v : ℕ} {a g : ℤ} (l : 2 ≤ u) (t : u ≤ 20) (o : u.Coprime v)
    (x : 0 < a) (h : Fork.Ray u v g) (f : Fork.AP a u v g) : result a u v g :=
  insight (verified l t (by exact_mod_cast h.vp) o (by exact_mod_cast h.side)) x h f
end A366724.Thorn
#print axioms A366724.Thorn.validate0
#print axioms A366724.Thorn.validate1
#print axioms A366724.Thorn.reaches20
#print axioms A366724.Thorn.verified
#print axioms A366724.Thorn.bounded

