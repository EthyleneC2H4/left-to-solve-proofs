import PeakPage6p5
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i0 : (stored6p5.take 14).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i1 : ((stored6p5.drop 14).take 3).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i2 : ((stored6p5.drop 17).take 2).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i3 : ((stored6p5.drop 19).take 2).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i4 : ((stored6p5.drop 21).take 1).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i5 : ((stored6p5.drop 22).take 1).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i6 : ((stored6p5.drop 23).take 1).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i7 : ((stored6p5.drop 24).take 1).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i8 : ((stored6p5.drop 25).take 1).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion6p5i9 : (stored6p5.drop 26).all (genuine 6 5)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested6p5 : Valid 6 5 stored6p5 :=
  convert (combine (n:=14) portion6p5i0 (combine (n:=3) portion6p5i1 (combine (n:=2) portion6p5i2 (combine (n:=2) portion6p5i3 (combine (n:=1) portion6p5i4 (combine (n:=1) portion6p5i5 (combine (n:=1) portion6p5i6 (combine (n:=1) portion6p5i7 (combine (n:=1) portion6p5i8 portion6p5i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested6p5
