import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at107987 : batch kept 107987 16 = true := by decide +kernel
theorem tested107987 : Done 107987 108003 := lane at107987
theorem at108003 : batch kept 108003 16 = true := by decide +kernel
theorem tested108003 : Done 108003 108019 := lane at108003
theorem at108019 : batch kept 108019 16 = true := by decide +kernel
theorem tested108019 : Done 108019 108035 := lane at108019
theorem at108035 : batch kept 108035 16 = true := by decide +kernel
theorem tested108035 : Done 108035 108051 := lane at108035
theorem at108051 : batch kept 108051 16 = true := by decide +kernel
theorem tested108051 : Done 108051 108067 := lane at108051
theorem at108067 : batch kept 108067 16 = true := by decide +kernel
theorem tested108067 : Done 108067 108083 := lane at108067
theorem at108083 : batch kept 108083 16 = true := by decide +kernel
theorem tested108083 : Done 108083 108099 := lane at108083
theorem at108099 : batch kept 108099 16 = true := by decide +kernel
theorem tested108099 : Done 108099 108115 := lane at108099
theorem at108115 : batch kept 108115 16 = true := by decide +kernel
theorem tested108115 : Done 108115 108131 := lane at108115
theorem at108131 : batch kept 108131 16 = true := by decide +kernel
theorem tested108131 : Done 108131 108147 := lane at108131
theorem at108147 : batch kept 108147 16 = true := by decide +kernel
theorem tested108147 : Done 108147 108163 := lane at108147
theorem at108163 : batch kept 108163 16 = true := by decide +kernel
theorem tested108163 : Done 108163 108179 := lane at108163
theorem at108179 : batch kept 108179 16 = true := by decide +kernel
theorem tested108179 : Done 108179 108195 := lane at108179
theorem at108195 : batch kept 108195 16 = true := by decide +kernel
theorem tested108195 : Done 108195 108211 := lane at108195
theorem at108211 : batch kept 108211 16 = true := by decide +kernel
theorem tested108211 : Done 108211 108227 := lane at108211
theorem at108227 : batch kept 108227 16 = true := by decide +kernel
theorem tested108227 : Done 108227 108243 := lane at108227
theorem at108243 : batch kept 108243 16 = true := by decide +kernel
theorem tested108243 : Done 108243 108259 := lane at108243
theorem at108259 : batch kept 108259 16 = true := by decide +kernel
theorem tested108259 : Done 108259 108275 := lane at108259
theorem at108275 : batch kept 108275 16 = true := by decide +kernel
theorem tested108275 : Done 108275 108291 := lane at108275
theorem at108291 : batch kept 108291 16 = true := by decide +kernel
theorem tested108291 : Done 108291 108307 := lane at108291
theorem at108307 : batch kept 108307 16 = true := by decide +kernel
theorem tested108307 : Done 108307 108323 := lane at108307
theorem at108323 : batch kept 108323 16 = true := by decide +kernel
theorem tested108323 : Done 108323 108339 := lane at108323
theorem at108339 : batch kept 108339 16 = true := by decide +kernel
theorem tested108339 : Done 108339 108355 := lane at108339
theorem at108355 : batch kept 108355 16 = true := by decide +kernel
theorem tested108355 : Done 108355 108371 := lane at108355
theorem at108371 : batch kept 108371 16 = true := by decide +kernel
theorem tested108371 : Done 108371 108387 := lane at108371
theorem at108387 : batch kept 108387 16 = true := by decide +kernel
theorem tested108387 : Done 108387 108403 := lane at108387
theorem at108403 : batch kept 108403 16 = true := by decide +kernel
theorem tested108403 : Done 108403 108419 := lane at108403
theorem at108419 : batch kept 108419 16 = true := by decide +kernel
theorem tested108419 : Done 108419 108435 := lane at108419
theorem at108435 : batch kept 108435 16 = true := by decide +kernel
theorem tested108435 : Done 108435 108451 := lane at108435
theorem at108451 : batch kept 108451 16 = true := by decide +kernel
theorem tested108451 : Done 108451 108467 := lane at108451

theorem page107987 : Done 107987 108467 :=
  (pair (pair (pair (pair tested107987 (pair tested108003 tested108019)) (pair (pair tested108035 tested108051) (pair tested108067 tested108083))) (pair (pair (pair tested108099 tested108115) (pair tested108131 tested108147)) (pair (pair tested108163 tested108179) (pair tested108195 tested108211)))) (pair (pair (pair tested108227 (pair tested108243 tested108259)) (pair (pair tested108275 tested108291) (pair tested108307 tested108323))) (pair (pair (pair tested108339 tested108355) (pair tested108371 tested108387)) (pair (pair tested108403 tested108419) (pair tested108435 tested108451)))))

end A366724.Junco
#print axioms A366724.Junco.page107987
