import LarchDeck
import LarchGrid
namespace A366724.Larch

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at60 : Done packed 60 := next_at 0 60 (begin_at packed) (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at120 : Done packed 120 := next_at 60 60 at60 (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at180 : Done packed 180 := next_at 120 60 at120 (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at240 : Done packed 240 := next_at 180 60 at180 (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at300 : Done packed 300 := next_at 240 60 at240 (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at360 : Done packed 360 := next_at 300 60 at300 (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at420 : Done packed 420 := next_at 360 60 at360 (by decide +kernel)

set_option maxHeartbeats 6100000 in
set_option maxRecDepth 42000 in
theorem at480 : Done packed 480 := next_at 420 60 at420 (by decide +kernel)

end A366724.Larch
#print axioms A366724.Larch.at480

