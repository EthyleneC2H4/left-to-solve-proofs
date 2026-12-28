import PeakPage1n4
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i0 : (stored1n4.take 14).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i1 : ((stored1n4.drop 14).take 3).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i2 : ((stored1n4.drop 17).take 2).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i3 : ((stored1n4.drop 19).take 2).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i4 : ((stored1n4.drop 21).take 1).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i5 : ((stored1n4.drop 22).take 1).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i6 : ((stored1n4.drop 23).take 1).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i7 : ((stored1n4.drop 24).take 1).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i8 : ((stored1n4.drop 25).take 1).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n4i9 : (stored1n4.drop 26).all (genuine 1 (-4))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n4 : Valid 1 (-4) stored1n4 :=
  convert (combine (n:=14) portion1n4i0 (combine (n:=3) portion1n4i1 (combine (n:=2) portion1n4i2 (combine (n:=2) portion1n4i3 (combine (n:=1) portion1n4i4 (combine (n:=1) portion1n4i5 (combine (n:=1) portion1n4i6 (combine (n:=1) portion1n4i7 (combine (n:=1) portion1n4i8 portion1n4i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested1n4
