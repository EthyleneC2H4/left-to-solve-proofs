import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at44242 : job kept 44242 = true := by decide +kernel
theorem tested44242 : Done 44242 44243 := one at44242
theorem at44243 : job kept 44243 = true := by decide +kernel
theorem tested44243 : Done 44243 44244 := one at44243
theorem at44244 : job kept 44244 = true := by decide +kernel
theorem tested44244 : Done 44244 44245 := one at44244
theorem at44245 : job kept 44245 = true := by decide +kernel
theorem tested44245 : Done 44245 44246 := one at44245
theorem at44246 : batch kept 44246 2 = true := by decide +kernel
theorem tested44246 : Done 44246 44248 := lane at44246
theorem at44248p0 : part 44248 0 = true := by decide +kernel
theorem at44248p1 : part 44248 1 = true := by decide +kernel
theorem at44248p2 : part 44248 2 = true := by decide +kernel
theorem at44248p3 : part 44248 3 = true := by decide +kernel
theorem tested44248 : Done 44248 44249 := one (join at44248p0 at44248p1 at44248p2 at44248p3)
theorem at44249 : job kept 44249 = true := by decide +kernel
theorem tested44249 : Done 44249 44250 := one at44249
theorem at44250 : job kept 44250 = true := by decide +kernel
theorem tested44250 : Done 44250 44251 := one at44250
theorem at44251 : job kept 44251 = true := by decide +kernel
theorem tested44251 : Done 44251 44252 := one at44251
theorem at44252 : batch kept 44252 2 = true := by decide +kernel
theorem tested44252 : Done 44252 44254 := lane at44252
theorem at44254 : job kept 44254 = true := by decide +kernel
theorem tested44254 : Done 44254 44255 := one at44254
theorem at44255 : job kept 44255 = true := by decide +kernel
theorem tested44255 : Done 44255 44256 := one at44255
theorem at44256p0 : part 44256 0 = true := by decide +kernel
theorem at44256p1 : part 44256 1 = true := by decide +kernel
theorem at44256p2 : part 44256 2 = true := by decide +kernel
theorem at44256p3 : part 44256 3 = true := by decide +kernel
theorem tested44256 : Done 44256 44257 := one (join at44256p0 at44256p1 at44256p2 at44256p3)
theorem at44257p0 : part 44257 0 = true := by decide +kernel
theorem at44257p1 : part 44257 1 = true := by decide +kernel
theorem at44257p2 : part 44257 2 = true := by decide +kernel
theorem at44257p3 : part 44257 3 = true := by decide +kernel
theorem tested44257 : Done 44257 44258 := one (join at44257p0 at44257p1 at44257p2 at44257p3)
theorem at44258 : batch kept 44258 2 = true := by decide +kernel
theorem tested44258 : Done 44258 44260 := lane at44258
theorem at44260p0 : part 44260 0 = true := by decide +kernel
theorem at44260p1 : part 44260 1 = true := by decide +kernel
theorem at44260p2 : part 44260 2 = true := by decide +kernel
theorem at44260p3 : part 44260 3 = true := by decide +kernel
theorem tested44260 : Done 44260 44261 := one (join at44260p0 at44260p1 at44260p2 at44260p3)
theorem at44261 : job kept 44261 = true := by decide +kernel
theorem tested44261 : Done 44261 44262 := one at44261
theorem at44262 : job kept 44262 = true := by decide +kernel
theorem tested44262 : Done 44262 44263 := one at44262
theorem at44263 : job kept 44263 = true := by decide +kernel
theorem tested44263 : Done 44263 44264 := one at44263
theorem at44264 : job kept 44264 = true := by decide +kernel
theorem tested44264 : Done 44264 44265 := one at44264
theorem at44265 : job kept 44265 = true := by decide +kernel
theorem tested44265 : Done 44265 44266 := one at44265
theorem at44266 : job kept 44266 = true := by decide +kernel
theorem tested44266 : Done 44266 44267 := one at44266
theorem at44267 : job kept 44267 = true := by decide +kernel
theorem tested44267 : Done 44267 44268 := one at44267
theorem at44268 : job kept 44268 = true := by decide +kernel
theorem tested44268 : Done 44268 44269 := one at44268
theorem at44269 : job kept 44269 = true := by decide +kernel
theorem tested44269 : Done 44269 44270 := one at44269
theorem at44270 : batch kept 44270 2 = true := by decide +kernel
theorem tested44270 : Done 44270 44272 := lane at44270
theorem at44272 : job kept 44272 = true := by decide +kernel
theorem tested44272 : Done 44272 44273 := one at44272
theorem at44273 : job kept 44273 = true := by decide +kernel
theorem tested44273 : Done 44273 44274 := one at44273
theorem at44274 : job kept 44274 = true := by decide +kernel
theorem tested44274 : Done 44274 44275 := one at44274
theorem at44275 : job kept 44275 = true := by decide +kernel
theorem tested44275 : Done 44275 44276 := one at44275
theorem at44276 : job kept 44276 = true := by decide +kernel
theorem tested44276 : Done 44276 44277 := one at44276
theorem at44277 : job kept 44277 = true := by decide +kernel
theorem tested44277 : Done 44277 44278 := one at44277
theorem at44278 : job kept 44278 = true := by decide +kernel
theorem tested44278 : Done 44278 44279 := one at44278
theorem at44279 : job kept 44279 = true := by decide +kernel
theorem tested44279 : Done 44279 44280 := one at44279
theorem at44280 : job kept 44280 = true := by decide +kernel
theorem tested44280 : Done 44280 44281 := one at44280
theorem at44281p0 : part 44281 0 = true := by decide +kernel
theorem at44281p1 : part 44281 1 = true := by decide +kernel
theorem at44281p2 : part 44281 2 = true := by decide +kernel
theorem at44281p3 : part 44281 3 = true := by decide +kernel
theorem tested44281 : Done 44281 44282 := one (join at44281p0 at44281p1 at44281p2 at44281p3)
theorem at44282 : batch kept 44282 2 = true := by decide +kernel
theorem tested44282 : Done 44282 44284 := lane at44282
theorem at44284p0 : part 44284 0 = true := by decide +kernel
theorem at44284p1 : part 44284 1 = true := by decide +kernel
theorem at44284p2 : part 44284 2 = true := by decide +kernel
theorem at44284p3 : part 44284 3 = true := by decide +kernel
theorem tested44284 : Done 44284 44285 := one (join at44284p0 at44284p1 at44284p2 at44284p3)
theorem at44285 : job kept 44285 = true := by decide +kernel
theorem tested44285 : Done 44285 44286 := one at44285
theorem at44286 : job kept 44286 = true := by decide +kernel
theorem tested44286 : Done 44286 44287 := one at44286
theorem at44287 : batch kept 44287 2 = true := by decide +kernel
theorem tested44287 : Done 44287 44289 := lane at44287
theorem at44289p0 : part 44289 0 = true := by decide +kernel
theorem at44289p1 : part 44289 1 = true := by decide +kernel
theorem at44289p2 : part 44289 2 = true := by decide +kernel
theorem at44289p3 : part 44289 3 = true := by decide +kernel
theorem tested44289 : Done 44289 44290 := one (join at44289p0 at44289p1 at44289p2 at44289p3)
theorem at44290p0 : part 44290 0 = true := by decide +kernel
theorem at44290p1 : part 44290 1 = true := by decide +kernel
theorem at44290p2 : part 44290 2 = true := by decide +kernel
theorem at44290p3 : part 44290 3 = true := by decide +kernel
theorem tested44290 : Done 44290 44291 := one (join at44290p0 at44290p1 at44290p2 at44290p3)
theorem at44291 : job kept 44291 = true := by decide +kernel
theorem tested44291 : Done 44291 44292 := one at44291
theorem at44292 : job kept 44292 = true := by decide +kernel
theorem tested44292 : Done 44292 44293 := one at44292
theorem at44293 : batch kept 44293 2 = true := by decide +kernel
theorem tested44293 : Done 44293 44295 := lane at44293
theorem at44295 : job kept 44295 = true := by decide +kernel
theorem tested44295 : Done 44295 44296 := one at44295
theorem at44296p0 : part 44296 0 = true := by decide +kernel
theorem at44296p1 : part 44296 1 = true := by decide +kernel
theorem at44296p2 : part 44296 2 = true := by decide +kernel
theorem at44296p3 : part 44296 3 = true := by decide +kernel
theorem tested44296 : Done 44296 44297 := one (join at44296p0 at44296p1 at44296p2 at44296p3)
theorem at44297 : job kept 44297 = true := by decide +kernel
theorem tested44297 : Done 44297 44298 := one at44297
theorem at44298 : job kept 44298 = true := by decide +kernel
theorem tested44298 : Done 44298 44299 := one at44298
theorem at44299 : job kept 44299 = true := by decide +kernel
theorem tested44299 : Done 44299 44300 := one at44299
theorem at44300 : batch kept 44300 2 = true := by decide +kernel
theorem tested44300 : Done 44300 44302 := lane at44300
theorem at44302 : job kept 44302 = true := by decide +kernel
theorem tested44302 : Done 44302 44303 := one at44302
theorem at44303 : job kept 44303 = true := by decide +kernel
theorem tested44303 : Done 44303 44304 := one at44303
theorem at44304p0 : part 44304 0 = true := by decide +kernel
theorem at44304p1 : part 44304 1 = true := by decide +kernel
theorem at44304p2 : part 44304 2 = true := by decide +kernel
theorem at44304p3 : part 44304 3 = true := by decide +kernel
theorem tested44304 : Done 44304 44305 := one (join at44304p0 at44304p1 at44304p2 at44304p3)
theorem at44305p0 : part 44305 0 = true := by decide +kernel
theorem at44305p1 : part 44305 1 = true := by decide +kernel
theorem at44305p2 : part 44305 2 = true := by decide +kernel
theorem at44305p3 : part 44305 3 = true := by decide +kernel
theorem tested44305 : Done 44305 44306 := one (join at44305p0 at44305p1 at44305p2 at44305p3)
theorem at44306 : batch kept 44306 2 = true := by decide +kernel
theorem tested44306 : Done 44306 44308 := lane at44306
theorem at44308 : job kept 44308 = true := by decide +kernel
theorem tested44308 : Done 44308 44309 := one at44308
theorem at44309 : job kept 44309 = true := by decide +kernel
theorem tested44309 : Done 44309 44310 := one at44309
theorem at44310 : job kept 44310 = true := by decide +kernel
theorem tested44310 : Done 44310 44311 := one at44310
theorem at44311 : job kept 44311 = true := by decide +kernel
theorem tested44311 : Done 44311 44312 := one at44311
theorem at44312 : job kept 44312 = true := by decide +kernel
theorem tested44312 : Done 44312 44313 := one at44312
theorem at44313 : job kept 44313 = true := by decide +kernel
theorem tested44313 : Done 44313 44314 := one at44313
theorem at44314 : job kept 44314 = true := by decide +kernel
theorem tested44314 : Done 44314 44315 := one at44314
theorem at44315 : job kept 44315 = true := by decide +kernel
theorem tested44315 : Done 44315 44316 := one at44315
theorem at44316p0 : part 44316 0 = true := by decide +kernel
theorem at44316p1 : part 44316 1 = true := by decide +kernel
theorem at44316p2 : part 44316 2 = true := by decide +kernel
theorem at44316p3 : part 44316 3 = true := by decide +kernel
theorem tested44316 : Done 44316 44317 := one (join at44316p0 at44316p1 at44316p2 at44316p3)
theorem at44317 : batch kept 44317 2 = true := by decide +kernel
theorem tested44317 : Done 44317 44319 := lane at44317
theorem at44319 : job kept 44319 = true := by decide +kernel
theorem tested44319 : Done 44319 44320 := one at44319
theorem at44320p0 : part 44320 0 = true := by decide +kernel
theorem at44320p1 : part 44320 1 = true := by decide +kernel
theorem at44320p2 : part 44320 2 = true := by decide +kernel
theorem at44320p3 : part 44320 3 = true := by decide +kernel
theorem tested44320 : Done 44320 44321 := one (join at44320p0 at44320p1 at44320p2 at44320p3)
theorem at44321 : job kept 44321 = true := by decide +kernel
theorem tested44321 : Done 44321 44322 := one at44321
theorem at44322 : job kept 44322 = true := by decide +kernel
theorem tested44322 : Done 44322 44323 := one at44322
theorem at44323 : job kept 44323 = true := by decide +kernel
theorem tested44323 : Done 44323 44324 := one at44323
theorem at44324 : job kept 44324 = true := by decide +kernel
theorem tested44324 : Done 44324 44325 := one at44324
theorem at44325 : job kept 44325 = true := by decide +kernel
theorem tested44325 : Done 44325 44326 := one at44325
theorem at44326p0 : part 44326 0 = true := by decide +kernel
theorem at44326p1 : part 44326 1 = true := by decide +kernel
theorem at44326p2 : part 44326 2 = true := by decide +kernel
theorem at44326p3 : part 44326 3 = true := by decide +kernel
theorem tested44326 : Done 44326 44327 := one (join at44326p0 at44326p1 at44326p2 at44326p3)
theorem at44327 : batch kept 44327 2 = true := by decide +kernel
theorem tested44327 : Done 44327 44329 := lane at44327
theorem at44329p0 : part 44329 0 = true := by decide +kernel
theorem at44329p1 : part 44329 1 = true := by decide +kernel
theorem at44329p2 : part 44329 2 = true := by decide +kernel
theorem at44329p3 : part 44329 3 = true := by decide +kernel
theorem tested44329 : Done 44329 44330 := one (join at44329p0 at44329p1 at44329p2 at44329p3)
theorem at44330 : job kept 44330 = true := by decide +kernel
theorem tested44330 : Done 44330 44331 := one at44330
theorem at44331 : job kept 44331 = true := by decide +kernel
theorem tested44331 : Done 44331 44332 := one at44331
theorem at44332p0 : part 44332 0 = true := by decide +kernel
theorem at44332p1 : part 44332 1 = true := by decide +kernel
theorem at44332p2 : part 44332 2 = true := by decide +kernel
theorem at44332p3 : part 44332 3 = true := by decide +kernel
theorem tested44332 : Done 44332 44333 := one (join at44332p0 at44332p1 at44332p2 at44332p3)
theorem at44333 : job kept 44333 = true := by decide +kernel
theorem tested44333 : Done 44333 44334 := one at44333
theorem at44334 : job kept 44334 = true := by decide +kernel
theorem tested44334 : Done 44334 44335 := one at44334
theorem at44335 : job kept 44335 = true := by decide +kernel
theorem tested44335 : Done 44335 44336 := one at44335
theorem at44336 : job kept 44336 = true := by decide +kernel
theorem tested44336 : Done 44336 44337 := one at44336
theorem at44337 : job kept 44337 = true := by decide +kernel
theorem tested44337 : Done 44337 44338 := one at44337
theorem at44338 : job kept 44338 = true := by decide +kernel
theorem tested44338 : Done 44338 44339 := one at44338
theorem at44339 : job kept 44339 = true := by decide +kernel
theorem tested44339 : Done 44339 44340 := one at44339
theorem at44340p0 : part 44340 0 = true := by decide +kernel
theorem at44340p1 : part 44340 1 = true := by decide +kernel
theorem at44340p2 : part 44340 2 = true := by decide +kernel
theorem at44340p3 : part 44340 3 = true := by decide +kernel
theorem tested44340 : Done 44340 44341 := one (join at44340p0 at44340p1 at44340p2 at44340p3)
theorem at44341 : job kept 44341 = true := by decide +kernel
theorem tested44341 : Done 44341 44342 := one at44341
theorem at44342 : batch kept 44342 2 = true := by decide +kernel
theorem tested44342 : Done 44342 44344 := lane at44342
theorem at44344p0 : part 44344 0 = true := by decide +kernel
theorem at44344p1 : part 44344 1 = true := by decide +kernel
theorem at44344p2 : part 44344 2 = true := by decide +kernel
theorem at44344p3 : part 44344 3 = true := by decide +kernel
theorem tested44344 : Done 44344 44345 := one (join at44344p0 at44344p1 at44344p2 at44344p3)
theorem at44345 : job kept 44345 = true := by decide +kernel
theorem tested44345 : Done 44345 44346 := one at44345
theorem at44346 : job kept 44346 = true := by decide +kernel
theorem tested44346 : Done 44346 44347 := one at44346
theorem at44347 : job kept 44347 = true := by decide +kernel
theorem tested44347 : Done 44347 44348 := one at44347
theorem at44348 : batch kept 44348 2 = true := by decide +kernel
theorem tested44348 : Done 44348 44350 := lane at44348
theorem at44350 : job kept 44350 = true := by decide +kernel
theorem tested44350 : Done 44350 44351 := one at44350
theorem at44351 : job kept 44351 = true := by decide +kernel
theorem tested44351 : Done 44351 44352 := one at44351
theorem at44352 : job kept 44352 = true := by decide +kernel
theorem tested44352 : Done 44352 44353 := one at44352
theorem at44353p0 : part 44353 0 = true := by decide +kernel
theorem at44353p1 : part 44353 1 = true := by decide +kernel
theorem at44353p2 : part 44353 2 = true := by decide +kernel
theorem at44353p3 : part 44353 3 = true := by decide +kernel
theorem tested44353 : Done 44353 44354 := one (join at44353p0 at44353p1 at44353p2 at44353p3)
theorem at44354 : batch kept 44354 2 = true := by decide +kernel
theorem tested44354 : Done 44354 44356 := lane at44354
theorem at44356p0 : part 44356 0 = true := by decide +kernel
theorem at44356p1 : part 44356 1 = true := by decide +kernel
theorem at44356p2 : part 44356 2 = true := by decide +kernel
theorem at44356p3 : part 44356 3 = true := by decide +kernel
theorem tested44356 : Done 44356 44357 := one (join at44356p0 at44356p1 at44356p2 at44356p3)
theorem at44357 : job kept 44357 = true := by decide +kernel
theorem tested44357 : Done 44357 44358 := one at44357
theorem at44358 : job kept 44358 = true := by decide +kernel
theorem tested44358 : Done 44358 44359 := one at44358
theorem at44359 : job kept 44359 = true := by decide +kernel
theorem tested44359 : Done 44359 44360 := one at44359
theorem at44360 : job kept 44360 = true := by decide +kernel
theorem tested44360 : Done 44360 44361 := one at44360
theorem at44361p0 : part 44361 0 = true := by decide +kernel
theorem at44361p1 : part 44361 1 = true := by decide +kernel
theorem at44361p2 : part 44361 2 = true := by decide +kernel
theorem at44361p3 : part 44361 3 = true := by decide +kernel
theorem tested44361 : Done 44361 44362 := one (join at44361p0 at44361p1 at44361p2 at44361p3)
theorem at44362 : job kept 44362 = true := by decide +kernel
theorem tested44362 : Done 44362 44363 := one at44362
theorem at44363 : job kept 44363 = true := by decide +kernel
theorem tested44363 : Done 44363 44364 := one at44363
theorem at44364 : job kept 44364 = true := by decide +kernel
theorem tested44364 : Done 44364 44365 := one at44364
theorem at44365 : job kept 44365 = true := by decide +kernel
theorem tested44365 : Done 44365 44366 := one at44365
theorem at44366 : batch kept 44366 2 = true := by decide +kernel
theorem tested44366 : Done 44366 44368 := lane at44366
theorem at44368p0 : part 44368 0 = true := by decide +kernel
theorem at44368p1 : part 44368 1 = true := by decide +kernel
theorem at44368p2 : part 44368 2 = true := by decide +kernel
theorem at44368p3 : part 44368 3 = true := by decide +kernel
theorem tested44368 : Done 44368 44369 := one (join at44368p0 at44368p1 at44368p2 at44368p3)
theorem at44369 : job kept 44369 = true := by decide +kernel
theorem tested44369 : Done 44369 44370 := one at44369
theorem at44370 : job kept 44370 = true := by decide +kernel
theorem tested44370 : Done 44370 44371 := one at44370
theorem at44371 : job kept 44371 = true := by decide +kernel
theorem tested44371 : Done 44371 44372 := one at44371
theorem at44372 : batch kept 44372 2 = true := by decide +kernel
theorem tested44372 : Done 44372 44374 := lane at44372
theorem at44374p0 : part 44374 0 = true := by decide +kernel
theorem at44374p1 : part 44374 1 = true := by decide +kernel
theorem at44374p2 : part 44374 2 = true := by decide +kernel
theorem at44374p3 : part 44374 3 = true := by decide +kernel
theorem tested44374 : Done 44374 44375 := one (join at44374p0 at44374p1 at44374p2 at44374p3)
theorem at44375 : job kept 44375 = true := by decide +kernel
theorem tested44375 : Done 44375 44376 := one at44375
theorem at44376 : job kept 44376 = true := by decide +kernel
theorem tested44376 : Done 44376 44377 := one at44376
theorem at44377p0 : part 44377 0 = true := by decide +kernel
theorem at44377p1 : part 44377 1 = true := by decide +kernel
theorem at44377p2 : part 44377 2 = true := by decide +kernel
theorem at44377p3 : part 44377 3 = true := by decide +kernel
theorem tested44377 : Done 44377 44378 := one (join at44377p0 at44377p1 at44377p2 at44377p3)
theorem at44378 : job kept 44378 = true := by decide +kernel
theorem tested44378 : Done 44378 44379 := one at44378
theorem at44379 : job kept 44379 = true := by decide +kernel
theorem tested44379 : Done 44379 44380 := one at44379
theorem at44380p0 : part 44380 0 = true := by decide +kernel
theorem at44380p1 : part 44380 1 = true := by decide +kernel
theorem at44380p2 : part 44380 2 = true := by decide +kernel
theorem at44380p3 : part 44380 3 = true := by decide +kernel
theorem tested44380 : Done 44380 44381 := one (join at44380p0 at44380p1 at44380p2 at44380p3)
theorem at44381 : job kept 44381 = true := by decide +kernel
theorem tested44381 : Done 44381 44382 := one at44381
theorem at44382 : job kept 44382 = true := by decide +kernel
theorem tested44382 : Done 44382 44383 := one at44382
theorem at44383 : job kept 44383 = true := by decide +kernel
theorem tested44383 : Done 44383 44384 := one at44383
theorem at44384 : job kept 44384 = true := by decide +kernel
theorem tested44384 : Done 44384 44385 := one at44384
theorem at44385p0 : part 44385 0 = true := by decide +kernel
theorem at44385p1 : part 44385 1 = true := by decide +kernel
theorem at44385p2 : part 44385 2 = true := by decide +kernel
theorem at44385p3 : part 44385 3 = true := by decide +kernel
theorem tested44385 : Done 44385 44386 := one (join at44385p0 at44385p1 at44385p2 at44385p3)
theorem at44386p0 : part 44386 0 = true := by decide +kernel
theorem at44386p1 : part 44386 1 = true := by decide +kernel
theorem at44386p2 : part 44386 2 = true := by decide +kernel
theorem at44386p3 : part 44386 3 = true := by decide +kernel
theorem tested44386 : Done 44386 44387 := one (join at44386p0 at44386p1 at44386p2 at44386p3)
theorem at44387 : job kept 44387 = true := by decide +kernel
theorem tested44387 : Done 44387 44388 := one at44387
theorem at44388 : job kept 44388 = true := by decide +kernel
theorem tested44388 : Done 44388 44389 := one at44388
theorem at44389 : job kept 44389 = true := by decide +kernel
theorem tested44389 : Done 44389 44390 := one at44389
theorem at44390 : batch kept 44390 2 = true := by decide +kernel
theorem tested44390 : Done 44390 44392 := lane at44390
theorem at44392 : job kept 44392 = true := by decide +kernel
theorem tested44392 : Done 44392 44393 := one at44392
theorem at44393 : job kept 44393 = true := by decide +kernel
theorem tested44393 : Done 44393 44394 := one at44393
theorem at44394 : job kept 44394 = true := by decide +kernel
theorem tested44394 : Done 44394 44395 := one at44394
theorem at44395 : job kept 44395 = true := by decide +kernel
theorem tested44395 : Done 44395 44396 := one at44395
theorem at44396 : job kept 44396 = true := by decide +kernel
theorem tested44396 : Done 44396 44397 := one at44396
theorem at44397 : job kept 44397 = true := by decide +kernel
theorem tested44397 : Done 44397 44398 := one at44397
theorem at44398 : job kept 44398 = true := by decide +kernel
theorem tested44398 : Done 44398 44399 := one at44398
theorem at44399 : job kept 44399 = true := by decide +kernel
theorem tested44399 : Done 44399 44400 := one at44399
theorem at44400 : job kept 44400 = true := by decide +kernel
theorem tested44400 : Done 44400 44401 := one at44400
theorem at44401p0 : part 44401 0 = true := by decide +kernel
theorem at44401p1 : part 44401 1 = true := by decide +kernel
theorem at44401p2 : part 44401 2 = true := by decide +kernel
theorem at44401p3 : part 44401 3 = true := by decide +kernel
theorem tested44401 : Done 44401 44402 := one (join at44401p0 at44401p1 at44401p2 at44401p3)
theorem at44402 : batch kept 44402 2 = true := by decide +kernel
theorem tested44402 : Done 44402 44404 := lane at44402
theorem at44404p0 : part 44404 0 = true := by decide +kernel
theorem at44404p1 : part 44404 1 = true := by decide +kernel
theorem at44404p2 : part 44404 2 = true := by decide +kernel
theorem at44404p3 : part 44404 3 = true := by decide +kernel
theorem tested44404 : Done 44404 44405 := one (join at44404p0 at44404p1 at44404p2 at44404p3)
theorem at44405 : job kept 44405 = true := by decide +kernel
theorem tested44405 : Done 44405 44406 := one at44405
theorem at44406 : job kept 44406 = true := by decide +kernel
theorem tested44406 : Done 44406 44407 := one at44406
theorem at44407 : job kept 44407 = true := by decide +kernel
theorem tested44407 : Done 44407 44408 := one at44407
theorem at44408 : job kept 44408 = true := by decide +kernel
theorem tested44408 : Done 44408 44409 := one at44408
theorem at44409p0 : part 44409 0 = true := by decide +kernel
theorem at44409p1 : part 44409 1 = true := by decide +kernel
theorem at44409p2 : part 44409 2 = true := by decide +kernel
theorem at44409p3 : part 44409 3 = true := by decide +kernel
theorem tested44409 : Done 44409 44410 := one (join at44409p0 at44409p1 at44409p2 at44409p3)
theorem at44410p0 : part 44410 0 = true := by decide +kernel
theorem at44410p1 : part 44410 1 = true := by decide +kernel
theorem at44410p2 : part 44410 2 = true := by decide +kernel
theorem at44410p3 : part 44410 3 = true := by decide +kernel
theorem tested44410 : Done 44410 44411 := one (join at44410p0 at44410p1 at44410p2 at44410p3)
theorem at44411 : job kept 44411 = true := by decide +kernel
theorem tested44411 : Done 44411 44412 := one at44411
theorem at44412 : job kept 44412 = true := by decide +kernel
theorem tested44412 : Done 44412 44413 := one at44412
theorem at44413 : job kept 44413 = true := by decide +kernel
theorem tested44413 : Done 44413 44414 := one at44413
theorem at44414 : batch kept 44414 2 = true := by decide +kernel
theorem tested44414 : Done 44414 44416 := lane at44414
theorem at44416p0 : part 44416 0 = true := by decide +kernel
theorem at44416p1 : part 44416 1 = true := by decide +kernel
theorem at44416p2 : part 44416 2 = true := by decide +kernel
theorem at44416p3 : part 44416 3 = true := by decide +kernel
theorem tested44416 : Done 44416 44417 := one (join at44416p0 at44416p1 at44416p2 at44416p3)
theorem at44417 : job kept 44417 = true := by decide +kernel
theorem tested44417 : Done 44417 44418 := one at44417
theorem at44418 : job kept 44418 = true := by decide +kernel
theorem tested44418 : Done 44418 44419 := one at44418
theorem at44419 : job kept 44419 = true := by decide +kernel
theorem tested44419 : Done 44419 44420 := one at44419
theorem at44420 : job kept 44420 = true := by decide +kernel
theorem tested44420 : Done 44420 44421 := one at44420
theorem at44421 : job kept 44421 = true := by decide +kernel
theorem tested44421 : Done 44421 44422 := one at44421
theorem at44422 : job kept 44422 = true := by decide +kernel
theorem tested44422 : Done 44422 44423 := one at44422
theorem at44423 : job kept 44423 = true := by decide +kernel
theorem tested44423 : Done 44423 44424 := one at44423
theorem at44424p0 : part 44424 0 = true := by decide +kernel
theorem at44424p1 : part 44424 1 = true := by decide +kernel
theorem at44424p2 : part 44424 2 = true := by decide +kernel
theorem at44424p3 : part 44424 3 = true := by decide +kernel
theorem tested44424 : Done 44424 44425 := one (join at44424p0 at44424p1 at44424p2 at44424p3)
theorem at44425p0 : part 44425 0 = true := by decide +kernel
theorem at44425p1 : part 44425 1 = true := by decide +kernel
theorem at44425p2 : part 44425 2 = true := by decide +kernel
theorem at44425p3 : part 44425 3 = true := by decide +kernel
theorem tested44425 : Done 44425 44426 := one (join at44425p0 at44425p1 at44425p2 at44425p3)
theorem at44426 : batch kept 44426 2 = true := by decide +kernel
theorem tested44426 : Done 44426 44428 := lane at44426
theorem at44428p0 : part 44428 0 = true := by decide +kernel
theorem at44428p1 : part 44428 1 = true := by decide +kernel
theorem at44428p2 : part 44428 2 = true := by decide +kernel
theorem at44428p3 : part 44428 3 = true := by decide +kernel
theorem tested44428 : Done 44428 44429 := one (join at44428p0 at44428p1 at44428p2 at44428p3)
theorem at44429 : job kept 44429 = true := by decide +kernel
theorem tested44429 : Done 44429 44430 := one at44429
theorem at44430 : job kept 44430 = true := by decide +kernel
theorem tested44430 : Done 44430 44431 := one at44430
theorem at44431 : job kept 44431 = true := by decide +kernel
theorem tested44431 : Done 44431 44432 := one at44431
theorem at44432 : job kept 44432 = true := by decide +kernel
theorem tested44432 : Done 44432 44433 := one at44432
theorem at44433 : job kept 44433 = true := by decide +kernel
theorem tested44433 : Done 44433 44434 := one at44433
theorem at44434 : job kept 44434 = true := by decide +kernel
theorem tested44434 : Done 44434 44435 := one at44434
theorem at44435 : job kept 44435 = true := by decide +kernel
theorem tested44435 : Done 44435 44436 := one at44435
theorem at44436 : job kept 44436 = true := by decide +kernel
theorem tested44436 : Done 44436 44437 := one at44436
theorem at44437 : job kept 44437 = true := by decide +kernel
theorem tested44437 : Done 44437 44438 := one at44437
theorem at44438 : batch kept 44438 2 = true := by decide +kernel
theorem tested44438 : Done 44438 44440 := lane at44438
theorem at44440p0 : part 44440 0 = true := by decide +kernel
theorem at44440p1 : part 44440 1 = true := by decide +kernel
theorem at44440p2 : part 44440 2 = true := by decide +kernel
theorem at44440p3 : part 44440 3 = true := by decide +kernel
theorem tested44440 : Done 44440 44441 := one (join at44440p0 at44440p1 at44440p2 at44440p3)
theorem at44441 : job kept 44441 = true := by decide +kernel
theorem tested44441 : Done 44441 44442 := one at44441
theorem at44442 : job kept 44442 = true := by decide +kernel
theorem tested44442 : Done 44442 44443 := one at44442
theorem at44443 : job kept 44443 = true := by decide +kernel
theorem tested44443 : Done 44443 44444 := one at44443
theorem at44444 : job kept 44444 = true := by decide +kernel
theorem tested44444 : Done 44444 44445 := one at44444
theorem at44445 : job kept 44445 = true := by decide +kernel
theorem tested44445 : Done 44445 44446 := one at44445
theorem at44446 : job kept 44446 = true := by decide +kernel
theorem tested44446 : Done 44446 44447 := one at44446
theorem at44447 : job kept 44447 = true := by decide +kernel
theorem tested44447 : Done 44447 44448 := one at44447
theorem at44448 : job kept 44448 = true := by decide +kernel
theorem tested44448 : Done 44448 44449 := one at44448
theorem at44449p0 : part 44449 0 = true := by decide +kernel
theorem at44449p1 : part 44449 1 = true := by decide +kernel
theorem at44449p2 : part 44449 2 = true := by decide +kernel
theorem at44449p3 : part 44449 3 = true := by decide +kernel
theorem tested44449 : Done 44449 44450 := one (join at44449p0 at44449p1 at44449p2 at44449p3)

theorem page44242 : Done 44242 44450 :=
  (pair (pair (pair (pair (pair (pair (pair tested44242 tested44243) (pair tested44244 (pair tested44245 tested44246))) (pair (pair tested44248 (pair tested44249 tested44250)) (pair tested44251 (pair tested44252 tested44254)))) (pair (pair (pair tested44255 (pair tested44256 tested44257)) (pair tested44258 (pair tested44260 tested44261))) (pair (pair tested44262 (pair tested44263 tested44264)) (pair tested44265 (pair tested44266 tested44267))))) (pair (pair (pair (pair tested44268 tested44269) (pair tested44270 (pair tested44272 tested44273))) (pair (pair tested44274 (pair tested44275 tested44276)) (pair tested44277 (pair tested44278 tested44279)))) (pair (pair (pair tested44280 (pair tested44281 tested44282)) (pair tested44284 (pair tested44285 tested44286))) (pair (pair tested44287 (pair tested44289 tested44290)) (pair tested44291 (pair tested44292 tested44293)))))) (pair (pair (pair (pair (pair tested44295 tested44296) (pair tested44297 (pair tested44298 tested44299))) (pair (pair tested44300 (pair tested44302 tested44303)) (pair tested44304 (pair tested44305 tested44306)))) (pair (pair (pair tested44308 (pair tested44309 tested44310)) (pair tested44311 (pair tested44312 tested44313))) (pair (pair tested44314 (pair tested44315 tested44316)) (pair tested44317 (pair tested44319 tested44320))))) (pair (pair (pair (pair tested44321 (pair tested44322 tested44323)) (pair tested44324 (pair tested44325 tested44326))) (pair (pair tested44327 (pair tested44329 tested44330)) (pair tested44331 (pair tested44332 tested44333)))) (pair (pair (pair tested44334 (pair tested44335 tested44336)) (pair tested44337 (pair tested44338 tested44339))) (pair (pair tested44340 (pair tested44341 tested44342)) (pair tested44344 (pair tested44345 tested44346))))))) (pair (pair (pair (pair (pair (pair tested44347 tested44348) (pair tested44350 (pair tested44351 tested44352))) (pair (pair tested44353 (pair tested44354 tested44356)) (pair tested44357 (pair tested44358 tested44359)))) (pair (pair (pair tested44360 (pair tested44361 tested44362)) (pair tested44363 (pair tested44364 tested44365))) (pair (pair tested44366 (pair tested44368 tested44369)) (pair tested44370 (pair tested44371 tested44372))))) (pair (pair (pair (pair tested44374 (pair tested44375 tested44376)) (pair tested44377 (pair tested44378 tested44379))) (pair (pair tested44380 (pair tested44381 tested44382)) (pair tested44383 (pair tested44384 tested44385)))) (pair (pair (pair tested44386 (pair tested44387 tested44388)) (pair tested44389 (pair tested44390 tested44392))) (pair (pair tested44393 (pair tested44394 tested44395)) (pair tested44396 (pair tested44397 tested44398)))))) (pair (pair (pair (pair (pair tested44399 tested44400) (pair tested44401 (pair tested44402 tested44404))) (pair (pair tested44405 (pair tested44406 tested44407)) (pair tested44408 (pair tested44409 tested44410)))) (pair (pair (pair tested44411 (pair tested44412 tested44413)) (pair tested44414 (pair tested44416 tested44417))) (pair (pair tested44418 (pair tested44419 tested44420)) (pair tested44421 (pair tested44422 tested44423))))) (pair (pair (pair (pair tested44424 (pair tested44425 tested44426)) (pair tested44428 (pair tested44429 tested44430))) (pair (pair tested44431 (pair tested44432 tested44433)) (pair tested44434 (pair tested44435 tested44436)))) (pair (pair (pair tested44437 (pair tested44438 tested44440)) (pair tested44441 (pair tested44442 tested44443))) (pair (pair tested44444 (pair tested44445 tested44446)) (pair tested44447 (pair tested44448 tested44449))))))))

end A366724.Junco
#print axioms A366724.Junco.page44242
