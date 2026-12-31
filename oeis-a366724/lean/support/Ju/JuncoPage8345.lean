import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at8345 : job kept 8345 = true := by decide +kernel
theorem tested8345 : Done 8345 8346 := one at8345
theorem at8346 : job kept 8346 = true := by decide +kernel
theorem tested8346 : Done 8346 8347 := one at8346
theorem at8347 : batch kept 8347 2 = true := by decide +kernel
theorem tested8347 : Done 8347 8349 := lane at8347
theorem at8349 : job kept 8349 = true := by decide +kernel
theorem tested8349 : Done 8349 8350 := one at8349
theorem at8350p0 : part 8350 0 = true := by decide +kernel
theorem at8350p1 : part 8350 1 = true := by decide +kernel
theorem at8350p2 : part 8350 2 = true := by decide +kernel
theorem at8350p3 : part 8350 3 = true := by decide +kernel
theorem tested8350 : Done 8350 8351 := one (join at8350p0 at8350p1 at8350p2 at8350p3)
theorem at8351 : job kept 8351 = true := by decide +kernel
theorem tested8351 : Done 8351 8352 := one at8351
theorem at8352 : job kept 8352 = true := by decide +kernel
theorem tested8352 : Done 8352 8353 := one at8352
theorem at8353p0 : part 8353 0 = true := by decide +kernel
theorem at8353p1 : part 8353 1 = true := by decide +kernel
theorem at8353p2 : part 8353 2 = true := by decide +kernel
theorem at8353p3 : part 8353 3 = true := by decide +kernel
theorem tested8353 : Done 8353 8354 := one (join at8353p0 at8353p1 at8353p2 at8353p3)
theorem at8354 : batch kept 8354 2 = true := by decide +kernel
theorem tested8354 : Done 8354 8356 := lane at8354
theorem at8356p0 : part 8356 0 = true := by decide +kernel
theorem at8356p1 : part 8356 1 = true := by decide +kernel
theorem at8356p2 : part 8356 2 = true := by decide +kernel
theorem at8356p3 : part 8356 3 = true := by decide +kernel
theorem tested8356 : Done 8356 8357 := one (join at8356p0 at8356p1 at8356p2 at8356p3)
theorem at8357 : batch kept 8357 2 = true := by decide +kernel
theorem tested8357 : Done 8357 8359 := lane at8357
theorem at8359 : job kept 8359 = true := by decide +kernel
theorem tested8359 : Done 8359 8360 := one at8359
theorem at8360 : job kept 8360 = true := by decide +kernel
theorem tested8360 : Done 8360 8361 := one at8360
theorem at8361p0 : part 8361 0 = true := by decide +kernel
theorem at8361p1 : part 8361 1 = true := by decide +kernel
theorem at8361p2 : part 8361 2 = true := by decide +kernel
theorem at8361p3 : part 8361 3 = true := by decide +kernel
theorem tested8361 : Done 8361 8362 := one (join at8361p0 at8361p1 at8361p2 at8361p3)
theorem at8362 : job kept 8362 = true := by decide +kernel
theorem tested8362 : Done 8362 8363 := one at8362
theorem at8363 : job kept 8363 = true := by decide +kernel
theorem tested8363 : Done 8363 8364 := one at8363
theorem at8364p0 : part 8364 0 = true := by decide +kernel
theorem at8364p1 : part 8364 1 = true := by decide +kernel
theorem at8364p2 : part 8364 2 = true := by decide +kernel
theorem at8364p3 : part 8364 3 = true := by decide +kernel
theorem tested8364 : Done 8364 8365 := one (join at8364p0 at8364p1 at8364p2 at8364p3)
theorem at8365 : job kept 8365 = true := by decide +kernel
theorem tested8365 : Done 8365 8366 := one at8365
theorem at8366 : job kept 8366 = true := by decide +kernel
theorem tested8366 : Done 8366 8367 := one at8366
theorem at8367 : job kept 8367 = true := by decide +kernel
theorem tested8367 : Done 8367 8368 := one at8367
theorem at8368 : job kept 8368 = true := by decide +kernel
theorem tested8368 : Done 8368 8369 := one at8368
theorem at8369 : job kept 8369 = true := by decide +kernel
theorem tested8369 : Done 8369 8370 := one at8369
theorem at8370 : job kept 8370 = true := by decide +kernel
theorem tested8370 : Done 8370 8371 := one at8370
theorem at8371 : job kept 8371 = true := by decide +kernel
theorem tested8371 : Done 8371 8372 := one at8371
theorem at8372 : batch kept 8372 2 = true := by decide +kernel
theorem tested8372 : Done 8372 8374 := lane at8372
theorem at8374p0 : part 8374 0 = true := by decide +kernel
theorem at8374p1 : part 8374 1 = true := by decide +kernel
theorem at8374p2 : part 8374 2 = true := by decide +kernel
theorem at8374p3 : part 8374 3 = true := by decide +kernel
theorem tested8374 : Done 8374 8375 := one (join at8374p0 at8374p1 at8374p2 at8374p3)
theorem at8375 : job kept 8375 = true := by decide +kernel
theorem tested8375 : Done 8375 8376 := one at8375
theorem at8376p0 : part 8376 0 = true := by decide +kernel
theorem at8376p1 : part 8376 1 = true := by decide +kernel
theorem at8376p2 : part 8376 2 = true := by decide +kernel
theorem at8376p3 : part 8376 3 = true := by decide +kernel
theorem tested8376 : Done 8376 8377 := one (join at8376p0 at8376p1 at8376p2 at8376p3)
theorem at8377p0 : part 8377 0 = true := by decide +kernel
theorem at8377p1 : part 8377 1 = true := by decide +kernel
theorem at8377p2 : part 8377 2 = true := by decide +kernel
theorem at8377p3 : part 8377 3 = true := by decide +kernel
theorem tested8377 : Done 8377 8378 := one (join at8377p0 at8377p1 at8377p2 at8377p3)
theorem at8378 : batch kept 8378 2 = true := by decide +kernel
theorem tested8378 : Done 8378 8380 := lane at8378
theorem at8380p0 : part 8380 0 = true := by decide +kernel
theorem at8380p1 : part 8380 1 = true := by decide +kernel
theorem at8380p2 : part 8380 2 = true := by decide +kernel
theorem at8380p3 : part 8380 3 = true := by decide +kernel
theorem tested8380 : Done 8380 8381 := one (join at8380p0 at8380p1 at8380p2 at8380p3)
theorem at8381 : batch kept 8381 2 = true := by decide +kernel
theorem tested8381 : Done 8381 8383 := lane at8381
theorem at8383 : job kept 8383 = true := by decide +kernel
theorem tested8383 : Done 8383 8384 := one at8383
theorem at8384 : job kept 8384 = true := by decide +kernel
theorem tested8384 : Done 8384 8385 := one at8384
theorem at8385p0 : part 8385 0 = true := by decide +kernel
theorem at8385p1 : part 8385 1 = true := by decide +kernel
theorem at8385p2 : part 8385 2 = true := by decide +kernel
theorem at8385p3 : part 8385 3 = true := by decide +kernel
theorem tested8385 : Done 8385 8386 := one (join at8385p0 at8385p1 at8385p2 at8385p3)
theorem at8386p0 : part 8386 0 = true := by decide +kernel
theorem at8386p1 : part 8386 1 = true := by decide +kernel
theorem at8386p2 : part 8386 2 = true := by decide +kernel
theorem at8386p3 : part 8386 3 = true := by decide +kernel
theorem tested8386 : Done 8386 8387 := one (join at8386p0 at8386p1 at8386p2 at8386p3)
theorem at8387 : job kept 8387 = true := by decide +kernel
theorem tested8387 : Done 8387 8388 := one at8387
theorem at8388 : job kept 8388 = true := by decide +kernel
theorem tested8388 : Done 8388 8389 := one at8388
theorem at8389 : job kept 8389 = true := by decide +kernel
theorem tested8389 : Done 8389 8390 := one at8389
theorem at8390 : batch kept 8390 2 = true := by decide +kernel
theorem tested8390 : Done 8390 8392 := lane at8390
theorem at8392p0 : part 8392 0 = true := by decide +kernel
theorem at8392p1 : part 8392 1 = true := by decide +kernel
theorem at8392p2 : part 8392 2 = true := by decide +kernel
theorem at8392p3 : part 8392 3 = true := by decide +kernel
theorem tested8392 : Done 8392 8393 := one (join at8392p0 at8392p1 at8392p2 at8392p3)
theorem at8393 : job kept 8393 = true := by decide +kernel
theorem tested8393 : Done 8393 8394 := one at8393
theorem at8394p0 : part 8394 0 = true := by decide +kernel
theorem at8394p1 : part 8394 1 = true := by decide +kernel
theorem at8394p2 : part 8394 2 = true := by decide +kernel
theorem at8394p3 : part 8394 3 = true := by decide +kernel
theorem tested8394 : Done 8394 8395 := one (join at8394p0 at8394p1 at8394p2 at8394p3)
theorem at8395 : job kept 8395 = true := by decide +kernel
theorem tested8395 : Done 8395 8396 := one at8395
theorem at8396 : batch kept 8396 2 = true := by decide +kernel
theorem tested8396 : Done 8396 8398 := lane at8396
theorem at8398 : job kept 8398 = true := by decide +kernel
theorem tested8398 : Done 8398 8399 := one at8398
theorem at8399 : job kept 8399 = true := by decide +kernel
theorem tested8399 : Done 8399 8400 := one at8399
theorem at8400 : job kept 8400 = true := by decide +kernel
theorem tested8400 : Done 8400 8401 := one at8400
theorem at8401p0 : part 8401 0 = true := by decide +kernel
theorem at8401p1 : part 8401 1 = true := by decide +kernel
theorem at8401p2 : part 8401 2 = true := by decide +kernel
theorem at8401p3 : part 8401 3 = true := by decide +kernel
theorem tested8401 : Done 8401 8402 := one (join at8401p0 at8401p1 at8401p2 at8401p3)
theorem at8402 : batch kept 8402 2 = true := by decide +kernel
theorem tested8402 : Done 8402 8404 := lane at8402
theorem at8404p0 : part 8404 0 = true := by decide +kernel
theorem at8404p1 : part 8404 1 = true := by decide +kernel
theorem at8404p2 : part 8404 2 = true := by decide +kernel
theorem at8404p3 : part 8404 3 = true := by decide +kernel
theorem tested8404 : Done 8404 8405 := one (join at8404p0 at8404p1 at8404p2 at8404p3)
theorem at8405 : job kept 8405 = true := by decide +kernel
theorem tested8405 : Done 8405 8406 := one at8405
theorem at8406 : job kept 8406 = true := by decide +kernel
theorem tested8406 : Done 8406 8407 := one at8406
theorem at8407 : job kept 8407 = true := by decide +kernel
theorem tested8407 : Done 8407 8408 := one at8407
theorem at8408 : job kept 8408 = true := by decide +kernel
theorem tested8408 : Done 8408 8409 := one at8408
theorem at8409p0 : part 8409 0 = true := by decide +kernel
theorem at8409p1 : part 8409 1 = true := by decide +kernel
theorem at8409p2 : part 8409 2 = true := by decide +kernel
theorem at8409p3 : part 8409 3 = true := by decide +kernel
theorem tested8409 : Done 8409 8410 := one (join at8409p0 at8409p1 at8409p2 at8409p3)
theorem at8410 : job kept 8410 = true := by decide +kernel
theorem tested8410 : Done 8410 8411 := one at8410
theorem at8411 : job kept 8411 = true := by decide +kernel
theorem tested8411 : Done 8411 8412 := one at8411
theorem at8412 : job kept 8412 = true := by decide +kernel
theorem tested8412 : Done 8412 8413 := one at8412
theorem at8413 : job kept 8413 = true := by decide +kernel
theorem tested8413 : Done 8413 8414 := one at8413
theorem at8414 : job kept 8414 = true := by decide +kernel
theorem tested8414 : Done 8414 8415 := one at8414
theorem at8415 : job kept 8415 = true := by decide +kernel
theorem tested8415 : Done 8415 8416 := one at8415
theorem at8416p0 : part 8416 0 = true := by decide +kernel
theorem at8416p1 : part 8416 1 = true := by decide +kernel
theorem at8416p2 : part 8416 2 = true := by decide +kernel
theorem at8416p3 : part 8416 3 = true := by decide +kernel
theorem tested8416 : Done 8416 8417 := one (join at8416p0 at8416p1 at8416p2 at8416p3)
theorem at8417 : batch kept 8417 2 = true := by decide +kernel
theorem tested8417 : Done 8417 8419 := lane at8417
theorem at8419 : job kept 8419 = true := by decide +kernel
theorem tested8419 : Done 8419 8420 := one at8419
theorem at8420 : job kept 8420 = true := by decide +kernel
theorem tested8420 : Done 8420 8421 := one at8420
theorem at8421 : job kept 8421 = true := by decide +kernel
theorem tested8421 : Done 8421 8422 := one at8421
theorem at8422 : job kept 8422 = true := by decide +kernel
theorem tested8422 : Done 8422 8423 := one at8422
theorem at8423 : job kept 8423 = true := by decide +kernel
theorem tested8423 : Done 8423 8424 := one at8423
theorem at8424 : job kept 8424 = true := by decide +kernel
theorem tested8424 : Done 8424 8425 := one at8424
theorem at8425p0 : part 8425 0 = true := by decide +kernel
theorem at8425p1 : part 8425 1 = true := by decide +kernel
theorem at8425p2 : part 8425 2 = true := by decide +kernel
theorem at8425p3 : part 8425 3 = true := by decide +kernel
theorem tested8425 : Done 8425 8426 := one (join at8425p0 at8425p1 at8425p2 at8425p3)
theorem at8426 : batch kept 8426 2 = true := by decide +kernel
theorem tested8426 : Done 8426 8428 := lane at8426
theorem at8428 : job kept 8428 = true := by decide +kernel
theorem tested8428 : Done 8428 8429 := one at8428
theorem at8429 : job kept 8429 = true := by decide +kernel
theorem tested8429 : Done 8429 8430 := one at8429
theorem at8430 : job kept 8430 = true := by decide +kernel
theorem tested8430 : Done 8430 8431 := one at8430
theorem at8431 : job kept 8431 = true := by decide +kernel
theorem tested8431 : Done 8431 8432 := one at8431
theorem at8432 : job kept 8432 = true := by decide +kernel
theorem tested8432 : Done 8432 8433 := one at8432
theorem at8433 : job kept 8433 = true := by decide +kernel
theorem tested8433 : Done 8433 8434 := one at8433
theorem at8434p0 : part 8434 0 = true := by decide +kernel
theorem at8434p1 : part 8434 1 = true := by decide +kernel
theorem at8434p2 : part 8434 2 = true := by decide +kernel
theorem at8434p3 : part 8434 3 = true := by decide +kernel
theorem tested8434 : Done 8434 8435 := one (join at8434p0 at8434p1 at8434p2 at8434p3)
theorem at8435 : job kept 8435 = true := by decide +kernel
theorem tested8435 : Done 8435 8436 := one at8435
theorem at8436p0 : part 8436 0 = true := by decide +kernel
theorem at8436p1 : part 8436 1 = true := by decide +kernel
theorem at8436p2 : part 8436 2 = true := by decide +kernel
theorem at8436p3 : part 8436 3 = true := by decide +kernel
theorem tested8436 : Done 8436 8437 := one (join at8436p0 at8436p1 at8436p2 at8436p3)
theorem at8437 : job kept 8437 = true := by decide +kernel
theorem tested8437 : Done 8437 8438 := one at8437
theorem at8438 : batch kept 8438 2 = true := by decide +kernel
theorem tested8438 : Done 8438 8440 := lane at8438
theorem at8440p0 : part 8440 0 = true := by decide +kernel
theorem at8440p1 : part 8440 1 = true := by decide +kernel
theorem at8440p2 : part 8440 2 = true := by decide +kernel
theorem at8440p3 : part 8440 3 = true := by decide +kernel
theorem tested8440 : Done 8440 8441 := one (join at8440p0 at8440p1 at8440p2 at8440p3)
theorem at8441 : job kept 8441 = true := by decide +kernel
theorem tested8441 : Done 8441 8442 := one at8441
theorem at8442 : job kept 8442 = true := by decide +kernel
theorem tested8442 : Done 8442 8443 := one at8442
theorem at8443 : job kept 8443 = true := by decide +kernel
theorem tested8443 : Done 8443 8444 := one at8443
theorem at8444 : job kept 8444 = true := by decide +kernel
theorem tested8444 : Done 8444 8445 := one at8444
theorem at8445 : job kept 8445 = true := by decide +kernel
theorem tested8445 : Done 8445 8446 := one at8445
theorem at8446p0 : part 8446 0 = true := by decide +kernel
theorem at8446p1 : part 8446 1 = true := by decide +kernel
theorem at8446p2 : part 8446 2 = true := by decide +kernel
theorem at8446p3 : part 8446 3 = true := by decide +kernel
theorem tested8446 : Done 8446 8447 := one (join at8446p0 at8446p1 at8446p2 at8446p3)
theorem at8447 : job kept 8447 = true := by decide +kernel
theorem tested8447 : Done 8447 8448 := one at8447
theorem at8448 : job kept 8448 = true := by decide +kernel
theorem tested8448 : Done 8448 8449 := one at8448
theorem at8449p0 : part 8449 0 = true := by decide +kernel
theorem at8449p1 : part 8449 1 = true := by decide +kernel
theorem at8449p2 : part 8449 2 = true := by decide +kernel
theorem at8449p3 : part 8449 3 = true := by decide +kernel
theorem tested8449 : Done 8449 8450 := one (join at8449p0 at8449p1 at8449p2 at8449p3)
theorem at8450 : job kept 8450 = true := by decide +kernel
theorem tested8450 : Done 8450 8451 := one at8450
theorem at8451 : job kept 8451 = true := by decide +kernel
theorem tested8451 : Done 8451 8452 := one at8451
theorem at8452 : job kept 8452 = true := by decide +kernel
theorem tested8452 : Done 8452 8453 := one at8452
theorem at8453 : job kept 8453 = true := by decide +kernel
theorem tested8453 : Done 8453 8454 := one at8453
theorem at8454 : job kept 8454 = true := by decide +kernel
theorem tested8454 : Done 8454 8455 := one at8454
theorem at8455 : job kept 8455 = true := by decide +kernel
theorem tested8455 : Done 8455 8456 := one at8455
theorem at8456 : job kept 8456 = true := by decide +kernel
theorem tested8456 : Done 8456 8457 := one at8456
theorem at8457p0 : part 8457 0 = true := by decide +kernel
theorem at8457p1 : part 8457 1 = true := by decide +kernel
theorem at8457p2 : part 8457 2 = true := by decide +kernel
theorem at8457p3 : part 8457 3 = true := by decide +kernel
theorem tested8457 : Done 8457 8458 := one (join at8457p0 at8457p1 at8457p2 at8457p3)
theorem at8458 : job kept 8458 = true := by decide +kernel
theorem tested8458 : Done 8458 8459 := one at8458
theorem at8459 : job kept 8459 = true := by decide +kernel
theorem tested8459 : Done 8459 8460 := one at8459
theorem at8460 : job kept 8460 = true := by decide +kernel
theorem tested8460 : Done 8460 8461 := one at8460
theorem at8461 : job kept 8461 = true := by decide +kernel
theorem tested8461 : Done 8461 8462 := one at8461
theorem at8462 : batch kept 8462 2 = true := by decide +kernel
theorem tested8462 : Done 8462 8464 := lane at8462
theorem at8464p0 : part 8464 0 = true := by decide +kernel
theorem at8464p1 : part 8464 1 = true := by decide +kernel
theorem at8464p2 : part 8464 2 = true := by decide +kernel
theorem at8464p3 : part 8464 3 = true := by decide +kernel
theorem tested8464 : Done 8464 8465 := one (join at8464p0 at8464p1 at8464p2 at8464p3)
theorem at8465 : job kept 8465 = true := by decide +kernel
theorem tested8465 : Done 8465 8466 := one at8465
theorem at8466 : job kept 8466 = true := by decide +kernel
theorem tested8466 : Done 8466 8467 := one at8466
theorem at8467 : batch kept 8467 2 = true := by decide +kernel
theorem tested8467 : Done 8467 8469 := lane at8467
theorem at8469 : job kept 8469 = true := by decide +kernel
theorem tested8469 : Done 8469 8470 := one at8469
theorem at8470 : job kept 8470 = true := by decide +kernel
theorem tested8470 : Done 8470 8471 := one at8470
theorem at8471 : job kept 8471 = true := by decide +kernel
theorem tested8471 : Done 8471 8472 := one at8471
theorem at8472 : job kept 8472 = true := by decide +kernel
theorem tested8472 : Done 8472 8473 := one at8472
theorem at8473p0 : part 8473 0 = true := by decide +kernel
theorem at8473p1 : part 8473 1 = true := by decide +kernel
theorem at8473p2 : part 8473 2 = true := by decide +kernel
theorem at8473p3 : part 8473 3 = true := by decide +kernel
theorem tested8473 : Done 8473 8474 := one (join at8473p0 at8473p1 at8473p2 at8473p3)
theorem at8474 : batch kept 8474 2 = true := by decide +kernel
theorem tested8474 : Done 8474 8476 := lane at8474
theorem at8476p0 : part 8476 0 = true := by decide +kernel
theorem at8476p1 : part 8476 1 = true := by decide +kernel
theorem at8476p2 : part 8476 2 = true := by decide +kernel
theorem at8476p3 : part 8476 3 = true := by decide +kernel
theorem tested8476 : Done 8476 8477 := one (join at8476p0 at8476p1 at8476p2 at8476p3)
theorem at8477 : job kept 8477 = true := by decide +kernel
theorem tested8477 : Done 8477 8478 := one at8477
theorem at8478 : job kept 8478 = true := by decide +kernel
theorem tested8478 : Done 8478 8479 := one at8478
theorem at8479 : job kept 8479 = true := by decide +kernel
theorem tested8479 : Done 8479 8480 := one at8479
theorem at8480 : job kept 8480 = true := by decide +kernel
theorem tested8480 : Done 8480 8481 := one at8480
theorem at8481p0 : part 8481 0 = true := by decide +kernel
theorem at8481p1 : part 8481 1 = true := by decide +kernel
theorem at8481p2 : part 8481 2 = true := by decide +kernel
theorem at8481p3 : part 8481 3 = true := by decide +kernel
theorem tested8481 : Done 8481 8482 := one (join at8481p0 at8481p1 at8481p2 at8481p3)
theorem at8482 : job kept 8482 = true := by decide +kernel
theorem tested8482 : Done 8482 8483 := one at8482
theorem at8483 : job kept 8483 = true := by decide +kernel
theorem tested8483 : Done 8483 8484 := one at8483
theorem at8484p0 : part 8484 0 = true := by decide +kernel
theorem at8484p1 : part 8484 1 = true := by decide +kernel
theorem at8484p2 : part 8484 2 = true := by decide +kernel
theorem at8484p3 : part 8484 3 = true := by decide +kernel
theorem tested8484 : Done 8484 8485 := one (join at8484p0 at8484p1 at8484p2 at8484p3)
theorem at8485 : job kept 8485 = true := by decide +kernel
theorem tested8485 : Done 8485 8486 := one at8485
theorem at8486 : batch kept 8486 2 = true := by decide +kernel
theorem tested8486 : Done 8486 8488 := lane at8486
theorem at8488 : job kept 8488 = true := by decide +kernel
theorem tested8488 : Done 8488 8489 := one at8488
theorem at8489 : job kept 8489 = true := by decide +kernel
theorem tested8489 : Done 8489 8490 := one at8489
theorem at8490 : job kept 8490 = true := by decide +kernel
theorem tested8490 : Done 8490 8491 := one at8490
theorem at8491 : job kept 8491 = true := by decide +kernel
theorem tested8491 : Done 8491 8492 := one at8491
theorem at8492 : job kept 8492 = true := by decide +kernel
theorem tested8492 : Done 8492 8493 := one at8492
theorem at8493 : job kept 8493 = true := by decide +kernel
theorem tested8493 : Done 8493 8494 := one at8493
theorem at8494p0 : part 8494 0 = true := by decide +kernel
theorem at8494p1 : part 8494 1 = true := by decide +kernel
theorem at8494p2 : part 8494 2 = true := by decide +kernel
theorem at8494p3 : part 8494 3 = true := by decide +kernel
theorem tested8494 : Done 8494 8495 := one (join at8494p0 at8494p1 at8494p2 at8494p3)
theorem at8495 : job kept 8495 = true := by decide +kernel
theorem tested8495 : Done 8495 8496 := one at8495
theorem at8496 : job kept 8496 = true := by decide +kernel
theorem tested8496 : Done 8496 8497 := one at8496
theorem at8497p0 : part 8497 0 = true := by decide +kernel
theorem at8497p1 : part 8497 1 = true := by decide +kernel
theorem at8497p2 : part 8497 2 = true := by decide +kernel
theorem at8497p3 : part 8497 3 = true := by decide +kernel
theorem tested8497 : Done 8497 8498 := one (join at8497p0 at8497p1 at8497p2 at8497p3)
theorem at8498 : job kept 8498 = true := by decide +kernel
theorem tested8498 : Done 8498 8499 := one at8498
theorem at8499 : job kept 8499 = true := by decide +kernel
theorem tested8499 : Done 8499 8500 := one at8499
theorem at8500p0 : part 8500 0 = true := by decide +kernel
theorem at8500p1 : part 8500 1 = true := by decide +kernel
theorem at8500p2 : part 8500 2 = true := by decide +kernel
theorem at8500p3 : part 8500 3 = true := by decide +kernel
theorem tested8500 : Done 8500 8501 := one (join at8500p0 at8500p1 at8500p2 at8500p3)
theorem at8501 : batch kept 8501 2 = true := by decide +kernel
theorem tested8501 : Done 8501 8503 := lane at8501
theorem at8503 : job kept 8503 = true := by decide +kernel
theorem tested8503 : Done 8503 8504 := one at8503
theorem at8504 : job kept 8504 = true := by decide +kernel
theorem tested8504 : Done 8504 8505 := one at8504
theorem at8505 : job kept 8505 = true := by decide +kernel
theorem tested8505 : Done 8505 8506 := one at8505
theorem at8506p0 : part 8506 0 = true := by decide +kernel
theorem at8506p1 : part 8506 1 = true := by decide +kernel
theorem at8506p2 : part 8506 2 = true := by decide +kernel
theorem at8506p3 : part 8506 3 = true := by decide +kernel
theorem tested8506 : Done 8506 8507 := one (join at8506p0 at8506p1 at8506p2 at8506p3)
theorem at8507 : job kept 8507 = true := by decide +kernel
theorem tested8507 : Done 8507 8508 := one at8507
theorem at8508 : job kept 8508 = true := by decide +kernel
theorem tested8508 : Done 8508 8509 := one at8508
theorem at8509 : job kept 8509 = true := by decide +kernel
theorem tested8509 : Done 8509 8510 := one at8509
theorem at8510 : job kept 8510 = true := by decide +kernel
theorem tested8510 : Done 8510 8511 := one at8510
theorem at8511 : job kept 8511 = true := by decide +kernel
theorem tested8511 : Done 8511 8512 := one at8511
theorem at8512 : job kept 8512 = true := by decide +kernel
theorem tested8512 : Done 8512 8513 := one at8512
theorem at8513 : job kept 8513 = true := by decide +kernel
theorem tested8513 : Done 8513 8514 := one at8513
theorem at8514 : job kept 8514 = true := by decide +kernel
theorem tested8514 : Done 8514 8515 := one at8514
theorem at8515 : job kept 8515 = true := by decide +kernel
theorem tested8515 : Done 8515 8516 := one at8515
theorem at8516 : batch kept 8516 2 = true := by decide +kernel
theorem tested8516 : Done 8516 8518 := lane at8516
theorem at8518 : job kept 8518 = true := by decide +kernel
theorem tested8518 : Done 8518 8519 := one at8518
theorem at8519 : job kept 8519 = true := by decide +kernel
theorem tested8519 : Done 8519 8520 := one at8519
theorem at8520p0 : part 8520 0 = true := by decide +kernel
theorem at8520p1 : part 8520 1 = true := by decide +kernel
theorem at8520p2 : part 8520 2 = true := by decide +kernel
theorem at8520p3 : part 8520 3 = true := by decide +kernel
theorem tested8520 : Done 8520 8521 := one (join at8520p0 at8520p1 at8520p2 at8520p3)
theorem at8521p0 : part 8521 0 = true := by decide +kernel
theorem at8521p1 : part 8521 1 = true := by decide +kernel
theorem at8521p2 : part 8521 2 = true := by decide +kernel
theorem at8521p3 : part 8521 3 = true := by decide +kernel
theorem tested8521 : Done 8521 8522 := one (join at8521p0 at8521p1 at8521p2 at8521p3)
theorem at8522 : batch kept 8522 2 = true := by decide +kernel
theorem tested8522 : Done 8522 8524 := lane at8522
theorem at8524p0 : part 8524 0 = true := by decide +kernel
theorem at8524p1 : part 8524 1 = true := by decide +kernel
theorem at8524p2 : part 8524 2 = true := by decide +kernel
theorem at8524p3 : part 8524 3 = true := by decide +kernel
theorem tested8524 : Done 8524 8525 := one (join at8524p0 at8524p1 at8524p2 at8524p3)

theorem page8345 : Done 8345 8525 :=
  (pair (pair (pair (pair (pair (pair (pair tested8345 tested8346) (pair tested8347 (pair tested8349 tested8350))) (pair (pair tested8351 tested8352) (pair tested8353 (pair tested8354 tested8356)))) (pair (pair (pair tested8357 tested8359) (pair tested8360 (pair tested8361 tested8362))) (pair (pair tested8363 tested8364) (pair tested8365 (pair tested8366 tested8367))))) (pair (pair (pair (pair tested8368 tested8369) (pair tested8370 (pair tested8371 tested8372))) (pair (pair tested8374 tested8375) (pair tested8376 (pair tested8377 tested8378)))) (pair (pair (pair tested8380 tested8381) (pair tested8383 (pair tested8384 tested8385))) (pair (pair tested8386 tested8387) (pair tested8388 (pair tested8389 tested8390)))))) (pair (pair (pair (pair (pair tested8392 tested8393) (pair tested8394 (pair tested8395 tested8396))) (pair (pair tested8398 tested8399) (pair tested8400 (pair tested8401 tested8402)))) (pair (pair (pair tested8404 tested8405) (pair tested8406 (pair tested8407 tested8408))) (pair (pair tested8409 tested8410) (pair tested8411 (pair tested8412 tested8413))))) (pair (pair (pair (pair tested8414 tested8415) (pair tested8416 (pair tested8417 tested8419))) (pair (pair tested8420 tested8421) (pair tested8422 (pair tested8423 tested8424)))) (pair (pair (pair tested8425 tested8426) (pair tested8428 (pair tested8429 tested8430))) (pair (pair tested8431 tested8432) (pair tested8433 (pair tested8434 tested8435))))))) (pair (pair (pair (pair (pair (pair tested8436 tested8437) (pair tested8438 (pair tested8440 tested8441))) (pair (pair tested8442 tested8443) (pair tested8444 (pair tested8445 tested8446)))) (pair (pair (pair tested8447 tested8448) (pair tested8449 (pair tested8450 tested8451))) (pair (pair tested8452 tested8453) (pair tested8454 (pair tested8455 tested8456))))) (pair (pair (pair (pair tested8457 tested8458) (pair tested8459 (pair tested8460 tested8461))) (pair (pair tested8462 tested8464) (pair tested8465 (pair tested8466 tested8467)))) (pair (pair (pair tested8469 tested8470) (pair tested8471 (pair tested8472 tested8473))) (pair (pair tested8474 tested8476) (pair tested8477 (pair tested8478 tested8479)))))) (pair (pair (pair (pair (pair tested8480 tested8481) (pair tested8482 (pair tested8483 tested8484))) (pair (pair tested8485 tested8486) (pair tested8488 (pair tested8489 tested8490)))) (pair (pair (pair tested8491 tested8492) (pair tested8493 (pair tested8494 tested8495))) (pair (pair tested8496 tested8497) (pair tested8498 (pair tested8499 tested8500))))) (pair (pair (pair (pair tested8501 tested8503) (pair tested8504 (pair tested8505 tested8506))) (pair (pair tested8507 tested8508) (pair tested8509 (pair tested8510 tested8511)))) (pair (pair (pair tested8512 tested8513) (pair tested8514 (pair tested8515 tested8516))) (pair (pair tested8518 (pair tested8519 tested8520)) (pair tested8521 (pair tested8522 tested8524))))))))

end A366724.Junco
#print axioms A366724.Junco.page8345
