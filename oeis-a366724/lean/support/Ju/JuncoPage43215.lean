import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at43215 : job kept 43215 = true := by decide +kernel
theorem tested43215 : Done 43215 43216 := one at43215
theorem at43216p0 : part 43216 0 = true := by decide +kernel
theorem at43216p1 : part 43216 1 = true := by decide +kernel
theorem at43216p2 : part 43216 2 = true := by decide +kernel
theorem at43216p3 : part 43216 3 = true := by decide +kernel
theorem tested43216 : Done 43216 43217 := one (join at43216p0 at43216p1 at43216p2 at43216p3)
theorem at43217 : job kept 43217 = true := by decide +kernel
theorem tested43217 : Done 43217 43218 := one at43217
theorem at43218 : job kept 43218 = true := by decide +kernel
theorem tested43218 : Done 43218 43219 := one at43218
theorem at43219 : job kept 43219 = true := by decide +kernel
theorem tested43219 : Done 43219 43220 := one at43219
theorem at43220 : job kept 43220 = true := by decide +kernel
theorem tested43220 : Done 43220 43221 := one at43220
theorem at43221 : job kept 43221 = true := by decide +kernel
theorem tested43221 : Done 43221 43222 := one at43221
theorem at43222 : job kept 43222 = true := by decide +kernel
theorem tested43222 : Done 43222 43223 := one at43222
theorem at43223 : job kept 43223 = true := by decide +kernel
theorem tested43223 : Done 43223 43224 := one at43223
theorem at43224p0 : part 43224 0 = true := by decide +kernel
theorem at43224p1 : part 43224 1 = true := by decide +kernel
theorem at43224p2 : part 43224 2 = true := by decide +kernel
theorem at43224p3 : part 43224 3 = true := by decide +kernel
theorem tested43224 : Done 43224 43225 := one (join at43224p0 at43224p1 at43224p2 at43224p3)
theorem at43225p0 : part 43225 0 = true := by decide +kernel
theorem at43225p1 : part 43225 1 = true := by decide +kernel
theorem at43225p2 : part 43225 2 = true := by decide +kernel
theorem at43225p3 : part 43225 3 = true := by decide +kernel
theorem tested43225 : Done 43225 43226 := one (join at43225p0 at43225p1 at43225p2 at43225p3)
theorem at43226 : batch kept 43226 2 = true := by decide +kernel
theorem tested43226 : Done 43226 43228 := lane at43226
theorem at43228 : job kept 43228 = true := by decide +kernel
theorem tested43228 : Done 43228 43229 := one at43228
theorem at43229 : batch kept 43229 2 = true := by decide +kernel
theorem tested43229 : Done 43229 43231 := lane at43229
theorem at43231 : job kept 43231 = true := by decide +kernel
theorem tested43231 : Done 43231 43232 := one at43231
theorem at43232 : job kept 43232 = true := by decide +kernel
theorem tested43232 : Done 43232 43233 := one at43232
theorem at43233p0 : part 43233 0 = true := by decide +kernel
theorem at43233p1 : part 43233 1 = true := by decide +kernel
theorem at43233p2 : part 43233 2 = true := by decide +kernel
theorem at43233p3 : part 43233 3 = true := by decide +kernel
theorem tested43233 : Done 43233 43234 := one (join at43233p0 at43233p1 at43233p2 at43233p3)
theorem at43234p0 : part 43234 0 = true := by decide +kernel
theorem at43234p1 : part 43234 1 = true := by decide +kernel
theorem at43234p2 : part 43234 2 = true := by decide +kernel
theorem at43234p3 : part 43234 3 = true := by decide +kernel
theorem tested43234 : Done 43234 43235 := one (join at43234p0 at43234p1 at43234p2 at43234p3)
theorem at43235 : job kept 43235 = true := by decide +kernel
theorem tested43235 : Done 43235 43236 := one at43235
theorem at43236 : job kept 43236 = true := by decide +kernel
theorem tested43236 : Done 43236 43237 := one at43236
theorem at43237 : batch kept 43237 2 = true := by decide +kernel
theorem tested43237 : Done 43237 43239 := lane at43237
theorem at43239 : job kept 43239 = true := by decide +kernel
theorem tested43239 : Done 43239 43240 := one at43239
theorem at43240p0 : part 43240 0 = true := by decide +kernel
theorem at43240p1 : part 43240 1 = true := by decide +kernel
theorem at43240p2 : part 43240 2 = true := by decide +kernel
theorem at43240p3 : part 43240 3 = true := by decide +kernel
theorem tested43240 : Done 43240 43241 := one (join at43240p0 at43240p1 at43240p2 at43240p3)
theorem at43241 : job kept 43241 = true := by decide +kernel
theorem tested43241 : Done 43241 43242 := one at43241
theorem at43242 : job kept 43242 = true := by decide +kernel
theorem tested43242 : Done 43242 43243 := one at43242
theorem at43243 : job kept 43243 = true := by decide +kernel
theorem tested43243 : Done 43243 43244 := one at43243
theorem at43244 : job kept 43244 = true := by decide +kernel
theorem tested43244 : Done 43244 43245 := one at43244
theorem at43245 : job kept 43245 = true := by decide +kernel
theorem tested43245 : Done 43245 43246 := one at43245
theorem at43246 : job kept 43246 = true := by decide +kernel
theorem tested43246 : Done 43246 43247 := one at43246
theorem at43247 : job kept 43247 = true := by decide +kernel
theorem tested43247 : Done 43247 43248 := one at43247
theorem at43248 : job kept 43248 = true := by decide +kernel
theorem tested43248 : Done 43248 43249 := one at43248
theorem at43249p0 : part 43249 0 = true := by decide +kernel
theorem at43249p1 : part 43249 1 = true := by decide +kernel
theorem at43249p2 : part 43249 2 = true := by decide +kernel
theorem at43249p3 : part 43249 3 = true := by decide +kernel
theorem tested43249 : Done 43249 43250 := one (join at43249p0 at43249p1 at43249p2 at43249p3)
theorem at43250 : batch kept 43250 2 = true := by decide +kernel
theorem tested43250 : Done 43250 43252 := lane at43250
theorem at43252p0 : part 43252 0 = true := by decide +kernel
theorem at43252p1 : part 43252 1 = true := by decide +kernel
theorem at43252p2 : part 43252 2 = true := by decide +kernel
theorem at43252p3 : part 43252 3 = true := by decide +kernel
theorem tested43252 : Done 43252 43253 := one (join at43252p0 at43252p1 at43252p2 at43252p3)
theorem at43253 : job kept 43253 = true := by decide +kernel
theorem tested43253 : Done 43253 43254 := one at43253
theorem at43254 : job kept 43254 = true := by decide +kernel
theorem tested43254 : Done 43254 43255 := one at43254
theorem at43255 : job kept 43255 = true := by decide +kernel
theorem tested43255 : Done 43255 43256 := one at43255
theorem at43256 : job kept 43256 = true := by decide +kernel
theorem tested43256 : Done 43256 43257 := one at43256
theorem at43257 : job kept 43257 = true := by decide +kernel
theorem tested43257 : Done 43257 43258 := one at43257
theorem at43258 : job kept 43258 = true := by decide +kernel
theorem tested43258 : Done 43258 43259 := one at43258
theorem at43259 : job kept 43259 = true := by decide +kernel
theorem tested43259 : Done 43259 43260 := one at43259
theorem at43260 : job kept 43260 = true := by decide +kernel
theorem tested43260 : Done 43260 43261 := one at43260
theorem at43261 : job kept 43261 = true := by decide +kernel
theorem tested43261 : Done 43261 43262 := one at43261
theorem at43262 : batch kept 43262 2 = true := by decide +kernel
theorem tested43262 : Done 43262 43264 := lane at43262
theorem at43264p0 : part 43264 0 = true := by decide +kernel
theorem at43264p1 : part 43264 1 = true := by decide +kernel
theorem at43264p2 : part 43264 2 = true := by decide +kernel
theorem at43264p3 : part 43264 3 = true := by decide +kernel
theorem tested43264 : Done 43264 43265 := one (join at43264p0 at43264p1 at43264p2 at43264p3)
theorem at43265 : job kept 43265 = true := by decide +kernel
theorem tested43265 : Done 43265 43266 := one at43265
theorem at43266 : job kept 43266 = true := by decide +kernel
theorem tested43266 : Done 43266 43267 := one at43266
theorem at43267 : job kept 43267 = true := by decide +kernel
theorem tested43267 : Done 43267 43268 := one at43267
theorem at43268 : job kept 43268 = true := by decide +kernel
theorem tested43268 : Done 43268 43269 := one at43268
theorem at43269 : job kept 43269 = true := by decide +kernel
theorem tested43269 : Done 43269 43270 := one at43269
theorem at43270 : job kept 43270 = true := by decide +kernel
theorem tested43270 : Done 43270 43271 := one at43270
theorem at43271 : batch kept 43271 2 = true := by decide +kernel
theorem tested43271 : Done 43271 43273 := lane at43271
theorem at43273p0 : part 43273 0 = true := by decide +kernel
theorem at43273p1 : part 43273 1 = true := by decide +kernel
theorem at43273p2 : part 43273 2 = true := by decide +kernel
theorem at43273p3 : part 43273 3 = true := by decide +kernel
theorem tested43273 : Done 43273 43274 := one (join at43273p0 at43273p1 at43273p2 at43273p3)
theorem at43274 : batch kept 43274 2 = true := by decide +kernel
theorem tested43274 : Done 43274 43276 := lane at43274
theorem at43276p0 : part 43276 0 = true := by decide +kernel
theorem at43276p1 : part 43276 1 = true := by decide +kernel
theorem at43276p2 : part 43276 2 = true := by decide +kernel
theorem at43276p3 : part 43276 3 = true := by decide +kernel
theorem tested43276 : Done 43276 43277 := one (join at43276p0 at43276p1 at43276p2 at43276p3)
theorem at43277 : batch kept 43277 2 = true := by decide +kernel
theorem tested43277 : Done 43277 43279 := lane at43277
theorem at43279 : job kept 43279 = true := by decide +kernel
theorem tested43279 : Done 43279 43280 := one at43279
theorem at43280 : job kept 43280 = true := by decide +kernel
theorem tested43280 : Done 43280 43281 := one at43280
theorem at43281p0 : part 43281 0 = true := by decide +kernel
theorem at43281p1 : part 43281 1 = true := by decide +kernel
theorem at43281p2 : part 43281 2 = true := by decide +kernel
theorem at43281p3 : part 43281 3 = true := by decide +kernel
theorem tested43281 : Done 43281 43282 := one (join at43281p0 at43281p1 at43281p2 at43281p3)
theorem at43282 : job kept 43282 = true := by decide +kernel
theorem tested43282 : Done 43282 43283 := one at43282
theorem at43283 : job kept 43283 = true := by decide +kernel
theorem tested43283 : Done 43283 43284 := one at43283
theorem at43284 : job kept 43284 = true := by decide +kernel
theorem tested43284 : Done 43284 43285 := one at43284
theorem at43285 : job kept 43285 = true := by decide +kernel
theorem tested43285 : Done 43285 43286 := one at43285
theorem at43286 : batch kept 43286 2 = true := by decide +kernel
theorem tested43286 : Done 43286 43288 := lane at43286
theorem at43288 : job kept 43288 = true := by decide +kernel
theorem tested43288 : Done 43288 43289 := one at43288
theorem at43289 : job kept 43289 = true := by decide +kernel
theorem tested43289 : Done 43289 43290 := one at43289
theorem at43290 : job kept 43290 = true := by decide +kernel
theorem tested43290 : Done 43290 43291 := one at43290
theorem at43291 : job kept 43291 = true := by decide +kernel
theorem tested43291 : Done 43291 43292 := one at43291
theorem at43292 : batch kept 43292 2 = true := by decide +kernel
theorem tested43292 : Done 43292 43294 := lane at43292
theorem at43294p0 : part 43294 0 = true := by decide +kernel
theorem at43294p1 : part 43294 1 = true := by decide +kernel
theorem at43294p2 : part 43294 2 = true := by decide +kernel
theorem at43294p3 : part 43294 3 = true := by decide +kernel
theorem tested43294 : Done 43294 43295 := one (join at43294p0 at43294p1 at43294p2 at43294p3)
theorem at43295 : job kept 43295 = true := by decide +kernel
theorem tested43295 : Done 43295 43296 := one at43295
theorem at43296p0 : part 43296 0 = true := by decide +kernel
theorem at43296p1 : part 43296 1 = true := by decide +kernel
theorem at43296p2 : part 43296 2 = true := by decide +kernel
theorem at43296p3 : part 43296 3 = true := by decide +kernel
theorem tested43296 : Done 43296 43297 := one (join at43296p0 at43296p1 at43296p2 at43296p3)
theorem at43297p0 : part 43297 0 = true := by decide +kernel
theorem at43297p1 : part 43297 1 = true := by decide +kernel
theorem at43297p2 : part 43297 2 = true := by decide +kernel
theorem at43297p3 : part 43297 3 = true := by decide +kernel
theorem tested43297 : Done 43297 43298 := one (join at43297p0 at43297p1 at43297p2 at43297p3)
theorem at43298 : batch kept 43298 2 = true := by decide +kernel
theorem tested43298 : Done 43298 43300 := lane at43298
theorem at43300p0 : part 43300 0 = true := by decide +kernel
theorem at43300p1 : part 43300 1 = true := by decide +kernel
theorem at43300p2 : part 43300 2 = true := by decide +kernel
theorem at43300p3 : part 43300 3 = true := by decide +kernel
theorem tested43300 : Done 43300 43301 := one (join at43300p0 at43300p1 at43300p2 at43300p3)
theorem at43301 : batch kept 43301 2 = true := by decide +kernel
theorem tested43301 : Done 43301 43303 := lane at43301
theorem at43303 : job kept 43303 = true := by decide +kernel
theorem tested43303 : Done 43303 43304 := one at43303
theorem at43304 : job kept 43304 = true := by decide +kernel
theorem tested43304 : Done 43304 43305 := one at43304
theorem at43305p0 : part 43305 0 = true := by decide +kernel
theorem at43305p1 : part 43305 1 = true := by decide +kernel
theorem at43305p2 : part 43305 2 = true := by decide +kernel
theorem at43305p3 : part 43305 3 = true := by decide +kernel
theorem tested43305 : Done 43305 43306 := one (join at43305p0 at43305p1 at43305p2 at43305p3)
theorem at43306 : job kept 43306 = true := by decide +kernel
theorem tested43306 : Done 43306 43307 := one at43306
theorem at43307 : job kept 43307 = true := by decide +kernel
theorem tested43307 : Done 43307 43308 := one at43307
theorem at43308 : job kept 43308 = true := by decide +kernel
theorem tested43308 : Done 43308 43309 := one at43308
theorem at43309 : job kept 43309 = true := by decide +kernel
theorem tested43309 : Done 43309 43310 := one at43309
theorem at43310 : job kept 43310 = true := by decide +kernel
theorem tested43310 : Done 43310 43311 := one at43310
theorem at43311 : job kept 43311 = true := by decide +kernel
theorem tested43311 : Done 43311 43312 := one at43311
theorem at43312 : job kept 43312 = true := by decide +kernel
theorem tested43312 : Done 43312 43313 := one at43312
theorem at43313 : job kept 43313 = true := by decide +kernel
theorem tested43313 : Done 43313 43314 := one at43313
theorem at43314 : job kept 43314 = true := by decide +kernel
theorem tested43314 : Done 43314 43315 := one at43314
theorem at43315 : job kept 43315 = true := by decide +kernel
theorem tested43315 : Done 43315 43316 := one at43315
theorem at43316 : job kept 43316 = true := by decide +kernel
theorem tested43316 : Done 43316 43317 := one at43316
theorem at43317 : job kept 43317 = true := by decide +kernel
theorem tested43317 : Done 43317 43318 := one at43317
theorem at43318 : job kept 43318 = true := by decide +kernel
theorem tested43318 : Done 43318 43319 := one at43318
theorem at43319 : job kept 43319 = true := by decide +kernel
theorem tested43319 : Done 43319 43320 := one at43319
theorem at43320 : job kept 43320 = true := by decide +kernel
theorem tested43320 : Done 43320 43321 := one at43320
theorem at43321p0 : part 43321 0 = true := by decide +kernel
theorem at43321p1 : part 43321 1 = true := by decide +kernel
theorem at43321p2 : part 43321 2 = true := by decide +kernel
theorem at43321p3 : part 43321 3 = true := by decide +kernel
theorem tested43321 : Done 43321 43322 := one (join at43321p0 at43321p1 at43321p2 at43321p3)
theorem at43322 : batch kept 43322 2 = true := by decide +kernel
theorem tested43322 : Done 43322 43324 := lane at43322
theorem at43324p0 : part 43324 0 = true := by decide +kernel
theorem at43324p1 : part 43324 1 = true := by decide +kernel
theorem at43324p2 : part 43324 2 = true := by decide +kernel
theorem at43324p3 : part 43324 3 = true := by decide +kernel
theorem tested43324 : Done 43324 43325 := one (join at43324p0 at43324p1 at43324p2 at43324p3)
theorem at43325 : job kept 43325 = true := by decide +kernel
theorem tested43325 : Done 43325 43326 := one at43325
theorem at43326 : job kept 43326 = true := by decide +kernel
theorem tested43326 : Done 43326 43327 := one at43326
theorem at43327 : batch kept 43327 2 = true := by decide +kernel
theorem tested43327 : Done 43327 43329 := lane at43327
theorem at43329p0 : part 43329 0 = true := by decide +kernel
theorem at43329p1 : part 43329 1 = true := by decide +kernel
theorem at43329p2 : part 43329 2 = true := by decide +kernel
theorem at43329p3 : part 43329 3 = true := by decide +kernel
theorem tested43329 : Done 43329 43330 := one (join at43329p0 at43329p1 at43329p2 at43329p3)
theorem at43330 : job kept 43330 = true := by decide +kernel
theorem tested43330 : Done 43330 43331 := one at43330
theorem at43331 : job kept 43331 = true := by decide +kernel
theorem tested43331 : Done 43331 43332 := one at43331
theorem at43332 : job kept 43332 = true := by decide +kernel
theorem tested43332 : Done 43332 43333 := one at43332
theorem at43333 : batch kept 43333 2 = true := by decide +kernel
theorem tested43333 : Done 43333 43335 := lane at43333
theorem at43335 : job kept 43335 = true := by decide +kernel
theorem tested43335 : Done 43335 43336 := one at43335
theorem at43336p0 : part 43336 0 = true := by decide +kernel
theorem at43336p1 : part 43336 1 = true := by decide +kernel
theorem at43336p2 : part 43336 2 = true := by decide +kernel
theorem at43336p3 : part 43336 3 = true := by decide +kernel
theorem tested43336 : Done 43336 43337 := one (join at43336p0 at43336p1 at43336p2 at43336p3)
theorem at43337 : job kept 43337 = true := by decide +kernel
theorem tested43337 : Done 43337 43338 := one at43337
theorem at43338 : job kept 43338 = true := by decide +kernel
theorem tested43338 : Done 43338 43339 := one at43338
theorem at43339 : job kept 43339 = true := by decide +kernel
theorem tested43339 : Done 43339 43340 := one at43339
theorem at43340 : job kept 43340 = true := by decide +kernel
theorem tested43340 : Done 43340 43341 := one at43340
theorem at43341 : job kept 43341 = true := by decide +kernel
theorem tested43341 : Done 43341 43342 := one at43341
theorem at43342 : job kept 43342 = true := by decide +kernel
theorem tested43342 : Done 43342 43343 := one at43342
theorem at43343 : job kept 43343 = true := by decide +kernel
theorem tested43343 : Done 43343 43344 := one at43343
theorem at43344 : job kept 43344 = true := by decide +kernel
theorem tested43344 : Done 43344 43345 := one at43344
theorem at43345p0 : part 43345 0 = true := by decide +kernel
theorem at43345p1 : part 43345 1 = true := by decide +kernel
theorem at43345p2 : part 43345 2 = true := by decide +kernel
theorem at43345p3 : part 43345 3 = true := by decide +kernel
theorem tested43345 : Done 43345 43346 := one (join at43345p0 at43345p1 at43345p2 at43345p3)
theorem at43346 : batch kept 43346 2 = true := by decide +kernel
theorem tested43346 : Done 43346 43348 := lane at43346
theorem at43348 : job kept 43348 = true := by decide +kernel
theorem tested43348 : Done 43348 43349 := one at43348
theorem at43349 : job kept 43349 = true := by decide +kernel
theorem tested43349 : Done 43349 43350 := one at43349
theorem at43350 : job kept 43350 = true := by decide +kernel
theorem tested43350 : Done 43350 43351 := one at43350
theorem at43351 : job kept 43351 = true := by decide +kernel
theorem tested43351 : Done 43351 43352 := one at43351
theorem at43352 : job kept 43352 = true := by decide +kernel
theorem tested43352 : Done 43352 43353 := one at43352
theorem at43353 : job kept 43353 = true := by decide +kernel
theorem tested43353 : Done 43353 43354 := one at43353
theorem at43354 : job kept 43354 = true := by decide +kernel
theorem tested43354 : Done 43354 43355 := one at43354
theorem at43355 : job kept 43355 = true := by decide +kernel
theorem tested43355 : Done 43355 43356 := one at43355
theorem at43356 : job kept 43356 = true := by decide +kernel
theorem tested43356 : Done 43356 43357 := one at43356
theorem at43357 : job kept 43357 = true := by decide +kernel
theorem tested43357 : Done 43357 43358 := one at43357
theorem at43358 : job kept 43358 = true := by decide +kernel
theorem tested43358 : Done 43358 43359 := one at43358
theorem at43359 : job kept 43359 = true := by decide +kernel
theorem tested43359 : Done 43359 43360 := one at43359
theorem at43360p0 : part 43360 0 = true := by decide +kernel
theorem at43360p1 : part 43360 1 = true := by decide +kernel
theorem at43360p2 : part 43360 2 = true := by decide +kernel
theorem at43360p3 : part 43360 3 = true := by decide +kernel
theorem tested43360 : Done 43360 43361 := one (join at43360p0 at43360p1 at43360p2 at43360p3)
theorem at43361 : job kept 43361 = true := by decide +kernel
theorem tested43361 : Done 43361 43362 := one at43361
theorem at43362 : job kept 43362 = true := by decide +kernel
theorem tested43362 : Done 43362 43363 := one at43362
theorem at43363 : job kept 43363 = true := by decide +kernel
theorem tested43363 : Done 43363 43364 := one at43363
theorem at43364 : job kept 43364 = true := by decide +kernel
theorem tested43364 : Done 43364 43365 := one at43364
theorem at43365 : job kept 43365 = true := by decide +kernel
theorem tested43365 : Done 43365 43366 := one at43365
theorem at43366p0 : part 43366 0 = true := by decide +kernel
theorem at43366p1 : part 43366 1 = true := by decide +kernel
theorem at43366p2 : part 43366 2 = true := by decide +kernel
theorem at43366p3 : part 43366 3 = true := by decide +kernel
theorem tested43366 : Done 43366 43367 := one (join at43366p0 at43366p1 at43366p2 at43366p3)
theorem at43367 : job kept 43367 = true := by decide +kernel
theorem tested43367 : Done 43367 43368 := one at43367
theorem at43368 : job kept 43368 = true := by decide +kernel
theorem tested43368 : Done 43368 43369 := one at43368
theorem at43369p0 : part 43369 0 = true := by decide +kernel
theorem at43369p1 : part 43369 1 = true := by decide +kernel
theorem at43369p2 : part 43369 2 = true := by decide +kernel
theorem at43369p3 : part 43369 3 = true := by decide +kernel
theorem tested43369 : Done 43369 43370 := one (join at43369p0 at43369p1 at43369p2 at43369p3)
theorem at43370 : job kept 43370 = true := by decide +kernel
theorem tested43370 : Done 43370 43371 := one at43370
theorem at43371 : job kept 43371 = true := by decide +kernel
theorem tested43371 : Done 43371 43372 := one at43371
theorem at43372 : job kept 43372 = true := by decide +kernel
theorem tested43372 : Done 43372 43373 := one at43372
theorem at43373 : job kept 43373 = true := by decide +kernel
theorem tested43373 : Done 43373 43374 := one at43373
theorem at43374 : job kept 43374 = true := by decide +kernel
theorem tested43374 : Done 43374 43375 := one at43374
theorem at43375 : job kept 43375 = true := by decide +kernel
theorem tested43375 : Done 43375 43376 := one at43375
theorem at43376 : job kept 43376 = true := by decide +kernel
theorem tested43376 : Done 43376 43377 := one at43376
theorem at43377 : job kept 43377 = true := by decide +kernel
theorem tested43377 : Done 43377 43378 := one at43377
theorem at43378 : job kept 43378 = true := by decide +kernel
theorem tested43378 : Done 43378 43379 := one at43378
theorem at43379 : job kept 43379 = true := by decide +kernel
theorem tested43379 : Done 43379 43380 := one at43379
theorem at43380p0 : part 43380 0 = true := by decide +kernel
theorem at43380p1 : part 43380 1 = true := by decide +kernel
theorem at43380p2 : part 43380 2 = true := by decide +kernel
theorem at43380p3 : part 43380 3 = true := by decide +kernel
theorem tested43380 : Done 43380 43381 := one (join at43380p0 at43380p1 at43380p2 at43380p3)
theorem at43381 : job kept 43381 = true := by decide +kernel
theorem tested43381 : Done 43381 43382 := one at43381
theorem at43382 : batch kept 43382 2 = true := by decide +kernel
theorem tested43382 : Done 43382 43384 := lane at43382
theorem at43384p0 : part 43384 0 = true := by decide +kernel
theorem at43384p1 : part 43384 1 = true := by decide +kernel
theorem at43384p2 : part 43384 2 = true := by decide +kernel
theorem at43384p3 : part 43384 3 = true := by decide +kernel
theorem tested43384 : Done 43384 43385 := one (join at43384p0 at43384p1 at43384p2 at43384p3)
theorem at43385 : job kept 43385 = true := by decide +kernel
theorem tested43385 : Done 43385 43386 := one at43385
theorem at43386 : job kept 43386 = true := by decide +kernel
theorem tested43386 : Done 43386 43387 := one at43386
theorem at43387 : job kept 43387 = true := by decide +kernel
theorem tested43387 : Done 43387 43388 := one at43387
theorem at43388 : batch kept 43388 2 = true := by decide +kernel
theorem tested43388 : Done 43388 43390 := lane at43388
theorem at43390 : job kept 43390 = true := by decide +kernel
theorem tested43390 : Done 43390 43391 := one at43390
theorem at43391 : job kept 43391 = true := by decide +kernel
theorem tested43391 : Done 43391 43392 := one at43391
theorem at43392 : job kept 43392 = true := by decide +kernel
theorem tested43392 : Done 43392 43393 := one at43392
theorem at43393p0 : part 43393 0 = true := by decide +kernel
theorem at43393p1 : part 43393 1 = true := by decide +kernel
theorem at43393p2 : part 43393 2 = true := by decide +kernel
theorem at43393p3 : part 43393 3 = true := by decide +kernel
theorem tested43393 : Done 43393 43394 := one (join at43393p0 at43393p1 at43393p2 at43393p3)
theorem at43394 : job kept 43394 = true := by decide +kernel
theorem tested43394 : Done 43394 43395 := one at43394
theorem at43395 : job kept 43395 = true := by decide +kernel
theorem tested43395 : Done 43395 43396 := one at43395
theorem at43396p0 : part 43396 0 = true := by decide +kernel
theorem at43396p1 : part 43396 1 = true := by decide +kernel
theorem at43396p2 : part 43396 2 = true := by decide +kernel
theorem at43396p3 : part 43396 3 = true := by decide +kernel
theorem tested43396 : Done 43396 43397 := one (join at43396p0 at43396p1 at43396p2 at43396p3)
theorem at43397 : batch kept 43397 2 = true := by decide +kernel
theorem tested43397 : Done 43397 43399 := lane at43397
theorem at43399 : job kept 43399 = true := by decide +kernel
theorem tested43399 : Done 43399 43400 := one at43399
theorem at43400 : job kept 43400 = true := by decide +kernel
theorem tested43400 : Done 43400 43401 := one at43400
theorem at43401p0 : part 43401 0 = true := by decide +kernel
theorem at43401p1 : part 43401 1 = true := by decide +kernel
theorem at43401p2 : part 43401 2 = true := by decide +kernel
theorem at43401p3 : part 43401 3 = true := by decide +kernel
theorem tested43401 : Done 43401 43402 := one (join at43401p0 at43401p1 at43401p2 at43401p3)
theorem at43402 : job kept 43402 = true := by decide +kernel
theorem tested43402 : Done 43402 43403 := one at43402
theorem at43403 : job kept 43403 = true := by decide +kernel
theorem tested43403 : Done 43403 43404 := one at43403
theorem at43404 : job kept 43404 = true := by decide +kernel
theorem tested43404 : Done 43404 43405 := one at43404
theorem at43405 : job kept 43405 = true := by decide +kernel
theorem tested43405 : Done 43405 43406 := one at43405
theorem at43406 : batch kept 43406 2 = true := by decide +kernel
theorem tested43406 : Done 43406 43408 := lane at43406
theorem at43408p0 : part 43408 0 = true := by decide +kernel
theorem at43408p1 : part 43408 1 = true := by decide +kernel
theorem at43408p2 : part 43408 2 = true := by decide +kernel
theorem at43408p3 : part 43408 3 = true := by decide +kernel
theorem tested43408 : Done 43408 43409 := one (join at43408p0 at43408p1 at43408p2 at43408p3)
theorem at43409 : job kept 43409 = true := by decide +kernel
theorem tested43409 : Done 43409 43410 := one at43409
theorem at43410 : job kept 43410 = true := by decide +kernel
theorem tested43410 : Done 43410 43411 := one at43410
theorem at43411 : job kept 43411 = true := by decide +kernel
theorem tested43411 : Done 43411 43412 := one at43411
theorem at43412 : batch kept 43412 2 = true := by decide +kernel
theorem tested43412 : Done 43412 43414 := lane at43412
theorem at43414 : job kept 43414 = true := by decide +kernel
theorem tested43414 : Done 43414 43415 := one at43414
theorem at43415 : job kept 43415 = true := by decide +kernel
theorem tested43415 : Done 43415 43416 := one at43415
theorem at43416p0 : part 43416 0 = true := by decide +kernel
theorem at43416p1 : part 43416 1 = true := by decide +kernel
theorem at43416p2 : part 43416 2 = true := by decide +kernel
theorem at43416p3 : part 43416 3 = true := by decide +kernel
theorem tested43416 : Done 43416 43417 := one (join at43416p0 at43416p1 at43416p2 at43416p3)
theorem at43417p0 : part 43417 0 = true := by decide +kernel
theorem at43417p1 : part 43417 1 = true := by decide +kernel
theorem at43417p2 : part 43417 2 = true := by decide +kernel
theorem at43417p3 : part 43417 3 = true := by decide +kernel
theorem tested43417 : Done 43417 43418 := one (join at43417p0 at43417p1 at43417p2 at43417p3)
theorem at43418 : batch kept 43418 2 = true := by decide +kernel
theorem tested43418 : Done 43418 43420 := lane at43418
theorem at43420p0 : part 43420 0 = true := by decide +kernel
theorem at43420p1 : part 43420 1 = true := by decide +kernel
theorem at43420p2 : part 43420 2 = true := by decide +kernel
theorem at43420p3 : part 43420 3 = true := by decide +kernel
theorem tested43420 : Done 43420 43421 := one (join at43420p0 at43420p1 at43420p2 at43420p3)

theorem page43215 : Done 43215 43421 :=
  (pair (pair (pair (pair (pair (pair (pair tested43215 tested43216) (pair tested43217 (pair tested43218 tested43219))) (pair (pair tested43220 (pair tested43221 tested43222)) (pair tested43223 (pair tested43224 tested43225)))) (pair (pair (pair tested43226 (pair tested43228 tested43229)) (pair tested43231 (pair tested43232 tested43233))) (pair (pair tested43234 (pair tested43235 tested43236)) (pair tested43237 (pair tested43239 tested43240))))) (pair (pair (pair (pair tested43241 tested43242) (pair tested43243 (pair tested43244 tested43245))) (pair (pair tested43246 (pair tested43247 tested43248)) (pair tested43249 (pair tested43250 tested43252)))) (pair (pair (pair tested43253 (pair tested43254 tested43255)) (pair tested43256 (pair tested43257 tested43258))) (pair (pair tested43259 (pair tested43260 tested43261)) (pair tested43262 (pair tested43264 tested43265)))))) (pair (pair (pair (pair (pair tested43266 tested43267) (pair tested43268 (pair tested43269 tested43270))) (pair (pair tested43271 (pair tested43273 tested43274)) (pair tested43276 (pair tested43277 tested43279)))) (pair (pair (pair tested43280 (pair tested43281 tested43282)) (pair tested43283 (pair tested43284 tested43285))) (pair (pair tested43286 (pair tested43288 tested43289)) (pair tested43290 (pair tested43291 tested43292))))) (pair (pair (pair (pair tested43294 tested43295) (pair tested43296 (pair tested43297 tested43298))) (pair (pair tested43300 (pair tested43301 tested43303)) (pair tested43304 (pair tested43305 tested43306)))) (pair (pair (pair tested43307 (pair tested43308 tested43309)) (pair tested43310 (pair tested43311 tested43312))) (pair (pair tested43313 (pair tested43314 tested43315)) (pair tested43316 (pair tested43317 tested43318))))))) (pair (pair (pair (pair (pair (pair tested43319 tested43320) (pair tested43321 (pair tested43322 tested43324))) (pair (pair tested43325 (pair tested43326 tested43327)) (pair tested43329 (pair tested43330 tested43331)))) (pair (pair (pair tested43332 (pair tested43333 tested43335)) (pair tested43336 (pair tested43337 tested43338))) (pair (pair tested43339 (pair tested43340 tested43341)) (pair tested43342 (pair tested43343 tested43344))))) (pair (pair (pair (pair tested43345 tested43346) (pair tested43348 (pair tested43349 tested43350))) (pair (pair tested43351 (pair tested43352 tested43353)) (pair tested43354 (pair tested43355 tested43356)))) (pair (pair (pair tested43357 (pair tested43358 tested43359)) (pair tested43360 (pair tested43361 tested43362))) (pair (pair tested43363 (pair tested43364 tested43365)) (pair tested43366 (pair tested43367 tested43368)))))) (pair (pair (pair (pair (pair tested43369 tested43370) (pair tested43371 (pair tested43372 tested43373))) (pair (pair tested43374 (pair tested43375 tested43376)) (pair tested43377 (pair tested43378 tested43379)))) (pair (pair (pair tested43380 (pair tested43381 tested43382)) (pair tested43384 (pair tested43385 tested43386))) (pair (pair tested43387 (pair tested43388 tested43390)) (pair tested43391 (pair tested43392 tested43393))))) (pair (pair (pair (pair tested43394 tested43395) (pair tested43396 (pair tested43397 tested43399))) (pair (pair tested43400 (pair tested43401 tested43402)) (pair tested43403 (pair tested43404 tested43405)))) (pair (pair (pair tested43406 (pair tested43408 tested43409)) (pair tested43410 (pair tested43411 tested43412))) (pair (pair tested43414 (pair tested43415 tested43416)) (pair tested43417 (pair tested43418 tested43420))))))))

end A366724.Junco
#print axioms A366724.Junco.page43215
