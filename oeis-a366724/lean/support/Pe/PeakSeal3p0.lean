import PeakPage3p0
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i0 : (stored3p0.take 14).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i1 : ((stored3p0.drop 14).take 3).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i2 : ((stored3p0.drop 17).take 2).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i3 : ((stored3p0.drop 19).take 2).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i4 : ((stored3p0.drop 21).take 1).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i5 : ((stored3p0.drop 22).take 1).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i6 : ((stored3p0.drop 23).take 1).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i7 : ((stored3p0.drop 24).take 1).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i8 : ((stored3p0.drop 25).take 1).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p0i9 : (stored3p0.drop 26).all (genuine 3 0)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p0 : Valid 3 0 stored3p0 :=
  convert (combine (n:=14) portion3p0i0 (combine (n:=3) portion3p0i1 (combine (n:=2) portion3p0i2 (combine (n:=2) portion3p0i3 (combine (n:=1) portion3p0i4 (combine (n:=1) portion3p0i5 (combine (n:=1) portion3p0i6 (combine (n:=1) portion3p0i7 (combine (n:=1) portion3p0i8 portion3p0i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested3p0
