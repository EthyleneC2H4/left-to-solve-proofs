import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at108947 : batch kept 108947 16 = true := by decide +kernel
theorem tested108947 : Done 108947 108963 := lane at108947
theorem at108963 : batch kept 108963 16 = true := by decide +kernel
theorem tested108963 : Done 108963 108979 := lane at108963
theorem at108979 : batch kept 108979 16 = true := by decide +kernel
theorem tested108979 : Done 108979 108995 := lane at108979
theorem at108995 : batch kept 108995 16 = true := by decide +kernel
theorem tested108995 : Done 108995 109011 := lane at108995
theorem at109011 : batch kept 109011 16 = true := by decide +kernel
theorem tested109011 : Done 109011 109027 := lane at109011
theorem at109027 : batch kept 109027 16 = true := by decide +kernel
theorem tested109027 : Done 109027 109043 := lane at109027
theorem at109043 : batch kept 109043 16 = true := by decide +kernel
theorem tested109043 : Done 109043 109059 := lane at109043
theorem at109059 : batch kept 109059 16 = true := by decide +kernel
theorem tested109059 : Done 109059 109075 := lane at109059
theorem at109075 : batch kept 109075 16 = true := by decide +kernel
theorem tested109075 : Done 109075 109091 := lane at109075
theorem at109091 : batch kept 109091 16 = true := by decide +kernel
theorem tested109091 : Done 109091 109107 := lane at109091
theorem at109107 : batch kept 109107 16 = true := by decide +kernel
theorem tested109107 : Done 109107 109123 := lane at109107
theorem at109123 : batch kept 109123 16 = true := by decide +kernel
theorem tested109123 : Done 109123 109139 := lane at109123
theorem at109139 : batch kept 109139 16 = true := by decide +kernel
theorem tested109139 : Done 109139 109155 := lane at109139
theorem at109155 : batch kept 109155 16 = true := by decide +kernel
theorem tested109155 : Done 109155 109171 := lane at109155
theorem at109171 : batch kept 109171 16 = true := by decide +kernel
theorem tested109171 : Done 109171 109187 := lane at109171
theorem at109187 : batch kept 109187 16 = true := by decide +kernel
theorem tested109187 : Done 109187 109203 := lane at109187
theorem at109203 : batch kept 109203 16 = true := by decide +kernel
theorem tested109203 : Done 109203 109219 := lane at109203
theorem at109219 : batch kept 109219 16 = true := by decide +kernel
theorem tested109219 : Done 109219 109235 := lane at109219
theorem at109235 : batch kept 109235 16 = true := by decide +kernel
theorem tested109235 : Done 109235 109251 := lane at109235
theorem at109251 : batch kept 109251 16 = true := by decide +kernel
theorem tested109251 : Done 109251 109267 := lane at109251
theorem at109267 : batch kept 109267 16 = true := by decide +kernel
theorem tested109267 : Done 109267 109283 := lane at109267
theorem at109283 : batch kept 109283 16 = true := by decide +kernel
theorem tested109283 : Done 109283 109299 := lane at109283
theorem at109299 : batch kept 109299 16 = true := by decide +kernel
theorem tested109299 : Done 109299 109315 := lane at109299
theorem at109315 : batch kept 109315 16 = true := by decide +kernel
theorem tested109315 : Done 109315 109331 := lane at109315
theorem at109331 : batch kept 109331 16 = true := by decide +kernel
theorem tested109331 : Done 109331 109347 := lane at109331
theorem at109347 : batch kept 109347 16 = true := by decide +kernel
theorem tested109347 : Done 109347 109363 := lane at109347
theorem at109363 : batch kept 109363 16 = true := by decide +kernel
theorem tested109363 : Done 109363 109379 := lane at109363
theorem at109379 : batch kept 109379 16 = true := by decide +kernel
theorem tested109379 : Done 109379 109395 := lane at109379
theorem at109395 : batch kept 109395 16 = true := by decide +kernel
theorem tested109395 : Done 109395 109411 := lane at109395
theorem at109411 : batch kept 109411 16 = true := by decide +kernel
theorem tested109411 : Done 109411 109427 := lane at109411

theorem page108947 : Done 108947 109427 :=
  (pair (pair (pair (pair tested108947 (pair tested108963 tested108979)) (pair (pair tested108995 tested109011) (pair tested109027 tested109043))) (pair (pair (pair tested109059 tested109075) (pair tested109091 tested109107)) (pair (pair tested109123 tested109139) (pair tested109155 tested109171)))) (pair (pair (pair tested109187 (pair tested109203 tested109219)) (pair (pair tested109235 tested109251) (pair tested109267 tested109283))) (pair (pair (pair tested109299 tested109315) (pair tested109331 tested109347)) (pair (pair tested109363 tested109379) (pair tested109395 tested109411)))))

end A366724.Junco
#print axioms A366724.Junco.page108947
