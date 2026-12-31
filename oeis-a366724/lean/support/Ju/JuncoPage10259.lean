import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at10259 : job kept 10259 = true := by decide +kernel
theorem tested10259 : Done 10259 10260 := one at10259
theorem at10260 : job kept 10260 = true := by decide +kernel
theorem tested10260 : Done 10260 10261 := one at10260
theorem at10261 : job kept 10261 = true := by decide +kernel
theorem tested10261 : Done 10261 10262 := one at10261
theorem at10262 : batch kept 10262 2 = true := by decide +kernel
theorem tested10262 : Done 10262 10264 := lane at10262
theorem at10264p0 : part 10264 0 = true := by decide +kernel
theorem at10264p1 : part 10264 1 = true := by decide +kernel
theorem at10264p2 : part 10264 2 = true := by decide +kernel
theorem at10264p3 : part 10264 3 = true := by decide +kernel
theorem tested10264 : Done 10264 10265 := one (join at10264p0 at10264p1 at10264p2 at10264p3)
theorem at10265 : job kept 10265 = true := by decide +kernel
theorem tested10265 : Done 10265 10266 := one at10265
theorem at10266 : job kept 10266 = true := by decide +kernel
theorem tested10266 : Done 10266 10267 := one at10266
theorem at10267 : job kept 10267 = true := by decide +kernel
theorem tested10267 : Done 10267 10268 := one at10267
theorem at10268 : job kept 10268 = true := by decide +kernel
theorem tested10268 : Done 10268 10269 := one at10268
theorem at10269 : job kept 10269 = true := by decide +kernel
theorem tested10269 : Done 10269 10270 := one at10269
theorem at10270p0 : part 10270 0 = true := by decide +kernel
theorem at10270p1 : part 10270 1 = true := by decide +kernel
theorem at10270p2 : part 10270 2 = true := by decide +kernel
theorem at10270p3 : part 10270 3 = true := by decide +kernel
theorem tested10270 : Done 10270 10271 := one (join at10270p0 at10270p1 at10270p2 at10270p3)
theorem at10271 : job kept 10271 = true := by decide +kernel
theorem tested10271 : Done 10271 10272 := one at10271
theorem at10272 : job kept 10272 = true := by decide +kernel
theorem tested10272 : Done 10272 10273 := one at10272
theorem at10273p0 : part 10273 0 = true := by decide +kernel
theorem at10273p1 : part 10273 1 = true := by decide +kernel
theorem at10273p2 : part 10273 2 = true := by decide +kernel
theorem at10273p3 : part 10273 3 = true := by decide +kernel
theorem tested10273 : Done 10273 10274 := one (join at10273p0 at10273p1 at10273p2 at10273p3)
theorem at10274 : job kept 10274 = true := by decide +kernel
theorem tested10274 : Done 10274 10275 := one at10274
theorem at10275 : job kept 10275 = true := by decide +kernel
theorem tested10275 : Done 10275 10276 := one at10275
theorem at10276p0 : part 10276 0 = true := by decide +kernel
theorem at10276p1 : part 10276 1 = true := by decide +kernel
theorem at10276p2 : part 10276 2 = true := by decide +kernel
theorem at10276p3 : part 10276 3 = true := by decide +kernel
theorem tested10276 : Done 10276 10277 := one (join at10276p0 at10276p1 at10276p2 at10276p3)
theorem at10277 : job kept 10277 = true := by decide +kernel
theorem tested10277 : Done 10277 10278 := one at10277
theorem at10278 : job kept 10278 = true := by decide +kernel
theorem tested10278 : Done 10278 10279 := one at10278
theorem at10279 : job kept 10279 = true := by decide +kernel
theorem tested10279 : Done 10279 10280 := one at10279
theorem at10280 : job kept 10280 = true := by decide +kernel
theorem tested10280 : Done 10280 10281 := one at10280
theorem at10281p0 : part 10281 0 = true := by decide +kernel
theorem at10281p1 : part 10281 1 = true := by decide +kernel
theorem at10281p2 : part 10281 2 = true := by decide +kernel
theorem at10281p3 : part 10281 3 = true := by decide +kernel
theorem tested10281 : Done 10281 10282 := one (join at10281p0 at10281p1 at10281p2 at10281p3)
theorem at10282 : job kept 10282 = true := by decide +kernel
theorem tested10282 : Done 10282 10283 := one at10282
theorem at10283 : job kept 10283 = true := by decide +kernel
theorem tested10283 : Done 10283 10284 := one at10283
theorem at10284p0 : part 10284 0 = true := by decide +kernel
theorem at10284p1 : part 10284 1 = true := by decide +kernel
theorem at10284p2 : part 10284 2 = true := by decide +kernel
theorem at10284p3 : part 10284 3 = true := by decide +kernel
theorem tested10284 : Done 10284 10285 := one (join at10284p0 at10284p1 at10284p2 at10284p3)
theorem at10285 : job kept 10285 = true := by decide +kernel
theorem tested10285 : Done 10285 10286 := one at10285
theorem at10286 : batch kept 10286 2 = true := by decide +kernel
theorem tested10286 : Done 10286 10288 := lane at10286
theorem at10288 : job kept 10288 = true := by decide +kernel
theorem tested10288 : Done 10288 10289 := one at10288
theorem at10289 : job kept 10289 = true := by decide +kernel
theorem tested10289 : Done 10289 10290 := one at10289
theorem at10290 : job kept 10290 = true := by decide +kernel
theorem tested10290 : Done 10290 10291 := one at10290
theorem at10291 : job kept 10291 = true := by decide +kernel
theorem tested10291 : Done 10291 10292 := one at10291
theorem at10292 : job kept 10292 = true := by decide +kernel
theorem tested10292 : Done 10292 10293 := one at10292
theorem at10293 : job kept 10293 = true := by decide +kernel
theorem tested10293 : Done 10293 10294 := one at10293
theorem at10294p0 : part 10294 0 = true := by decide +kernel
theorem at10294p1 : part 10294 1 = true := by decide +kernel
theorem at10294p2 : part 10294 2 = true := by decide +kernel
theorem at10294p3 : part 10294 3 = true := by decide +kernel
theorem tested10294 : Done 10294 10295 := one (join at10294p0 at10294p1 at10294p2 at10294p3)
theorem at10295 : job kept 10295 = true := by decide +kernel
theorem tested10295 : Done 10295 10296 := one at10295
theorem at10296p0 : part 10296 0 = true := by decide +kernel
theorem at10296p1 : part 10296 1 = true := by decide +kernel
theorem at10296p2 : part 10296 2 = true := by decide +kernel
theorem at10296p3 : part 10296 3 = true := by decide +kernel
theorem tested10296 : Done 10296 10297 := one (join at10296p0 at10296p1 at10296p2 at10296p3)
theorem at10297p0 : part 10297 0 = true := by decide +kernel
theorem at10297p1 : part 10297 1 = true := by decide +kernel
theorem at10297p2 : part 10297 2 = true := by decide +kernel
theorem at10297p3 : part 10297 3 = true := by decide +kernel
theorem tested10297 : Done 10297 10298 := one (join at10297p0 at10297p1 at10297p2 at10297p3)
theorem at10298 : job kept 10298 = true := by decide +kernel
theorem tested10298 : Done 10298 10299 := one at10298
theorem at10299 : job kept 10299 = true := by decide +kernel
theorem tested10299 : Done 10299 10300 := one at10299
theorem at10300p0 : part 10300 0 = true := by decide +kernel
theorem at10300p1 : part 10300 1 = true := by decide +kernel
theorem at10300p2 : part 10300 2 = true := by decide +kernel
theorem at10300p3 : part 10300 3 = true := by decide +kernel
theorem tested10300 : Done 10300 10301 := one (join at10300p0 at10300p1 at10300p2 at10300p3)
theorem at10301 : job kept 10301 = true := by decide +kernel
theorem tested10301 : Done 10301 10302 := one at10301
theorem at10302 : job kept 10302 = true := by decide +kernel
theorem tested10302 : Done 10302 10303 := one at10302
theorem at10303 : job kept 10303 = true := by decide +kernel
theorem tested10303 : Done 10303 10304 := one at10303
theorem at10304 : job kept 10304 = true := by decide +kernel
theorem tested10304 : Done 10304 10305 := one at10304
theorem at10305p0 : part 10305 0 = true := by decide +kernel
theorem at10305p1 : part 10305 1 = true := by decide +kernel
theorem at10305p2 : part 10305 2 = true := by decide +kernel
theorem at10305p3 : part 10305 3 = true := by decide +kernel
theorem tested10305 : Done 10305 10306 := one (join at10305p0 at10305p1 at10305p2 at10305p3)
theorem at10306p0 : part 10306 0 = true := by decide +kernel
theorem at10306p1 : part 10306 1 = true := by decide +kernel
theorem at10306p2 : part 10306 2 = true := by decide +kernel
theorem at10306p3 : part 10306 3 = true := by decide +kernel
theorem tested10306 : Done 10306 10307 := one (join at10306p0 at10306p1 at10306p2 at10306p3)
theorem at10307 : job kept 10307 = true := by decide +kernel
theorem tested10307 : Done 10307 10308 := one at10307
theorem at10308 : job kept 10308 = true := by decide +kernel
theorem tested10308 : Done 10308 10309 := one at10308
theorem at10309 : job kept 10309 = true := by decide +kernel
theorem tested10309 : Done 10309 10310 := one at10309
theorem at10310 : job kept 10310 = true := by decide +kernel
theorem tested10310 : Done 10310 10311 := one at10310
theorem at10311 : job kept 10311 = true := by decide +kernel
theorem tested10311 : Done 10311 10312 := one at10311
theorem at10312p0 : part 10312 0 = true := by decide +kernel
theorem at10312p1 : part 10312 1 = true := by decide +kernel
theorem at10312p2 : part 10312 2 = true := by decide +kernel
theorem at10312p3 : part 10312 3 = true := by decide +kernel
theorem tested10312 : Done 10312 10313 := one (join at10312p0 at10312p1 at10312p2 at10312p3)
theorem at10313 : job kept 10313 = true := by decide +kernel
theorem tested10313 : Done 10313 10314 := one at10313
theorem at10314 : job kept 10314 = true := by decide +kernel
theorem tested10314 : Done 10314 10315 := one at10314
theorem at10315 : job kept 10315 = true := by decide +kernel
theorem tested10315 : Done 10315 10316 := one at10315
theorem at10316 : job kept 10316 = true := by decide +kernel
theorem tested10316 : Done 10316 10317 := one at10316
theorem at10317 : job kept 10317 = true := by decide +kernel
theorem tested10317 : Done 10317 10318 := one at10317
theorem at10318 : job kept 10318 = true := by decide +kernel
theorem tested10318 : Done 10318 10319 := one at10318
theorem at10319 : job kept 10319 = true := by decide +kernel
theorem tested10319 : Done 10319 10320 := one at10319
theorem at10320p0 : part 10320 0 = true := by decide +kernel
theorem at10320p1 : part 10320 1 = true := by decide +kernel
theorem at10320p2 : part 10320 2 = true := by decide +kernel
theorem at10320p3 : part 10320 3 = true := by decide +kernel
theorem tested10320 : Done 10320 10321 := one (join at10320p0 at10320p1 at10320p2 at10320p3)
theorem at10321p0 : part 10321 0 = true := by decide +kernel
theorem at10321p1 : part 10321 1 = true := by decide +kernel
theorem at10321p2 : part 10321 2 = true := by decide +kernel
theorem at10321p3 : part 10321 3 = true := by decide +kernel
theorem tested10321 : Done 10321 10322 := one (join at10321p0 at10321p1 at10321p2 at10321p3)
theorem at10322 : batch kept 10322 2 = true := by decide +kernel
theorem tested10322 : Done 10322 10324 := lane at10322
theorem at10324p0 : part 10324 0 = true := by decide +kernel
theorem at10324p1 : part 10324 1 = true := by decide +kernel
theorem at10324p2 : part 10324 2 = true := by decide +kernel
theorem at10324p3 : part 10324 3 = true := by decide +kernel
theorem tested10324 : Done 10324 10325 := one (join at10324p0 at10324p1 at10324p2 at10324p3)
theorem at10325 : job kept 10325 = true := by decide +kernel
theorem tested10325 : Done 10325 10326 := one at10325
theorem at10326 : job kept 10326 = true := by decide +kernel
theorem tested10326 : Done 10326 10327 := one at10326
theorem at10327 : job kept 10327 = true := by decide +kernel
theorem tested10327 : Done 10327 10328 := one at10327
theorem at10328 : job kept 10328 = true := by decide +kernel
theorem tested10328 : Done 10328 10329 := one at10328
theorem at10329p0 : part 10329 0 = true := by decide +kernel
theorem at10329p1 : part 10329 1 = true := by decide +kernel
theorem at10329p2 : part 10329 2 = true := by decide +kernel
theorem at10329p3 : part 10329 3 = true := by decide +kernel
theorem tested10329 : Done 10329 10330 := one (join at10329p0 at10329p1 at10329p2 at10329p3)
theorem at10330 : job kept 10330 = true := by decide +kernel
theorem tested10330 : Done 10330 10331 := one at10330
theorem at10331 : job kept 10331 = true := by decide +kernel
theorem tested10331 : Done 10331 10332 := one at10331
theorem at10332 : job kept 10332 = true := by decide +kernel
theorem tested10332 : Done 10332 10333 := one at10332
theorem at10333 : job kept 10333 = true := by decide +kernel
theorem tested10333 : Done 10333 10334 := one at10333
theorem at10334 : job kept 10334 = true := by decide +kernel
theorem tested10334 : Done 10334 10335 := one at10334
theorem at10335 : job kept 10335 = true := by decide +kernel
theorem tested10335 : Done 10335 10336 := one at10335
theorem at10336p0 : part 10336 0 = true := by decide +kernel
theorem at10336p1 : part 10336 1 = true := by decide +kernel
theorem at10336p2 : part 10336 2 = true := by decide +kernel
theorem at10336p3 : part 10336 3 = true := by decide +kernel
theorem tested10336 : Done 10336 10337 := one (join at10336p0 at10336p1 at10336p2 at10336p3)
theorem at10337 : job kept 10337 = true := by decide +kernel
theorem tested10337 : Done 10337 10338 := one at10337
theorem at10338 : job kept 10338 = true := by decide +kernel
theorem tested10338 : Done 10338 10339 := one at10338
theorem at10339 : job kept 10339 = true := by decide +kernel
theorem tested10339 : Done 10339 10340 := one at10339
theorem at10340 : job kept 10340 = true := by decide +kernel
theorem tested10340 : Done 10340 10341 := one at10340
theorem at10341 : job kept 10341 = true := by decide +kernel
theorem tested10341 : Done 10341 10342 := one at10341
theorem at10342 : job kept 10342 = true := by decide +kernel
theorem tested10342 : Done 10342 10343 := one at10342
theorem at10343 : job kept 10343 = true := by decide +kernel
theorem tested10343 : Done 10343 10344 := one at10343
theorem at10344 : job kept 10344 = true := by decide +kernel
theorem tested10344 : Done 10344 10345 := one at10344
theorem at10345p0 : part 10345 0 = true := by decide +kernel
theorem at10345p1 : part 10345 1 = true := by decide +kernel
theorem at10345p2 : part 10345 2 = true := by decide +kernel
theorem at10345p3 : part 10345 3 = true := by decide +kernel
theorem tested10345 : Done 10345 10346 := one (join at10345p0 at10345p1 at10345p2 at10345p3)
theorem at10346 : job kept 10346 = true := by decide +kernel
theorem tested10346 : Done 10346 10347 := one at10346
theorem at10347 : job kept 10347 = true := by decide +kernel
theorem tested10347 : Done 10347 10348 := one at10347
theorem at10348p0 : part 10348 0 = true := by decide +kernel
theorem at10348p1 : part 10348 1 = true := by decide +kernel
theorem at10348p2 : part 10348 2 = true := by decide +kernel
theorem at10348p3 : part 10348 3 = true := by decide +kernel
theorem tested10348 : Done 10348 10349 := one (join at10348p0 at10348p1 at10348p2 at10348p3)
theorem at10349 : job kept 10349 = true := by decide +kernel
theorem tested10349 : Done 10349 10350 := one at10349
theorem at10350 : job kept 10350 = true := by decide +kernel
theorem tested10350 : Done 10350 10351 := one at10350
theorem at10351 : job kept 10351 = true := by decide +kernel
theorem tested10351 : Done 10351 10352 := one at10351
theorem at10352 : job kept 10352 = true := by decide +kernel
theorem tested10352 : Done 10352 10353 := one at10352
theorem at10353 : job kept 10353 = true := by decide +kernel
theorem tested10353 : Done 10353 10354 := one at10353
theorem at10354p0 : part 10354 0 = true := by decide +kernel
theorem at10354p1 : part 10354 1 = true := by decide +kernel
theorem at10354p2 : part 10354 2 = true := by decide +kernel
theorem at10354p3 : part 10354 3 = true := by decide +kernel
theorem tested10354 : Done 10354 10355 := one (join at10354p0 at10354p1 at10354p2 at10354p3)
theorem at10355 : job kept 10355 = true := by decide +kernel
theorem tested10355 : Done 10355 10356 := one at10355
theorem at10356p0 : part 10356 0 = true := by decide +kernel
theorem at10356p1 : part 10356 1 = true := by decide +kernel
theorem at10356p2 : part 10356 2 = true := by decide +kernel
theorem at10356p3 : part 10356 3 = true := by decide +kernel
theorem tested10356 : Done 10356 10357 := one (join at10356p0 at10356p1 at10356p2 at10356p3)
theorem at10357 : batch kept 10357 2 = true := by decide +kernel
theorem tested10357 : Done 10357 10359 := lane at10357
theorem at10359 : job kept 10359 = true := by decide +kernel
theorem tested10359 : Done 10359 10360 := one at10359
theorem at10360p0 : part 10360 0 = true := by decide +kernel
theorem at10360p1 : part 10360 1 = true := by decide +kernel
theorem at10360p2 : part 10360 2 = true := by decide +kernel
theorem at10360p3 : part 10360 3 = true := by decide +kernel
theorem tested10360 : Done 10360 10361 := one (join at10360p0 at10360p1 at10360p2 at10360p3)
theorem at10361 : job kept 10361 = true := by decide +kernel
theorem tested10361 : Done 10361 10362 := one at10361
theorem at10362 : job kept 10362 = true := by decide +kernel
theorem tested10362 : Done 10362 10363 := one at10362
theorem at10363 : job kept 10363 = true := by decide +kernel
theorem tested10363 : Done 10363 10364 := one at10363
theorem at10364 : job kept 10364 = true := by decide +kernel
theorem tested10364 : Done 10364 10365 := one at10364
theorem at10365 : job kept 10365 = true := by decide +kernel
theorem tested10365 : Done 10365 10366 := one at10365
theorem at10366p0 : part 10366 0 = true := by decide +kernel
theorem at10366p1 : part 10366 1 = true := by decide +kernel
theorem at10366p2 : part 10366 2 = true := by decide +kernel
theorem at10366p3 : part 10366 3 = true := by decide +kernel
theorem tested10366 : Done 10366 10367 := one (join at10366p0 at10366p1 at10366p2 at10366p3)
theorem at10367 : job kept 10367 = true := by decide +kernel
theorem tested10367 : Done 10367 10368 := one at10367
theorem at10368 : job kept 10368 = true := by decide +kernel
theorem tested10368 : Done 10368 10369 := one at10368
theorem at10369p0 : part 10369 0 = true := by decide +kernel
theorem at10369p1 : part 10369 1 = true := by decide +kernel
theorem at10369p2 : part 10369 2 = true := by decide +kernel
theorem at10369p3 : part 10369 3 = true := by decide +kernel
theorem tested10369 : Done 10369 10370 := one (join at10369p0 at10369p1 at10369p2 at10369p3)
theorem at10370 : batch kept 10370 2 = true := by decide +kernel
theorem tested10370 : Done 10370 10372 := lane at10370
theorem at10372p0 : part 10372 0 = true := by decide +kernel
theorem at10372p1 : part 10372 1 = true := by decide +kernel
theorem at10372p2 : part 10372 2 = true := by decide +kernel
theorem at10372p3 : part 10372 3 = true := by decide +kernel
theorem tested10372 : Done 10372 10373 := one (join at10372p0 at10372p1 at10372p2 at10372p3)
theorem at10373 : job kept 10373 = true := by decide +kernel
theorem tested10373 : Done 10373 10374 := one at10373
theorem at10374 : job kept 10374 = true := by decide +kernel
theorem tested10374 : Done 10374 10375 := one at10374
theorem at10375 : job kept 10375 = true := by decide +kernel
theorem tested10375 : Done 10375 10376 := one at10375
theorem at10376 : job kept 10376 = true := by decide +kernel
theorem tested10376 : Done 10376 10377 := one at10376
theorem at10377 : job kept 10377 = true := by decide +kernel
theorem tested10377 : Done 10377 10378 := one at10377
theorem at10378 : job kept 10378 = true := by decide +kernel
theorem tested10378 : Done 10378 10379 := one at10378
theorem at10379 : job kept 10379 = true := by decide +kernel
theorem tested10379 : Done 10379 10380 := one at10379
theorem at10380p0 : part 10380 0 = true := by decide +kernel
theorem at10380p1 : part 10380 1 = true := by decide +kernel
theorem at10380p2 : part 10380 2 = true := by decide +kernel
theorem at10380p3 : part 10380 3 = true := by decide +kernel
theorem tested10380 : Done 10380 10381 := one (join at10380p0 at10380p1 at10380p2 at10380p3)
theorem at10381 : job kept 10381 = true := by decide +kernel
theorem tested10381 : Done 10381 10382 := one at10381
theorem at10382 : job kept 10382 = true := by decide +kernel
theorem tested10382 : Done 10382 10383 := one at10382
theorem at10383 : job kept 10383 = true := by decide +kernel
theorem tested10383 : Done 10383 10384 := one at10383
theorem at10384p0 : part 10384 0 = true := by decide +kernel
theorem at10384p1 : part 10384 1 = true := by decide +kernel
theorem at10384p2 : part 10384 2 = true := by decide +kernel
theorem at10384p3 : part 10384 3 = true := by decide +kernel
theorem tested10384 : Done 10384 10385 := one (join at10384p0 at10384p1 at10384p2 at10384p3)
theorem at10385 : job kept 10385 = true := by decide +kernel
theorem tested10385 : Done 10385 10386 := one at10385
theorem at10386 : job kept 10386 = true := by decide +kernel
theorem tested10386 : Done 10386 10387 := one at10386
theorem at10387 : job kept 10387 = true := by decide +kernel
theorem tested10387 : Done 10387 10388 := one at10387
theorem at10388 : job kept 10388 = true := by decide +kernel
theorem tested10388 : Done 10388 10389 := one at10388
theorem at10389 : job kept 10389 = true := by decide +kernel
theorem tested10389 : Done 10389 10390 := one at10389
theorem at10390p0 : part 10390 0 = true := by decide +kernel
theorem at10390p1 : part 10390 1 = true := by decide +kernel
theorem at10390p2 : part 10390 2 = true := by decide +kernel
theorem at10390p3 : part 10390 3 = true := by decide +kernel
theorem tested10390 : Done 10390 10391 := one (join at10390p0 at10390p1 at10390p2 at10390p3)
theorem at10391 : job kept 10391 = true := by decide +kernel
theorem tested10391 : Done 10391 10392 := one at10391
theorem at10392 : job kept 10392 = true := by decide +kernel
theorem tested10392 : Done 10392 10393 := one at10392
theorem at10393p0 : part 10393 0 = true := by decide +kernel
theorem at10393p1 : part 10393 1 = true := by decide +kernel
theorem at10393p2 : part 10393 2 = true := by decide +kernel
theorem at10393p3 : part 10393 3 = true := by decide +kernel
theorem tested10393 : Done 10393 10394 := one (join at10393p0 at10393p1 at10393p2 at10393p3)
theorem at10394 : job kept 10394 = true := by decide +kernel
theorem tested10394 : Done 10394 10395 := one at10394
theorem at10395 : job kept 10395 = true := by decide +kernel
theorem tested10395 : Done 10395 10396 := one at10395
theorem at10396p0 : part 10396 0 = true := by decide +kernel
theorem at10396p1 : part 10396 1 = true := by decide +kernel
theorem at10396p2 : part 10396 2 = true := by decide +kernel
theorem at10396p3 : part 10396 3 = true := by decide +kernel
theorem tested10396 : Done 10396 10397 := one (join at10396p0 at10396p1 at10396p2 at10396p3)
theorem at10397 : batch kept 10397 2 = true := by decide +kernel
theorem tested10397 : Done 10397 10399 := lane at10397
theorem at10399 : job kept 10399 = true := by decide +kernel
theorem tested10399 : Done 10399 10400 := one at10399
theorem at10400 : job kept 10400 = true := by decide +kernel
theorem tested10400 : Done 10400 10401 := one at10400
theorem at10401p0 : part 10401 0 = true := by decide +kernel
theorem at10401p1 : part 10401 1 = true := by decide +kernel
theorem at10401p2 : part 10401 2 = true := by decide +kernel
theorem at10401p3 : part 10401 3 = true := by decide +kernel
theorem tested10401 : Done 10401 10402 := one (join at10401p0 at10401p1 at10401p2 at10401p3)
theorem at10402 : job kept 10402 = true := by decide +kernel
theorem tested10402 : Done 10402 10403 := one at10402
theorem at10403 : job kept 10403 = true := by decide +kernel
theorem tested10403 : Done 10403 10404 := one at10403
theorem at10404p0 : part 10404 0 = true := by decide +kernel
theorem at10404p1 : part 10404 1 = true := by decide +kernel
theorem at10404p2 : part 10404 2 = true := by decide +kernel
theorem at10404p3 : part 10404 3 = true := by decide +kernel
theorem tested10404 : Done 10404 10405 := one (join at10404p0 at10404p1 at10404p2 at10404p3)
theorem at10405 : job kept 10405 = true := by decide +kernel
theorem tested10405 : Done 10405 10406 := one at10405
theorem at10406 : batch kept 10406 2 = true := by decide +kernel
theorem tested10406 : Done 10406 10408 := lane at10406
theorem at10408p0 : part 10408 0 = true := by decide +kernel
theorem at10408p1 : part 10408 1 = true := by decide +kernel
theorem at10408p2 : part 10408 2 = true := by decide +kernel
theorem at10408p3 : part 10408 3 = true := by decide +kernel
theorem tested10408 : Done 10408 10409 := one (join at10408p0 at10408p1 at10408p2 at10408p3)
theorem at10409 : job kept 10409 = true := by decide +kernel
theorem tested10409 : Done 10409 10410 := one at10409
theorem at10410 : job kept 10410 = true := by decide +kernel
theorem tested10410 : Done 10410 10411 := one at10410
theorem at10411 : job kept 10411 = true := by decide +kernel
theorem tested10411 : Done 10411 10412 := one at10411
theorem at10412 : batch kept 10412 2 = true := by decide +kernel
theorem tested10412 : Done 10412 10414 := lane at10412
theorem at10414p0 : part 10414 0 = true := by decide +kernel
theorem at10414p1 : part 10414 1 = true := by decide +kernel
theorem at10414p2 : part 10414 2 = true := by decide +kernel
theorem at10414p3 : part 10414 3 = true := by decide +kernel
theorem tested10414 : Done 10414 10415 := one (join at10414p0 at10414p1 at10414p2 at10414p3)
theorem at10415 : job kept 10415 = true := by decide +kernel
theorem tested10415 : Done 10415 10416 := one at10415
theorem at10416 : job kept 10416 = true := by decide +kernel
theorem tested10416 : Done 10416 10417 := one at10416
theorem at10417p0 : part 10417 0 = true := by decide +kernel
theorem at10417p1 : part 10417 1 = true := by decide +kernel
theorem at10417p2 : part 10417 2 = true := by decide +kernel
theorem at10417p3 : part 10417 3 = true := by decide +kernel
theorem tested10417 : Done 10417 10418 := one (join at10417p0 at10417p1 at10417p2 at10417p3)
theorem at10418 : job kept 10418 = true := by decide +kernel
theorem tested10418 : Done 10418 10419 := one at10418
theorem at10419 : job kept 10419 = true := by decide +kernel
theorem tested10419 : Done 10419 10420 := one at10419
theorem at10420p0 : part 10420 0 = true := by decide +kernel
theorem at10420p1 : part 10420 1 = true := by decide +kernel
theorem at10420p2 : part 10420 2 = true := by decide +kernel
theorem at10420p3 : part 10420 3 = true := by decide +kernel
theorem tested10420 : Done 10420 10421 := one (join at10420p0 at10420p1 at10420p2 at10420p3)
theorem at10421 : job kept 10421 = true := by decide +kernel
theorem tested10421 : Done 10421 10422 := one at10421
theorem at10422 : job kept 10422 = true := by decide +kernel
theorem tested10422 : Done 10422 10423 := one at10422
theorem at10423 : job kept 10423 = true := by decide +kernel
theorem tested10423 : Done 10423 10424 := one at10423
theorem at10424 : job kept 10424 = true := by decide +kernel
theorem tested10424 : Done 10424 10425 := one at10424
theorem at10425p0 : part 10425 0 = true := by decide +kernel
theorem at10425p1 : part 10425 1 = true := by decide +kernel
theorem at10425p2 : part 10425 2 = true := by decide +kernel
theorem at10425p3 : part 10425 3 = true := by decide +kernel
theorem tested10425 : Done 10425 10426 := one (join at10425p0 at10425p1 at10425p2 at10425p3)

theorem page10259 : Done 10259 10426 :=
  (pair (pair (pair (pair (pair (pair (pair tested10259 tested10260) (pair tested10261 tested10262)) (pair (pair tested10264 tested10265) (pair tested10266 (pair tested10267 tested10268)))) (pair (pair (pair tested10269 tested10270) (pair tested10271 (pair tested10272 tested10273))) (pair (pair tested10274 tested10275) (pair tested10276 (pair tested10277 tested10278))))) (pair (pair (pair (pair tested10279 tested10280) (pair tested10281 (pair tested10282 tested10283))) (pair (pair tested10284 tested10285) (pair tested10286 (pair tested10288 tested10289)))) (pair (pair (pair tested10290 tested10291) (pair tested10292 (pair tested10293 tested10294))) (pair (pair tested10295 tested10296) (pair tested10297 (pair tested10298 tested10299)))))) (pair (pair (pair (pair (pair tested10300 tested10301) (pair tested10302 (pair tested10303 tested10304))) (pair (pair tested10305 tested10306) (pair tested10307 (pair tested10308 tested10309)))) (pair (pair (pair tested10310 tested10311) (pair tested10312 (pair tested10313 tested10314))) (pair (pair tested10315 tested10316) (pair tested10317 (pair tested10318 tested10319))))) (pair (pair (pair (pair tested10320 tested10321) (pair tested10322 (pair tested10324 tested10325))) (pair (pair tested10326 tested10327) (pair tested10328 (pair tested10329 tested10330)))) (pair (pair (pair tested10331 tested10332) (pair tested10333 (pair tested10334 tested10335))) (pair (pair tested10336 tested10337) (pair tested10338 (pair tested10339 tested10340))))))) (pair (pair (pair (pair (pair (pair tested10341 tested10342) (pair tested10343 (pair tested10344 tested10345))) (pair (pair tested10346 tested10347) (pair tested10348 (pair tested10349 tested10350)))) (pair (pair (pair tested10351 tested10352) (pair tested10353 (pair tested10354 tested10355))) (pair (pair tested10356 tested10357) (pair tested10359 (pair tested10360 tested10361))))) (pair (pair (pair (pair tested10362 tested10363) (pair tested10364 (pair tested10365 tested10366))) (pair (pair tested10367 tested10368) (pair tested10369 (pair tested10370 tested10372)))) (pair (pair (pair tested10373 tested10374) (pair tested10375 (pair tested10376 tested10377))) (pair (pair tested10378 tested10379) (pair tested10380 (pair tested10381 tested10382)))))) (pair (pair (pair (pair (pair tested10383 tested10384) (pair tested10385 (pair tested10386 tested10387))) (pair (pair tested10388 tested10389) (pair tested10390 (pair tested10391 tested10392)))) (pair (pair (pair tested10393 tested10394) (pair tested10395 (pair tested10396 tested10397))) (pair (pair tested10399 tested10400) (pair tested10401 (pair tested10402 tested10403))))) (pair (pair (pair (pair tested10404 tested10405) (pair tested10406 (pair tested10408 tested10409))) (pair (pair tested10410 tested10411) (pair tested10412 (pair tested10414 tested10415)))) (pair (pair (pair tested10416 tested10417) (pair tested10418 (pair tested10419 tested10420))) (pair (pair tested10421 tested10422) (pair tested10423 (pair tested10424 tested10425))))))))

end A366724.Junco
#print axioms A366724.Junco.page10259
