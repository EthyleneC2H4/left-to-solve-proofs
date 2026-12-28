import PeakPage1p1
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i0 : (stored1p1.take 14).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i1 : ((stored1p1.drop 14).take 3).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i2 : ((stored1p1.drop 17).take 2).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i3 : ((stored1p1.drop 19).take 2).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i4 : ((stored1p1.drop 21).take 1).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i5 : ((stored1p1.drop 22).take 1).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i6 : ((stored1p1.drop 23).take 1).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i7 : ((stored1p1.drop 24).take 1).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i8 : ((stored1p1.drop 25).take 1).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p1i9 : (stored1p1.drop 26).all (genuine 1 1)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p1 : Valid 1 1 stored1p1 :=
  convert (combine (n:=14) portion1p1i0 (combine (n:=3) portion1p1i1 (combine (n:=2) portion1p1i2 (combine (n:=2) portion1p1i3 (combine (n:=1) portion1p1i4 (combine (n:=1) portion1p1i5 (combine (n:=1) portion1p1i6 (combine (n:=1) portion1p1i7 (combine (n:=1) portion1p1i8 portion1p1i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested1p1
