import PeakPage1p10
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i0 : (stored1p10.take 14).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i1 : ((stored1p10.drop 14).take 3).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i2 : ((stored1p10.drop 17).take 2).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i3 : ((stored1p10.drop 19).take 2).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i4 : ((stored1p10.drop 21).take 1).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i5 : ((stored1p10.drop 22).take 1).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i6 : ((stored1p10.drop 23).take 1).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i7 : ((stored1p10.drop 24).take 1).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i8 : ((stored1p10.drop 25).take 1).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p10i9 : (stored1p10.drop 26).all (genuine 1 10)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p10 : Valid 1 10 stored1p10 :=
  convert (combine (n:=14) portion1p10i0 (combine (n:=3) portion1p10i1 (combine (n:=2) portion1p10i2 (combine (n:=2) portion1p10i3 (combine (n:=1) portion1p10i4 (combine (n:=1) portion1p10i5 (combine (n:=1) portion1p10i6 (combine (n:=1) portion1p10i7 (combine (n:=1) portion1p10i8 portion1p10i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested1p10
