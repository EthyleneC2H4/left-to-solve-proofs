import OpenSound
namespace A366724.Opening
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band10000 : region 10000 292 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band10292 : region 10292 302 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band10594 : region 10594 312 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band10906 : region 10906 321 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band11227 : region 11227 329 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band11556 : region 11556 338 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band11894 : region 11894 346 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band12240 : region 12240 355 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band12595 : region 12595 362 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band12957 : region 12957 368 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band13325 : region 13325 376 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band13701 : region 13701 383 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band14084 : region 14084 388 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band14472 : region 14472 393 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band14865 : region 14865 399 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band15264 : region 15264 404 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band15668 : region 15668 408 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band16076 : region 16076 412 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band16488 : region 16488 417 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band16905 : region 16905 422 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band17327 : region 17327 423 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band17750 : region 17750 427 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band18177 : region 18177 431 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band18608 : region 18608 433 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band19041 : region 19041 435 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band19476 : region 19476 438 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band19914 : region 19914 441 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band20355 : region 20355 441 = true := by decide +kernel
set_option maxHeartbeats 30000000 in
set_option maxRecDepth 30000 in
theorem band20796 : region 20796 204 = true := by decide +kernel
theorem origin10000 : RangeOK 10000 21000 :=
  (merge (merge (merge (merge (validated band10000) (merge (validated band10292) (validated band10594))) (merge (merge (validated band10906) (validated band11227)) (merge (validated band11556) (validated band11894)))) (merge (merge (validated band12240) (merge (validated band12595) (validated band12957))) (merge (merge (validated band13325) (validated band13701)) (merge (validated band14084) (validated band14472))))) (merge (merge (merge (validated band14865) (merge (validated band15264) (validated band15668))) (merge (merge (validated band16076) (validated band16488)) (merge (validated band16905) (validated band17327)))) (merge (merge (merge (validated band17750) (validated band18177)) (merge (validated band18608) (validated band19041))) (merge (merge (validated band19476) (validated band19914)) (merge (validated band20355) (validated band20796))))))
end A366724.Opening
#print axioms A366724.Opening.origin10000
