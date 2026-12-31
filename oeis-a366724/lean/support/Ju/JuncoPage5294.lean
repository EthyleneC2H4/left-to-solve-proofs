import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at5294 : batch kept 5294 2 = true := by decide +kernel
theorem tested5294 : Done 5294 5296 := lane at5294
theorem at5296p0 : part 5296 0 = true := by decide +kernel
theorem at5296p1 : part 5296 1 = true := by decide +kernel
theorem at5296p2 : part 5296 2 = true := by decide +kernel
theorem at5296p3 : part 5296 3 = true := by decide +kernel
theorem tested5296 : Done 5296 5297 := one (join at5296p0 at5296p1 at5296p2 at5296p3)
theorem at5297 : job kept 5297 = true := by decide +kernel
theorem tested5297 : Done 5297 5298 := one at5297
theorem at5298 : job kept 5298 = true := by decide +kernel
theorem tested5298 : Done 5298 5299 := one at5298
theorem at5299 : job kept 5299 = true := by decide +kernel
theorem tested5299 : Done 5299 5300 := one at5299
theorem at5300 : job kept 5300 = true := by decide +kernel
theorem tested5300 : Done 5300 5301 := one at5300
theorem at5301 : job kept 5301 = true := by decide +kernel
theorem tested5301 : Done 5301 5302 := one at5301
theorem at5302 : batch kept 5302 2 = true := by decide +kernel
theorem tested5302 : Done 5302 5304 := lane at5302
theorem at5304 : job kept 5304 = true := by decide +kernel
theorem tested5304 : Done 5304 5305 := one at5304
theorem at5305p0 : part 5305 0 = true := by decide +kernel
theorem at5305p1 : part 5305 1 = true := by decide +kernel
theorem at5305p2 : part 5305 2 = true := by decide +kernel
theorem at5305p3 : part 5305 3 = true := by decide +kernel
theorem tested5305 : Done 5305 5306 := one (join at5305p0 at5305p1 at5305p2 at5305p3)
theorem at5306 : batch kept 5306 2 = true := by decide +kernel
theorem tested5306 : Done 5306 5308 := lane at5306
theorem at5308p0 : part 5308 0 = true := by decide +kernel
theorem at5308p1 : part 5308 1 = true := by decide +kernel
theorem at5308p2 : part 5308 2 = true := by decide +kernel
theorem at5308p3 : part 5308 3 = true := by decide +kernel
theorem tested5308 : Done 5308 5309 := one (join at5308p0 at5308p1 at5308p2 at5308p3)
theorem at5309 : batch kept 5309 2 = true := by decide +kernel
theorem tested5309 : Done 5309 5311 := lane at5309
theorem at5311 : job kept 5311 = true := by decide +kernel
theorem tested5311 : Done 5311 5312 := one at5311
theorem at5312 : job kept 5312 = true := by decide +kernel
theorem tested5312 : Done 5312 5313 := one at5312
theorem at5313 : job kept 5313 = true := by decide +kernel
theorem tested5313 : Done 5313 5314 := one at5313
theorem at5314p0 : part 5314 0 = true := by decide +kernel
theorem at5314p1 : part 5314 1 = true := by decide +kernel
theorem at5314p2 : part 5314 2 = true := by decide +kernel
theorem at5314p3 : part 5314 3 = true := by decide +kernel
theorem tested5314 : Done 5314 5315 := one (join at5314p0 at5314p1 at5314p2 at5314p3)
theorem at5315 : job kept 5315 = true := by decide +kernel
theorem tested5315 : Done 5315 5316 := one at5315
theorem at5316p0 : part 5316 0 = true := by decide +kernel
theorem at5316p1 : part 5316 1 = true := by decide +kernel
theorem at5316p2 : part 5316 2 = true := by decide +kernel
theorem at5316p3 : part 5316 3 = true := by decide +kernel
theorem tested5316 : Done 5316 5317 := one (join at5316p0 at5316p1 at5316p2 at5316p3)
theorem at5317 : batch kept 5317 2 = true := by decide +kernel
theorem tested5317 : Done 5317 5319 := lane at5317
theorem at5319 : job kept 5319 = true := by decide +kernel
theorem tested5319 : Done 5319 5320 := one at5319
theorem at5320 : job kept 5320 = true := by decide +kernel
theorem tested5320 : Done 5320 5321 := one at5320
theorem at5321 : job kept 5321 = true := by decide +kernel
theorem tested5321 : Done 5321 5322 := one at5321
theorem at5322 : job kept 5322 = true := by decide +kernel
theorem tested5322 : Done 5322 5323 := one at5322
theorem at5323 : batch kept 5323 2 = true := by decide +kernel
theorem tested5323 : Done 5323 5325 := lane at5323
theorem at5325 : job kept 5325 = true := by decide +kernel
theorem tested5325 : Done 5325 5326 := one at5325
theorem at5326p0 : part 5326 0 = true := by decide +kernel
theorem at5326p1 : part 5326 1 = true := by decide +kernel
theorem at5326p2 : part 5326 2 = true := by decide +kernel
theorem at5326p3 : part 5326 3 = true := by decide +kernel
theorem tested5326 : Done 5326 5327 := one (join at5326p0 at5326p1 at5326p2 at5326p3)
theorem at5327 : job kept 5327 = true := by decide +kernel
theorem tested5327 : Done 5327 5328 := one at5327
theorem at5328 : job kept 5328 = true := by decide +kernel
theorem tested5328 : Done 5328 5329 := one at5328
theorem at5329p0 : part 5329 0 = true := by decide +kernel
theorem at5329p1 : part 5329 1 = true := by decide +kernel
theorem at5329p2 : part 5329 2 = true := by decide +kernel
theorem at5329p3 : part 5329 3 = true := by decide +kernel
theorem tested5329 : Done 5329 5330 := one (join at5329p0 at5329p1 at5329p2 at5329p3)
theorem at5330 : batch kept 5330 2 = true := by decide +kernel
theorem tested5330 : Done 5330 5332 := lane at5330
theorem at5332 : job kept 5332 = true := by decide +kernel
theorem tested5332 : Done 5332 5333 := one at5332
theorem at5333 : job kept 5333 = true := by decide +kernel
theorem tested5333 : Done 5333 5334 := one at5333
theorem at5334 : job kept 5334 = true := by decide +kernel
theorem tested5334 : Done 5334 5335 := one at5334
theorem at5335 : job kept 5335 = true := by decide +kernel
theorem tested5335 : Done 5335 5336 := one at5335
theorem at5336 : job kept 5336 = true := by decide +kernel
theorem tested5336 : Done 5336 5337 := one at5336
theorem at5337 : job kept 5337 = true := by decide +kernel
theorem tested5337 : Done 5337 5338 := one at5337
theorem at5338 : job kept 5338 = true := by decide +kernel
theorem tested5338 : Done 5338 5339 := one at5338
theorem at5339 : job kept 5339 = true := by decide +kernel
theorem tested5339 : Done 5339 5340 := one at5339
theorem at5340 : job kept 5340 = true := by decide +kernel
theorem tested5340 : Done 5340 5341 := one at5340
theorem at5341 : job kept 5341 = true := by decide +kernel
theorem tested5341 : Done 5341 5342 := one at5341
theorem at5342 : batch kept 5342 2 = true := by decide +kernel
theorem tested5342 : Done 5342 5344 := lane at5342
theorem at5344p0 : part 5344 0 = true := by decide +kernel
theorem at5344p1 : part 5344 1 = true := by decide +kernel
theorem at5344p2 : part 5344 2 = true := by decide +kernel
theorem at5344p3 : part 5344 3 = true := by decide +kernel
theorem tested5344 : Done 5344 5345 := one (join at5344p0 at5344p1 at5344p2 at5344p3)
theorem at5345 : job kept 5345 = true := by decide +kernel
theorem tested5345 : Done 5345 5346 := one at5345
theorem at5346 : job kept 5346 = true := by decide +kernel
theorem tested5346 : Done 5346 5347 := one at5346
theorem at5347 : job kept 5347 = true := by decide +kernel
theorem tested5347 : Done 5347 5348 := one at5347
theorem at5348 : job kept 5348 = true := by decide +kernel
theorem tested5348 : Done 5348 5349 := one at5348
theorem at5349 : job kept 5349 = true := by decide +kernel
theorem tested5349 : Done 5349 5350 := one at5349
theorem at5350p0 : part 5350 0 = true := by decide +kernel
theorem at5350p1 : part 5350 1 = true := by decide +kernel
theorem at5350p2 : part 5350 2 = true := by decide +kernel
theorem at5350p3 : part 5350 3 = true := by decide +kernel
theorem tested5350 : Done 5350 5351 := one (join at5350p0 at5350p1 at5350p2 at5350p3)
theorem at5351 : job kept 5351 = true := by decide +kernel
theorem tested5351 : Done 5351 5352 := one at5351
theorem at5352 : job kept 5352 = true := by decide +kernel
theorem tested5352 : Done 5352 5353 := one at5352
theorem at5353 : job kept 5353 = true := by decide +kernel
theorem tested5353 : Done 5353 5354 := one at5353
theorem at5354 : batch kept 5354 2 = true := by decide +kernel
theorem tested5354 : Done 5354 5356 := lane at5354
theorem at5356p0 : part 5356 0 = true := by decide +kernel
theorem at5356p1 : part 5356 1 = true := by decide +kernel
theorem at5356p2 : part 5356 2 = true := by decide +kernel
theorem at5356p3 : part 5356 3 = true := by decide +kernel
theorem tested5356 : Done 5356 5357 := one (join at5356p0 at5356p1 at5356p2 at5356p3)
theorem at5357 : batch kept 5357 2 = true := by decide +kernel
theorem tested5357 : Done 5357 5359 := lane at5357
theorem at5359 : job kept 5359 = true := by decide +kernel
theorem tested5359 : Done 5359 5360 := one at5359
theorem at5360 : job kept 5360 = true := by decide +kernel
theorem tested5360 : Done 5360 5361 := one at5360
theorem at5361p0 : part 5361 0 = true := by decide +kernel
theorem at5361p1 : part 5361 1 = true := by decide +kernel
theorem at5361p2 : part 5361 2 = true := by decide +kernel
theorem at5361p3 : part 5361 3 = true := by decide +kernel
theorem tested5361 : Done 5361 5362 := one (join at5361p0 at5361p1 at5361p2 at5361p3)
theorem at5362 : job kept 5362 = true := by decide +kernel
theorem tested5362 : Done 5362 5363 := one at5362
theorem at5363 : job kept 5363 = true := by decide +kernel
theorem tested5363 : Done 5363 5364 := one at5363
theorem at5364p0 : part 5364 0 = true := by decide +kernel
theorem at5364p1 : part 5364 1 = true := by decide +kernel
theorem at5364p2 : part 5364 2 = true := by decide +kernel
theorem at5364p3 : part 5364 3 = true := by decide +kernel
theorem tested5364 : Done 5364 5365 := one (join at5364p0 at5364p1 at5364p2 at5364p3)
theorem at5365 : batch kept 5365 2 = true := by decide +kernel
theorem tested5365 : Done 5365 5367 := lane at5365
theorem at5367 : job kept 5367 = true := by decide +kernel
theorem tested5367 : Done 5367 5368 := one at5367
theorem at5368p0 : part 5368 0 = true := by decide +kernel
theorem at5368p1 : part 5368 1 = true := by decide +kernel
theorem at5368p2 : part 5368 2 = true := by decide +kernel
theorem at5368p3 : part 5368 3 = true := by decide +kernel
theorem tested5368 : Done 5368 5369 := one (join at5368p0 at5368p1 at5368p2 at5368p3)
theorem at5369 : job kept 5369 = true := by decide +kernel
theorem tested5369 : Done 5369 5370 := one at5369
theorem at5370 : job kept 5370 = true := by decide +kernel
theorem tested5370 : Done 5370 5371 := one at5370
theorem at5371 : job kept 5371 = true := by decide +kernel
theorem tested5371 : Done 5371 5372 := one at5371
theorem at5372 : batch kept 5372 2 = true := by decide +kernel
theorem tested5372 : Done 5372 5374 := lane at5372
theorem at5374 : job kept 5374 = true := by decide +kernel
theorem tested5374 : Done 5374 5375 := one at5374
theorem at5375 : job kept 5375 = true := by decide +kernel
theorem tested5375 : Done 5375 5376 := one at5375
theorem at5376 : job kept 5376 = true := by decide +kernel
theorem tested5376 : Done 5376 5377 := one at5376
theorem at5377p0 : part 5377 0 = true := by decide +kernel
theorem at5377p1 : part 5377 1 = true := by decide +kernel
theorem at5377p2 : part 5377 2 = true := by decide +kernel
theorem at5377p3 : part 5377 3 = true := by decide +kernel
theorem tested5377 : Done 5377 5378 := one (join at5377p0 at5377p1 at5377p2 at5377p3)
theorem at5378 : batch kept 5378 2 = true := by decide +kernel
theorem tested5378 : Done 5378 5380 := lane at5378
theorem at5380p0 : part 5380 0 = true := by decide +kernel
theorem at5380p1 : part 5380 1 = true := by decide +kernel
theorem at5380p2 : part 5380 2 = true := by decide +kernel
theorem at5380p3 : part 5380 3 = true := by decide +kernel
theorem tested5380 : Done 5380 5381 := one (join at5380p0 at5380p1 at5380p2 at5380p3)
theorem at5381 : batch kept 5381 2 = true := by decide +kernel
theorem tested5381 : Done 5381 5383 := lane at5381
theorem at5383 : job kept 5383 = true := by decide +kernel
theorem tested5383 : Done 5383 5384 := one at5383
theorem at5384 : job kept 5384 = true := by decide +kernel
theorem tested5384 : Done 5384 5385 := one at5384
theorem at5385p0 : part 5385 0 = true := by decide +kernel
theorem at5385p1 : part 5385 1 = true := by decide +kernel
theorem at5385p2 : part 5385 2 = true := by decide +kernel
theorem at5385p3 : part 5385 3 = true := by decide +kernel
theorem tested5385 : Done 5385 5386 := one (join at5385p0 at5385p1 at5385p2 at5385p3)
theorem at5386 : job kept 5386 = true := by decide +kernel
theorem tested5386 : Done 5386 5387 := one at5386
theorem at5387 : batch kept 5387 2 = true := by decide +kernel
theorem tested5387 : Done 5387 5389 := lane at5387
theorem at5389 : job kept 5389 = true := by decide +kernel
theorem tested5389 : Done 5389 5390 := one at5389
theorem at5390 : batch kept 5390 2 = true := by decide +kernel
theorem tested5390 : Done 5390 5392 := lane at5390
theorem at5392p0 : part 5392 0 = true := by decide +kernel
theorem at5392p1 : part 5392 1 = true := by decide +kernel
theorem at5392p2 : part 5392 2 = true := by decide +kernel
theorem at5392p3 : part 5392 3 = true := by decide +kernel
theorem tested5392 : Done 5392 5393 := one (join at5392p0 at5392p1 at5392p2 at5392p3)
theorem at5393 : job kept 5393 = true := by decide +kernel
theorem tested5393 : Done 5393 5394 := one at5393
theorem at5394 : job kept 5394 = true := by decide +kernel
theorem tested5394 : Done 5394 5395 := one at5394
theorem at5395 : job kept 5395 = true := by decide +kernel
theorem tested5395 : Done 5395 5396 := one at5395
theorem at5396 : job kept 5396 = true := by decide +kernel
theorem tested5396 : Done 5396 5397 := one at5396
theorem at5397 : job kept 5397 = true := by decide +kernel
theorem tested5397 : Done 5397 5398 := one at5397
theorem at5398 : job kept 5398 = true := by decide +kernel
theorem tested5398 : Done 5398 5399 := one at5398
theorem at5399 : job kept 5399 = true := by decide +kernel
theorem tested5399 : Done 5399 5400 := one at5399
theorem at5400 : job kept 5400 = true := by decide +kernel
theorem tested5400 : Done 5400 5401 := one at5400
theorem at5401p0 : part 5401 0 = true := by decide +kernel
theorem at5401p1 : part 5401 1 = true := by decide +kernel
theorem at5401p2 : part 5401 2 = true := by decide +kernel
theorem at5401p3 : part 5401 3 = true := by decide +kernel
theorem tested5401 : Done 5401 5402 := one (join at5401p0 at5401p1 at5401p2 at5401p3)
theorem at5402 : batch kept 5402 2 = true := by decide +kernel
theorem tested5402 : Done 5402 5404 := lane at5402
theorem at5404p0 : part 5404 0 = true := by decide +kernel
theorem at5404p1 : part 5404 1 = true := by decide +kernel
theorem at5404p2 : part 5404 2 = true := by decide +kernel
theorem at5404p3 : part 5404 3 = true := by decide +kernel
theorem tested5404 : Done 5404 5405 := one (join at5404p0 at5404p1 at5404p2 at5404p3)
theorem at5405 : job kept 5405 = true := by decide +kernel
theorem tested5405 : Done 5405 5406 := one at5405
theorem at5406 : job kept 5406 = true := by decide +kernel
theorem tested5406 : Done 5406 5407 := one at5406
theorem at5407 : batch kept 5407 2 = true := by decide +kernel
theorem tested5407 : Done 5407 5409 := lane at5407
theorem at5409 : job kept 5409 = true := by decide +kernel
theorem tested5409 : Done 5409 5410 := one at5409
theorem at5410p0 : part 5410 0 = true := by decide +kernel
theorem at5410p1 : part 5410 1 = true := by decide +kernel
theorem at5410p2 : part 5410 2 = true := by decide +kernel
theorem at5410p3 : part 5410 3 = true := by decide +kernel
theorem tested5410 : Done 5410 5411 := one (join at5410p0 at5410p1 at5410p2 at5410p3)
theorem at5411 : job kept 5411 = true := by decide +kernel
theorem tested5411 : Done 5411 5412 := one at5411
theorem at5412 : job kept 5412 = true := by decide +kernel
theorem tested5412 : Done 5412 5413 := one at5412
theorem at5413 : job kept 5413 = true := by decide +kernel
theorem tested5413 : Done 5413 5414 := one at5413
theorem at5414 : batch kept 5414 2 = true := by decide +kernel
theorem tested5414 : Done 5414 5416 := lane at5414
theorem at5416p0 : part 5416 0 = true := by decide +kernel
theorem at5416p1 : part 5416 1 = true := by decide +kernel
theorem at5416p2 : part 5416 2 = true := by decide +kernel
theorem at5416p3 : part 5416 3 = true := by decide +kernel
theorem tested5416 : Done 5416 5417 := one (join at5416p0 at5416p1 at5416p2 at5416p3)
theorem at5417 : batch kept 5417 2 = true := by decide +kernel
theorem tested5417 : Done 5417 5419 := lane at5417
theorem at5419 : job kept 5419 = true := by decide +kernel
theorem tested5419 : Done 5419 5420 := one at5419
theorem at5420 : job kept 5420 = true := by decide +kernel
theorem tested5420 : Done 5420 5421 := one at5420
theorem at5421 : job kept 5421 = true := by decide +kernel
theorem tested5421 : Done 5421 5422 := one at5421
theorem at5422 : batch kept 5422 2 = true := by decide +kernel
theorem tested5422 : Done 5422 5424 := lane at5422
theorem at5424p0 : part 5424 0 = true := by decide +kernel
theorem at5424p1 : part 5424 1 = true := by decide +kernel
theorem at5424p2 : part 5424 2 = true := by decide +kernel
theorem at5424p3 : part 5424 3 = true := by decide +kernel
theorem tested5424 : Done 5424 5425 := one (join at5424p0 at5424p1 at5424p2 at5424p3)
theorem at5425p0 : part 5425 0 = true := by decide +kernel
theorem at5425p1 : part 5425 1 = true := by decide +kernel
theorem at5425p2 : part 5425 2 = true := by decide +kernel
theorem at5425p3 : part 5425 3 = true := by decide +kernel
theorem tested5425 : Done 5425 5426 := one (join at5425p0 at5425p1 at5425p2 at5425p3)
theorem at5426 : batch kept 5426 2 = true := by decide +kernel
theorem tested5426 : Done 5426 5428 := lane at5426
theorem at5428 : job kept 5428 = true := by decide +kernel
theorem tested5428 : Done 5428 5429 := one at5428
theorem at5429 : batch kept 5429 2 = true := by decide +kernel
theorem tested5429 : Done 5429 5431 := lane at5429
theorem at5431 : job kept 5431 = true := by decide +kernel
theorem tested5431 : Done 5431 5432 := one at5431
theorem at5432 : job kept 5432 = true := by decide +kernel
theorem tested5432 : Done 5432 5433 := one at5432
theorem at5433p0 : part 5433 0 = true := by decide +kernel
theorem at5433p1 : part 5433 1 = true := by decide +kernel
theorem at5433p2 : part 5433 2 = true := by decide +kernel
theorem at5433p3 : part 5433 3 = true := by decide +kernel
theorem tested5433 : Done 5433 5434 := one (join at5433p0 at5433p1 at5433p2 at5433p3)
theorem at5434p0 : part 5434 0 = true := by decide +kernel
theorem at5434p1 : part 5434 1 = true := by decide +kernel
theorem at5434p2 : part 5434 2 = true := by decide +kernel
theorem at5434p3 : part 5434 3 = true := by decide +kernel
theorem tested5434 : Done 5434 5435 := one (join at5434p0 at5434p1 at5434p2 at5434p3)
theorem at5435 : job kept 5435 = true := by decide +kernel
theorem tested5435 : Done 5435 5436 := one at5435
theorem at5436 : job kept 5436 = true := by decide +kernel
theorem tested5436 : Done 5436 5437 := one at5436
theorem at5437 : batch kept 5437 2 = true := by decide +kernel
theorem tested5437 : Done 5437 5439 := lane at5437
theorem at5439 : job kept 5439 = true := by decide +kernel
theorem tested5439 : Done 5439 5440 := one at5439
theorem at5440p0 : part 5440 0 = true := by decide +kernel
theorem at5440p1 : part 5440 1 = true := by decide +kernel
theorem at5440p2 : part 5440 2 = true := by decide +kernel
theorem at5440p3 : part 5440 3 = true := by decide +kernel
theorem tested5440 : Done 5440 5441 := one (join at5440p0 at5440p1 at5440p2 at5440p3)
theorem at5441 : job kept 5441 = true := by decide +kernel
theorem tested5441 : Done 5441 5442 := one at5441
theorem at5442 : job kept 5442 = true := by decide +kernel
theorem tested5442 : Done 5442 5443 := one at5442
theorem at5443 : batch kept 5443 2 = true := by decide +kernel
theorem tested5443 : Done 5443 5445 := lane at5443
theorem at5445 : job kept 5445 = true := by decide +kernel
theorem tested5445 : Done 5445 5446 := one at5445
theorem at5446 : job kept 5446 = true := by decide +kernel
theorem tested5446 : Done 5446 5447 := one at5446
theorem at5447 : job kept 5447 = true := by decide +kernel
theorem tested5447 : Done 5447 5448 := one at5447
theorem at5448 : job kept 5448 = true := by decide +kernel
theorem tested5448 : Done 5448 5449 := one at5448
theorem at5449p0 : part 5449 0 = true := by decide +kernel
theorem at5449p1 : part 5449 1 = true := by decide +kernel
theorem at5449p2 : part 5449 2 = true := by decide +kernel
theorem at5449p3 : part 5449 3 = true := by decide +kernel
theorem tested5449 : Done 5449 5450 := one (join at5449p0 at5449p1 at5449p2 at5449p3)
theorem at5450 : batch kept 5450 2 = true := by decide +kernel
theorem tested5450 : Done 5450 5452 := lane at5450
theorem at5452p0 : part 5452 0 = true := by decide +kernel
theorem at5452p1 : part 5452 1 = true := by decide +kernel
theorem at5452p2 : part 5452 2 = true := by decide +kernel
theorem at5452p3 : part 5452 3 = true := by decide +kernel
theorem tested5452 : Done 5452 5453 := one (join at5452p0 at5452p1 at5452p2 at5452p3)
theorem at5453 : job kept 5453 = true := by decide +kernel
theorem tested5453 : Done 5453 5454 := one at5453
theorem at5454 : job kept 5454 = true := by decide +kernel
theorem tested5454 : Done 5454 5455 := one at5454
theorem at5455 : job kept 5455 = true := by decide +kernel
theorem tested5455 : Done 5455 5456 := one at5455
theorem at5456 : job kept 5456 = true := by decide +kernel
theorem tested5456 : Done 5456 5457 := one at5456
theorem at5457 : job kept 5457 = true := by decide +kernel
theorem tested5457 : Done 5457 5458 := one at5457
theorem at5458 : job kept 5458 = true := by decide +kernel
theorem tested5458 : Done 5458 5459 := one at5458
theorem at5459 : job kept 5459 = true := by decide +kernel
theorem tested5459 : Done 5459 5460 := one at5459
theorem at5460 : job kept 5460 = true := by decide +kernel
theorem tested5460 : Done 5460 5461 := one at5460
theorem at5461 : job kept 5461 = true := by decide +kernel
theorem tested5461 : Done 5461 5462 := one at5461
theorem at5462 : batch kept 5462 2 = true := by decide +kernel
theorem tested5462 : Done 5462 5464 := lane at5462
theorem at5464p0 : part 5464 0 = true := by decide +kernel
theorem at5464p1 : part 5464 1 = true := by decide +kernel
theorem at5464p2 : part 5464 2 = true := by decide +kernel
theorem at5464p3 : part 5464 3 = true := by decide +kernel
theorem tested5464 : Done 5464 5465 := one (join at5464p0 at5464p1 at5464p2 at5464p3)
theorem at5465 : job kept 5465 = true := by decide +kernel
theorem tested5465 : Done 5465 5466 := one at5465
theorem at5466 : job kept 5466 = true := by decide +kernel
theorem tested5466 : Done 5466 5467 := one at5466
theorem at5467 : batch kept 5467 2 = true := by decide +kernel
theorem tested5467 : Done 5467 5469 := lane at5467
theorem at5469 : job kept 5469 = true := by decide +kernel
theorem tested5469 : Done 5469 5470 := one at5469
theorem at5470 : job kept 5470 = true := by decide +kernel
theorem tested5470 : Done 5470 5471 := one at5470
theorem at5471 : batch kept 5471 2 = true := by decide +kernel
theorem tested5471 : Done 5471 5473 := lane at5471
theorem at5473p0 : part 5473 0 = true := by decide +kernel
theorem at5473p1 : part 5473 1 = true := by decide +kernel
theorem at5473p2 : part 5473 2 = true := by decide +kernel
theorem at5473p3 : part 5473 3 = true := by decide +kernel
theorem tested5473 : Done 5473 5474 := one (join at5473p0 at5473p1 at5473p2 at5473p3)
theorem at5474 : batch kept 5474 2 = true := by decide +kernel
theorem tested5474 : Done 5474 5476 := lane at5474
theorem at5476p0 : part 5476 0 = true := by decide +kernel
theorem at5476p1 : part 5476 1 = true := by decide +kernel
theorem at5476p2 : part 5476 2 = true := by decide +kernel
theorem at5476p3 : part 5476 3 = true := by decide +kernel
theorem tested5476 : Done 5476 5477 := one (join at5476p0 at5476p1 at5476p2 at5476p3)
theorem at5477 : batch kept 5477 2 = true := by decide +kernel
theorem tested5477 : Done 5477 5479 := lane at5477
theorem at5479 : job kept 5479 = true := by decide +kernel
theorem tested5479 : Done 5479 5480 := one at5479
theorem at5480 : job kept 5480 = true := by decide +kernel
theorem tested5480 : Done 5480 5481 := one at5480
theorem at5481 : job kept 5481 = true := by decide +kernel
theorem tested5481 : Done 5481 5482 := one at5481
theorem at5482 : job kept 5482 = true := by decide +kernel
theorem tested5482 : Done 5482 5483 := one at5482
theorem at5483 : job kept 5483 = true := by decide +kernel
theorem tested5483 : Done 5483 5484 := one at5483
theorem at5484 : job kept 5484 = true := by decide +kernel
theorem tested5484 : Done 5484 5485 := one at5484
theorem at5485 : batch kept 5485 2 = true := by decide +kernel
theorem tested5485 : Done 5485 5487 := lane at5485
theorem at5487 : job kept 5487 = true := by decide +kernel
theorem tested5487 : Done 5487 5488 := one at5487
theorem at5488 : job kept 5488 = true := by decide +kernel
theorem tested5488 : Done 5488 5489 := one at5488
theorem at5489 : job kept 5489 = true := by decide +kernel
theorem tested5489 : Done 5489 5490 := one at5489
theorem at5490 : job kept 5490 = true := by decide +kernel
theorem tested5490 : Done 5490 5491 := one at5490
theorem at5491 : job kept 5491 = true := by decide +kernel
theorem tested5491 : Done 5491 5492 := one at5491
theorem at5492 : batch kept 5492 2 = true := by decide +kernel
theorem tested5492 : Done 5492 5494 := lane at5492
theorem at5494p0 : part 5494 0 = true := by decide +kernel
theorem at5494p1 : part 5494 1 = true := by decide +kernel
theorem at5494p2 : part 5494 2 = true := by decide +kernel
theorem at5494p3 : part 5494 3 = true := by decide +kernel
theorem tested5494 : Done 5494 5495 := one (join at5494p0 at5494p1 at5494p2 at5494p3)
theorem at5495 : job kept 5495 = true := by decide +kernel
theorem tested5495 : Done 5495 5496 := one at5495
theorem at5496p0 : part 5496 0 = true := by decide +kernel
theorem at5496p1 : part 5496 1 = true := by decide +kernel
theorem at5496p2 : part 5496 2 = true := by decide +kernel
theorem at5496p3 : part 5496 3 = true := by decide +kernel
theorem tested5496 : Done 5496 5497 := one (join at5496p0 at5496p1 at5496p2 at5496p3)
theorem at5497p0 : part 5497 0 = true := by decide +kernel
theorem at5497p1 : part 5497 1 = true := by decide +kernel
theorem at5497p2 : part 5497 2 = true := by decide +kernel
theorem at5497p3 : part 5497 3 = true := by decide +kernel
theorem tested5497 : Done 5497 5498 := one (join at5497p0 at5497p1 at5497p2 at5497p3)
theorem at5498 : batch kept 5498 2 = true := by decide +kernel
theorem tested5498 : Done 5498 5500 := lane at5498
theorem at5500 : job kept 5500 = true := by decide +kernel
theorem tested5500 : Done 5500 5501 := one at5500
theorem at5501 : batch kept 5501 2 = true := by decide +kernel
theorem tested5501 : Done 5501 5503 := lane at5501
theorem at5503 : job kept 5503 = true := by decide +kernel
theorem tested5503 : Done 5503 5504 := one at5503
theorem at5504 : job kept 5504 = true := by decide +kernel
theorem tested5504 : Done 5504 5505 := one at5504
theorem at5505 : job kept 5505 = true := by decide +kernel
theorem tested5505 : Done 5505 5506 := one at5505
theorem at5506 : job kept 5506 = true := by decide +kernel
theorem tested5506 : Done 5506 5507 := one at5506
theorem at5507 : job kept 5507 = true := by decide +kernel
theorem tested5507 : Done 5507 5508 := one at5507
theorem at5508 : job kept 5508 = true := by decide +kernel
theorem tested5508 : Done 5508 5509 := one at5508
theorem at5509 : job kept 5509 = true := by decide +kernel
theorem tested5509 : Done 5509 5510 := one at5509
theorem at5510 : job kept 5510 = true := by decide +kernel
theorem tested5510 : Done 5510 5511 := one at5510
theorem at5511 : job kept 5511 = true := by decide +kernel
theorem tested5511 : Done 5511 5512 := one at5511
theorem at5512 : job kept 5512 = true := by decide +kernel
theorem tested5512 : Done 5512 5513 := one at5512
theorem at5513 : job kept 5513 = true := by decide +kernel
theorem tested5513 : Done 5513 5514 := one at5513
theorem at5514 : job kept 5514 = true := by decide +kernel
theorem tested5514 : Done 5514 5515 := one at5514
theorem at5515 : job kept 5515 = true := by decide +kernel
theorem tested5515 : Done 5515 5516 := one at5515
theorem at5516 : batch kept 5516 2 = true := by decide +kernel
theorem tested5516 : Done 5516 5518 := lane at5516
theorem at5518 : job kept 5518 = true := by decide +kernel
theorem tested5518 : Done 5518 5519 := one at5518
theorem at5519 : job kept 5519 = true := by decide +kernel
theorem tested5519 : Done 5519 5520 := one at5519
theorem at5520 : job kept 5520 = true := by decide +kernel
theorem tested5520 : Done 5520 5521 := one at5520
theorem at5521p0 : part 5521 0 = true := by decide +kernel
theorem at5521p1 : part 5521 1 = true := by decide +kernel
theorem at5521p2 : part 5521 2 = true := by decide +kernel
theorem at5521p3 : part 5521 3 = true := by decide +kernel
theorem tested5521 : Done 5521 5522 := one (join at5521p0 at5521p1 at5521p2 at5521p3)
theorem at5522 : batch kept 5522 2 = true := by decide +kernel
theorem tested5522 : Done 5522 5524 := lane at5522

theorem page5294 : Done 5294 5524 :=
  (pair (pair (pair (pair (pair (pair (pair tested5294 (pair tested5296 tested5297)) (pair tested5298 (pair tested5299 tested5300))) (pair (pair tested5301 (pair tested5302 tested5304)) (pair tested5305 (pair tested5306 tested5308)))) (pair (pair (pair tested5309 (pair tested5311 tested5312)) (pair tested5313 (pair tested5314 tested5315))) (pair (pair tested5316 (pair tested5317 tested5319)) (pair tested5320 (pair tested5321 tested5322))))) (pair (pair (pair (pair tested5323 (pair tested5325 tested5326)) (pair tested5327 (pair tested5328 tested5329))) (pair (pair tested5330 (pair tested5332 tested5333)) (pair tested5334 (pair tested5335 tested5336)))) (pair (pair (pair tested5337 (pair tested5338 tested5339)) (pair tested5340 (pair tested5341 tested5342))) (pair (pair tested5344 (pair tested5345 tested5346)) (pair tested5347 (pair tested5348 tested5349)))))) (pair (pair (pair (pair (pair tested5350 (pair tested5351 tested5352)) (pair tested5353 (pair tested5354 tested5356))) (pair (pair tested5357 (pair tested5359 tested5360)) (pair tested5361 (pair tested5362 tested5363)))) (pair (pair (pair tested5364 (pair tested5365 tested5367)) (pair tested5368 (pair tested5369 tested5370))) (pair (pair tested5371 (pair tested5372 tested5374)) (pair tested5375 (pair tested5376 tested5377))))) (pair (pair (pair (pair tested5378 (pair tested5380 tested5381)) (pair tested5383 (pair tested5384 tested5385))) (pair (pair tested5386 (pair tested5387 tested5389)) (pair tested5390 (pair tested5392 tested5393)))) (pair (pair (pair tested5394 (pair tested5395 tested5396)) (pair tested5397 (pair tested5398 tested5399))) (pair (pair tested5400 (pair tested5401 tested5402)) (pair tested5404 (pair tested5405 tested5406))))))) (pair (pair (pair (pair (pair (pair tested5407 (pair tested5409 tested5410)) (pair tested5411 (pair tested5412 tested5413))) (pair (pair tested5414 (pair tested5416 tested5417)) (pair tested5419 (pair tested5420 tested5421)))) (pair (pair (pair tested5422 (pair tested5424 tested5425)) (pair tested5426 (pair tested5428 tested5429))) (pair (pair tested5431 (pair tested5432 tested5433)) (pair tested5434 (pair tested5435 tested5436))))) (pair (pair (pair (pair tested5437 (pair tested5439 tested5440)) (pair tested5441 (pair tested5442 tested5443))) (pair (pair tested5445 (pair tested5446 tested5447)) (pair tested5448 (pair tested5449 tested5450)))) (pair (pair (pair tested5452 (pair tested5453 tested5454)) (pair tested5455 (pair tested5456 tested5457))) (pair (pair tested5458 (pair tested5459 tested5460)) (pair tested5461 (pair tested5462 tested5464)))))) (pair (pair (pair (pair (pair tested5465 (pair tested5466 tested5467)) (pair tested5469 (pair tested5470 tested5471))) (pair (pair tested5473 (pair tested5474 tested5476)) (pair tested5477 (pair tested5479 tested5480)))) (pair (pair (pair tested5481 (pair tested5482 tested5483)) (pair tested5484 (pair tested5485 tested5487))) (pair (pair tested5488 (pair tested5489 tested5490)) (pair tested5491 (pair tested5492 tested5494))))) (pair (pair (pair (pair tested5495 (pair tested5496 tested5497)) (pair tested5498 (pair tested5500 tested5501))) (pair (pair tested5503 (pair tested5504 tested5505)) (pair tested5506 (pair tested5507 tested5508)))) (pair (pair (pair tested5509 (pair tested5510 tested5511)) (pair tested5512 (pair tested5513 tested5514))) (pair (pair tested5515 (pair tested5516 tested5518)) (pair (pair tested5519 tested5520) (pair tested5521 tested5522))))))))

end A366724.Junco
#print axioms A366724.Junco.page5294
