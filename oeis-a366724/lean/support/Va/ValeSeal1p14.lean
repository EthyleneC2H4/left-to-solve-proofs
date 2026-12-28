import ValePage1p14
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p14i0 : (stored1p14.take 14).all (genuine 1 14)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p14i1 : ((stored1p14.drop 14).take 3).all (genuine 1 14)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p14i2 : ((stored1p14.drop 17).take 2).all (genuine 1 14)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p14i3 : ((stored1p14.drop 19).take 2).all (genuine 1 14)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p14i4 : ((stored1p14.drop 21).take 1).all (genuine 1 14)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p14i5 : (stored1p14.drop 22).all (genuine 1 14)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p14 : Valid 1 14 stored1p14 :=
  convert (combine (n:=14) portion1p14i0 (combine (n:=3) portion1p14i1 (combine (n:=2) portion1p14i2 (combine (n:=2) portion1p14i3 (combine (n:=1) portion1p14i4 portion1p14i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1p14
