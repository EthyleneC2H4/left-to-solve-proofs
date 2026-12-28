import PoolSound
namespace A366724.Pool

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_297 : Clear 37 100 23 3 297 708 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_708 : Clear 37 100 23 3 708 1222 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_1222 : Clear 37 100 23 3 1222 1766 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_1766 : Clear 37 100 23 3 1766 2316 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_2316 : Clear 37 100 23 3 2316 2866 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_2866 : Clear 37 100 23 3 2866 3423 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_3423 : Clear 37 100 23 3 3423 3983 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_3983 : Clear 37 100 23 3 3983 4546 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_4546 : Clear 37 100 23 3 4546 5110 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_5110 : Clear 37 100 23 3 5110 5675 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_5675 : Clear 37 100 23 3 5675 6239 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_6239 : Clear 37 100 23 3 6239 6802 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_6802 : Clear 37 100 23 3 6802 7374 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_7374 : Clear 37 100 23 3 7374 7948 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_7948 : Clear 37 100 23 3 7948 8520 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_8520 : Clear 37 100 23 3 8520 9089 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_9089 : Clear 37 100 23 3 9089 9655 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_9655 : Clear 37 100 23 3 9655 10230 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_10230 : Clear 37 100 23 3 10230 10817 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_10817 : Clear 37 100 23 3 10817 11419 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_11419 : Clear 37 100 23 3 11419 12017 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_12017 : Clear 37 100 23 3 12017 12612 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_12612 : Clear 37 100 23 3 12612 13211 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_13211 : Clear 37 100 23 3 13211 13810 := cleared (by decide +kernel)

set_option maxHeartbeats 30000000 in
set_option maxRecDepth 24000 in
theorem p37_100_13810 : Clear 37 100 23 3 13810 13964 := cleared (by decide +kernel)

theorem certified100 : Clear 37 100 23 3 297 13964 :=
  (chain (chain (chain (chain (chain p37_100_297 p37_100_708) (chain p37_100_1222 p37_100_1766)) (chain (chain p37_100_2316 p37_100_2866) (chain p37_100_3423 p37_100_3983))) (chain (chain (chain p37_100_4546 p37_100_5110) (chain p37_100_5675 p37_100_6239)) (chain (chain p37_100_6802 p37_100_7374) (chain p37_100_7948 p37_100_8520)))) (chain (chain (chain (chain p37_100_9089 p37_100_9655) (chain p37_100_10230 p37_100_10817)) (chain (chain p37_100_11419 p37_100_12017) (chain p37_100_12612 p37_100_13211))) p37_100_13810))

end A366724.Pool
#print axioms A366724.Pool.certified100
