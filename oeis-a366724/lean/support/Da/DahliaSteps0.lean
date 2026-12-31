import DahliaDeck
namespace A366724.Dahlia

set_option maxRecDepth 48000 in
set_option maxHeartbeats 8700000 in
theorem at12011 : Done entry 12011 := advance 11963 48 (start entry) (by decide +kernel)

set_option maxRecDepth 48000 in
set_option maxHeartbeats 8700000 in
theorem at12059 : Done entry 12059 := advance 12011 48 at12011 (by decide +kernel)

set_option maxRecDepth 48000 in
set_option maxHeartbeats 8700000 in
theorem at12107 : Done entry 12107 := advance 12059 48 at12059 (by decide +kernel)

set_option maxRecDepth 48000 in
set_option maxHeartbeats 8700000 in
theorem at12155 : Done entry 12155 := advance 12107 48 at12107 (by decide +kernel)

set_option maxRecDepth 48000 in
set_option maxHeartbeats 8700000 in
theorem at12203 : Done entry 12203 := advance 12155 48 at12155 (by decide +kernel)

set_option maxRecDepth 48000 in
set_option maxHeartbeats 8700000 in
theorem at12251 : Done entry 12251 := advance 12203 48 at12203 (by decide +kernel)

end A366724.Dahlia
#print axioms A366724.Dahlia.at12251
