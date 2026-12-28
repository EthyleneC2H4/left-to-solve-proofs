import ArkGrid
import ArkG24n7
import ArkG24n6
import ArkG24n5
import ArkG24n4
import ArkG24n3
import ArkG24n2
import ArkG24n1
import ArkG24a0
import ArkG24a1
import ArkG24a2
import ArkG24a3
import ArkG24a4
import ArkG24a5
import ArkG24a6
import ArkG24a7

namespace A366724.Ark
theorem range24n7 : Strip 528400 24 hits24 mods24 (-7) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n7s0)
    (stitch (j:=1764) (of_test range24n7s1)
    (of_test range24n7s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24n6 : Strip 528400 24 hits24 mods24 (-6) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n6s0)
    (stitch (j:=1764) (of_test range24n6s1)
    (of_test range24n6s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24n5 : Strip 528400 24 hits24 mods24 (-5) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n5s0)
    (stitch (j:=1764) (of_test range24n5s1)
    (of_test range24n5s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24n4 : Strip 528400 24 hits24 mods24 (-4) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n4s0)
    (stitch (j:=1764) (of_test range24n4s1)
    (of_test range24n4s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24n3 : Strip 528400 24 hits24 mods24 (-3) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n3s0)
    (stitch (j:=1764) (of_test range24n3s1)
    (of_test range24n3s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24n2 : Strip 528400 24 hits24 mods24 (-2) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n2s0)
    (stitch (j:=1764) (of_test range24n2s1)
    (of_test range24n2s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24n1 : Strip 528400 24 hits24 mods24 (-1) 1 :=
  of_pane (stitch (j:=2645) (of_test range24n1s0)
    (stitch (j:=1764) (of_test range24n1s1)
    (of_test range24n1s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a0 : Strip 528400 24 hits24 mods24 0 1 :=
  of_pane (stitch (j:=2645) (of_test range24a0s0)
    (stitch (j:=1764) (of_test range24a0s1)
    (of_test range24a0s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a1 : Strip 528400 24 hits24 mods24 1 1 :=
  of_pane (stitch (j:=2645) (of_test range24a1s0)
    (stitch (j:=1764) (of_test range24a1s1)
    (of_test range24a1s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a2 : Strip 528400 24 hits24 mods24 2 1 :=
  of_pane (stitch (j:=2645) (of_test range24a2s0)
    (stitch (j:=1764) (of_test range24a2s1)
    (of_test range24a2s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a3 : Strip 528400 24 hits24 mods24 3 1 :=
  of_pane (stitch (j:=2645) (of_test range24a3s0)
    (stitch (j:=1764) (of_test range24a3s1)
    (of_test range24a3s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a4 : Strip 528400 24 hits24 mods24 4 1 :=
  of_pane (stitch (j:=2645) (of_test range24a4s0)
    (stitch (j:=1764) (of_test range24a4s1)
    (of_test range24a4s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a5 : Strip 528400 24 hits24 mods24 5 1 :=
  of_pane (stitch (j:=2645) (of_test range24a5s0)
    (stitch (j:=1764) (of_test range24a5s1)
    (of_test range24a5s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a6 : Strip 528400 24 hits24 mods24 6 1 :=
  of_pane (stitch (j:=2645) (of_test range24a6s0)
    (stitch (j:=1764) (of_test range24a6s1)
    (of_test range24a6s2) (by decide) (by decide)) (by decide) (by decide))

theorem range24a7 : Strip 528400 24 hits24 mods24 7 1 :=
  of_pane (stitch (j:=2645) (of_test range24a7s0)
    (stitch (j:=1764) (of_test range24a7s1)
    (of_test range24a7s2) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 1000000 in
theorem cover24 : Covered 24 528400 hits24 :=
  covered (m:=7) (by decide) valid24 (by decide)
  (paste (j:=15) (paste (j:=7) (paste (j:=3) range24n7
    (paste (j:=2) range24n6
    range24n5 (by decide) (by decide)) (by decide) (by decide))
    (paste (j:=4) (paste (j:=2) range24n4
    range24n3 (by decide) (by decide))
    (paste (j:=2) range24n2
    range24n1 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
    (paste (j:=8) (paste (j:=4) (paste (j:=2) range24a0
    range24a1 (by decide) (by decide))
    (paste (j:=2) range24a2
    range24a3 (by decide) (by decide)) (by decide) (by decide))
    (paste (j:=4) (paste (j:=2) range24a4
    range24a5 (by decide) (by decide))
    (paste (j:=2) range24a6
    range24a7 (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

end A366724.Ark
#print axioms A366724.Ark.cover24
