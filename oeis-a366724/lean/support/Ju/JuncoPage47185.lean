import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at47185p0 : part 47185 0 = true := by decide +kernel
theorem at47185p1 : part 47185 1 = true := by decide +kernel
theorem at47185p2 : part 47185 2 = true := by decide +kernel
theorem at47185p3 : part 47185 3 = true := by decide +kernel
theorem tested47185 : Done 47185 47186 := one (join at47185p0 at47185p1 at47185p2 at47185p3)
theorem at47186 : batch kept 47186 2 = true := by decide +kernel
theorem tested47186 : Done 47186 47188 := lane at47186
theorem at47188p0 : part 47188 0 = true := by decide +kernel
theorem at47188p1 : part 47188 1 = true := by decide +kernel
theorem at47188p2 : part 47188 2 = true := by decide +kernel
theorem at47188p3 : part 47188 3 = true := by decide +kernel
theorem tested47188 : Done 47188 47189 := one (join at47188p0 at47188p1 at47188p2 at47188p3)
theorem at47189 : batch kept 47189 2 = true := by decide +kernel
theorem tested47189 : Done 47189 47191 := lane at47189
theorem at47191 : job kept 47191 = true := by decide +kernel
theorem tested47191 : Done 47191 47192 := one at47191
theorem at47192 : job kept 47192 = true := by decide +kernel
theorem tested47192 : Done 47192 47193 := one at47192
theorem at47193p0 : part 47193 0 = true := by decide +kernel
theorem at47193p1 : part 47193 1 = true := by decide +kernel
theorem at47193p2 : part 47193 2 = true := by decide +kernel
theorem at47193p3 : part 47193 3 = true := by decide +kernel
theorem tested47193 : Done 47193 47194 := one (join at47193p0 at47193p1 at47193p2 at47193p3)
theorem at47194 : job kept 47194 = true := by decide +kernel
theorem tested47194 : Done 47194 47195 := one at47194
theorem at47195 : job kept 47195 = true := by decide +kernel
theorem tested47195 : Done 47195 47196 := one at47195
theorem at47196p0 : part 47196 0 = true := by decide +kernel
theorem at47196p1 : part 47196 1 = true := by decide +kernel
theorem at47196p2 : part 47196 2 = true := by decide +kernel
theorem at47196p3 : part 47196 3 = true := by decide +kernel
theorem tested47196 : Done 47196 47197 := one (join at47196p0 at47196p1 at47196p2 at47196p3)
theorem at47197 : batch kept 47197 2 = true := by decide +kernel
theorem tested47197 : Done 47197 47199 := lane at47197
theorem at47199 : job kept 47199 = true := by decide +kernel
theorem tested47199 : Done 47199 47200 := one at47199
theorem at47200p0 : part 47200 0 = true := by decide +kernel
theorem at47200p1 : part 47200 1 = true := by decide +kernel
theorem at47200p2 : part 47200 2 = true := by decide +kernel
theorem at47200p3 : part 47200 3 = true := by decide +kernel
theorem tested47200 : Done 47200 47201 := one (join at47200p0 at47200p1 at47200p2 at47200p3)
theorem at47201 : job kept 47201 = true := by decide +kernel
theorem tested47201 : Done 47201 47202 := one at47201
theorem at47202 : job kept 47202 = true := by decide +kernel
theorem tested47202 : Done 47202 47203 := one at47202
theorem at47203 : job kept 47203 = true := by decide +kernel
theorem tested47203 : Done 47203 47204 := one at47203
theorem at47204 : batch kept 47204 2 = true := by decide +kernel
theorem tested47204 : Done 47204 47206 := lane at47204
theorem at47206 : job kept 47206 = true := by decide +kernel
theorem tested47206 : Done 47206 47207 := one at47206
theorem at47207 : batch kept 47207 2 = true := by decide +kernel
theorem tested47207 : Done 47207 47209 := lane at47207
theorem at47209p0 : part 47209 0 = true := by decide +kernel
theorem at47209p1 : part 47209 1 = true := by decide +kernel
theorem at47209p2 : part 47209 2 = true := by decide +kernel
theorem at47209p3 : part 47209 3 = true := by decide +kernel
theorem tested47209 : Done 47209 47210 := one (join at47209p0 at47209p1 at47209p2 at47209p3)
theorem at47210 : job kept 47210 = true := by decide +kernel
theorem tested47210 : Done 47210 47211 := one at47210
theorem at47211 : job kept 47211 = true := by decide +kernel
theorem tested47211 : Done 47211 47212 := one at47211
theorem at47212 : job kept 47212 = true := by decide +kernel
theorem tested47212 : Done 47212 47213 := one at47212
theorem at47213 : job kept 47213 = true := by decide +kernel
theorem tested47213 : Done 47213 47214 := one at47213
theorem at47214 : job kept 47214 = true := by decide +kernel
theorem tested47214 : Done 47214 47215 := one at47214
theorem at47215 : job kept 47215 = true := by decide +kernel
theorem tested47215 : Done 47215 47216 := one at47215
theorem at47216 : job kept 47216 = true := by decide +kernel
theorem tested47216 : Done 47216 47217 := one at47216
theorem at47217 : job kept 47217 = true := by decide +kernel
theorem tested47217 : Done 47217 47218 := one at47217
theorem at47218 : job kept 47218 = true := by decide +kernel
theorem tested47218 : Done 47218 47219 := one at47218
theorem at47219 : job kept 47219 = true := by decide +kernel
theorem tested47219 : Done 47219 47220 := one at47219
theorem at47220 : job kept 47220 = true := by decide +kernel
theorem tested47220 : Done 47220 47221 := one at47220
theorem at47221 : job kept 47221 = true := by decide +kernel
theorem tested47221 : Done 47221 47222 := one at47221
theorem at47222 : batch kept 47222 2 = true := by decide +kernel
theorem tested47222 : Done 47222 47224 := lane at47222
theorem at47224p0 : part 47224 0 = true := by decide +kernel
theorem at47224p1 : part 47224 1 = true := by decide +kernel
theorem at47224p2 : part 47224 2 = true := by decide +kernel
theorem at47224p3 : part 47224 3 = true := by decide +kernel
theorem tested47224 : Done 47224 47225 := one (join at47224p0 at47224p1 at47224p2 at47224p3)
theorem at47225 : job kept 47225 = true := by decide +kernel
theorem tested47225 : Done 47225 47226 := one at47225
theorem at47226 : job kept 47226 = true := by decide +kernel
theorem tested47226 : Done 47226 47227 := one at47226
theorem at47227 : batch kept 47227 2 = true := by decide +kernel
theorem tested47227 : Done 47227 47229 := lane at47227
theorem at47229 : job kept 47229 = true := by decide +kernel
theorem tested47229 : Done 47229 47230 := one at47229
theorem at47230p0 : part 47230 0 = true := by decide +kernel
theorem at47230p1 : part 47230 1 = true := by decide +kernel
theorem at47230p2 : part 47230 2 = true := by decide +kernel
theorem at47230p3 : part 47230 3 = true := by decide +kernel
theorem tested47230 : Done 47230 47231 := one (join at47230p0 at47230p1 at47230p2 at47230p3)
theorem at47231 : batch kept 47231 2 = true := by decide +kernel
theorem tested47231 : Done 47231 47233 := lane at47231
theorem at47233 : job kept 47233 = true := by decide +kernel
theorem tested47233 : Done 47233 47234 := one at47233
theorem at47234 : batch kept 47234 2 = true := by decide +kernel
theorem tested47234 : Done 47234 47236 := lane at47234
theorem at47236p0 : part 47236 0 = true := by decide +kernel
theorem at47236p1 : part 47236 1 = true := by decide +kernel
theorem at47236p2 : part 47236 2 = true := by decide +kernel
theorem at47236p3 : part 47236 3 = true := by decide +kernel
theorem tested47236 : Done 47236 47237 := one (join at47236p0 at47236p1 at47236p2 at47236p3)
theorem at47237 : job kept 47237 = true := by decide +kernel
theorem tested47237 : Done 47237 47238 := one at47237
theorem at47238 : job kept 47238 = true := by decide +kernel
theorem tested47238 : Done 47238 47239 := one at47238
theorem at47239 : job kept 47239 = true := by decide +kernel
theorem tested47239 : Done 47239 47240 := one at47239
theorem at47240 : job kept 47240 = true := by decide +kernel
theorem tested47240 : Done 47240 47241 := one at47240
theorem at47241 : job kept 47241 = true := by decide +kernel
theorem tested47241 : Done 47241 47242 := one at47241
theorem at47242 : job kept 47242 = true := by decide +kernel
theorem tested47242 : Done 47242 47243 := one at47242
theorem at47243 : job kept 47243 = true := by decide +kernel
theorem tested47243 : Done 47243 47244 := one at47243
theorem at47244p0 : part 47244 0 = true := by decide +kernel
theorem at47244p1 : part 47244 1 = true := by decide +kernel
theorem at47244p2 : part 47244 2 = true := by decide +kernel
theorem at47244p3 : part 47244 3 = true := by decide +kernel
theorem tested47244 : Done 47244 47245 := one (join at47244p0 at47244p1 at47244p2 at47244p3)
theorem at47245 : job kept 47245 = true := by decide +kernel
theorem tested47245 : Done 47245 47246 := one at47245
theorem at47246 : batch kept 47246 2 = true := by decide +kernel
theorem tested47246 : Done 47246 47248 := lane at47246
theorem at47248 : job kept 47248 = true := by decide +kernel
theorem tested47248 : Done 47248 47249 := one at47248
theorem at47249 : job kept 47249 = true := by decide +kernel
theorem tested47249 : Done 47249 47250 := one at47249
theorem at47250 : job kept 47250 = true := by decide +kernel
theorem tested47250 : Done 47250 47251 := one at47250
theorem at47251 : job kept 47251 = true := by decide +kernel
theorem tested47251 : Done 47251 47252 := one at47251
theorem at47252 : batch kept 47252 2 = true := by decide +kernel
theorem tested47252 : Done 47252 47254 := lane at47252
theorem at47254 : job kept 47254 = true := by decide +kernel
theorem tested47254 : Done 47254 47255 := one at47254
theorem at47255 : job kept 47255 = true := by decide +kernel
theorem tested47255 : Done 47255 47256 := one at47255
theorem at47256p0 : part 47256 0 = true := by decide +kernel
theorem at47256p1 : part 47256 1 = true := by decide +kernel
theorem at47256p2 : part 47256 2 = true := by decide +kernel
theorem at47256p3 : part 47256 3 = true := by decide +kernel
theorem tested47256 : Done 47256 47257 := one (join at47256p0 at47256p1 at47256p2 at47256p3)
theorem at47257 : job kept 47257 = true := by decide +kernel
theorem tested47257 : Done 47257 47258 := one at47257
theorem at47258 : job kept 47258 = true := by decide +kernel
theorem tested47258 : Done 47258 47259 := one at47258
theorem at47259 : job kept 47259 = true := by decide +kernel
theorem tested47259 : Done 47259 47260 := one at47259
theorem at47260p0 : part 47260 0 = true := by decide +kernel
theorem at47260p1 : part 47260 1 = true := by decide +kernel
theorem at47260p2 : part 47260 2 = true := by decide +kernel
theorem at47260p3 : part 47260 3 = true := by decide +kernel
theorem tested47260 : Done 47260 47261 := one (join at47260p0 at47260p1 at47260p2 at47260p3)
theorem at47261 : batch kept 47261 2 = true := by decide +kernel
theorem tested47261 : Done 47261 47263 := lane at47261
theorem at47263 : job kept 47263 = true := by decide +kernel
theorem tested47263 : Done 47263 47264 := one at47263
theorem at47264 : job kept 47264 = true := by decide +kernel
theorem tested47264 : Done 47264 47265 := one at47264
theorem at47265p0 : part 47265 0 = true := by decide +kernel
theorem at47265p1 : part 47265 1 = true := by decide +kernel
theorem at47265p2 : part 47265 2 = true := by decide +kernel
theorem at47265p3 : part 47265 3 = true := by decide +kernel
theorem tested47265 : Done 47265 47266 := one (join at47265p0 at47265p1 at47265p2 at47265p3)
theorem at47266p0 : part 47266 0 = true := by decide +kernel
theorem at47266p1 : part 47266 1 = true := by decide +kernel
theorem at47266p2 : part 47266 2 = true := by decide +kernel
theorem at47266p3 : part 47266 3 = true := by decide +kernel
theorem tested47266 : Done 47266 47267 := one (join at47266p0 at47266p1 at47266p2 at47266p3)
theorem at47267 : batch kept 47267 2 = true := by decide +kernel
theorem tested47267 : Done 47267 47269 := lane at47267
theorem at47269 : job kept 47269 = true := by decide +kernel
theorem tested47269 : Done 47269 47270 := one at47269
theorem at47270 : batch kept 47270 2 = true := by decide +kernel
theorem tested47270 : Done 47270 47272 := lane at47270
theorem at47272p0 : part 47272 0 = true := by decide +kernel
theorem at47272p1 : part 47272 1 = true := by decide +kernel
theorem at47272p2 : part 47272 2 = true := by decide +kernel
theorem at47272p3 : part 47272 3 = true := by decide +kernel
theorem tested47272 : Done 47272 47273 := one (join at47272p0 at47272p1 at47272p2 at47272p3)
theorem at47273 : job kept 47273 = true := by decide +kernel
theorem tested47273 : Done 47273 47274 := one at47273
theorem at47274 : job kept 47274 = true := by decide +kernel
theorem tested47274 : Done 47274 47275 := one at47274
theorem at47275 : job kept 47275 = true := by decide +kernel
theorem tested47275 : Done 47275 47276 := one at47275
theorem at47276 : batch kept 47276 2 = true := by decide +kernel
theorem tested47276 : Done 47276 47278 := lane at47276
theorem at47278 : job kept 47278 = true := by decide +kernel
theorem tested47278 : Done 47278 47279 := one at47278
theorem at47279 : job kept 47279 = true := by decide +kernel
theorem tested47279 : Done 47279 47280 := one at47279
theorem at47280 : job kept 47280 = true := by decide +kernel
theorem tested47280 : Done 47280 47281 := one at47280
theorem at47281p0 : part 47281 0 = true := by decide +kernel
theorem at47281p1 : part 47281 1 = true := by decide +kernel
theorem at47281p2 : part 47281 2 = true := by decide +kernel
theorem at47281p3 : part 47281 3 = true := by decide +kernel
theorem tested47281 : Done 47281 47282 := one (join at47281p0 at47281p1 at47281p2 at47281p3)
theorem at47282 : batch kept 47282 2 = true := by decide +kernel
theorem tested47282 : Done 47282 47284 := lane at47282
theorem at47284p0 : part 47284 0 = true := by decide +kernel
theorem at47284p1 : part 47284 1 = true := by decide +kernel
theorem at47284p2 : part 47284 2 = true := by decide +kernel
theorem at47284p3 : part 47284 3 = true := by decide +kernel
theorem tested47284 : Done 47284 47285 := one (join at47284p0 at47284p1 at47284p2 at47284p3)
theorem at47285 : job kept 47285 = true := by decide +kernel
theorem tested47285 : Done 47285 47286 := one at47285
theorem at47286 : job kept 47286 = true := by decide +kernel
theorem tested47286 : Done 47286 47287 := one at47286
theorem at47287 : job kept 47287 = true := by decide +kernel
theorem tested47287 : Done 47287 47288 := one at47287
theorem at47288 : job kept 47288 = true := by decide +kernel
theorem tested47288 : Done 47288 47289 := one at47288
theorem at47289 : job kept 47289 = true := by decide +kernel
theorem tested47289 : Done 47289 47290 := one at47289
theorem at47290 : job kept 47290 = true := by decide +kernel
theorem tested47290 : Done 47290 47291 := one at47290
theorem at47291 : job kept 47291 = true := by decide +kernel
theorem tested47291 : Done 47291 47292 := one at47291
theorem at47292 : job kept 47292 = true := by decide +kernel
theorem tested47292 : Done 47292 47293 := one at47292
theorem at47293 : job kept 47293 = true := by decide +kernel
theorem tested47293 : Done 47293 47294 := one at47293
theorem at47294 : batch kept 47294 2 = true := by decide +kernel
theorem tested47294 : Done 47294 47296 := lane at47294
theorem at47296p0 : part 47296 0 = true := by decide +kernel
theorem at47296p1 : part 47296 1 = true := by decide +kernel
theorem at47296p2 : part 47296 2 = true := by decide +kernel
theorem at47296p3 : part 47296 3 = true := by decide +kernel
theorem tested47296 : Done 47296 47297 := one (join at47296p0 at47296p1 at47296p2 at47296p3)
theorem at47297 : job kept 47297 = true := by decide +kernel
theorem tested47297 : Done 47297 47298 := one at47297
theorem at47298 : job kept 47298 = true := by decide +kernel
theorem tested47298 : Done 47298 47299 := one at47298
theorem at47299 : job kept 47299 = true := by decide +kernel
theorem tested47299 : Done 47299 47300 := one at47299
theorem at47300 : job kept 47300 = true := by decide +kernel
theorem tested47300 : Done 47300 47301 := one at47300
theorem at47301 : job kept 47301 = true := by decide +kernel
theorem tested47301 : Done 47301 47302 := one at47301
theorem at47302 : job kept 47302 = true := by decide +kernel
theorem tested47302 : Done 47302 47303 := one at47302
theorem at47303 : job kept 47303 = true := by decide +kernel
theorem tested47303 : Done 47303 47304 := one at47303
theorem at47304 : job kept 47304 = true := by decide +kernel
theorem tested47304 : Done 47304 47305 := one at47304
theorem at47305p0 : part 47305 0 = true := by decide +kernel
theorem at47305p1 : part 47305 1 = true := by decide +kernel
theorem at47305p2 : part 47305 2 = true := by decide +kernel
theorem at47305p3 : part 47305 3 = true := by decide +kernel
theorem tested47305 : Done 47305 47306 := one (join at47305p0 at47305p1 at47305p2 at47305p3)
theorem at47306 : batch kept 47306 2 = true := by decide +kernel
theorem tested47306 : Done 47306 47308 := lane at47306
theorem at47308p0 : part 47308 0 = true := by decide +kernel
theorem at47308p1 : part 47308 1 = true := by decide +kernel
theorem at47308p2 : part 47308 2 = true := by decide +kernel
theorem at47308p3 : part 47308 3 = true := by decide +kernel
theorem tested47308 : Done 47308 47309 := one (join at47308p0 at47308p1 at47308p2 at47308p3)
theorem at47309 : job kept 47309 = true := by decide +kernel
theorem tested47309 : Done 47309 47310 := one at47309
theorem at47310 : job kept 47310 = true := by decide +kernel
theorem tested47310 : Done 47310 47311 := one at47310
theorem at47311 : job kept 47311 = true := by decide +kernel
theorem tested47311 : Done 47311 47312 := one at47311
theorem at47312 : job kept 47312 = true := by decide +kernel
theorem tested47312 : Done 47312 47313 := one at47312
theorem at47313 : job kept 47313 = true := by decide +kernel
theorem tested47313 : Done 47313 47314 := one at47313
theorem at47314p0 : part 47314 0 = true := by decide +kernel
theorem at47314p1 : part 47314 1 = true := by decide +kernel
theorem at47314p2 : part 47314 2 = true := by decide +kernel
theorem at47314p3 : part 47314 3 = true := by decide +kernel
theorem tested47314 : Done 47314 47315 := one (join at47314p0 at47314p1 at47314p2 at47314p3)
theorem at47315 : job kept 47315 = true := by decide +kernel
theorem tested47315 : Done 47315 47316 := one at47315
theorem at47316 : job kept 47316 = true := by decide +kernel
theorem tested47316 : Done 47316 47317 := one at47316
theorem at47317 : batch kept 47317 2 = true := by decide +kernel
theorem tested47317 : Done 47317 47319 := lane at47317
theorem at47319 : job kept 47319 = true := by decide +kernel
theorem tested47319 : Done 47319 47320 := one at47319
theorem at47320p0 : part 47320 0 = true := by decide +kernel
theorem at47320p1 : part 47320 1 = true := by decide +kernel
theorem at47320p2 : part 47320 2 = true := by decide +kernel
theorem at47320p3 : part 47320 3 = true := by decide +kernel
theorem tested47320 : Done 47320 47321 := one (join at47320p0 at47320p1 at47320p2 at47320p3)
theorem at47321 : job kept 47321 = true := by decide +kernel
theorem tested47321 : Done 47321 47322 := one at47321
theorem at47322 : job kept 47322 = true := by decide +kernel
theorem tested47322 : Done 47322 47323 := one at47322
theorem at47323 : batch kept 47323 2 = true := by decide +kernel
theorem tested47323 : Done 47323 47325 := lane at47323
theorem at47325 : job kept 47325 = true := by decide +kernel
theorem tested47325 : Done 47325 47326 := one at47325
theorem at47326p0 : part 47326 0 = true := by decide +kernel
theorem at47326p1 : part 47326 1 = true := by decide +kernel
theorem at47326p2 : part 47326 2 = true := by decide +kernel
theorem at47326p3 : part 47326 3 = true := by decide +kernel
theorem tested47326 : Done 47326 47327 := one (join at47326p0 at47326p1 at47326p2 at47326p3)
theorem at47327 : job kept 47327 = true := by decide +kernel
theorem tested47327 : Done 47327 47328 := one at47327
theorem at47328 : job kept 47328 = true := by decide +kernel
theorem tested47328 : Done 47328 47329 := one at47328
theorem at47329p0 : part 47329 0 = true := by decide +kernel
theorem at47329p1 : part 47329 1 = true := by decide +kernel
theorem at47329p2 : part 47329 2 = true := by decide +kernel
theorem at47329p3 : part 47329 3 = true := by decide +kernel
theorem tested47329 : Done 47329 47330 := one (join at47329p0 at47329p1 at47329p2 at47329p3)
theorem at47330 : batch kept 47330 2 = true := by decide +kernel
theorem tested47330 : Done 47330 47332 := lane at47330
theorem at47332 : job kept 47332 = true := by decide +kernel
theorem tested47332 : Done 47332 47333 := one at47332
theorem at47333 : job kept 47333 = true := by decide +kernel
theorem tested47333 : Done 47333 47334 := one at47333
theorem at47334 : job kept 47334 = true := by decide +kernel
theorem tested47334 : Done 47334 47335 := one at47334
theorem at47335 : job kept 47335 = true := by decide +kernel
theorem tested47335 : Done 47335 47336 := one at47335
theorem at47336 : job kept 47336 = true := by decide +kernel
theorem tested47336 : Done 47336 47337 := one at47336
theorem at47337 : job kept 47337 = true := by decide +kernel
theorem tested47337 : Done 47337 47338 := one at47337
theorem at47338 : job kept 47338 = true := by decide +kernel
theorem tested47338 : Done 47338 47339 := one at47338
theorem at47339 : job kept 47339 = true := by decide +kernel
theorem tested47339 : Done 47339 47340 := one at47339
theorem at47340 : job kept 47340 = true := by decide +kernel
theorem tested47340 : Done 47340 47341 := one at47340
theorem at47341 : job kept 47341 = true := by decide +kernel
theorem tested47341 : Done 47341 47342 := one at47341
theorem at47342 : batch kept 47342 2 = true := by decide +kernel
theorem tested47342 : Done 47342 47344 := lane at47342
theorem at47344p0 : part 47344 0 = true := by decide +kernel
theorem at47344p1 : part 47344 1 = true := by decide +kernel
theorem at47344p2 : part 47344 2 = true := by decide +kernel
theorem at47344p3 : part 47344 3 = true := by decide +kernel
theorem tested47344 : Done 47344 47345 := one (join at47344p0 at47344p1 at47344p2 at47344p3)
theorem at47345 : job kept 47345 = true := by decide +kernel
theorem tested47345 : Done 47345 47346 := one at47345
theorem at47346 : job kept 47346 = true := by decide +kernel
theorem tested47346 : Done 47346 47347 := one at47346
theorem at47347 : job kept 47347 = true := by decide +kernel
theorem tested47347 : Done 47347 47348 := one at47347
theorem at47348 : job kept 47348 = true := by decide +kernel
theorem tested47348 : Done 47348 47349 := one at47348
theorem at47349 : job kept 47349 = true := by decide +kernel
theorem tested47349 : Done 47349 47350 := one at47349
theorem at47350p0 : part 47350 0 = true := by decide +kernel
theorem at47350p1 : part 47350 1 = true := by decide +kernel
theorem at47350p2 : part 47350 2 = true := by decide +kernel
theorem at47350p3 : part 47350 3 = true := by decide +kernel
theorem tested47350 : Done 47350 47351 := one (join at47350p0 at47350p1 at47350p2 at47350p3)
theorem at47351 : batch kept 47351 2 = true := by decide +kernel
theorem tested47351 : Done 47351 47353 := lane at47351
theorem at47353 : job kept 47353 = true := by decide +kernel
theorem tested47353 : Done 47353 47354 := one at47353
theorem at47354 : job kept 47354 = true := by decide +kernel
theorem tested47354 : Done 47354 47355 := one at47354
theorem at47355 : job kept 47355 = true := by decide +kernel
theorem tested47355 : Done 47355 47356 := one at47355
theorem at47356p0 : part 47356 0 = true := by decide +kernel
theorem at47356p1 : part 47356 1 = true := by decide +kernel
theorem at47356p2 : part 47356 2 = true := by decide +kernel
theorem at47356p3 : part 47356 3 = true := by decide +kernel
theorem tested47356 : Done 47356 47357 := one (join at47356p0 at47356p1 at47356p2 at47356p3)
theorem at47357 : batch kept 47357 2 = true := by decide +kernel
theorem tested47357 : Done 47357 47359 := lane at47357
theorem at47359 : job kept 47359 = true := by decide +kernel
theorem tested47359 : Done 47359 47360 := one at47359
theorem at47360 : job kept 47360 = true := by decide +kernel
theorem tested47360 : Done 47360 47361 := one at47360
theorem at47361p0 : part 47361 0 = true := by decide +kernel
theorem at47361p1 : part 47361 1 = true := by decide +kernel
theorem at47361p2 : part 47361 2 = true := by decide +kernel
theorem at47361p3 : part 47361 3 = true := by decide +kernel
theorem tested47361 : Done 47361 47362 := one (join at47361p0 at47361p1 at47361p2 at47361p3)
theorem at47362 : job kept 47362 = true := by decide +kernel
theorem tested47362 : Done 47362 47363 := one at47362
theorem at47363 : job kept 47363 = true := by decide +kernel
theorem tested47363 : Done 47363 47364 := one at47363
theorem at47364p0 : part 47364 0 = true := by decide +kernel
theorem at47364p1 : part 47364 1 = true := by decide +kernel
theorem at47364p2 : part 47364 2 = true := by decide +kernel
theorem at47364p3 : part 47364 3 = true := by decide +kernel
theorem tested47364 : Done 47364 47365 := one (join at47364p0 at47364p1 at47364p2 at47364p3)
theorem at47365 : job kept 47365 = true := by decide +kernel
theorem tested47365 : Done 47365 47366 := one at47365
theorem at47366 : batch kept 47366 2 = true := by decide +kernel
theorem tested47366 : Done 47366 47368 := lane at47366
theorem at47368p0 : part 47368 0 = true := by decide +kernel
theorem at47368p1 : part 47368 1 = true := by decide +kernel
theorem at47368p2 : part 47368 2 = true := by decide +kernel
theorem at47368p3 : part 47368 3 = true := by decide +kernel
theorem tested47368 : Done 47368 47369 := one (join at47368p0 at47368p1 at47368p2 at47368p3)
theorem at47369 : job kept 47369 = true := by decide +kernel
theorem tested47369 : Done 47369 47370 := one at47369
theorem at47370 : job kept 47370 = true := by decide +kernel
theorem tested47370 : Done 47370 47371 := one at47370
theorem at47371 : job kept 47371 = true := by decide +kernel
theorem tested47371 : Done 47371 47372 := one at47371
theorem at47372 : batch kept 47372 2 = true := by decide +kernel
theorem tested47372 : Done 47372 47374 := lane at47372
theorem at47374 : job kept 47374 = true := by decide +kernel
theorem tested47374 : Done 47374 47375 := one at47374
theorem at47375 : job kept 47375 = true := by decide +kernel
theorem tested47375 : Done 47375 47376 := one at47375
theorem at47376 : job kept 47376 = true := by decide +kernel
theorem tested47376 : Done 47376 47377 := one at47376
theorem at47377p0 : part 47377 0 = true := by decide +kernel
theorem at47377p1 : part 47377 1 = true := by decide +kernel
theorem at47377p2 : part 47377 2 = true := by decide +kernel
theorem at47377p3 : part 47377 3 = true := by decide +kernel
theorem tested47377 : Done 47377 47378 := one (join at47377p0 at47377p1 at47377p2 at47377p3)
theorem at47378 : batch kept 47378 2 = true := by decide +kernel
theorem tested47378 : Done 47378 47380 := lane at47378
theorem at47380p0 : part 47380 0 = true := by decide +kernel
theorem at47380p1 : part 47380 1 = true := by decide +kernel
theorem at47380p2 : part 47380 2 = true := by decide +kernel
theorem at47380p3 : part 47380 3 = true := by decide +kernel
theorem tested47380 : Done 47380 47381 := one (join at47380p0 at47380p1 at47380p2 at47380p3)
theorem at47381 : job kept 47381 = true := by decide +kernel
theorem tested47381 : Done 47381 47382 := one at47381
theorem at47382 : job kept 47382 = true := by decide +kernel
theorem tested47382 : Done 47382 47383 := one at47382
theorem at47383 : job kept 47383 = true := by decide +kernel
theorem tested47383 : Done 47383 47384 := one at47383
theorem at47384 : job kept 47384 = true := by decide +kernel
theorem tested47384 : Done 47384 47385 := one at47384
theorem at47385p0 : part 47385 0 = true := by decide +kernel
theorem at47385p1 : part 47385 1 = true := by decide +kernel
theorem at47385p2 : part 47385 2 = true := by decide +kernel
theorem at47385p3 : part 47385 3 = true := by decide +kernel
theorem tested47385 : Done 47385 47386 := one (join at47385p0 at47385p1 at47385p2 at47385p3)
theorem at47386 : job kept 47386 = true := by decide +kernel
theorem tested47386 : Done 47386 47387 := one at47386
theorem at47387 : batch kept 47387 2 = true := by decide +kernel
theorem tested47387 : Done 47387 47389 := lane at47387
theorem at47389 : job kept 47389 = true := by decide +kernel
theorem tested47389 : Done 47389 47390 := one at47389
theorem at47390 : job kept 47390 = true := by decide +kernel
theorem tested47390 : Done 47390 47391 := one at47390
theorem at47391 : job kept 47391 = true := by decide +kernel
theorem tested47391 : Done 47391 47392 := one at47391
theorem at47392p0 : part 47392 0 = true := by decide +kernel
theorem at47392p1 : part 47392 1 = true := by decide +kernel
theorem at47392p2 : part 47392 2 = true := by decide +kernel
theorem at47392p3 : part 47392 3 = true := by decide +kernel
theorem tested47392 : Done 47392 47393 := one (join at47392p0 at47392p1 at47392p2 at47392p3)
theorem at47393 : job kept 47393 = true := by decide +kernel
theorem tested47393 : Done 47393 47394 := one at47393
theorem at47394 : job kept 47394 = true := by decide +kernel
theorem tested47394 : Done 47394 47395 := one at47394
theorem at47395 : job kept 47395 = true := by decide +kernel
theorem tested47395 : Done 47395 47396 := one at47395
theorem at47396 : job kept 47396 = true := by decide +kernel
theorem tested47396 : Done 47396 47397 := one at47396
theorem at47397 : job kept 47397 = true := by decide +kernel
theorem tested47397 : Done 47397 47398 := one at47397
theorem at47398 : job kept 47398 = true := by decide +kernel
theorem tested47398 : Done 47398 47399 := one at47398

theorem page47185 : Done 47185 47399 :=
  (pair (pair (pair (pair (pair (pair (pair tested47185 tested47186) (pair tested47188 (pair tested47189 tested47191))) (pair (pair tested47192 (pair tested47193 tested47194)) (pair tested47195 (pair tested47196 tested47197)))) (pair (pair (pair tested47199 (pair tested47200 tested47201)) (pair tested47202 (pair tested47203 tested47204))) (pair (pair tested47206 (pair tested47207 tested47209)) (pair tested47210 (pair tested47211 tested47212))))) (pair (pair (pair (pair tested47213 tested47214) (pair tested47215 (pair tested47216 tested47217))) (pair (pair tested47218 (pair tested47219 tested47220)) (pair tested47221 (pair tested47222 tested47224)))) (pair (pair (pair tested47225 (pair tested47226 tested47227)) (pair tested47229 (pair tested47230 tested47231))) (pair (pair tested47233 (pair tested47234 tested47236)) (pair tested47237 (pair tested47238 tested47239)))))) (pair (pair (pair (pair (pair tested47240 tested47241) (pair tested47242 (pair tested47243 tested47244))) (pair (pair tested47245 (pair tested47246 tested47248)) (pair tested47249 (pair tested47250 tested47251)))) (pair (pair (pair tested47252 (pair tested47254 tested47255)) (pair tested47256 (pair tested47257 tested47258))) (pair (pair tested47259 (pair tested47260 tested47261)) (pair tested47263 (pair tested47264 tested47265))))) (pair (pair (pair (pair tested47266 (pair tested47267 tested47269)) (pair tested47270 (pair tested47272 tested47273))) (pair (pair tested47274 (pair tested47275 tested47276)) (pair tested47278 (pair tested47279 tested47280)))) (pair (pair (pair tested47281 (pair tested47282 tested47284)) (pair tested47285 (pair tested47286 tested47287))) (pair (pair tested47288 (pair tested47289 tested47290)) (pair tested47291 (pair tested47292 tested47293))))))) (pair (pair (pair (pair (pair (pair tested47294 tested47296) (pair tested47297 (pair tested47298 tested47299))) (pair (pair tested47300 (pair tested47301 tested47302)) (pair tested47303 (pair tested47304 tested47305)))) (pair (pair (pair tested47306 (pair tested47308 tested47309)) (pair tested47310 (pair tested47311 tested47312))) (pair (pair tested47313 (pair tested47314 tested47315)) (pair tested47316 (pair tested47317 tested47319))))) (pair (pair (pair (pair tested47320 tested47321) (pair tested47322 (pair tested47323 tested47325))) (pair (pair tested47326 (pair tested47327 tested47328)) (pair tested47329 (pair tested47330 tested47332)))) (pair (pair (pair tested47333 (pair tested47334 tested47335)) (pair tested47336 (pair tested47337 tested47338))) (pair (pair tested47339 (pair tested47340 tested47341)) (pair tested47342 (pair tested47344 tested47345)))))) (pair (pair (pair (pair (pair tested47346 tested47347) (pair tested47348 (pair tested47349 tested47350))) (pair (pair tested47351 (pair tested47353 tested47354)) (pair tested47355 (pair tested47356 tested47357)))) (pair (pair (pair tested47359 (pair tested47360 tested47361)) (pair tested47362 (pair tested47363 tested47364))) (pair (pair tested47365 (pair tested47366 tested47368)) (pair tested47369 (pair tested47370 tested47371))))) (pair (pair (pair (pair tested47372 (pair tested47374 tested47375)) (pair tested47376 (pair tested47377 tested47378))) (pair (pair tested47380 (pair tested47381 tested47382)) (pair tested47383 (pair tested47384 tested47385)))) (pair (pair (pair tested47386 (pair tested47387 tested47389)) (pair tested47390 (pair tested47391 tested47392))) (pair (pair tested47393 (pair tested47394 tested47395)) (pair tested47396 (pair tested47397 tested47398))))))))

end A366724.Junco
#print axioms A366724.Junco.page47185
