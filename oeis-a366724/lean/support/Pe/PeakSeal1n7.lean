import PeakPage1n7
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i0 : (stored1n7.take 14).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i1 : ((stored1n7.drop 14).take 3).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i2 : ((stored1n7.drop 17).take 2).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i3 : ((stored1n7.drop 19).take 2).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i4 : ((stored1n7.drop 21).take 1).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i5 : ((stored1n7.drop 22).take 1).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i6 : ((stored1n7.drop 23).take 1).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i7 : ((stored1n7.drop 24).take 1).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i8 : ((stored1n7.drop 25).take 1).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n7i9 : (stored1n7.drop 26).all (genuine 1 (-7))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n7 : Valid 1 (-7) stored1n7 :=
  convert (combine (n:=14) portion1n7i0 (combine (n:=3) portion1n7i1 (combine (n:=2) portion1n7i2 (combine (n:=2) portion1n7i3 (combine (n:=1) portion1n7i4 (combine (n:=1) portion1n7i5 (combine (n:=1) portion1n7i6 (combine (n:=1) portion1n7i7 (combine (n:=1) portion1n7i8 portion1n7i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested1n7
