import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at40211 : job kept 40211 = true := by decide +kernel
theorem tested40211 : Done 40211 40212 := one at40211
theorem at40212 : job kept 40212 = true := by decide +kernel
theorem tested40212 : Done 40212 40213 := one at40212
theorem at40213 : job kept 40213 = true := by decide +kernel
theorem tested40213 : Done 40213 40214 := one at40213
theorem at40214 : batch kept 40214 2 = true := by decide +kernel
theorem tested40214 : Done 40214 40216 := lane at40214
theorem at40216p0 : part 40216 0 = true := by decide +kernel
theorem at40216p1 : part 40216 1 = true := by decide +kernel
theorem at40216p2 : part 40216 2 = true := by decide +kernel
theorem at40216p3 : part 40216 3 = true := by decide +kernel
theorem tested40216 : Done 40216 40217 := one (join at40216p0 at40216p1 at40216p2 at40216p3)
theorem at40217 : job kept 40217 = true := by decide +kernel
theorem tested40217 : Done 40217 40218 := one at40217
theorem at40218 : job kept 40218 = true := by decide +kernel
theorem tested40218 : Done 40218 40219 := one at40218
theorem at40219 : job kept 40219 = true := by decide +kernel
theorem tested40219 : Done 40219 40220 := one at40219
theorem at40220 : job kept 40220 = true := by decide +kernel
theorem tested40220 : Done 40220 40221 := one at40220
theorem at40221 : job kept 40221 = true := by decide +kernel
theorem tested40221 : Done 40221 40222 := one at40221
theorem at40222 : job kept 40222 = true := by decide +kernel
theorem tested40222 : Done 40222 40223 := one at40222
theorem at40223 : job kept 40223 = true := by decide +kernel
theorem tested40223 : Done 40223 40224 := one at40223
theorem at40224p0 : part 40224 0 = true := by decide +kernel
theorem at40224p1 : part 40224 1 = true := by decide +kernel
theorem at40224p2 : part 40224 2 = true := by decide +kernel
theorem at40224p3 : part 40224 3 = true := by decide +kernel
theorem tested40224 : Done 40224 40225 := one (join at40224p0 at40224p1 at40224p2 at40224p3)
theorem at40225p0 : part 40225 0 = true := by decide +kernel
theorem at40225p1 : part 40225 1 = true := by decide +kernel
theorem at40225p2 : part 40225 2 = true := by decide +kernel
theorem at40225p3 : part 40225 3 = true := by decide +kernel
theorem tested40225 : Done 40225 40226 := one (join at40225p0 at40225p1 at40225p2 at40225p3)
theorem at40226 : batch kept 40226 2 = true := by decide +kernel
theorem tested40226 : Done 40226 40228 := lane at40226
theorem at40228p0 : part 40228 0 = true := by decide +kernel
theorem at40228p1 : part 40228 1 = true := by decide +kernel
theorem at40228p2 : part 40228 2 = true := by decide +kernel
theorem at40228p3 : part 40228 3 = true := by decide +kernel
theorem tested40228 : Done 40228 40229 := one (join at40228p0 at40228p1 at40228p2 at40228p3)
theorem at40229 : job kept 40229 = true := by decide +kernel
theorem tested40229 : Done 40229 40230 := one at40229
theorem at40230 : job kept 40230 = true := by decide +kernel
theorem tested40230 : Done 40230 40231 := one at40230
theorem at40231 : job kept 40231 = true := by decide +kernel
theorem tested40231 : Done 40231 40232 := one at40231
theorem at40232 : job kept 40232 = true := by decide +kernel
theorem tested40232 : Done 40232 40233 := one at40232
theorem at40233 : job kept 40233 = true := by decide +kernel
theorem tested40233 : Done 40233 40234 := one at40233
theorem at40234p0 : part 40234 0 = true := by decide +kernel
theorem at40234p1 : part 40234 1 = true := by decide +kernel
theorem at40234p2 : part 40234 2 = true := by decide +kernel
theorem at40234p3 : part 40234 3 = true := by decide +kernel
theorem tested40234 : Done 40234 40235 := one (join at40234p0 at40234p1 at40234p2 at40234p3)
theorem at40235 : job kept 40235 = true := by decide +kernel
theorem tested40235 : Done 40235 40236 := one at40235
theorem at40236p0 : part 40236 0 = true := by decide +kernel
theorem at40236p1 : part 40236 1 = true := by decide +kernel
theorem at40236p2 : part 40236 2 = true := by decide +kernel
theorem at40236p3 : part 40236 3 = true := by decide +kernel
theorem tested40236 : Done 40236 40237 := one (join at40236p0 at40236p1 at40236p2 at40236p3)
theorem at40237 : job kept 40237 = true := by decide +kernel
theorem tested40237 : Done 40237 40238 := one at40237
theorem at40238 : batch kept 40238 2 = true := by decide +kernel
theorem tested40238 : Done 40238 40240 := lane at40238
theorem at40240p0 : part 40240 0 = true := by decide +kernel
theorem at40240p1 : part 40240 1 = true := by decide +kernel
theorem at40240p2 : part 40240 2 = true := by decide +kernel
theorem at40240p3 : part 40240 3 = true := by decide +kernel
theorem tested40240 : Done 40240 40241 := one (join at40240p0 at40240p1 at40240p2 at40240p3)
theorem at40241 : job kept 40241 = true := by decide +kernel
theorem tested40241 : Done 40241 40242 := one at40241
theorem at40242 : job kept 40242 = true := by decide +kernel
theorem tested40242 : Done 40242 40243 := one at40242
theorem at40243 : job kept 40243 = true := by decide +kernel
theorem tested40243 : Done 40243 40244 := one at40243
theorem at40244 : job kept 40244 = true := by decide +kernel
theorem tested40244 : Done 40244 40245 := one at40244
theorem at40245 : job kept 40245 = true := by decide +kernel
theorem tested40245 : Done 40245 40246 := one at40245
theorem at40246p0 : part 40246 0 = true := by decide +kernel
theorem at40246p1 : part 40246 1 = true := by decide +kernel
theorem at40246p2 : part 40246 2 = true := by decide +kernel
theorem at40246p3 : part 40246 3 = true := by decide +kernel
theorem tested40246 : Done 40246 40247 := one (join at40246p0 at40246p1 at40246p2 at40246p3)
theorem at40247 : batch kept 40247 2 = true := by decide +kernel
theorem tested40247 : Done 40247 40249 := lane at40247
theorem at40249p0 : part 40249 0 = true := by decide +kernel
theorem at40249p1 : part 40249 1 = true := by decide +kernel
theorem at40249p2 : part 40249 2 = true := by decide +kernel
theorem at40249p3 : part 40249 3 = true := by decide +kernel
theorem tested40249 : Done 40249 40250 := one (join at40249p0 at40249p1 at40249p2 at40249p3)
theorem at40250 : job kept 40250 = true := by decide +kernel
theorem tested40250 : Done 40250 40251 := one at40250
theorem at40251 : job kept 40251 = true := by decide +kernel
theorem tested40251 : Done 40251 40252 := one at40251
theorem at40252p0 : part 40252 0 = true := by decide +kernel
theorem at40252p1 : part 40252 1 = true := by decide +kernel
theorem at40252p2 : part 40252 2 = true := by decide +kernel
theorem at40252p3 : part 40252 3 = true := by decide +kernel
theorem tested40252 : Done 40252 40253 := one (join at40252p0 at40252p1 at40252p2 at40252p3)
theorem at40253 : job kept 40253 = true := by decide +kernel
theorem tested40253 : Done 40253 40254 := one at40253
theorem at40254 : job kept 40254 = true := by decide +kernel
theorem tested40254 : Done 40254 40255 := one at40254
theorem at40255 : job kept 40255 = true := by decide +kernel
theorem tested40255 : Done 40255 40256 := one at40255
theorem at40256 : job kept 40256 = true := by decide +kernel
theorem tested40256 : Done 40256 40257 := one at40256
theorem at40257 : job kept 40257 = true := by decide +kernel
theorem tested40257 : Done 40257 40258 := one at40257
theorem at40258 : job kept 40258 = true := by decide +kernel
theorem tested40258 : Done 40258 40259 := one at40258
theorem at40259 : job kept 40259 = true := by decide +kernel
theorem tested40259 : Done 40259 40260 := one at40259
theorem at40260 : job kept 40260 = true := by decide +kernel
theorem tested40260 : Done 40260 40261 := one at40260
theorem at40261 : job kept 40261 = true := by decide +kernel
theorem tested40261 : Done 40261 40262 := one at40261
theorem at40262 : batch kept 40262 2 = true := by decide +kernel
theorem tested40262 : Done 40262 40264 := lane at40262
theorem at40264p0 : part 40264 0 = true := by decide +kernel
theorem at40264p1 : part 40264 1 = true := by decide +kernel
theorem at40264p2 : part 40264 2 = true := by decide +kernel
theorem at40264p3 : part 40264 3 = true := by decide +kernel
theorem tested40264 : Done 40264 40265 := one (join at40264p0 at40264p1 at40264p2 at40264p3)
theorem at40265 : job kept 40265 = true := by decide +kernel
theorem tested40265 : Done 40265 40266 := one at40265
theorem at40266 : job kept 40266 = true := by decide +kernel
theorem tested40266 : Done 40266 40267 := one at40266
theorem at40267 : batch kept 40267 2 = true := by decide +kernel
theorem tested40267 : Done 40267 40269 := lane at40267
theorem at40269 : job kept 40269 = true := by decide +kernel
theorem tested40269 : Done 40269 40270 := one at40269
theorem at40270p0 : part 40270 0 = true := by decide +kernel
theorem at40270p1 : part 40270 1 = true := by decide +kernel
theorem at40270p2 : part 40270 2 = true := by decide +kernel
theorem at40270p3 : part 40270 3 = true := by decide +kernel
theorem tested40270 : Done 40270 40271 := one (join at40270p0 at40270p1 at40270p2 at40270p3)
theorem at40271 : job kept 40271 = true := by decide +kernel
theorem tested40271 : Done 40271 40272 := one at40271
theorem at40272 : job kept 40272 = true := by decide +kernel
theorem tested40272 : Done 40272 40273 := one at40272
theorem at40273p0 : part 40273 0 = true := by decide +kernel
theorem at40273p1 : part 40273 1 = true := by decide +kernel
theorem at40273p2 : part 40273 2 = true := by decide +kernel
theorem at40273p3 : part 40273 3 = true := by decide +kernel
theorem tested40273 : Done 40273 40274 := one (join at40273p0 at40273p1 at40273p2 at40273p3)
theorem at40274 : batch kept 40274 2 = true := by decide +kernel
theorem tested40274 : Done 40274 40276 := lane at40274
theorem at40276p0 : part 40276 0 = true := by decide +kernel
theorem at40276p1 : part 40276 1 = true := by decide +kernel
theorem at40276p2 : part 40276 2 = true := by decide +kernel
theorem at40276p3 : part 40276 3 = true := by decide +kernel
theorem tested40276 : Done 40276 40277 := one (join at40276p0 at40276p1 at40276p2 at40276p3)
theorem at40277 : batch kept 40277 2 = true := by decide +kernel
theorem tested40277 : Done 40277 40279 := lane at40277
theorem at40279 : job kept 40279 = true := by decide +kernel
theorem tested40279 : Done 40279 40280 := one at40279
theorem at40280 : job kept 40280 = true := by decide +kernel
theorem tested40280 : Done 40280 40281 := one at40280
theorem at40281p0 : part 40281 0 = true := by decide +kernel
theorem at40281p1 : part 40281 1 = true := by decide +kernel
theorem at40281p2 : part 40281 2 = true := by decide +kernel
theorem at40281p3 : part 40281 3 = true := by decide +kernel
theorem tested40281 : Done 40281 40282 := one (join at40281p0 at40281p1 at40281p2 at40281p3)
theorem at40282 : job kept 40282 = true := by decide +kernel
theorem tested40282 : Done 40282 40283 := one at40282
theorem at40283 : job kept 40283 = true := by decide +kernel
theorem tested40283 : Done 40283 40284 := one at40283
theorem at40284p0 : part 40284 0 = true := by decide +kernel
theorem at40284p1 : part 40284 1 = true := by decide +kernel
theorem at40284p2 : part 40284 2 = true := by decide +kernel
theorem at40284p3 : part 40284 3 = true := by decide +kernel
theorem tested40284 : Done 40284 40285 := one (join at40284p0 at40284p1 at40284p2 at40284p3)
theorem at40285 : job kept 40285 = true := by decide +kernel
theorem tested40285 : Done 40285 40286 := one at40285
theorem at40286 : job kept 40286 = true := by decide +kernel
theorem tested40286 : Done 40286 40287 := one at40286
theorem at40287 : job kept 40287 = true := by decide +kernel
theorem tested40287 : Done 40287 40288 := one at40287
theorem at40288 : job kept 40288 = true := by decide +kernel
theorem tested40288 : Done 40288 40289 := one at40288
theorem at40289 : job kept 40289 = true := by decide +kernel
theorem tested40289 : Done 40289 40290 := one at40289
theorem at40290 : job kept 40290 = true := by decide +kernel
theorem tested40290 : Done 40290 40291 := one at40290
theorem at40291 : job kept 40291 = true := by decide +kernel
theorem tested40291 : Done 40291 40292 := one at40291
theorem at40292 : batch kept 40292 2 = true := by decide +kernel
theorem tested40292 : Done 40292 40294 := lane at40292
theorem at40294p0 : part 40294 0 = true := by decide +kernel
theorem at40294p1 : part 40294 1 = true := by decide +kernel
theorem at40294p2 : part 40294 2 = true := by decide +kernel
theorem at40294p3 : part 40294 3 = true := by decide +kernel
theorem tested40294 : Done 40294 40295 := one (join at40294p0 at40294p1 at40294p2 at40294p3)
theorem at40295 : job kept 40295 = true := by decide +kernel
theorem tested40295 : Done 40295 40296 := one at40295
theorem at40296 : job kept 40296 = true := by decide +kernel
theorem tested40296 : Done 40296 40297 := one at40296
theorem at40297p0 : part 40297 0 = true := by decide +kernel
theorem at40297p1 : part 40297 1 = true := by decide +kernel
theorem at40297p2 : part 40297 2 = true := by decide +kernel
theorem at40297p3 : part 40297 3 = true := by decide +kernel
theorem tested40297 : Done 40297 40298 := one (join at40297p0 at40297p1 at40297p2 at40297p3)
theorem at40298 : batch kept 40298 2 = true := by decide +kernel
theorem tested40298 : Done 40298 40300 := lane at40298
theorem at40300p0 : part 40300 0 = true := by decide +kernel
theorem at40300p1 : part 40300 1 = true := by decide +kernel
theorem at40300p2 : part 40300 2 = true := by decide +kernel
theorem at40300p3 : part 40300 3 = true := by decide +kernel
theorem tested40300 : Done 40300 40301 := one (join at40300p0 at40300p1 at40300p2 at40300p3)
theorem at40301 : batch kept 40301 2 = true := by decide +kernel
theorem tested40301 : Done 40301 40303 := lane at40301
theorem at40303 : job kept 40303 = true := by decide +kernel
theorem tested40303 : Done 40303 40304 := one at40303
theorem at40304 : job kept 40304 = true := by decide +kernel
theorem tested40304 : Done 40304 40305 := one at40304
theorem at40305p0 : part 40305 0 = true := by decide +kernel
theorem at40305p1 : part 40305 1 = true := by decide +kernel
theorem at40305p2 : part 40305 2 = true := by decide +kernel
theorem at40305p3 : part 40305 3 = true := by decide +kernel
theorem tested40305 : Done 40305 40306 := one (join at40305p0 at40305p1 at40305p2 at40305p3)
theorem at40306p0 : part 40306 0 = true := by decide +kernel
theorem at40306p1 : part 40306 1 = true := by decide +kernel
theorem at40306p2 : part 40306 2 = true := by decide +kernel
theorem at40306p3 : part 40306 3 = true := by decide +kernel
theorem tested40306 : Done 40306 40307 := one (join at40306p0 at40306p1 at40306p2 at40306p3)
theorem at40307 : job kept 40307 = true := by decide +kernel
theorem tested40307 : Done 40307 40308 := one at40307
theorem at40308 : job kept 40308 = true := by decide +kernel
theorem tested40308 : Done 40308 40309 := one at40308
theorem at40309 : job kept 40309 = true := by decide +kernel
theorem tested40309 : Done 40309 40310 := one at40309
theorem at40310 : batch kept 40310 2 = true := by decide +kernel
theorem tested40310 : Done 40310 40312 := lane at40310
theorem at40312p0 : part 40312 0 = true := by decide +kernel
theorem at40312p1 : part 40312 1 = true := by decide +kernel
theorem at40312p2 : part 40312 2 = true := by decide +kernel
theorem at40312p3 : part 40312 3 = true := by decide +kernel
theorem tested40312 : Done 40312 40313 := one (join at40312p0 at40312p1 at40312p2 at40312p3)
theorem at40313 : job kept 40313 = true := by decide +kernel
theorem tested40313 : Done 40313 40314 := one at40313
theorem at40314 : job kept 40314 = true := by decide +kernel
theorem tested40314 : Done 40314 40315 := one at40314
theorem at40315 : job kept 40315 = true := by decide +kernel
theorem tested40315 : Done 40315 40316 := one at40315
theorem at40316 : batch kept 40316 2 = true := by decide +kernel
theorem tested40316 : Done 40316 40318 := lane at40316
theorem at40318 : job kept 40318 = true := by decide +kernel
theorem tested40318 : Done 40318 40319 := one at40318
theorem at40319 : job kept 40319 = true := by decide +kernel
theorem tested40319 : Done 40319 40320 := one at40319
theorem at40320 : job kept 40320 = true := by decide +kernel
theorem tested40320 : Done 40320 40321 := one at40320
theorem at40321p0 : part 40321 0 = true := by decide +kernel
theorem at40321p1 : part 40321 1 = true := by decide +kernel
theorem at40321p2 : part 40321 2 = true := by decide +kernel
theorem at40321p3 : part 40321 3 = true := by decide +kernel
theorem tested40321 : Done 40321 40322 := one (join at40321p0 at40321p1 at40321p2 at40321p3)
theorem at40322 : batch kept 40322 2 = true := by decide +kernel
theorem tested40322 : Done 40322 40324 := lane at40322
theorem at40324p0 : part 40324 0 = true := by decide +kernel
theorem at40324p1 : part 40324 1 = true := by decide +kernel
theorem at40324p2 : part 40324 2 = true := by decide +kernel
theorem at40324p3 : part 40324 3 = true := by decide +kernel
theorem tested40324 : Done 40324 40325 := one (join at40324p0 at40324p1 at40324p2 at40324p3)
theorem at40325 : job kept 40325 = true := by decide +kernel
theorem tested40325 : Done 40325 40326 := one at40325
theorem at40326p0 : part 40326 0 = true := by decide +kernel
theorem at40326p1 : part 40326 1 = true := by decide +kernel
theorem at40326p2 : part 40326 2 = true := by decide +kernel
theorem at40326p3 : part 40326 3 = true := by decide +kernel
theorem tested40326 : Done 40326 40327 := one (join at40326p0 at40326p1 at40326p2 at40326p3)
theorem at40327 : batch kept 40327 2 = true := by decide +kernel
theorem tested40327 : Done 40327 40329 := lane at40327
theorem at40329p0 : part 40329 0 = true := by decide +kernel
theorem at40329p1 : part 40329 1 = true := by decide +kernel
theorem at40329p2 : part 40329 2 = true := by decide +kernel
theorem at40329p3 : part 40329 3 = true := by decide +kernel
theorem tested40329 : Done 40329 40330 := one (join at40329p0 at40329p1 at40329p2 at40329p3)
theorem at40330 : job kept 40330 = true := by decide +kernel
theorem tested40330 : Done 40330 40331 := one at40330
theorem at40331 : batch kept 40331 2 = true := by decide +kernel
theorem tested40331 : Done 40331 40333 := lane at40331
theorem at40333 : job kept 40333 = true := by decide +kernel
theorem tested40333 : Done 40333 40334 := one at40333
theorem at40334 : job kept 40334 = true := by decide +kernel
theorem tested40334 : Done 40334 40335 := one at40334
theorem at40335 : job kept 40335 = true := by decide +kernel
theorem tested40335 : Done 40335 40336 := one at40335
theorem at40336p0 : part 40336 0 = true := by decide +kernel
theorem at40336p1 : part 40336 1 = true := by decide +kernel
theorem at40336p2 : part 40336 2 = true := by decide +kernel
theorem at40336p3 : part 40336 3 = true := by decide +kernel
theorem tested40336 : Done 40336 40337 := one (join at40336p0 at40336p1 at40336p2 at40336p3)
theorem at40337 : batch kept 40337 2 = true := by decide +kernel
theorem tested40337 : Done 40337 40339 := lane at40337
theorem at40339 : job kept 40339 = true := by decide +kernel
theorem tested40339 : Done 40339 40340 := one at40339
theorem at40340 : job kept 40340 = true := by decide +kernel
theorem tested40340 : Done 40340 40341 := one at40340
theorem at40341 : job kept 40341 = true := by decide +kernel
theorem tested40341 : Done 40341 40342 := one at40341
theorem at40342 : job kept 40342 = true := by decide +kernel
theorem tested40342 : Done 40342 40343 := one at40342
theorem at40343 : job kept 40343 = true := by decide +kernel
theorem tested40343 : Done 40343 40344 := one at40343
theorem at40344p0 : part 40344 0 = true := by decide +kernel
theorem at40344p1 : part 40344 1 = true := by decide +kernel
theorem at40344p2 : part 40344 2 = true := by decide +kernel
theorem at40344p3 : part 40344 3 = true := by decide +kernel
theorem tested40344 : Done 40344 40345 := one (join at40344p0 at40344p1 at40344p2 at40344p3)
theorem at40345p0 : part 40345 0 = true := by decide +kernel
theorem at40345p1 : part 40345 1 = true := by decide +kernel
theorem at40345p2 : part 40345 2 = true := by decide +kernel
theorem at40345p3 : part 40345 3 = true := by decide +kernel
theorem tested40345 : Done 40345 40346 := one (join at40345p0 at40345p1 at40345p2 at40345p3)
theorem at40346 : batch kept 40346 2 = true := by decide +kernel
theorem tested40346 : Done 40346 40348 := lane at40346
theorem at40348 : job kept 40348 = true := by decide +kernel
theorem tested40348 : Done 40348 40349 := one at40348
theorem at40349 : job kept 40349 = true := by decide +kernel
theorem tested40349 : Done 40349 40350 := one at40349
theorem at40350 : job kept 40350 = true := by decide +kernel
theorem tested40350 : Done 40350 40351 := one at40350
theorem at40351 : job kept 40351 = true := by decide +kernel
theorem tested40351 : Done 40351 40352 := one at40351
theorem at40352 : job kept 40352 = true := by decide +kernel
theorem tested40352 : Done 40352 40353 := one at40352
theorem at40353 : job kept 40353 = true := by decide +kernel
theorem tested40353 : Done 40353 40354 := one at40353
theorem at40354p0 : part 40354 0 = true := by decide +kernel
theorem at40354p1 : part 40354 1 = true := by decide +kernel
theorem at40354p2 : part 40354 2 = true := by decide +kernel
theorem at40354p3 : part 40354 3 = true := by decide +kernel
theorem tested40354 : Done 40354 40355 := one (join at40354p0 at40354p1 at40354p2 at40354p3)
theorem at40355 : job kept 40355 = true := by decide +kernel
theorem tested40355 : Done 40355 40356 := one at40355
theorem at40356p0 : part 40356 0 = true := by decide +kernel
theorem at40356p1 : part 40356 1 = true := by decide +kernel
theorem at40356p2 : part 40356 2 = true := by decide +kernel
theorem at40356p3 : part 40356 3 = true := by decide +kernel
theorem tested40356 : Done 40356 40357 := one (join at40356p0 at40356p1 at40356p2 at40356p3)
theorem at40357 : job kept 40357 = true := by decide +kernel
theorem tested40357 : Done 40357 40358 := one at40357
theorem at40358 : batch kept 40358 2 = true := by decide +kernel
theorem tested40358 : Done 40358 40360 := lane at40358
theorem at40360p0 : part 40360 0 = true := by decide +kernel
theorem at40360p1 : part 40360 1 = true := by decide +kernel
theorem at40360p2 : part 40360 2 = true := by decide +kernel
theorem at40360p3 : part 40360 3 = true := by decide +kernel
theorem tested40360 : Done 40360 40361 := one (join at40360p0 at40360p1 at40360p2 at40360p3)
theorem at40361 : job kept 40361 = true := by decide +kernel
theorem tested40361 : Done 40361 40362 := one at40361
theorem at40362 : job kept 40362 = true := by decide +kernel
theorem tested40362 : Done 40362 40363 := one at40362
theorem at40363 : job kept 40363 = true := by decide +kernel
theorem tested40363 : Done 40363 40364 := one at40363
theorem at40364 : job kept 40364 = true := by decide +kernel
theorem tested40364 : Done 40364 40365 := one at40364
theorem at40365 : job kept 40365 = true := by decide +kernel
theorem tested40365 : Done 40365 40366 := one at40365
theorem at40366p0 : part 40366 0 = true := by decide +kernel
theorem at40366p1 : part 40366 1 = true := by decide +kernel
theorem at40366p2 : part 40366 2 = true := by decide +kernel
theorem at40366p3 : part 40366 3 = true := by decide +kernel
theorem tested40366 : Done 40366 40367 := one (join at40366p0 at40366p1 at40366p2 at40366p3)
theorem at40367 : job kept 40367 = true := by decide +kernel
theorem tested40367 : Done 40367 40368 := one at40367
theorem at40368 : job kept 40368 = true := by decide +kernel
theorem tested40368 : Done 40368 40369 := one at40368
theorem at40369p0 : part 40369 0 = true := by decide +kernel
theorem at40369p1 : part 40369 1 = true := by decide +kernel
theorem at40369p2 : part 40369 2 = true := by decide +kernel
theorem at40369p3 : part 40369 3 = true := by decide +kernel
theorem tested40369 : Done 40369 40370 := one (join at40369p0 at40369p1 at40369p2 at40369p3)
theorem at40370 : job kept 40370 = true := by decide +kernel
theorem tested40370 : Done 40370 40371 := one at40370
theorem at40371 : job kept 40371 = true := by decide +kernel
theorem tested40371 : Done 40371 40372 := one at40371
theorem at40372 : job kept 40372 = true := by decide +kernel
theorem tested40372 : Done 40372 40373 := one at40372
theorem at40373 : job kept 40373 = true := by decide +kernel
theorem tested40373 : Done 40373 40374 := one at40373
theorem at40374 : job kept 40374 = true := by decide +kernel
theorem tested40374 : Done 40374 40375 := one at40374
theorem at40375 : job kept 40375 = true := by decide +kernel
theorem tested40375 : Done 40375 40376 := one at40375
theorem at40376 : job kept 40376 = true := by decide +kernel
theorem tested40376 : Done 40376 40377 := one at40376
theorem at40377 : job kept 40377 = true := by decide +kernel
theorem tested40377 : Done 40377 40378 := one at40377
theorem at40378 : job kept 40378 = true := by decide +kernel
theorem tested40378 : Done 40378 40379 := one at40378
theorem at40379 : job kept 40379 = true := by decide +kernel
theorem tested40379 : Done 40379 40380 := one at40379
theorem at40380 : job kept 40380 = true := by decide +kernel
theorem tested40380 : Done 40380 40381 := one at40380
theorem at40381 : job kept 40381 = true := by decide +kernel
theorem tested40381 : Done 40381 40382 := one at40381
theorem at40382 : batch kept 40382 2 = true := by decide +kernel
theorem tested40382 : Done 40382 40384 := lane at40382
theorem at40384p0 : part 40384 0 = true := by decide +kernel
theorem at40384p1 : part 40384 1 = true := by decide +kernel
theorem at40384p2 : part 40384 2 = true := by decide +kernel
theorem at40384p3 : part 40384 3 = true := by decide +kernel
theorem tested40384 : Done 40384 40385 := one (join at40384p0 at40384p1 at40384p2 at40384p3)
theorem at40385 : job kept 40385 = true := by decide +kernel
theorem tested40385 : Done 40385 40386 := one at40385
theorem at40386 : job kept 40386 = true := by decide +kernel
theorem tested40386 : Done 40386 40387 := one at40386
theorem at40387 : batch kept 40387 2 = true := by decide +kernel
theorem tested40387 : Done 40387 40389 := lane at40387
theorem at40389 : job kept 40389 = true := by decide +kernel
theorem tested40389 : Done 40389 40390 := one at40389
theorem at40390 : job kept 40390 = true := by decide +kernel
theorem tested40390 : Done 40390 40391 := one at40390
theorem at40391 : job kept 40391 = true := by decide +kernel
theorem tested40391 : Done 40391 40392 := one at40391
theorem at40392 : job kept 40392 = true := by decide +kernel
theorem tested40392 : Done 40392 40393 := one at40392
theorem at40393p0 : part 40393 0 = true := by decide +kernel
theorem at40393p1 : part 40393 1 = true := by decide +kernel
theorem at40393p2 : part 40393 2 = true := by decide +kernel
theorem at40393p3 : part 40393 3 = true := by decide +kernel
theorem tested40393 : Done 40393 40394 := one (join at40393p0 at40393p1 at40393p2 at40393p3)
theorem at40394 : batch kept 40394 2 = true := by decide +kernel
theorem tested40394 : Done 40394 40396 := lane at40394
theorem at40396p0 : part 40396 0 = true := by decide +kernel
theorem at40396p1 : part 40396 1 = true := by decide +kernel
theorem at40396p2 : part 40396 2 = true := by decide +kernel
theorem at40396p3 : part 40396 3 = true := by decide +kernel
theorem tested40396 : Done 40396 40397 := one (join at40396p0 at40396p1 at40396p2 at40396p3)
theorem at40397 : job kept 40397 = true := by decide +kernel
theorem tested40397 : Done 40397 40398 := one at40397
theorem at40398 : job kept 40398 = true := by decide +kernel
theorem tested40398 : Done 40398 40399 := one at40398
theorem at40399 : job kept 40399 = true := by decide +kernel
theorem tested40399 : Done 40399 40400 := one at40399
theorem at40400 : job kept 40400 = true := by decide +kernel
theorem tested40400 : Done 40400 40401 := one at40400
theorem at40401p0 : part 40401 0 = true := by decide +kernel
theorem at40401p1 : part 40401 1 = true := by decide +kernel
theorem at40401p2 : part 40401 2 = true := by decide +kernel
theorem at40401p3 : part 40401 3 = true := by decide +kernel
theorem tested40401 : Done 40401 40402 := one (join at40401p0 at40401p1 at40401p2 at40401p3)
theorem at40402 : job kept 40402 = true := by decide +kernel
theorem tested40402 : Done 40402 40403 := one at40402
theorem at40403 : job kept 40403 = true := by decide +kernel
theorem tested40403 : Done 40403 40404 := one at40403
theorem at40404 : job kept 40404 = true := by decide +kernel
theorem tested40404 : Done 40404 40405 := one at40404
theorem at40405 : job kept 40405 = true := by decide +kernel
theorem tested40405 : Done 40405 40406 := one at40405
theorem at40406 : batch kept 40406 2 = true := by decide +kernel
theorem tested40406 : Done 40406 40408 := lane at40406
theorem at40408 : job kept 40408 = true := by decide +kernel
theorem tested40408 : Done 40408 40409 := one at40408
theorem at40409 : job kept 40409 = true := by decide +kernel
theorem tested40409 : Done 40409 40410 := one at40409
theorem at40410 : job kept 40410 = true := by decide +kernel
theorem tested40410 : Done 40410 40411 := one at40410

theorem page40211 : Done 40211 40411 :=
  (pair (pair (pair (pair (pair (pair (pair tested40211 tested40212) (pair tested40213 (pair tested40214 tested40216))) (pair (pair tested40217 (pair tested40218 tested40219)) (pair tested40220 (pair tested40221 tested40222)))) (pair (pair (pair tested40223 tested40224) (pair tested40225 (pair tested40226 tested40228))) (pair (pair tested40229 (pair tested40230 tested40231)) (pair tested40232 (pair tested40233 tested40234))))) (pair (pair (pair (pair tested40235 tested40236) (pair tested40237 (pair tested40238 tested40240))) (pair (pair tested40241 (pair tested40242 tested40243)) (pair tested40244 (pair tested40245 tested40246)))) (pair (pair (pair tested40247 tested40249) (pair tested40250 (pair tested40251 tested40252))) (pair (pair tested40253 (pair tested40254 tested40255)) (pair tested40256 (pair tested40257 tested40258)))))) (pair (pair (pair (pair (pair tested40259 tested40260) (pair tested40261 (pair tested40262 tested40264))) (pair (pair tested40265 (pair tested40266 tested40267)) (pair tested40269 (pair tested40270 tested40271)))) (pair (pair (pair tested40272 tested40273) (pair tested40274 (pair tested40276 tested40277))) (pair (pair tested40279 (pair tested40280 tested40281)) (pair tested40282 (pair tested40283 tested40284))))) (pair (pair (pair (pair tested40285 tested40286) (pair tested40287 (pair tested40288 tested40289))) (pair (pair tested40290 (pair tested40291 tested40292)) (pair tested40294 (pair tested40295 tested40296)))) (pair (pair (pair tested40297 tested40298) (pair tested40300 (pair tested40301 tested40303))) (pair (pair tested40304 (pair tested40305 tested40306)) (pair tested40307 (pair tested40308 tested40309))))))) (pair (pair (pair (pair (pair (pair tested40310 tested40312) (pair tested40313 (pair tested40314 tested40315))) (pair (pair tested40316 (pair tested40318 tested40319)) (pair tested40320 (pair tested40321 tested40322)))) (pair (pair (pair tested40324 tested40325) (pair tested40326 (pair tested40327 tested40329))) (pair (pair tested40330 (pair tested40331 tested40333)) (pair tested40334 (pair tested40335 tested40336))))) (pair (pair (pair (pair tested40337 tested40339) (pair tested40340 (pair tested40341 tested40342))) (pair (pair tested40343 (pair tested40344 tested40345)) (pair tested40346 (pair tested40348 tested40349)))) (pair (pair (pair tested40350 tested40351) (pair tested40352 (pair tested40353 tested40354))) (pair (pair tested40355 (pair tested40356 tested40357)) (pair tested40358 (pair tested40360 tested40361)))))) (pair (pair (pair (pair (pair tested40362 tested40363) (pair tested40364 (pair tested40365 tested40366))) (pair (pair tested40367 (pair tested40368 tested40369)) (pair tested40370 (pair tested40371 tested40372)))) (pair (pair (pair tested40373 tested40374) (pair tested40375 (pair tested40376 tested40377))) (pair (pair tested40378 (pair tested40379 tested40380)) (pair tested40381 (pair tested40382 tested40384))))) (pair (pair (pair (pair tested40385 tested40386) (pair tested40387 (pair tested40389 tested40390))) (pair (pair tested40391 (pair tested40392 tested40393)) (pair tested40394 (pair tested40396 tested40397)))) (pair (pair (pair tested40398 (pair tested40399 tested40400)) (pair tested40401 (pair tested40402 tested40403))) (pair (pair tested40404 (pair tested40405 tested40406)) (pair tested40408 (pair tested40409 tested40410))))))))

end A366724.Junco
#print axioms A366724.Junco.page40211
