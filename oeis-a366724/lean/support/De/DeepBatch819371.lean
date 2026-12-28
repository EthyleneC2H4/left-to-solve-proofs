import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got819371 : cover rest 180629 819371 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got819902 : cover rest 180629 819902 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got820433 : cover rest 180629 820433 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got820964 : cover rest 180629 820964 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got821495 : cover rest 180629 821495 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got822026 : cover rest 180629 822026 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got822557 : cover rest 180629 822557 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got823088 : cover rest 180629 823088 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got823619 : cover rest 180629 823619 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got824150 : cover rest 180629 824150 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got824681 : cover rest 180629 824681 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got825212 : cover rest 180629 825212 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got825743 : cover rest 180629 825743 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got826274 : cover rest 180629 826274 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got826805 : cover rest 180629 826805 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got827336 : cover rest 180629 827336 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got827867 : cover rest 180629 827867 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got828398 : cover rest 180629 828398 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got828929 : cover rest 180629 828929 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got829460 : cover rest 180629 829460 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got829991 : cover rest 180629 829991 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got830522 : cover rest 180629 830522 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got831053 : cover rest 180629 831053 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got831584 : cover rest 180629 831584 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got832115 : cover rest 180629 832115 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got832646 : cover rest 180629 832646 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got833177 : cover rest 180629 833177 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got833708 : cover rest 180629 833708 531=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got834239 : cover rest 180629 834239 79=true := by decide +kernel

theorem chunk819371 : Safe 819371 14947 :=
  (union (l:=819371) (n:=7434) (j:=826805) (t:=7513) (union (l:=819371) (n:=3717) (j:=823088) (t:=3717) (union (l:=819371) (n:=1593) (j:=820964) (t:=2124) (union (l:=819371) (n:=531) (j:=819902) (t:=1062) (window (cap:=180629) (l:=819371) (n:=531) clean got819371)
    (union (l:=819902) (n:=531) (j:=820433) (t:=531) (window (cap:=180629) (l:=819902) (n:=531) clean got819902)
    (window (cap:=180629) (l:=820433) (n:=531) clean got820433) (by decide)) (by decide))
    (union (l:=820964) (n:=1062) (j:=822026) (t:=1062) (union (l:=820964) (n:=531) (j:=821495) (t:=531) (window (cap:=180629) (l:=820964) (n:=531) clean got820964)
    (window (cap:=180629) (l:=821495) (n:=531) clean got821495) (by decide))
    (union (l:=822026) (n:=531) (j:=822557) (t:=531) (window (cap:=180629) (l:=822026) (n:=531) clean got822026)
    (window (cap:=180629) (l:=822557) (n:=531) clean got822557) (by decide)) (by decide)) (by decide))
    (union (l:=823088) (n:=1593) (j:=824681) (t:=2124) (union (l:=823088) (n:=531) (j:=823619) (t:=1062) (window (cap:=180629) (l:=823088) (n:=531) clean got823088)
    (union (l:=823619) (n:=531) (j:=824150) (t:=531) (window (cap:=180629) (l:=823619) (n:=531) clean got823619)
    (window (cap:=180629) (l:=824150) (n:=531) clean got824150) (by decide)) (by decide))
    (union (l:=824681) (n:=1062) (j:=825743) (t:=1062) (union (l:=824681) (n:=531) (j:=825212) (t:=531) (window (cap:=180629) (l:=824681) (n:=531) clean got824681)
    (window (cap:=180629) (l:=825212) (n:=531) clean got825212) (by decide))
    (union (l:=825743) (n:=531) (j:=826274) (t:=531) (window (cap:=180629) (l:=825743) (n:=531) clean got825743)
    (window (cap:=180629) (l:=826274) (n:=531) clean got826274) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=826805) (n:=3717) (j:=830522) (t:=3796) (union (l:=826805) (n:=1593) (j:=828398) (t:=2124) (union (l:=826805) (n:=531) (j:=827336) (t:=1062) (window (cap:=180629) (l:=826805) (n:=531) clean got826805)
    (union (l:=827336) (n:=531) (j:=827867) (t:=531) (window (cap:=180629) (l:=827336) (n:=531) clean got827336)
    (window (cap:=180629) (l:=827867) (n:=531) clean got827867) (by decide)) (by decide))
    (union (l:=828398) (n:=1062) (j:=829460) (t:=1062) (union (l:=828398) (n:=531) (j:=828929) (t:=531) (window (cap:=180629) (l:=828398) (n:=531) clean got828398)
    (window (cap:=180629) (l:=828929) (n:=531) clean got828929) (by decide))
    (union (l:=829460) (n:=531) (j:=829991) (t:=531) (window (cap:=180629) (l:=829460) (n:=531) clean got829460)
    (window (cap:=180629) (l:=829991) (n:=531) clean got829991) (by decide)) (by decide)) (by decide))
    (union (l:=830522) (n:=2124) (j:=832646) (t:=1672) (union (l:=830522) (n:=1062) (j:=831584) (t:=1062) (union (l:=830522) (n:=531) (j:=831053) (t:=531) (window (cap:=180629) (l:=830522) (n:=531) clean got830522)
    (window (cap:=180629) (l:=831053) (n:=531) clean got831053) (by decide))
    (union (l:=831584) (n:=531) (j:=832115) (t:=531) (window (cap:=180629) (l:=831584) (n:=531) clean got831584)
    (window (cap:=180629) (l:=832115) (n:=531) clean got832115) (by decide)) (by decide))
    (union (l:=832646) (n:=1062) (j:=833708) (t:=610) (union (l:=832646) (n:=531) (j:=833177) (t:=531) (window (cap:=180629) (l:=832646) (n:=531) clean got832646)
    (window (cap:=180629) (l:=833177) (n:=531) clean got833177) (by decide))
    (union (l:=833708) (n:=531) (j:=834239) (t:=79) (window (cap:=180629) (l:=833708) (n:=531) clean got833708)
    (window (cap:=180629) (l:=834239) (n:=79) clean got834239) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk819371
