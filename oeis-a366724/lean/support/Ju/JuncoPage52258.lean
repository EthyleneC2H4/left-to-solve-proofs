import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at52258 : job kept 52258 = true := by decide +kernel
theorem tested52258 : Done 52258 52259 := one at52258
theorem at52259 : job kept 52259 = true := by decide +kernel
theorem tested52259 : Done 52259 52260 := one at52259
theorem at52260 : job kept 52260 = true := by decide +kernel
theorem tested52260 : Done 52260 52261 := one at52260
theorem at52261 : job kept 52261 = true := by decide +kernel
theorem tested52261 : Done 52261 52262 := one at52261
theorem at52262 : batch kept 52262 2 = true := by decide +kernel
theorem tested52262 : Done 52262 52264 := lane at52262
theorem at52264p0 : part 52264 0 = true := by decide +kernel
theorem at52264p1 : part 52264 1 = true := by decide +kernel
theorem at52264p2 : part 52264 2 = true := by decide +kernel
theorem at52264p3 : part 52264 3 = true := by decide +kernel
theorem tested52264 : Done 52264 52265 := one (join at52264p0 at52264p1 at52264p2 at52264p3)
theorem at52265 : job kept 52265 = true := by decide +kernel
theorem tested52265 : Done 52265 52266 := one at52265
theorem at52266 : job kept 52266 = true := by decide +kernel
theorem tested52266 : Done 52266 52267 := one at52266
theorem at52267 : batch kept 52267 2 = true := by decide +kernel
theorem tested52267 : Done 52267 52269 := lane at52267
theorem at52269 : job kept 52269 = true := by decide +kernel
theorem tested52269 : Done 52269 52270 := one at52269
theorem at52270p0 : part 52270 0 = true := by decide +kernel
theorem at52270p1 : part 52270 1 = true := by decide +kernel
theorem at52270p2 : part 52270 2 = true := by decide +kernel
theorem at52270p3 : part 52270 3 = true := by decide +kernel
theorem tested52270 : Done 52270 52271 := one (join at52270p0 at52270p1 at52270p2 at52270p3)
theorem at52271 : batch kept 52271 2 = true := by decide +kernel
theorem tested52271 : Done 52271 52273 := lane at52271
theorem at52273 : job kept 52273 = true := by decide +kernel
theorem tested52273 : Done 52273 52274 := one at52273
theorem at52274 : batch kept 52274 2 = true := by decide +kernel
theorem tested52274 : Done 52274 52276 := lane at52274
theorem at52276p0 : part 52276 0 = true := by decide +kernel
theorem at52276p1 : part 52276 1 = true := by decide +kernel
theorem at52276p2 : part 52276 2 = true := by decide +kernel
theorem at52276p3 : part 52276 3 = true := by decide +kernel
theorem tested52276 : Done 52276 52277 := one (join at52276p0 at52276p1 at52276p2 at52276p3)
theorem at52277 : job kept 52277 = true := by decide +kernel
theorem tested52277 : Done 52277 52278 := one at52277
theorem at52278 : job kept 52278 = true := by decide +kernel
theorem tested52278 : Done 52278 52279 := one at52278
theorem at52279 : job kept 52279 = true := by decide +kernel
theorem tested52279 : Done 52279 52280 := one at52279
theorem at52280 : job kept 52280 = true := by decide +kernel
theorem tested52280 : Done 52280 52281 := one at52280
theorem at52281 : job kept 52281 = true := by decide +kernel
theorem tested52281 : Done 52281 52282 := one at52281
theorem at52282 : job kept 52282 = true := by decide +kernel
theorem tested52282 : Done 52282 52283 := one at52282
theorem at52283 : job kept 52283 = true := by decide +kernel
theorem tested52283 : Done 52283 52284 := one at52283
theorem at52284p0 : part 52284 0 = true := by decide +kernel
theorem at52284p1 : part 52284 1 = true := by decide +kernel
theorem at52284p2 : part 52284 2 = true := by decide +kernel
theorem at52284p3 : part 52284 3 = true := by decide +kernel
theorem tested52284 : Done 52284 52285 := one (join at52284p0 at52284p1 at52284p2 at52284p3)
theorem at52285 : job kept 52285 = true := by decide +kernel
theorem tested52285 : Done 52285 52286 := one at52285
theorem at52286 : batch kept 52286 2 = true := by decide +kernel
theorem tested52286 : Done 52286 52288 := lane at52286
theorem at52288 : job kept 52288 = true := by decide +kernel
theorem tested52288 : Done 52288 52289 := one at52288
theorem at52289 : job kept 52289 = true := by decide +kernel
theorem tested52289 : Done 52289 52290 := one at52289
theorem at52290 : job kept 52290 = true := by decide +kernel
theorem tested52290 : Done 52290 52291 := one at52290
theorem at52291 : job kept 52291 = true := by decide +kernel
theorem tested52291 : Done 52291 52292 := one at52291
theorem at52292 : batch kept 52292 2 = true := by decide +kernel
theorem tested52292 : Done 52292 52294 := lane at52292
theorem at52294 : job kept 52294 = true := by decide +kernel
theorem tested52294 : Done 52294 52295 := one at52294
theorem at52295 : job kept 52295 = true := by decide +kernel
theorem tested52295 : Done 52295 52296 := one at52295
theorem at52296p0 : part 52296 0 = true := by decide +kernel
theorem at52296p1 : part 52296 1 = true := by decide +kernel
theorem at52296p2 : part 52296 2 = true := by decide +kernel
theorem at52296p3 : part 52296 3 = true := by decide +kernel
theorem tested52296 : Done 52296 52297 := one (join at52296p0 at52296p1 at52296p2 at52296p3)
theorem at52297 : job kept 52297 = true := by decide +kernel
theorem tested52297 : Done 52297 52298 := one at52297
theorem at52298 : job kept 52298 = true := by decide +kernel
theorem tested52298 : Done 52298 52299 := one at52298
theorem at52299 : job kept 52299 = true := by decide +kernel
theorem tested52299 : Done 52299 52300 := one at52299
theorem at52300 : job kept 52300 = true := by decide +kernel
theorem tested52300 : Done 52300 52301 := one at52300
theorem at52301 : batch kept 52301 2 = true := by decide +kernel
theorem tested52301 : Done 52301 52303 := lane at52301
theorem at52303 : job kept 52303 = true := by decide +kernel
theorem tested52303 : Done 52303 52304 := one at52303
theorem at52304 : job kept 52304 = true := by decide +kernel
theorem tested52304 : Done 52304 52305 := one at52304
theorem at52305p0 : part 52305 0 = true := by decide +kernel
theorem at52305p1 : part 52305 1 = true := by decide +kernel
theorem at52305p2 : part 52305 2 = true := by decide +kernel
theorem at52305p3 : part 52305 3 = true := by decide +kernel
theorem tested52305 : Done 52305 52306 := one (join at52305p0 at52305p1 at52305p2 at52305p3)
theorem at52306p0 : part 52306 0 = true := by decide +kernel
theorem at52306p1 : part 52306 1 = true := by decide +kernel
theorem at52306p2 : part 52306 2 = true := by decide +kernel
theorem at52306p3 : part 52306 3 = true := by decide +kernel
theorem tested52306 : Done 52306 52307 := one (join at52306p0 at52306p1 at52306p2 at52306p3)
theorem at52307 : batch kept 52307 2 = true := by decide +kernel
theorem tested52307 : Done 52307 52309 := lane at52307
theorem at52309 : job kept 52309 = true := by decide +kernel
theorem tested52309 : Done 52309 52310 := one at52309
theorem at52310 : batch kept 52310 2 = true := by decide +kernel
theorem tested52310 : Done 52310 52312 := lane at52310
theorem at52312p0 : part 52312 0 = true := by decide +kernel
theorem at52312p1 : part 52312 1 = true := by decide +kernel
theorem at52312p2 : part 52312 2 = true := by decide +kernel
theorem at52312p3 : part 52312 3 = true := by decide +kernel
theorem tested52312 : Done 52312 52313 := one (join at52312p0 at52312p1 at52312p2 at52312p3)
theorem at52313 : job kept 52313 = true := by decide +kernel
theorem tested52313 : Done 52313 52314 := one at52313
theorem at52314 : job kept 52314 = true := by decide +kernel
theorem tested52314 : Done 52314 52315 := one at52314
theorem at52315 : job kept 52315 = true := by decide +kernel
theorem tested52315 : Done 52315 52316 := one at52315
theorem at52316 : batch kept 52316 2 = true := by decide +kernel
theorem tested52316 : Done 52316 52318 := lane at52316
theorem at52318 : job kept 52318 = true := by decide +kernel
theorem tested52318 : Done 52318 52319 := one at52318
theorem at52319 : job kept 52319 = true := by decide +kernel
theorem tested52319 : Done 52319 52320 := one at52319
theorem at52320 : job kept 52320 = true := by decide +kernel
theorem tested52320 : Done 52320 52321 := one at52320
theorem at52321p0 : part 52321 0 = true := by decide +kernel
theorem at52321p1 : part 52321 1 = true := by decide +kernel
theorem at52321p2 : part 52321 2 = true := by decide +kernel
theorem at52321p3 : part 52321 3 = true := by decide +kernel
theorem tested52321 : Done 52321 52322 := one (join at52321p0 at52321p1 at52321p2 at52321p3)
theorem at52322 : batch kept 52322 2 = true := by decide +kernel
theorem tested52322 : Done 52322 52324 := lane at52322
theorem at52324p0 : part 52324 0 = true := by decide +kernel
theorem at52324p1 : part 52324 1 = true := by decide +kernel
theorem at52324p2 : part 52324 2 = true := by decide +kernel
theorem at52324p3 : part 52324 3 = true := by decide +kernel
theorem tested52324 : Done 52324 52325 := one (join at52324p0 at52324p1 at52324p2 at52324p3)
theorem at52325 : job kept 52325 = true := by decide +kernel
theorem tested52325 : Done 52325 52326 := one at52325
theorem at52326 : job kept 52326 = true := by decide +kernel
theorem tested52326 : Done 52326 52327 := one at52326
theorem at52327 : batch kept 52327 2 = true := by decide +kernel
theorem tested52327 : Done 52327 52329 := lane at52327
theorem at52329 : job kept 52329 = true := by decide +kernel
theorem tested52329 : Done 52329 52330 := one at52329
theorem at52330 : job kept 52330 = true := by decide +kernel
theorem tested52330 : Done 52330 52331 := one at52330
theorem at52331 : job kept 52331 = true := by decide +kernel
theorem tested52331 : Done 52331 52332 := one at52331
theorem at52332 : job kept 52332 = true := by decide +kernel
theorem tested52332 : Done 52332 52333 := one at52332
theorem at52333 : job kept 52333 = true := by decide +kernel
theorem tested52333 : Done 52333 52334 := one at52333
theorem at52334 : batch kept 52334 2 = true := by decide +kernel
theorem tested52334 : Done 52334 52336 := lane at52334
theorem at52336p0 : part 52336 0 = true := by decide +kernel
theorem at52336p1 : part 52336 1 = true := by decide +kernel
theorem at52336p2 : part 52336 2 = true := by decide +kernel
theorem at52336p3 : part 52336 3 = true := by decide +kernel
theorem tested52336 : Done 52336 52337 := one (join at52336p0 at52336p1 at52336p2 at52336p3)
theorem at52337 : job kept 52337 = true := by decide +kernel
theorem tested52337 : Done 52337 52338 := one at52337
theorem at52338 : job kept 52338 = true := by decide +kernel
theorem tested52338 : Done 52338 52339 := one at52338
theorem at52339 : job kept 52339 = true := by decide +kernel
theorem tested52339 : Done 52339 52340 := one at52339
theorem at52340 : job kept 52340 = true := by decide +kernel
theorem tested52340 : Done 52340 52341 := one at52340
theorem at52341 : job kept 52341 = true := by decide +kernel
theorem tested52341 : Done 52341 52342 := one at52341
theorem at52342 : batch kept 52342 2 = true := by decide +kernel
theorem tested52342 : Done 52342 52344 := lane at52342
theorem at52344 : job kept 52344 = true := by decide +kernel
theorem tested52344 : Done 52344 52345 := one at52344
theorem at52345p0 : part 52345 0 = true := by decide +kernel
theorem at52345p1 : part 52345 1 = true := by decide +kernel
theorem at52345p2 : part 52345 2 = true := by decide +kernel
theorem at52345p3 : part 52345 3 = true := by decide +kernel
theorem tested52345 : Done 52345 52346 := one (join at52345p0 at52345p1 at52345p2 at52345p3)
theorem at52346 : batch kept 52346 2 = true := by decide +kernel
theorem tested52346 : Done 52346 52348 := lane at52346
theorem at52348p0 : part 52348 0 = true := by decide +kernel
theorem at52348p1 : part 52348 1 = true := by decide +kernel
theorem at52348p2 : part 52348 2 = true := by decide +kernel
theorem at52348p3 : part 52348 3 = true := by decide +kernel
theorem tested52348 : Done 52348 52349 := one (join at52348p0 at52348p1 at52348p2 at52348p3)
theorem at52349 : job kept 52349 = true := by decide +kernel
theorem tested52349 : Done 52349 52350 := one at52349
theorem at52350 : job kept 52350 = true := by decide +kernel
theorem tested52350 : Done 52350 52351 := one at52350
theorem at52351 : job kept 52351 = true := by decide +kernel
theorem tested52351 : Done 52351 52352 := one at52351
theorem at52352 : job kept 52352 = true := by decide +kernel
theorem tested52352 : Done 52352 52353 := one at52352
theorem at52353 : job kept 52353 = true := by decide +kernel
theorem tested52353 : Done 52353 52354 := one at52353
theorem at52354p0 : part 52354 0 = true := by decide +kernel
theorem at52354p1 : part 52354 1 = true := by decide +kernel
theorem at52354p2 : part 52354 2 = true := by decide +kernel
theorem at52354p3 : part 52354 3 = true := by decide +kernel
theorem tested52354 : Done 52354 52355 := one (join at52354p0 at52354p1 at52354p2 at52354p3)
theorem at52355 : job kept 52355 = true := by decide +kernel
theorem tested52355 : Done 52355 52356 := one at52355
theorem at52356 : job kept 52356 = true := by decide +kernel
theorem tested52356 : Done 52356 52357 := one at52356
theorem at52357 : batch kept 52357 2 = true := by decide +kernel
theorem tested52357 : Done 52357 52359 := lane at52357
theorem at52359 : job kept 52359 = true := by decide +kernel
theorem tested52359 : Done 52359 52360 := one at52359
theorem at52360 : job kept 52360 = true := by decide +kernel
theorem tested52360 : Done 52360 52361 := one at52360
theorem at52361 : job kept 52361 = true := by decide +kernel
theorem tested52361 : Done 52361 52362 := one at52361
theorem at52362 : job kept 52362 = true := by decide +kernel
theorem tested52362 : Done 52362 52363 := one at52362
theorem at52363 : batch kept 52363 2 = true := by decide +kernel
theorem tested52363 : Done 52363 52365 := lane at52363
theorem at52365 : job kept 52365 = true := by decide +kernel
theorem tested52365 : Done 52365 52366 := one at52365
theorem at52366p0 : part 52366 0 = true := by decide +kernel
theorem at52366p1 : part 52366 1 = true := by decide +kernel
theorem at52366p2 : part 52366 2 = true := by decide +kernel
theorem at52366p3 : part 52366 3 = true := by decide +kernel
theorem tested52366 : Done 52366 52367 := one (join at52366p0 at52366p1 at52366p2 at52366p3)
theorem at52367 : job kept 52367 = true := by decide +kernel
theorem tested52367 : Done 52367 52368 := one at52367
theorem at52368 : job kept 52368 = true := by decide +kernel
theorem tested52368 : Done 52368 52369 := one at52368
theorem at52369p0 : part 52369 0 = true := by decide +kernel
theorem at52369p1 : part 52369 1 = true := by decide +kernel
theorem at52369p2 : part 52369 2 = true := by decide +kernel
theorem at52369p3 : part 52369 3 = true := by decide +kernel
theorem tested52369 : Done 52369 52370 := one (join at52369p0 at52369p1 at52369p2 at52369p3)
theorem at52370 : batch kept 52370 2 = true := by decide +kernel
theorem tested52370 : Done 52370 52372 := lane at52370
theorem at52372 : job kept 52372 = true := by decide +kernel
theorem tested52372 : Done 52372 52373 := one at52372
theorem at52373 : job kept 52373 = true := by decide +kernel
theorem tested52373 : Done 52373 52374 := one at52373
theorem at52374 : job kept 52374 = true := by decide +kernel
theorem tested52374 : Done 52374 52375 := one at52374
theorem at52375 : job kept 52375 = true := by decide +kernel
theorem tested52375 : Done 52375 52376 := one at52375
theorem at52376 : job kept 52376 = true := by decide +kernel
theorem tested52376 : Done 52376 52377 := one at52376
theorem at52377 : job kept 52377 = true := by decide +kernel
theorem tested52377 : Done 52377 52378 := one at52377
theorem at52378 : job kept 52378 = true := by decide +kernel
theorem tested52378 : Done 52378 52379 := one at52378
theorem at52379 : job kept 52379 = true := by decide +kernel
theorem tested52379 : Done 52379 52380 := one at52379
theorem at52380 : job kept 52380 = true := by decide +kernel
theorem tested52380 : Done 52380 52381 := one at52380
theorem at52381 : job kept 52381 = true := by decide +kernel
theorem tested52381 : Done 52381 52382 := one at52381
theorem at52382 : batch kept 52382 2 = true := by decide +kernel
theorem tested52382 : Done 52382 52384 := lane at52382
theorem at52384p0 : part 52384 0 = true := by decide +kernel
theorem at52384p1 : part 52384 1 = true := by decide +kernel
theorem at52384p2 : part 52384 2 = true := by decide +kernel
theorem at52384p3 : part 52384 3 = true := by decide +kernel
theorem tested52384 : Done 52384 52385 := one (join at52384p0 at52384p1 at52384p2 at52384p3)
theorem at52385 : job kept 52385 = true := by decide +kernel
theorem tested52385 : Done 52385 52386 := one at52385
theorem at52386 : job kept 52386 = true := by decide +kernel
theorem tested52386 : Done 52386 52387 := one at52386
theorem at52387 : job kept 52387 = true := by decide +kernel
theorem tested52387 : Done 52387 52388 := one at52387
theorem at52388 : job kept 52388 = true := by decide +kernel
theorem tested52388 : Done 52388 52389 := one at52388
theorem at52389 : job kept 52389 = true := by decide +kernel
theorem tested52389 : Done 52389 52390 := one at52389
theorem at52390p0 : part 52390 0 = true := by decide +kernel
theorem at52390p1 : part 52390 1 = true := by decide +kernel
theorem at52390p2 : part 52390 2 = true := by decide +kernel
theorem at52390p3 : part 52390 3 = true := by decide +kernel
theorem tested52390 : Done 52390 52391 := one (join at52390p0 at52390p1 at52390p2 at52390p3)
theorem at52391 : batch kept 52391 2 = true := by decide +kernel
theorem tested52391 : Done 52391 52393 := lane at52391
theorem at52393 : job kept 52393 = true := by decide +kernel
theorem tested52393 : Done 52393 52394 := one at52393
theorem at52394 : batch kept 52394 2 = true := by decide +kernel
theorem tested52394 : Done 52394 52396 := lane at52394
theorem at52396p0 : part 52396 0 = true := by decide +kernel
theorem at52396p1 : part 52396 1 = true := by decide +kernel
theorem at52396p2 : part 52396 2 = true := by decide +kernel
theorem at52396p3 : part 52396 3 = true := by decide +kernel
theorem tested52396 : Done 52396 52397 := one (join at52396p0 at52396p1 at52396p2 at52396p3)
theorem at52397 : batch kept 52397 2 = true := by decide +kernel
theorem tested52397 : Done 52397 52399 := lane at52397
theorem at52399 : job kept 52399 = true := by decide +kernel
theorem tested52399 : Done 52399 52400 := one at52399
theorem at52400 : job kept 52400 = true := by decide +kernel
theorem tested52400 : Done 52400 52401 := one at52400
theorem at52401p0 : part 52401 0 = true := by decide +kernel
theorem at52401p1 : part 52401 1 = true := by decide +kernel
theorem at52401p2 : part 52401 2 = true := by decide +kernel
theorem at52401p3 : part 52401 3 = true := by decide +kernel
theorem tested52401 : Done 52401 52402 := one (join at52401p0 at52401p1 at52401p2 at52401p3)
theorem at52402 : job kept 52402 = true := by decide +kernel
theorem tested52402 : Done 52402 52403 := one at52402
theorem at52403 : job kept 52403 = true := by decide +kernel
theorem tested52403 : Done 52403 52404 := one at52403
theorem at52404p0 : part 52404 0 = true := by decide +kernel
theorem at52404p1 : part 52404 1 = true := by decide +kernel
theorem at52404p2 : part 52404 2 = true := by decide +kernel
theorem at52404p3 : part 52404 3 = true := by decide +kernel
theorem tested52404 : Done 52404 52405 := one (join at52404p0 at52404p1 at52404p2 at52404p3)
theorem at52405 : batch kept 52405 2 = true := by decide +kernel
theorem tested52405 : Done 52405 52407 := lane at52405
theorem at52407 : job kept 52407 = true := by decide +kernel
theorem tested52407 : Done 52407 52408 := one at52407
theorem at52408p0 : part 52408 0 = true := by decide +kernel
theorem at52408p1 : part 52408 1 = true := by decide +kernel
theorem at52408p2 : part 52408 2 = true := by decide +kernel
theorem at52408p3 : part 52408 3 = true := by decide +kernel
theorem tested52408 : Done 52408 52409 := one (join at52408p0 at52408p1 at52408p2 at52408p3)
theorem at52409 : job kept 52409 = true := by decide +kernel
theorem tested52409 : Done 52409 52410 := one at52409
theorem at52410 : job kept 52410 = true := by decide +kernel
theorem tested52410 : Done 52410 52411 := one at52410
theorem at52411 : job kept 52411 = true := by decide +kernel
theorem tested52411 : Done 52411 52412 := one at52411
theorem at52412 : batch kept 52412 2 = true := by decide +kernel
theorem tested52412 : Done 52412 52414 := lane at52412
theorem at52414 : job kept 52414 = true := by decide +kernel
theorem tested52414 : Done 52414 52415 := one at52414
theorem at52415 : job kept 52415 = true := by decide +kernel
theorem tested52415 : Done 52415 52416 := one at52415
theorem at52416 : job kept 52416 = true := by decide +kernel
theorem tested52416 : Done 52416 52417 := one at52416
theorem at52417p0 : part 52417 0 = true := by decide +kernel
theorem at52417p1 : part 52417 1 = true := by decide +kernel
theorem at52417p2 : part 52417 2 = true := by decide +kernel
theorem at52417p3 : part 52417 3 = true := by decide +kernel
theorem tested52417 : Done 52417 52418 := one (join at52417p0 at52417p1 at52417p2 at52417p3)
theorem at52418 : batch kept 52418 2 = true := by decide +kernel
theorem tested52418 : Done 52418 52420 := lane at52418
theorem at52420p0 : part 52420 0 = true := by decide +kernel
theorem at52420p1 : part 52420 1 = true := by decide +kernel
theorem at52420p2 : part 52420 2 = true := by decide +kernel
theorem at52420p3 : part 52420 3 = true := by decide +kernel
theorem tested52420 : Done 52420 52421 := one (join at52420p0 at52420p1 at52420p2 at52420p3)
theorem at52421 : job kept 52421 = true := by decide +kernel
theorem tested52421 : Done 52421 52422 := one at52421
theorem at52422 : job kept 52422 = true := by decide +kernel
theorem tested52422 : Done 52422 52423 := one at52422
theorem at52423 : job kept 52423 = true := by decide +kernel
theorem tested52423 : Done 52423 52424 := one at52423
theorem at52424 : job kept 52424 = true := by decide +kernel
theorem tested52424 : Done 52424 52425 := one at52424
theorem at52425p0 : part 52425 0 = true := by decide +kernel
theorem at52425p1 : part 52425 1 = true := by decide +kernel
theorem at52425p2 : part 52425 2 = true := by decide +kernel
theorem at52425p3 : part 52425 3 = true := by decide +kernel
theorem tested52425 : Done 52425 52426 := one (join at52425p0 at52425p1 at52425p2 at52425p3)
theorem at52426 : job kept 52426 = true := by decide +kernel
theorem tested52426 : Done 52426 52427 := one at52426
theorem at52427 : batch kept 52427 2 = true := by decide +kernel
theorem tested52427 : Done 52427 52429 := lane at52427
theorem at52429 : job kept 52429 = true := by decide +kernel
theorem tested52429 : Done 52429 52430 := one at52429
theorem at52430 : job kept 52430 = true := by decide +kernel
theorem tested52430 : Done 52430 52431 := one at52430
theorem at52431 : job kept 52431 = true := by decide +kernel
theorem tested52431 : Done 52431 52432 := one at52431
theorem at52432p0 : part 52432 0 = true := by decide +kernel
theorem at52432p1 : part 52432 1 = true := by decide +kernel
theorem at52432p2 : part 52432 2 = true := by decide +kernel
theorem at52432p3 : part 52432 3 = true := by decide +kernel
theorem tested52432 : Done 52432 52433 := one (join at52432p0 at52432p1 at52432p2 at52432p3)
theorem at52433 : job kept 52433 = true := by decide +kernel
theorem tested52433 : Done 52433 52434 := one at52433
theorem at52434 : job kept 52434 = true := by decide +kernel
theorem tested52434 : Done 52434 52435 := one at52434
theorem at52435 : job kept 52435 = true := by decide +kernel
theorem tested52435 : Done 52435 52436 := one at52435
theorem at52436 : job kept 52436 = true := by decide +kernel
theorem tested52436 : Done 52436 52437 := one at52436
theorem at52437 : job kept 52437 = true := by decide +kernel
theorem tested52437 : Done 52437 52438 := one at52437
theorem at52438 : job kept 52438 = true := by decide +kernel
theorem tested52438 : Done 52438 52439 := one at52438
theorem at52439 : job kept 52439 = true := by decide +kernel
theorem tested52439 : Done 52439 52440 := one at52439
theorem at52440 : job kept 52440 = true := by decide +kernel
theorem tested52440 : Done 52440 52441 := one at52440
theorem at52441p0 : part 52441 0 = true := by decide +kernel
theorem at52441p1 : part 52441 1 = true := by decide +kernel
theorem at52441p2 : part 52441 2 = true := by decide +kernel
theorem at52441p3 : part 52441 3 = true := by decide +kernel
theorem tested52441 : Done 52441 52442 := one (join at52441p0 at52441p1 at52441p2 at52441p3)
theorem at52442 : batch kept 52442 2 = true := by decide +kernel
theorem tested52442 : Done 52442 52444 := lane at52442
theorem at52444p0 : part 52444 0 = true := by decide +kernel
theorem at52444p1 : part 52444 1 = true := by decide +kernel
theorem at52444p2 : part 52444 2 = true := by decide +kernel
theorem at52444p3 : part 52444 3 = true := by decide +kernel
theorem tested52444 : Done 52444 52445 := one (join at52444p0 at52444p1 at52444p2 at52444p3)
theorem at52445 : job kept 52445 = true := by decide +kernel
theorem tested52445 : Done 52445 52446 := one at52445
theorem at52446 : job kept 52446 = true := by decide +kernel
theorem tested52446 : Done 52446 52447 := one at52446
theorem at52447 : batch kept 52447 2 = true := by decide +kernel
theorem tested52447 : Done 52447 52449 := lane at52447
theorem at52449p0 : part 52449 0 = true := by decide +kernel
theorem at52449p1 : part 52449 1 = true := by decide +kernel
theorem at52449p2 : part 52449 2 = true := by decide +kernel
theorem at52449p3 : part 52449 3 = true := by decide +kernel
theorem tested52449 : Done 52449 52450 := one (join at52449p0 at52449p1 at52449p2 at52449p3)
theorem at52450p0 : part 52450 0 = true := by decide +kernel
theorem at52450p1 : part 52450 1 = true := by decide +kernel
theorem at52450p2 : part 52450 2 = true := by decide +kernel
theorem at52450p3 : part 52450 3 = true := by decide +kernel
theorem tested52450 : Done 52450 52451 := one (join at52450p0 at52450p1 at52450p2 at52450p3)
theorem at52451 : job kept 52451 = true := by decide +kernel
theorem tested52451 : Done 52451 52452 := one at52451
theorem at52452 : job kept 52452 = true := by decide +kernel
theorem tested52452 : Done 52452 52453 := one at52452
theorem at52453 : job kept 52453 = true := by decide +kernel
theorem tested52453 : Done 52453 52454 := one at52453
theorem at52454 : batch kept 52454 2 = true := by decide +kernel
theorem tested52454 : Done 52454 52456 := lane at52454
theorem at52456p0 : part 52456 0 = true := by decide +kernel
theorem at52456p1 : part 52456 1 = true := by decide +kernel
theorem at52456p2 : part 52456 2 = true := by decide +kernel
theorem at52456p3 : part 52456 3 = true := by decide +kernel
theorem tested52456 : Done 52456 52457 := one (join at52456p0 at52456p1 at52456p2 at52456p3)
theorem at52457 : job kept 52457 = true := by decide +kernel
theorem tested52457 : Done 52457 52458 := one at52457
theorem at52458 : job kept 52458 = true := by decide +kernel
theorem tested52458 : Done 52458 52459 := one at52458
theorem at52459 : job kept 52459 = true := by decide +kernel
theorem tested52459 : Done 52459 52460 := one at52459
theorem at52460 : job kept 52460 = true := by decide +kernel
theorem tested52460 : Done 52460 52461 := one at52460
theorem at52461 : job kept 52461 = true := by decide +kernel
theorem tested52461 : Done 52461 52462 := one at52461
theorem at52462 : batch kept 52462 2 = true := by decide +kernel
theorem tested52462 : Done 52462 52464 := lane at52462
theorem at52464p0 : part 52464 0 = true := by decide +kernel
theorem at52464p1 : part 52464 1 = true := by decide +kernel
theorem at52464p2 : part 52464 2 = true := by decide +kernel
theorem at52464p3 : part 52464 3 = true := by decide +kernel
theorem tested52464 : Done 52464 52465 := one (join at52464p0 at52464p1 at52464p2 at52464p3)
theorem at52465p0 : part 52465 0 = true := by decide +kernel
theorem at52465p1 : part 52465 1 = true := by decide +kernel
theorem at52465p2 : part 52465 2 = true := by decide +kernel
theorem at52465p3 : part 52465 3 = true := by decide +kernel
theorem tested52465 : Done 52465 52466 := one (join at52465p0 at52465p1 at52465p2 at52465p3)
theorem at52466 : job kept 52466 = true := by decide +kernel
theorem tested52466 : Done 52466 52467 := one at52466
theorem at52467 : job kept 52467 = true := by decide +kernel
theorem tested52467 : Done 52467 52468 := one at52467
theorem at52468 : job kept 52468 = true := by decide +kernel
theorem tested52468 : Done 52468 52469 := one at52468
theorem at52469 : batch kept 52469 2 = true := by decide +kernel
theorem tested52469 : Done 52469 52471 := lane at52469
theorem at52471 : job kept 52471 = true := by decide +kernel
theorem tested52471 : Done 52471 52472 := one at52471
theorem at52472 : job kept 52472 = true := by decide +kernel
theorem tested52472 : Done 52472 52473 := one at52472
theorem at52473 : job kept 52473 = true := by decide +kernel
theorem tested52473 : Done 52473 52474 := one at52473
theorem at52474p0 : part 52474 0 = true := by decide +kernel
theorem at52474p1 : part 52474 1 = true := by decide +kernel
theorem at52474p2 : part 52474 2 = true := by decide +kernel
theorem at52474p3 : part 52474 3 = true := by decide +kernel
theorem tested52474 : Done 52474 52475 := one (join at52474p0 at52474p1 at52474p2 at52474p3)
theorem at52475 : job kept 52475 = true := by decide +kernel
theorem tested52475 : Done 52475 52476 := one at52475
theorem at52476 : job kept 52476 = true := by decide +kernel
theorem tested52476 : Done 52476 52477 := one at52476
theorem at52477 : batch kept 52477 2 = true := by decide +kernel
theorem tested52477 : Done 52477 52479 := lane at52477
theorem at52479 : job kept 52479 = true := by decide +kernel
theorem tested52479 : Done 52479 52480 := one at52479
theorem at52480p0 : part 52480 0 = true := by decide +kernel
theorem at52480p1 : part 52480 1 = true := by decide +kernel
theorem at52480p2 : part 52480 2 = true := by decide +kernel
theorem at52480p3 : part 52480 3 = true := by decide +kernel
theorem tested52480 : Done 52480 52481 := one (join at52480p0 at52480p1 at52480p2 at52480p3)
theorem at52481 : job kept 52481 = true := by decide +kernel
theorem tested52481 : Done 52481 52482 := one at52481
theorem at52482 : batch kept 52482 2 = true := by decide +kernel
theorem tested52482 : Done 52482 52484 := lane at52482
theorem at52484 : job kept 52484 = true := by decide +kernel
theorem tested52484 : Done 52484 52485 := one at52484
theorem at52485 : job kept 52485 = true := by decide +kernel
theorem tested52485 : Done 52485 52486 := one at52485
theorem at52486 : job kept 52486 = true := by decide +kernel
theorem tested52486 : Done 52486 52487 := one at52486
theorem at52487 : job kept 52487 = true := by decide +kernel
theorem tested52487 : Done 52487 52488 := one at52487
theorem at52488 : job kept 52488 = true := by decide +kernel
theorem tested52488 : Done 52488 52489 := one at52488

theorem page52258 : Done 52258 52489 :=
  (pair (pair (pair (pair (pair (pair (pair tested52258 (pair tested52259 tested52260)) (pair tested52261 (pair tested52262 tested52264))) (pair (pair tested52265 (pair tested52266 tested52267)) (pair tested52269 (pair tested52270 tested52271)))) (pair (pair (pair tested52273 (pair tested52274 tested52276)) (pair tested52277 (pair tested52278 tested52279))) (pair (pair tested52280 (pair tested52281 tested52282)) (pair tested52283 (pair tested52284 tested52285))))) (pair (pair (pair (pair tested52286 (pair tested52288 tested52289)) (pair tested52290 (pair tested52291 tested52292))) (pair (pair tested52294 (pair tested52295 tested52296)) (pair tested52297 (pair tested52298 tested52299)))) (pair (pair (pair tested52300 (pair tested52301 tested52303)) (pair tested52304 (pair tested52305 tested52306))) (pair (pair tested52307 (pair tested52309 tested52310)) (pair (pair tested52312 tested52313) (pair tested52314 tested52315)))))) (pair (pair (pair (pair (pair tested52316 (pair tested52318 tested52319)) (pair tested52320 (pair tested52321 tested52322))) (pair (pair tested52324 (pair tested52325 tested52326)) (pair tested52327 (pair tested52329 tested52330)))) (pair (pair (pair tested52331 (pair tested52332 tested52333)) (pair tested52334 (pair tested52336 tested52337))) (pair (pair tested52338 (pair tested52339 tested52340)) (pair (pair tested52341 tested52342) (pair tested52344 tested52345))))) (pair (pair (pair (pair tested52346 (pair tested52348 tested52349)) (pair tested52350 (pair tested52351 tested52352))) (pair (pair tested52353 (pair tested52354 tested52355)) (pair tested52356 (pair tested52357 tested52359)))) (pair (pair (pair tested52360 (pair tested52361 tested52362)) (pair tested52363 (pair tested52365 tested52366))) (pair (pair tested52367 (pair tested52368 tested52369)) (pair (pair tested52370 tested52372) (pair tested52373 tested52374))))))) (pair (pair (pair (pair (pair (pair tested52375 (pair tested52376 tested52377)) (pair tested52378 (pair tested52379 tested52380))) (pair (pair tested52381 (pair tested52382 tested52384)) (pair tested52385 (pair tested52386 tested52387)))) (pair (pair (pair tested52388 (pair tested52389 tested52390)) (pair tested52391 (pair tested52393 tested52394))) (pair (pair tested52396 (pair tested52397 tested52399)) (pair tested52400 (pair tested52401 tested52402))))) (pair (pair (pair (pair tested52403 (pair tested52404 tested52405)) (pair tested52407 (pair tested52408 tested52409))) (pair (pair tested52410 (pair tested52411 tested52412)) (pair tested52414 (pair tested52415 tested52416)))) (pair (pair (pair tested52417 (pair tested52418 tested52420)) (pair tested52421 (pair tested52422 tested52423))) (pair (pair tested52424 (pair tested52425 tested52426)) (pair (pair tested52427 tested52429) (pair tested52430 tested52431)))))) (pair (pair (pair (pair (pair tested52432 (pair tested52433 tested52434)) (pair tested52435 (pair tested52436 tested52437))) (pair (pair tested52438 (pair tested52439 tested52440)) (pair tested52441 (pair tested52442 tested52444)))) (pair (pair (pair tested52445 (pair tested52446 tested52447)) (pair tested52449 (pair tested52450 tested52451))) (pair (pair tested52452 (pair tested52453 tested52454)) (pair (pair tested52456 tested52457) (pair tested52458 tested52459))))) (pair (pair (pair (pair tested52460 (pair tested52461 tested52462)) (pair tested52464 (pair tested52465 tested52466))) (pair (pair tested52467 (pair tested52468 tested52469)) (pair tested52471 (pair tested52472 tested52473)))) (pair (pair (pair tested52474 (pair tested52475 tested52476)) (pair tested52477 (pair tested52479 tested52480))) (pair (pair tested52481 (pair tested52482 tested52484)) (pair (pair tested52485 tested52486) (pair tested52487 tested52488))))))))

end A366724.Junco
#print axioms A366724.Junco.page52258
