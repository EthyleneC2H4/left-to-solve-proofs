import PeakPage3p4
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i0 : (stored3p4.take 14).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i1 : ((stored3p4.drop 14).take 3).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i2 : ((stored3p4.drop 17).take 2).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i3 : ((stored3p4.drop 19).take 2).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i4 : ((stored3p4.drop 21).take 1).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i5 : ((stored3p4.drop 22).take 1).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i6 : ((stored3p4.drop 23).take 1).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i7 : ((stored3p4.drop 24).take 1).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i8 : ((stored3p4.drop 25).take 1).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p4i9 : (stored3p4.drop 26).all (genuine 3 4)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p4 : Valid 3 4 stored3p4 :=
  convert (combine (n:=14) portion3p4i0 (combine (n:=3) portion3p4i1 (combine (n:=2) portion3p4i2 (combine (n:=2) portion3p4i3 (combine (n:=1) portion3p4i4 (combine (n:=1) portion3p4i5 (combine (n:=1) portion3p4i6 (combine (n:=1) portion3p4i7 (combine (n:=1) portion3p4i8 portion3p4i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested3p4
