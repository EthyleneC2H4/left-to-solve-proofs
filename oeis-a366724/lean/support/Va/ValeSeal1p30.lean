import ValePage1p30
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p30i0 : (stored1p30.take 14).all (genuine 1 30)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p30i1 : ((stored1p30.drop 14).take 3).all (genuine 1 30)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p30i2 : ((stored1p30.drop 17).take 2).all (genuine 1 30)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p30i3 : ((stored1p30.drop 19).take 2).all (genuine 1 30)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p30i4 : ((stored1p30.drop 21).take 1).all (genuine 1 30)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p30i5 : (stored1p30.drop 22).all (genuine 1 30)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p30 : Valid 1 30 stored1p30 :=
  convert (combine (n:=14) portion1p30i0 (combine (n:=3) portion1p30i1 (combine (n:=2) portion1p30i2 (combine (n:=2) portion1p30i3 (combine (n:=1) portion1p30i4 portion1p30i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1p30
