import PeakPage6n2
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i0 : (stored6n2.take 14).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i1 : ((stored6n2.drop 14).take 3).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i2 : ((stored6n2.drop 17).take 2).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i3 : ((stored6n2.drop 19).take 2).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i4 : ((stored6n2.drop 21).take 1).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i5 : ((stored6n2.drop 22).take 1).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i6 : ((stored6n2.drop 23).take 1).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i7 : ((stored6n2.drop 24).take 1).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i8 : ((stored6n2.drop 25).take 1).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6n2i9 : (stored6n2.drop 26).all (genuine 6 (-2))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested6n2 : Valid 6 (-2) stored6n2 :=
  convert (combine (n:=14) portion6n2i0 (combine (n:=3) portion6n2i1 (combine (n:=2) portion6n2i2 (combine (n:=2) portion6n2i3 (combine (n:=1) portion6n2i4 (combine (n:=1) portion6n2i5 (combine (n:=1) portion6n2i6 (combine (n:=1) portion6n2i7 (combine (n:=1) portion6n2i8 portion6n2i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested6n2
