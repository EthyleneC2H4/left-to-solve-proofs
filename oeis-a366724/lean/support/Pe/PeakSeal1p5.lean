import PeakPage1p5
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i0 : (stored1p5.take 14).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i1 : ((stored1p5.drop 14).take 3).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i2 : ((stored1p5.drop 17).take 2).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i3 : ((stored1p5.drop 19).take 2).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i4 : ((stored1p5.drop 21).take 1).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i5 : ((stored1p5.drop 22).take 1).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i6 : ((stored1p5.drop 23).take 1).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i7 : ((stored1p5.drop 24).take 1).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i8 : ((stored1p5.drop 25).take 1).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p5i9 : (stored1p5.drop 26).all (genuine 1 5)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p5 : Valid 1 5 stored1p5 :=
  convert (combine (n:=14) portion1p5i0 (combine (n:=3) portion1p5i1 (combine (n:=2) portion1p5i2 (combine (n:=2) portion1p5i3 (combine (n:=1) portion1p5i4 (combine (n:=1) portion1p5i5 (combine (n:=1) portion1p5i6 (combine (n:=1) portion1p5i7 (combine (n:=1) portion1p5i8 portion1p5i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested1p5
