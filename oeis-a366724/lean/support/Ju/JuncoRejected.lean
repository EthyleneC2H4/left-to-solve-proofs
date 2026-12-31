import JuncoSmall

namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}

set_option maxRecDepth 26000
set_option maxHeartbeats 68000000

theorem rule0 : ¬Fen.Live 25072650 (-39375) :=
  examined (F:=210235135662000) (by decide) (by decide) (by decide +kernel)

theorem rule1 : ¬Fen.Live (-313184000) (-38480) :=
  examined (F:=204059299785600) (by decide) (by decide) (by decide +kernel)

theorem rule2 : ¬Fen.Live 16046496 (-25200) :=
  examined (F:=107640389458944) (by decide) (by decide) (by decide +kernel)

theorem rule3 : ¬Fen.Live 2083693483 (-20414) :=
  examined (F:=120353048791215) (by decide) (by decide) (by decide +kernel)

theorem rule4 : ¬Fen.Live (-582719144) (-17480) :=
  examined (F:=61812930222336) (by decide) (by decide) (by decide +kernel)

theorem rule5 : ¬Fen.Live 2066073350 (-11615) :=
  examined (F:=98598704373900) (by decide) (by decide) (by decide +kernel)

theorem rule6 : ¬Fen.Live (-78296000) (-9620) :=
  examined (F:=25507412473200) (by decide) (by decide) (by decide +kernel)

theorem rule7 : ¬Fen.Live 4011624 (-6300) :=
  examined (F:=13455048682368) (by decide) (by decide) (by decide +kernel)

theorem rule8 : ¬Fen.Live 1002906 (-1575) :=
  examined (F:=1681881085296) (by decide) (by decide) (by decide +kernel)

theorem rule9 : ¬Fen.Live 353876125 545 :=
  examined (F:=6641541212100) (by decide) (by decide) (by decide +kernel)

theorem rule10 : ¬Fen.Live 1415504500 2180 :=
  examined (F:=53132329696800) (by decide) (by decide) (by decide +kernel)

theorem rule11 : ¬Fen.Live 3184885125 4905 :=
  examined (F:=179321612726700) (by decide) (by decide) (by decide +kernel)

theorem rejected (g : (t,z) ∈ kept) : ¬Fen.Live (uAt z) (vAt t) := by
  simp only [kept,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at g
  rcases g with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact rule0
  · exact rule1
  · exact rule2
  · exact rule3
  · exact rule4
  · exact rule5
  · exact rule6
  · exact rule7
  · exact rule8
  · exact rule9
  · exact rule10
  · exact rule11

end
end A366724.Junco
#print axioms A366724.Junco.rule0
#print axioms A366724.Junco.rule11
#print axioms A366724.Junco.rejected
