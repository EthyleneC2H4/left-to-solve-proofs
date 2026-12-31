import JuncoWheel

namespace A366724.Junco
open Finset 
noncomputable section

set_option maxRecDepth 24000
set_option maxHeartbeats 38000000

theorem wheel7 (t : ℕ) (i : t < 7) : wheel 7 0 0 slots7 W7 t=true :=
  every_at (show every (wheel 7 0 0 slots7 W7) 7=true by decide +kernel) _ i

theorem wheel5 (t : ℕ) (i : t < 5) : wheel 5 5 local5 slots5 W5 t=true :=
  every_at (show every (wheel 5 5 local5 slots5 W5) 5=true by decide +kernel) _ i

theorem wheel9 (t : ℕ) (i : t < 9) : wheel 9 9 local9 slots9 W9 t=true :=
  every_at (show every (wheel 9 9 local9 slots9 W9) 9=true by decide +kernel) _ i

theorem wheel64 (t : ℕ) (i : t < 64) : wheel 64 16 local16 slots64 W64 t=true :=
  every_at (show every (wheel 64 16 local16 slots64 W64) 64=true by decide +kernel) _ i

end
end A366724.Junco
#print axioms A366724.Junco.wheel5
#print axioms A366724.Junco.wheel7
#print axioms A366724.Junco.wheel9
#print axioms A366724.Junco.wheel64
