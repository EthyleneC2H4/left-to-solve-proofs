import PeakPage6n5
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i0 : (stored6n5.take 14).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i1 : ((stored6n5.drop 14).take 3).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i2 : ((stored6n5.drop 17).take 2).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i3 : ((stored6n5.drop 19).take 2).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i4 : ((stored6n5.drop 21).take 1).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i5 : ((stored6n5.drop 22).take 1).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i6 : ((stored6n5.drop 23).take 1).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i7 : ((stored6n5.drop 24).take 1).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i8 : ((stored6n5.drop 25).take 1).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n5i9 : (stored6n5.drop 26).all (genuine 6 (-5))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested6n5 : Valid 6 (-5) stored6n5 :=
  convert (combine (n:=14) portion6n5i0 (combine (n:=3) portion6n5i1 (combine (n:=2) portion6n5i2 (combine (n:=2) portion6n5i3 (combine (n:=1) portion6n5i4 (combine (n:=1) portion6n5i5 (combine (n:=1) portion6n5i6 (combine (n:=1) portion6n5i7 (combine (n:=1) portion6n5i8 portion6n5i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested6n5
