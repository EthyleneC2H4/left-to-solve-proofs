import QuadRoot
namespace A366724.Planes
variable {p q : Tri} {h : Fourth ℤ}

def Over (h : Fourth ℤ) (p q : Tri) : Prop :=
  promote (fun x : ℤ ↦ (x:ℚ)) h=triple p q

theorem Over.root_int (w : Over h p q) :
    ∃ z : ℤ, mid p q=z ∧ rootPoly h z=0 := by
  have v := root p q
  rw [← show _ = triple p q from w] at v
  simp only [rootPoly,promote] at v
  obtain ⟨z,t⟩ := integer (x:=mid p q) (a:=h.c) (b:=4*h.a*h.e-h.b*h.d)
    (c:=h.a*h.d^2+h.b^2*h.e-4*h.a*h.c*h.e) (by push_cast;linarith only [v])
  rw [t] at v
  refine ⟨z,t,?_⟩
  unfold rootPoly
  exact_mod_cast v

structure Products (h : Fourth ℤ) (l r m n : ℤ) : Prop where
  b : l+r=h.b
  c : h.a*h.c=h.a*(m+n)+l*r
  d : h.a*h.d=l*n+r*m
  e : h.a*h.e=m*n

theorem Over.components (w : Over h p q) :
    ∃ l r m n : ℤ, p.b*q.a=l ∧ q.b*p.a=r ∧ p.c*q.a=m ∧ q.c*p.a=n ∧
      Products h l r m n := by
  obtain ⟨z,eq,_⟩ := w.root_int
  have a := congrArg Fourth.a w
  have b := congrArg Fourth.b w
  have c := congrArg Fourth.c w
  have d := congrArg Fourth.d w
  have e := congrArg Fourth.e w
  simp only [promote,triple] at a b c d e
  unfold mid at eq
  obtain ⟨⟨l,hl⟩,⟨r,hr⟩⟩ := integral_pair (x:=p.b*q.a) (y:=q.b*p.a) (a:=h.b)
    (b:=h.a*(h.c-z)) (by rw [b];ring) (by push_cast;rw [a,c,← eq];ring)
  obtain ⟨⟨m,hm⟩,⟨n,hn⟩⟩ := integral_pair (x:=p.c*q.a) (y:=q.c*p.a) (a:=z)
    (b:=h.a*h.e) (by rw [← eq];ring) (by push_cast;rw [a,e];ring)
  refine ⟨l,r,m,n,hl,hr,hm,hn,?_⟩
  constructor
  all_goals
    apply Int.cast_injective (α:=ℚ)
    push_cast
    simp only [a,b,c,d,e,← hl,← hr,← hm,← hn]
    ring

abbrev F := ZMod 13
instance : Fact (Nat.Prime 13) := ⟨by decide⟩

theorem Over.mod_root (w : Over h p q) :
    ∃ z : F, rootPoly (promote (fun x : ℤ ↦ (x:F)) h) z=0 := by
  obtain ⟨z,_,u⟩ := w.root_int
  refine ⟨z,?_⟩
  have t := congrArg (fun n : ℤ ↦ (n:F)) u
  unfold rootPoly at *
  push_cast at t
  exact t

end A366724.Planes
#print axioms A366724.Planes.Over.components
#print axioms A366724.Planes.Over.mod_root
