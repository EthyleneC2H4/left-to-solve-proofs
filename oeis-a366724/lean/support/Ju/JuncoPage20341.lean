import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at20341 : job kept 20341 = true := by decide +kernel
theorem tested20341 : Done 20341 20342 := one at20341
theorem at20342 : batch kept 20342 2 = true := by decide +kernel
theorem tested20342 : Done 20342 20344 := lane at20342
theorem at20344p0 : part 20344 0 = true := by decide +kernel
theorem at20344p1 : part 20344 1 = true := by decide +kernel
theorem at20344p2 : part 20344 2 = true := by decide +kernel
theorem at20344p3 : part 20344 3 = true := by decide +kernel
theorem tested20344 : Done 20344 20345 := one (join at20344p0 at20344p1 at20344p2 at20344p3)
theorem at20345 : job kept 20345 = true := by decide +kernel
theorem tested20345 : Done 20345 20346 := one at20345
theorem at20346 : job kept 20346 = true := by decide +kernel
theorem tested20346 : Done 20346 20347 := one at20346
theorem at20347 : job kept 20347 = true := by decide +kernel
theorem tested20347 : Done 20347 20348 := one at20347
theorem at20348 : job kept 20348 = true := by decide +kernel
theorem tested20348 : Done 20348 20349 := one at20348
theorem at20349 : job kept 20349 = true := by decide +kernel
theorem tested20349 : Done 20349 20350 := one at20349
theorem at20350p0 : part 20350 0 = true := by decide +kernel
theorem at20350p1 : part 20350 1 = true := by decide +kernel
theorem at20350p2 : part 20350 2 = true := by decide +kernel
theorem at20350p3 : part 20350 3 = true := by decide +kernel
theorem tested20350 : Done 20350 20351 := one (join at20350p0 at20350p1 at20350p2 at20350p3)
theorem at20351 : job kept 20351 = true := by decide +kernel
theorem tested20351 : Done 20351 20352 := one at20351
theorem at20352 : job kept 20352 = true := by decide +kernel
theorem tested20352 : Done 20352 20353 := one at20352
theorem at20353p0 : part 20353 0 = true := by decide +kernel
theorem at20353p1 : part 20353 1 = true := by decide +kernel
theorem at20353p2 : part 20353 2 = true := by decide +kernel
theorem at20353p3 : part 20353 3 = true := by decide +kernel
theorem tested20353 : Done 20353 20354 := one (join at20353p0 at20353p1 at20353p2 at20353p3)
theorem at20354 : job kept 20354 = true := by decide +kernel
theorem tested20354 : Done 20354 20355 := one at20354
theorem at20355 : job kept 20355 = true := by decide +kernel
theorem tested20355 : Done 20355 20356 := one at20355
theorem at20356p0 : part 20356 0 = true := by decide +kernel
theorem at20356p1 : part 20356 1 = true := by decide +kernel
theorem at20356p2 : part 20356 2 = true := by decide +kernel
theorem at20356p3 : part 20356 3 = true := by decide +kernel
theorem tested20356 : Done 20356 20357 := one (join at20356p0 at20356p1 at20356p2 at20356p3)
theorem at20357 : job kept 20357 = true := by decide +kernel
theorem tested20357 : Done 20357 20358 := one at20357
theorem at20358 : job kept 20358 = true := by decide +kernel
theorem tested20358 : Done 20358 20359 := one at20358
theorem at20359 : job kept 20359 = true := by decide +kernel
theorem tested20359 : Done 20359 20360 := one at20359
theorem at20360 : job kept 20360 = true := by decide +kernel
theorem tested20360 : Done 20360 20361 := one at20360
theorem at20361p0 : part 20361 0 = true := by decide +kernel
theorem at20361p1 : part 20361 1 = true := by decide +kernel
theorem at20361p2 : part 20361 2 = true := by decide +kernel
theorem at20361p3 : part 20361 3 = true := by decide +kernel
theorem tested20361 : Done 20361 20362 := one (join at20361p0 at20361p1 at20361p2 at20361p3)
theorem at20362 : job kept 20362 = true := by decide +kernel
theorem tested20362 : Done 20362 20363 := one at20362
theorem at20363 : job kept 20363 = true := by decide +kernel
theorem tested20363 : Done 20363 20364 := one at20363
theorem at20364p0 : part 20364 0 = true := by decide +kernel
theorem at20364p1 : part 20364 1 = true := by decide +kernel
theorem at20364p2 : part 20364 2 = true := by decide +kernel
theorem at20364p3 : part 20364 3 = true := by decide +kernel
theorem tested20364 : Done 20364 20365 := one (join at20364p0 at20364p1 at20364p2 at20364p3)
theorem at20365 : job kept 20365 = true := by decide +kernel
theorem tested20365 : Done 20365 20366 := one at20365
theorem at20366 : batch kept 20366 2 = true := by decide +kernel
theorem tested20366 : Done 20366 20368 := lane at20366
theorem at20368 : job kept 20368 = true := by decide +kernel
theorem tested20368 : Done 20368 20369 := one at20368
theorem at20369 : job kept 20369 = true := by decide +kernel
theorem tested20369 : Done 20369 20370 := one at20369
theorem at20370 : job kept 20370 = true := by decide +kernel
theorem tested20370 : Done 20370 20371 := one at20370
theorem at20371 : job kept 20371 = true := by decide +kernel
theorem tested20371 : Done 20371 20372 := one at20371
theorem at20372 : job kept 20372 = true := by decide +kernel
theorem tested20372 : Done 20372 20373 := one at20372
theorem at20373 : job kept 20373 = true := by decide +kernel
theorem tested20373 : Done 20373 20374 := one at20373
theorem at20374p0 : part 20374 0 = true := by decide +kernel
theorem at20374p1 : part 20374 1 = true := by decide +kernel
theorem at20374p2 : part 20374 2 = true := by decide +kernel
theorem at20374p3 : part 20374 3 = true := by decide +kernel
theorem tested20374 : Done 20374 20375 := one (join at20374p0 at20374p1 at20374p2 at20374p3)
theorem at20375 : job kept 20375 = true := by decide +kernel
theorem tested20375 : Done 20375 20376 := one at20375
theorem at20376p0 : part 20376 0 = true := by decide +kernel
theorem at20376p1 : part 20376 1 = true := by decide +kernel
theorem at20376p2 : part 20376 2 = true := by decide +kernel
theorem at20376p3 : part 20376 3 = true := by decide +kernel
theorem tested20376 : Done 20376 20377 := one (join at20376p0 at20376p1 at20376p2 at20376p3)
theorem at20377p0 : part 20377 0 = true := by decide +kernel
theorem at20377p1 : part 20377 1 = true := by decide +kernel
theorem at20377p2 : part 20377 2 = true := by decide +kernel
theorem at20377p3 : part 20377 3 = true := by decide +kernel
theorem tested20377 : Done 20377 20378 := one (join at20377p0 at20377p1 at20377p2 at20377p3)
theorem at20378 : job kept 20378 = true := by decide +kernel
theorem tested20378 : Done 20378 20379 := one at20378
theorem at20379 : job kept 20379 = true := by decide +kernel
theorem tested20379 : Done 20379 20380 := one at20379
theorem at20380p0 : part 20380 0 = true := by decide +kernel
theorem at20380p1 : part 20380 1 = true := by decide +kernel
theorem at20380p2 : part 20380 2 = true := by decide +kernel
theorem at20380p3 : part 20380 3 = true := by decide +kernel
theorem tested20380 : Done 20380 20381 := one (join at20380p0 at20380p1 at20380p2 at20380p3)
theorem at20381 : job kept 20381 = true := by decide +kernel
theorem tested20381 : Done 20381 20382 := one at20381
theorem at20382 : job kept 20382 = true := by decide +kernel
theorem tested20382 : Done 20382 20383 := one at20382
theorem at20383 : job kept 20383 = true := by decide +kernel
theorem tested20383 : Done 20383 20384 := one at20383
theorem at20384 : job kept 20384 = true := by decide +kernel
theorem tested20384 : Done 20384 20385 := one at20384
theorem at20385p0 : part 20385 0 = true := by decide +kernel
theorem at20385p1 : part 20385 1 = true := by decide +kernel
theorem at20385p2 : part 20385 2 = true := by decide +kernel
theorem at20385p3 : part 20385 3 = true := by decide +kernel
theorem tested20385 : Done 20385 20386 := one (join at20385p0 at20385p1 at20385p2 at20385p3)
theorem at20386p0 : part 20386 0 = true := by decide +kernel
theorem at20386p1 : part 20386 1 = true := by decide +kernel
theorem at20386p2 : part 20386 2 = true := by decide +kernel
theorem at20386p3 : part 20386 3 = true := by decide +kernel
theorem tested20386 : Done 20386 20387 := one (join at20386p0 at20386p1 at20386p2 at20386p3)
theorem at20387 : job kept 20387 = true := by decide +kernel
theorem tested20387 : Done 20387 20388 := one at20387
theorem at20388 : job kept 20388 = true := by decide +kernel
theorem tested20388 : Done 20388 20389 := one at20388
theorem at20389 : job kept 20389 = true := by decide +kernel
theorem tested20389 : Done 20389 20390 := one at20389
theorem at20390 : job kept 20390 = true := by decide +kernel
theorem tested20390 : Done 20390 20391 := one at20390
theorem at20391 : job kept 20391 = true := by decide +kernel
theorem tested20391 : Done 20391 20392 := one at20391
theorem at20392p0 : part 20392 0 = true := by decide +kernel
theorem at20392p1 : part 20392 1 = true := by decide +kernel
theorem at20392p2 : part 20392 2 = true := by decide +kernel
theorem at20392p3 : part 20392 3 = true := by decide +kernel
theorem tested20392 : Done 20392 20393 := one (join at20392p0 at20392p1 at20392p2 at20392p3)
theorem at20393 : job kept 20393 = true := by decide +kernel
theorem tested20393 : Done 20393 20394 := one at20393
theorem at20394 : job kept 20394 = true := by decide +kernel
theorem tested20394 : Done 20394 20395 := one at20394
theorem at20395 : job kept 20395 = true := by decide +kernel
theorem tested20395 : Done 20395 20396 := one at20395
theorem at20396 : job kept 20396 = true := by decide +kernel
theorem tested20396 : Done 20396 20397 := one at20396
theorem at20397 : job kept 20397 = true := by decide +kernel
theorem tested20397 : Done 20397 20398 := one at20397
theorem at20398 : job kept 20398 = true := by decide +kernel
theorem tested20398 : Done 20398 20399 := one at20398
theorem at20399 : job kept 20399 = true := by decide +kernel
theorem tested20399 : Done 20399 20400 := one at20399
theorem at20400p0 : part 20400 0 = true := by decide +kernel
theorem at20400p1 : part 20400 1 = true := by decide +kernel
theorem at20400p2 : part 20400 2 = true := by decide +kernel
theorem at20400p3 : part 20400 3 = true := by decide +kernel
theorem tested20400 : Done 20400 20401 := one (join at20400p0 at20400p1 at20400p2 at20400p3)
theorem at20401p0 : part 20401 0 = true := by decide +kernel
theorem at20401p1 : part 20401 1 = true := by decide +kernel
theorem at20401p2 : part 20401 2 = true := by decide +kernel
theorem at20401p3 : part 20401 3 = true := by decide +kernel
theorem tested20401 : Done 20401 20402 := one (join at20401p0 at20401p1 at20401p2 at20401p3)
theorem at20402 : batch kept 20402 2 = true := by decide +kernel
theorem tested20402 : Done 20402 20404 := lane at20402
theorem at20404p0 : part 20404 0 = true := by decide +kernel
theorem at20404p1 : part 20404 1 = true := by decide +kernel
theorem at20404p2 : part 20404 2 = true := by decide +kernel
theorem at20404p3 : part 20404 3 = true := by decide +kernel
theorem tested20404 : Done 20404 20405 := one (join at20404p0 at20404p1 at20404p2 at20404p3)
theorem at20405 : job kept 20405 = true := by decide +kernel
theorem tested20405 : Done 20405 20406 := one at20405
theorem at20406 : job kept 20406 = true := by decide +kernel
theorem tested20406 : Done 20406 20407 := one at20406
theorem at20407 : job kept 20407 = true := by decide +kernel
theorem tested20407 : Done 20407 20408 := one at20407
theorem at20408 : job kept 20408 = true := by decide +kernel
theorem tested20408 : Done 20408 20409 := one at20408
theorem at20409p0 : part 20409 0 = true := by decide +kernel
theorem at20409p1 : part 20409 1 = true := by decide +kernel
theorem at20409p2 : part 20409 2 = true := by decide +kernel
theorem at20409p3 : part 20409 3 = true := by decide +kernel
theorem tested20409 : Done 20409 20410 := one (join at20409p0 at20409p1 at20409p2 at20409p3)
theorem at20410 : job kept 20410 = true := by decide +kernel
theorem tested20410 : Done 20410 20411 := one at20410
theorem at20411 : job kept 20411 = true := by decide +kernel
theorem tested20411 : Done 20411 20412 := one at20411
theorem at20412 : job kept 20412 = true := by decide +kernel
theorem tested20412 : Done 20412 20413 := one at20412
theorem at20413 : job kept 20413 = true := by decide +kernel
theorem tested20413 : Done 20413 20414 := one at20413
theorem at20414 : job kept 20414 = true := by decide +kernel
theorem tested20414 : Done 20414 20415 := one at20414
theorem at20415 : job kept 20415 = true := by decide +kernel
theorem tested20415 : Done 20415 20416 := one at20415
theorem at20416p0 : part 20416 0 = true := by decide +kernel
theorem at20416p1 : part 20416 1 = true := by decide +kernel
theorem at20416p2 : part 20416 2 = true := by decide +kernel
theorem at20416p3 : part 20416 3 = true := by decide +kernel
theorem tested20416 : Done 20416 20417 := one (join at20416p0 at20416p1 at20416p2 at20416p3)
theorem at20417 : job kept 20417 = true := by decide +kernel
theorem tested20417 : Done 20417 20418 := one at20417
theorem at20418 : job kept 20418 = true := by decide +kernel
theorem tested20418 : Done 20418 20419 := one at20418
theorem at20419 : job kept 20419 = true := by decide +kernel
theorem tested20419 : Done 20419 20420 := one at20419
theorem at20420 : job kept 20420 = true := by decide +kernel
theorem tested20420 : Done 20420 20421 := one at20420
theorem at20421 : job kept 20421 = true := by decide +kernel
theorem tested20421 : Done 20421 20422 := one at20421
theorem at20422 : job kept 20422 = true := by decide +kernel
theorem tested20422 : Done 20422 20423 := one at20422
theorem at20423 : job kept 20423 = true := by decide +kernel
theorem tested20423 : Done 20423 20424 := one at20423
theorem at20424 : job kept 20424 = true := by decide +kernel
theorem tested20424 : Done 20424 20425 := one at20424
theorem at20425p0 : part 20425 0 = true := by decide +kernel
theorem at20425p1 : part 20425 1 = true := by decide +kernel
theorem at20425p2 : part 20425 2 = true := by decide +kernel
theorem at20425p3 : part 20425 3 = true := by decide +kernel
theorem tested20425 : Done 20425 20426 := one (join at20425p0 at20425p1 at20425p2 at20425p3)
theorem at20426 : job kept 20426 = true := by decide +kernel
theorem tested20426 : Done 20426 20427 := one at20426
theorem at20427 : job kept 20427 = true := by decide +kernel
theorem tested20427 : Done 20427 20428 := one at20427
theorem at20428p0 : part 20428 0 = true := by decide +kernel
theorem at20428p1 : part 20428 1 = true := by decide +kernel
theorem at20428p2 : part 20428 2 = true := by decide +kernel
theorem at20428p3 : part 20428 3 = true := by decide +kernel
theorem tested20428 : Done 20428 20429 := one (join at20428p0 at20428p1 at20428p2 at20428p3)
theorem at20429 : job kept 20429 = true := by decide +kernel
theorem tested20429 : Done 20429 20430 := one at20429
theorem at20430 : job kept 20430 = true := by decide +kernel
theorem tested20430 : Done 20430 20431 := one at20430
theorem at20431 : job kept 20431 = true := by decide +kernel
theorem tested20431 : Done 20431 20432 := one at20431
theorem at20432 : job kept 20432 = true := by decide +kernel
theorem tested20432 : Done 20432 20433 := one at20432
theorem at20433 : job kept 20433 = true := by decide +kernel
theorem tested20433 : Done 20433 20434 := one at20433
theorem at20434p0 : part 20434 0 = true := by decide +kernel
theorem at20434p1 : part 20434 1 = true := by decide +kernel
theorem at20434p2 : part 20434 2 = true := by decide +kernel
theorem at20434p3 : part 20434 3 = true := by decide +kernel
theorem tested20434 : Done 20434 20435 := one (join at20434p0 at20434p1 at20434p2 at20434p3)
theorem at20435 : job kept 20435 = true := by decide +kernel
theorem tested20435 : Done 20435 20436 := one at20435
theorem at20436p0 : part 20436 0 = true := by decide +kernel
theorem at20436p1 : part 20436 1 = true := by decide +kernel
theorem at20436p2 : part 20436 2 = true := by decide +kernel
theorem at20436p3 : part 20436 3 = true := by decide +kernel
theorem tested20436 : Done 20436 20437 := one (join at20436p0 at20436p1 at20436p2 at20436p3)
theorem at20437 : batch kept 20437 2 = true := by decide +kernel
theorem tested20437 : Done 20437 20439 := lane at20437
theorem at20439 : job kept 20439 = true := by decide +kernel
theorem tested20439 : Done 20439 20440 := one at20439
theorem at20440p0 : part 20440 0 = true := by decide +kernel
theorem at20440p1 : part 20440 1 = true := by decide +kernel
theorem at20440p2 : part 20440 2 = true := by decide +kernel
theorem at20440p3 : part 20440 3 = true := by decide +kernel
theorem tested20440 : Done 20440 20441 := one (join at20440p0 at20440p1 at20440p2 at20440p3)
theorem at20441 : job kept 20441 = true := by decide +kernel
theorem tested20441 : Done 20441 20442 := one at20441
theorem at20442 : job kept 20442 = true := by decide +kernel
theorem tested20442 : Done 20442 20443 := one at20442
theorem at20443 : job kept 20443 = true := by decide +kernel
theorem tested20443 : Done 20443 20444 := one at20443
theorem at20444 : job kept 20444 = true := by decide +kernel
theorem tested20444 : Done 20444 20445 := one at20444
theorem at20445 : job kept 20445 = true := by decide +kernel
theorem tested20445 : Done 20445 20446 := one at20445
theorem at20446p0 : part 20446 0 = true := by decide +kernel
theorem at20446p1 : part 20446 1 = true := by decide +kernel
theorem at20446p2 : part 20446 2 = true := by decide +kernel
theorem at20446p3 : part 20446 3 = true := by decide +kernel
theorem tested20446 : Done 20446 20447 := one (join at20446p0 at20446p1 at20446p2 at20446p3)
theorem at20447 : job kept 20447 = true := by decide +kernel
theorem tested20447 : Done 20447 20448 := one at20447
theorem at20448 : job kept 20448 = true := by decide +kernel
theorem tested20448 : Done 20448 20449 := one at20448
theorem at20449p0 : part 20449 0 = true := by decide +kernel
theorem at20449p1 : part 20449 1 = true := by decide +kernel
theorem at20449p2 : part 20449 2 = true := by decide +kernel
theorem at20449p3 : part 20449 3 = true := by decide +kernel
theorem tested20449 : Done 20449 20450 := one (join at20449p0 at20449p1 at20449p2 at20449p3)
theorem at20450 : batch kept 20450 2 = true := by decide +kernel
theorem tested20450 : Done 20450 20452 := lane at20450
theorem at20452p0 : part 20452 0 = true := by decide +kernel
theorem at20452p1 : part 20452 1 = true := by decide +kernel
theorem at20452p2 : part 20452 2 = true := by decide +kernel
theorem at20452p3 : part 20452 3 = true := by decide +kernel
theorem tested20452 : Done 20452 20453 := one (join at20452p0 at20452p1 at20452p2 at20452p3)
theorem at20453 : job kept 20453 = true := by decide +kernel
theorem tested20453 : Done 20453 20454 := one at20453
theorem at20454 : job kept 20454 = true := by decide +kernel
theorem tested20454 : Done 20454 20455 := one at20454
theorem at20455 : job kept 20455 = true := by decide +kernel
theorem tested20455 : Done 20455 20456 := one at20455
theorem at20456 : job kept 20456 = true := by decide +kernel
theorem tested20456 : Done 20456 20457 := one at20456
theorem at20457 : job kept 20457 = true := by decide +kernel
theorem tested20457 : Done 20457 20458 := one at20457
theorem at20458 : job kept 20458 = true := by decide +kernel
theorem tested20458 : Done 20458 20459 := one at20458
theorem at20459 : job kept 20459 = true := by decide +kernel
theorem tested20459 : Done 20459 20460 := one at20459
theorem at20460p0 : part 20460 0 = true := by decide +kernel
theorem at20460p1 : part 20460 1 = true := by decide +kernel
theorem at20460p2 : part 20460 2 = true := by decide +kernel
theorem at20460p3 : part 20460 3 = true := by decide +kernel
theorem tested20460 : Done 20460 20461 := one (join at20460p0 at20460p1 at20460p2 at20460p3)
theorem at20461 : job kept 20461 = true := by decide +kernel
theorem tested20461 : Done 20461 20462 := one at20461
theorem at20462 : job kept 20462 = true := by decide +kernel
theorem tested20462 : Done 20462 20463 := one at20462
theorem at20463 : job kept 20463 = true := by decide +kernel
theorem tested20463 : Done 20463 20464 := one at20463
theorem at20464p0 : part 20464 0 = true := by decide +kernel
theorem at20464p1 : part 20464 1 = true := by decide +kernel
theorem at20464p2 : part 20464 2 = true := by decide +kernel
theorem at20464p3 : part 20464 3 = true := by decide +kernel
theorem tested20464 : Done 20464 20465 := one (join at20464p0 at20464p1 at20464p2 at20464p3)
theorem at20465 : job kept 20465 = true := by decide +kernel
theorem tested20465 : Done 20465 20466 := one at20465
theorem at20466 : job kept 20466 = true := by decide +kernel
theorem tested20466 : Done 20466 20467 := one at20466
theorem at20467 : job kept 20467 = true := by decide +kernel
theorem tested20467 : Done 20467 20468 := one at20467
theorem at20468 : job kept 20468 = true := by decide +kernel
theorem tested20468 : Done 20468 20469 := one at20468
theorem at20469 : job kept 20469 = true := by decide +kernel
theorem tested20469 : Done 20469 20470 := one at20469
theorem at20470p0 : part 20470 0 = true := by decide +kernel
theorem at20470p1 : part 20470 1 = true := by decide +kernel
theorem at20470p2 : part 20470 2 = true := by decide +kernel
theorem at20470p3 : part 20470 3 = true := by decide +kernel
theorem tested20470 : Done 20470 20471 := one (join at20470p0 at20470p1 at20470p2 at20470p3)
theorem at20471 : job kept 20471 = true := by decide +kernel
theorem tested20471 : Done 20471 20472 := one at20471
theorem at20472 : job kept 20472 = true := by decide +kernel
theorem tested20472 : Done 20472 20473 := one at20472
theorem at20473p0 : part 20473 0 = true := by decide +kernel
theorem at20473p1 : part 20473 1 = true := by decide +kernel
theorem at20473p2 : part 20473 2 = true := by decide +kernel
theorem at20473p3 : part 20473 3 = true := by decide +kernel
theorem tested20473 : Done 20473 20474 := one (join at20473p0 at20473p1 at20473p2 at20473p3)
theorem at20474 : job kept 20474 = true := by decide +kernel
theorem tested20474 : Done 20474 20475 := one at20474
theorem at20475 : job kept 20475 = true := by decide +kernel
theorem tested20475 : Done 20475 20476 := one at20475
theorem at20476p0 : part 20476 0 = true := by decide +kernel
theorem at20476p1 : part 20476 1 = true := by decide +kernel
theorem at20476p2 : part 20476 2 = true := by decide +kernel
theorem at20476p3 : part 20476 3 = true := by decide +kernel
theorem tested20476 : Done 20476 20477 := one (join at20476p0 at20476p1 at20476p2 at20476p3)
theorem at20477 : batch kept 20477 2 = true := by decide +kernel
theorem tested20477 : Done 20477 20479 := lane at20477
theorem at20479 : job kept 20479 = true := by decide +kernel
theorem tested20479 : Done 20479 20480 := one at20479
theorem at20480 : job kept 20480 = true := by decide +kernel
theorem tested20480 : Done 20480 20481 := one at20480
theorem at20481p0 : part 20481 0 = true := by decide +kernel
theorem at20481p1 : part 20481 1 = true := by decide +kernel
theorem at20481p2 : part 20481 2 = true := by decide +kernel
theorem at20481p3 : part 20481 3 = true := by decide +kernel
theorem tested20481 : Done 20481 20482 := one (join at20481p0 at20481p1 at20481p2 at20481p3)
theorem at20482 : job kept 20482 = true := by decide +kernel
theorem tested20482 : Done 20482 20483 := one at20482
theorem at20483 : job kept 20483 = true := by decide +kernel
theorem tested20483 : Done 20483 20484 := one at20483
theorem at20484p0 : part 20484 0 = true := by decide +kernel
theorem at20484p1 : part 20484 1 = true := by decide +kernel
theorem at20484p2 : part 20484 2 = true := by decide +kernel
theorem at20484p3 : part 20484 3 = true := by decide +kernel
theorem tested20484 : Done 20484 20485 := one (join at20484p0 at20484p1 at20484p2 at20484p3)
theorem at20485 : job kept 20485 = true := by decide +kernel
theorem tested20485 : Done 20485 20486 := one at20485
theorem at20486 : batch kept 20486 2 = true := by decide +kernel
theorem tested20486 : Done 20486 20488 := lane at20486
theorem at20488p0 : part 20488 0 = true := by decide +kernel
theorem at20488p1 : part 20488 1 = true := by decide +kernel
theorem at20488p2 : part 20488 2 = true := by decide +kernel
theorem at20488p3 : part 20488 3 = true := by decide +kernel
theorem tested20488 : Done 20488 20489 := one (join at20488p0 at20488p1 at20488p2 at20488p3)
theorem at20489 : job kept 20489 = true := by decide +kernel
theorem tested20489 : Done 20489 20490 := one at20489
theorem at20490 : job kept 20490 = true := by decide +kernel
theorem tested20490 : Done 20490 20491 := one at20490
theorem at20491 : job kept 20491 = true := by decide +kernel
theorem tested20491 : Done 20491 20492 := one at20491
theorem at20492 : batch kept 20492 2 = true := by decide +kernel
theorem tested20492 : Done 20492 20494 := lane at20492
theorem at20494p0 : part 20494 0 = true := by decide +kernel
theorem at20494p1 : part 20494 1 = true := by decide +kernel
theorem at20494p2 : part 20494 2 = true := by decide +kernel
theorem at20494p3 : part 20494 3 = true := by decide +kernel
theorem tested20494 : Done 20494 20495 := one (join at20494p0 at20494p1 at20494p2 at20494p3)
theorem at20495 : job kept 20495 = true := by decide +kernel
theorem tested20495 : Done 20495 20496 := one at20495
theorem at20496 : job kept 20496 = true := by decide +kernel
theorem tested20496 : Done 20496 20497 := one at20496
theorem at20497p0 : part 20497 0 = true := by decide +kernel
theorem at20497p1 : part 20497 1 = true := by decide +kernel
theorem at20497p2 : part 20497 2 = true := by decide +kernel
theorem at20497p3 : part 20497 3 = true := by decide +kernel
theorem tested20497 : Done 20497 20498 := one (join at20497p0 at20497p1 at20497p2 at20497p3)
theorem at20498 : job kept 20498 = true := by decide +kernel
theorem tested20498 : Done 20498 20499 := one at20498
theorem at20499 : job kept 20499 = true := by decide +kernel
theorem tested20499 : Done 20499 20500 := one at20499
theorem at20500p0 : part 20500 0 = true := by decide +kernel
theorem at20500p1 : part 20500 1 = true := by decide +kernel
theorem at20500p2 : part 20500 2 = true := by decide +kernel
theorem at20500p3 : part 20500 3 = true := by decide +kernel
theorem tested20500 : Done 20500 20501 := one (join at20500p0 at20500p1 at20500p2 at20500p3)
theorem at20501 : job kept 20501 = true := by decide +kernel
theorem tested20501 : Done 20501 20502 := one at20501
theorem at20502 : job kept 20502 = true := by decide +kernel
theorem tested20502 : Done 20502 20503 := one at20502
theorem at20503 : job kept 20503 = true := by decide +kernel
theorem tested20503 : Done 20503 20504 := one at20503
theorem at20504 : job kept 20504 = true := by decide +kernel
theorem tested20504 : Done 20504 20505 := one at20504
theorem at20505p0 : part 20505 0 = true := by decide +kernel
theorem at20505p1 : part 20505 1 = true := by decide +kernel
theorem at20505p2 : part 20505 2 = true := by decide +kernel
theorem at20505p3 : part 20505 3 = true := by decide +kernel
theorem tested20505 : Done 20505 20506 := one (join at20505p0 at20505p1 at20505p2 at20505p3)
theorem at20506p0 : part 20506 0 = true := by decide +kernel
theorem at20506p1 : part 20506 1 = true := by decide +kernel
theorem at20506p2 : part 20506 2 = true := by decide +kernel
theorem at20506p3 : part 20506 3 = true := by decide +kernel
theorem tested20506 : Done 20506 20507 := one (join at20506p0 at20506p1 at20506p2 at20506p3)
theorem at20507 : job kept 20507 = true := by decide +kernel
theorem tested20507 : Done 20507 20508 := one at20507
theorem at20508 : job kept 20508 = true := by decide +kernel
theorem tested20508 : Done 20508 20509 := one at20508

theorem page20341 : Done 20341 20509 :=
  (pair (pair (pair (pair (pair (pair (pair tested20341 tested20342) (pair tested20344 (pair tested20345 tested20346))) (pair (pair tested20347 tested20348) (pair tested20349 (pair tested20350 tested20351)))) (pair (pair (pair tested20352 tested20353) (pair tested20354 (pair tested20355 tested20356))) (pair (pair tested20357 tested20358) (pair tested20359 (pair tested20360 tested20361))))) (pair (pair (pair (pair tested20362 tested20363) (pair tested20364 (pair tested20365 tested20366))) (pair (pair tested20368 tested20369) (pair tested20370 (pair tested20371 tested20372)))) (pair (pair (pair tested20373 tested20374) (pair tested20375 (pair tested20376 tested20377))) (pair (pair tested20378 tested20379) (pair tested20380 (pair tested20381 tested20382)))))) (pair (pair (pair (pair (pair tested20383 tested20384) (pair tested20385 (pair tested20386 tested20387))) (pair (pair tested20388 tested20389) (pair tested20390 (pair tested20391 tested20392)))) (pair (pair (pair tested20393 tested20394) (pair tested20395 (pair tested20396 tested20397))) (pair (pair tested20398 tested20399) (pair tested20400 (pair tested20401 tested20402))))) (pair (pair (pair (pair tested20404 tested20405) (pair tested20406 (pair tested20407 tested20408))) (pair (pair tested20409 tested20410) (pair tested20411 (pair tested20412 tested20413)))) (pair (pair (pair tested20414 tested20415) (pair tested20416 (pair tested20417 tested20418))) (pair (pair tested20419 tested20420) (pair tested20421 (pair tested20422 tested20423))))))) (pair (pair (pair (pair (pair (pair tested20424 tested20425) (pair tested20426 (pair tested20427 tested20428))) (pair (pair tested20429 tested20430) (pair tested20431 (pair tested20432 tested20433)))) (pair (pair (pair tested20434 tested20435) (pair tested20436 (pair tested20437 tested20439))) (pair (pair tested20440 tested20441) (pair tested20442 (pair tested20443 tested20444))))) (pair (pair (pair (pair tested20445 tested20446) (pair tested20447 (pair tested20448 tested20449))) (pair (pair tested20450 tested20452) (pair tested20453 (pair tested20454 tested20455)))) (pair (pair (pair tested20456 tested20457) (pair tested20458 (pair tested20459 tested20460))) (pair (pair tested20461 tested20462) (pair tested20463 (pair tested20464 tested20465)))))) (pair (pair (pair (pair (pair tested20466 tested20467) (pair tested20468 (pair tested20469 tested20470))) (pair (pair tested20471 tested20472) (pair tested20473 (pair tested20474 tested20475)))) (pair (pair (pair tested20476 tested20477) (pair tested20479 (pair tested20480 tested20481))) (pair (pair tested20482 tested20483) (pair tested20484 (pair tested20485 tested20486))))) (pair (pair (pair (pair tested20488 tested20489) (pair tested20490 (pair tested20491 tested20492))) (pair (pair tested20494 tested20495) (pair tested20496 (pair tested20497 tested20498)))) (pair (pair (pair tested20499 tested20500) (pair tested20501 (pair tested20502 tested20503))) (pair (pair tested20504 tested20505) (pair tested20506 (pair tested20507 tested20508))))))))

end A366724.Junco
#print axioms A366724.Junco.page20341
