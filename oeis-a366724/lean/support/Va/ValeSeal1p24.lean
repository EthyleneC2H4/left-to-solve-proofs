import ValePage1p24
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p24i0 : (stored1p24.take 14).all (genuine 1 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p24i1 : ((stored1p24.drop 14).take 3).all (genuine 1 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p24i2 : ((stored1p24.drop 17).take 2).all (genuine 1 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p24i3 : ((stored1p24.drop 19).take 2).all (genuine 1 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p24i4 : ((stored1p24.drop 21).take 1).all (genuine 1 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p24i5 : (stored1p24.drop 22).all (genuine 1 24)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p24 : Valid 1 24 stored1p24 :=
  convert (combine (n:=14) portion1p24i0 (combine (n:=3) portion1p24i1 (combine (n:=2) portion1p24i2 (combine (n:=2) portion1p24i3 (combine (n:=1) portion1p24i4 portion1p24i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1p24
