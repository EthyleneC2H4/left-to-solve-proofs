import PeakPage1n8
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i0 : (stored1n8.take 14).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i1 : ((stored1n8.drop 14).take 3).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i2 : ((stored1n8.drop 17).take 2).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i3 : ((stored1n8.drop 19).take 2).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i4 : ((stored1n8.drop 21).take 1).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i5 : ((stored1n8.drop 22).take 1).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i6 : ((stored1n8.drop 23).take 1).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i7 : ((stored1n8.drop 24).take 1).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i8 : ((stored1n8.drop 25).take 1).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n8i9 : (stored1n8.drop 26).all (genuine 1 (-8))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n8 : Valid 1 (-8) stored1n8 :=
  convert (combine (n:=14) portion1n8i0 (combine (n:=3) portion1n8i1 (combine (n:=2) portion1n8i2 (combine (n:=2) portion1n8i3 (combine (n:=1) portion1n8i4 (combine (n:=1) portion1n8i5 (combine (n:=1) portion1n8i6 (combine (n:=1) portion1n8i7 (combine (n:=1) portion1n8i8 portion1n8i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested1n8
