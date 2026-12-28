import HazelExclusions
import HazelLane8n3
import HazelLane8n2
import HazelLane8n1
import HazelLane8p0
import HazelLane8p1
import HazelLane8p2
import HazelLane8p3
import HazelLane16n2
import HazelLane16n1
import HazelLane16p0
import HazelLane16p1
import HazelLane16p2
import HazelLane24n2
import HazelLane24n1
import HazelLane24p0
import HazelLane24p1
import HazelLane24p2
import HazelLane48n1
import HazelLane48p0
import HazelLane48p1
namespace A366724.Rowan.Hazel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked8 : Covered 8 19920000 (classified 8) :=
  covered (m:=3) (by decide) (by decide)
  (paste (l:=(-3)) (n:=3) (r₀:=0) (m:=4) (j:=7)
      (paste (l:=(-3)) (n:=1) (r₀:=(-2)) (m:=2) (j:=3)
      (rowset8n3 (classified 8) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset8n2 (classified 8) (read_hits witness8n2))
      (rowset8n1 (classified 8) (read_hits witness8n1)) (by decide) (by decide)) (by decide) (by decide))
      (paste (l:=0) (n:=2) (r₀:=2) (m:=2) (j:=4)
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      (rowset8p0 (classified 8) (read_hits witness8p0))
      (rowset8p1 (classified 8) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide))
      (paste (l:=2) (n:=1) (r₀:=3) (m:=1) (j:=2)
      (rowset8p2 (classified 8) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset8p3 (classified 8) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked16 : Covered 16 31620000 (classified 16) :=
  covered (m:=2) (by decide) (by decide)
  (paste (l:=(-2)) (n:=2) (r₀:=0) (m:=3) (j:=5)
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset16n2 (classified 16) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset16n1 (classified 16) (read_hits witness16n1)) (by decide) (by decide))
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      (rowset16p0 (classified 16) (read_hits witness16p0))
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      (rowset16p1 (classified 16) (read_hits witness16p1))
      (rowset16p2 (classified 16) (by intro y m;exact False.elim (List.not_mem_nil m))) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked24 : Covered 24 41430000 (classified 24) :=
  covered (m:=2) (by decide) (by decide)
  (paste (l:=(-2)) (n:=2) (r₀:=0) (m:=3) (j:=5)
      (paste (l:=(-2)) (n:=1) (r₀:=(-1)) (m:=1) (j:=2)
      (rowset24n2 (classified 24) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset24n1 (classified 24) (read_hits witness24n1)) (by decide) (by decide))
      (paste (l:=0) (n:=1) (r₀:=1) (m:=2) (j:=3)
      (rowset24p0 (classified 24) (read_hits witness24p0))
      (paste (l:=1) (n:=1) (r₀:=2) (m:=1) (j:=2)
      (rowset24p1 (classified 24) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (rowset24p2 (classified 24) (read_hits witness24p2)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem checked48 : Covered 48 65770000 (classified 48) :=
  covered (m:=1) (by decide) (by decide)
  (paste (l:=(-1)) (n:=1) (r₀:=0) (m:=2) (j:=3)
      (rowset48n1 (classified 48) (by intro y m;exact False.elim (List.not_mem_nil m)))
      (paste (l:=0) (n:=1) (r₀:=1) (m:=1) (j:=2)
      (rowset48p0 (classified 48) (read_hits witness48p0))
      (rowset48p1 (classified 48) (read_hits witness48p1)) (by decide) (by decide)) (by decide) (by decide))


end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.checked8
#print axioms A366724.Rowan.Hazel.checked16
#print axioms A366724.Rowan.Hazel.checked24
#print axioms A366724.Rowan.Hazel.checked48
