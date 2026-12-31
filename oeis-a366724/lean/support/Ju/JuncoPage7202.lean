import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at7202 : batch kept 7202 2 = true := by decide +kernel
theorem tested7202 : Done 7202 7204 := lane at7202
theorem at7204p0 : part 7204 0 = true := by decide +kernel
theorem at7204p1 : part 7204 1 = true := by decide +kernel
theorem at7204p2 : part 7204 2 = true := by decide +kernel
theorem at7204p3 : part 7204 3 = true := by decide +kernel
theorem tested7204 : Done 7204 7205 := one (join at7204p0 at7204p1 at7204p2 at7204p3)
theorem at7205 : job kept 7205 = true := by decide +kernel
theorem tested7205 : Done 7205 7206 := one at7205
theorem at7206 : job kept 7206 = true := by decide +kernel
theorem tested7206 : Done 7206 7207 := one at7206
theorem at7207 : batch kept 7207 2 = true := by decide +kernel
theorem tested7207 : Done 7207 7209 := lane at7207
theorem at7209p0 : part 7209 0 = true := by decide +kernel
theorem at7209p1 : part 7209 1 = true := by decide +kernel
theorem at7209p2 : part 7209 2 = true := by decide +kernel
theorem at7209p3 : part 7209 3 = true := by decide +kernel
theorem tested7209 : Done 7209 7210 := one (join at7209p0 at7209p1 at7209p2 at7209p3)
theorem at7210 : job kept 7210 = true := by decide +kernel
theorem tested7210 : Done 7210 7211 := one at7210
theorem at7211 : job kept 7211 = true := by decide +kernel
theorem tested7211 : Done 7211 7212 := one at7211
theorem at7212 : job kept 7212 = true := by decide +kernel
theorem tested7212 : Done 7212 7213 := one at7212
theorem at7213 : batch kept 7213 2 = true := by decide +kernel
theorem tested7213 : Done 7213 7215 := lane at7213
theorem at7215 : job kept 7215 = true := by decide +kernel
theorem tested7215 : Done 7215 7216 := one at7215
theorem at7216p0 : part 7216 0 = true := by decide +kernel
theorem at7216p1 : part 7216 1 = true := by decide +kernel
theorem at7216p2 : part 7216 2 = true := by decide +kernel
theorem at7216p3 : part 7216 3 = true := by decide +kernel
theorem tested7216 : Done 7216 7217 := one (join at7216p0 at7216p1 at7216p2 at7216p3)
theorem at7217 : job kept 7217 = true := by decide +kernel
theorem tested7217 : Done 7217 7218 := one at7217
theorem at7218 : job kept 7218 = true := by decide +kernel
theorem tested7218 : Done 7218 7219 := one at7218
theorem at7219 : job kept 7219 = true := by decide +kernel
theorem tested7219 : Done 7219 7220 := one at7219
theorem at7220 : batch kept 7220 2 = true := by decide +kernel
theorem tested7220 : Done 7220 7222 := lane at7220
theorem at7222 : job kept 7222 = true := by decide +kernel
theorem tested7222 : Done 7222 7223 := one at7222
theorem at7223 : job kept 7223 = true := by decide +kernel
theorem tested7223 : Done 7223 7224 := one at7223
theorem at7224p0 : part 7224 0 = true := by decide +kernel
theorem at7224p1 : part 7224 1 = true := by decide +kernel
theorem at7224p2 : part 7224 2 = true := by decide +kernel
theorem at7224p3 : part 7224 3 = true := by decide +kernel
theorem tested7224 : Done 7224 7225 := one (join at7224p0 at7224p1 at7224p2 at7224p3)
theorem at7225p0 : part 7225 0 = true := by decide +kernel
theorem at7225p1 : part 7225 1 = true := by decide +kernel
theorem at7225p2 : part 7225 2 = true := by decide +kernel
theorem at7225p3 : part 7225 3 = true := by decide +kernel
theorem tested7225 : Done 7225 7226 := one (join at7225p0 at7225p1 at7225p2 at7225p3)
theorem at7226 : batch kept 7226 2 = true := by decide +kernel
theorem tested7226 : Done 7226 7228 := lane at7226
theorem at7228 : job kept 7228 = true := by decide +kernel
theorem tested7228 : Done 7228 7229 := one at7228
theorem at7229 : job kept 7229 = true := by decide +kernel
theorem tested7229 : Done 7229 7230 := one at7229
theorem at7230 : job kept 7230 = true := by decide +kernel
theorem tested7230 : Done 7230 7231 := one at7230
theorem at7231 : job kept 7231 = true := by decide +kernel
theorem tested7231 : Done 7231 7232 := one at7231
theorem at7232 : job kept 7232 = true := by decide +kernel
theorem tested7232 : Done 7232 7233 := one at7232
theorem at7233p0 : part 7233 0 = true := by decide +kernel
theorem at7233p1 : part 7233 1 = true := by decide +kernel
theorem at7233p2 : part 7233 2 = true := by decide +kernel
theorem at7233p3 : part 7233 3 = true := by decide +kernel
theorem tested7233 : Done 7233 7234 := one (join at7233p0 at7233p1 at7233p2 at7233p3)
theorem at7234p0 : part 7234 0 = true := by decide +kernel
theorem at7234p1 : part 7234 1 = true := by decide +kernel
theorem at7234p2 : part 7234 2 = true := by decide +kernel
theorem at7234p3 : part 7234 3 = true := by decide +kernel
theorem tested7234 : Done 7234 7235 := one (join at7234p0 at7234p1 at7234p2 at7234p3)
theorem at7235 : job kept 7235 = true := by decide +kernel
theorem tested7235 : Done 7235 7236 := one at7235
theorem at7236 : job kept 7236 = true := by decide +kernel
theorem tested7236 : Done 7236 7237 := one at7236
theorem at7237 : job kept 7237 = true := by decide +kernel
theorem tested7237 : Done 7237 7238 := one at7237
theorem at7238 : job kept 7238 = true := by decide +kernel
theorem tested7238 : Done 7238 7239 := one at7238
theorem at7239 : job kept 7239 = true := by decide +kernel
theorem tested7239 : Done 7239 7240 := one at7239
theorem at7240p0 : part 7240 0 = true := by decide +kernel
theorem at7240p1 : part 7240 1 = true := by decide +kernel
theorem at7240p2 : part 7240 2 = true := by decide +kernel
theorem at7240p3 : part 7240 3 = true := by decide +kernel
theorem tested7240 : Done 7240 7241 := one (join at7240p0 at7240p1 at7240p2 at7240p3)
theorem at7241 : job kept 7241 = true := by decide +kernel
theorem tested7241 : Done 7241 7242 := one at7241
theorem at7242 : job kept 7242 = true := by decide +kernel
theorem tested7242 : Done 7242 7243 := one at7242
theorem at7243 : job kept 7243 = true := by decide +kernel
theorem tested7243 : Done 7243 7244 := one at7243
theorem at7244 : job kept 7244 = true := by decide +kernel
theorem tested7244 : Done 7244 7245 := one at7244
theorem at7245 : job kept 7245 = true := by decide +kernel
theorem tested7245 : Done 7245 7246 := one at7245
theorem at7246p0 : part 7246 0 = true := by decide +kernel
theorem at7246p1 : part 7246 1 = true := by decide +kernel
theorem at7246p2 : part 7246 2 = true := by decide +kernel
theorem at7246p3 : part 7246 3 = true := by decide +kernel
theorem tested7246 : Done 7246 7247 := one (join at7246p0 at7246p1 at7246p2 at7246p3)
theorem at7247 : batch kept 7247 2 = true := by decide +kernel
theorem tested7247 : Done 7247 7249 := lane at7247
theorem at7249p0 : part 7249 0 = true := by decide +kernel
theorem at7249p1 : part 7249 1 = true := by decide +kernel
theorem at7249p2 : part 7249 2 = true := by decide +kernel
theorem at7249p3 : part 7249 3 = true := by decide +kernel
theorem tested7249 : Done 7249 7250 := one (join at7249p0 at7249p1 at7249p2 at7249p3)
theorem at7250 : job kept 7250 = true := by decide +kernel
theorem tested7250 : Done 7250 7251 := one at7250
theorem at7251 : job kept 7251 = true := by decide +kernel
theorem tested7251 : Done 7251 7252 := one at7251
theorem at7252 : job kept 7252 = true := by decide +kernel
theorem tested7252 : Done 7252 7253 := one at7252
theorem at7253 : job kept 7253 = true := by decide +kernel
theorem tested7253 : Done 7253 7254 := one at7253
theorem at7254 : job kept 7254 = true := by decide +kernel
theorem tested7254 : Done 7254 7255 := one at7254
theorem at7255 : job kept 7255 = true := by decide +kernel
theorem tested7255 : Done 7255 7256 := one at7255
theorem at7256 : job kept 7256 = true := by decide +kernel
theorem tested7256 : Done 7256 7257 := one at7256
theorem at7257 : job kept 7257 = true := by decide +kernel
theorem tested7257 : Done 7257 7258 := one at7257
theorem at7258 : job kept 7258 = true := by decide +kernel
theorem tested7258 : Done 7258 7259 := one at7258
theorem at7259 : job kept 7259 = true := by decide +kernel
theorem tested7259 : Done 7259 7260 := one at7259
theorem at7260p0 : part 7260 0 = true := by decide +kernel
theorem at7260p1 : part 7260 1 = true := by decide +kernel
theorem at7260p2 : part 7260 2 = true := by decide +kernel
theorem at7260p3 : part 7260 3 = true := by decide +kernel
theorem tested7260 : Done 7260 7261 := one (join at7260p0 at7260p1 at7260p2 at7260p3)
theorem at7261 : job kept 7261 = true := by decide +kernel
theorem tested7261 : Done 7261 7262 := one at7261
theorem at7262 : batch kept 7262 2 = true := by decide +kernel
theorem tested7262 : Done 7262 7264 := lane at7262
theorem at7264p0 : part 7264 0 = true := by decide +kernel
theorem at7264p1 : part 7264 1 = true := by decide +kernel
theorem at7264p2 : part 7264 2 = true := by decide +kernel
theorem at7264p3 : part 7264 3 = true := by decide +kernel
theorem tested7264 : Done 7264 7265 := one (join at7264p0 at7264p1 at7264p2 at7264p3)
theorem at7265 : job kept 7265 = true := by decide +kernel
theorem tested7265 : Done 7265 7266 := one at7265
theorem at7266 : job kept 7266 = true := by decide +kernel
theorem tested7266 : Done 7266 7267 := one at7266
theorem at7267 : job kept 7267 = true := by decide +kernel
theorem tested7267 : Done 7267 7268 := one at7267
theorem at7268 : job kept 7268 = true := by decide +kernel
theorem tested7268 : Done 7268 7269 := one at7268
theorem at7269 : job kept 7269 = true := by decide +kernel
theorem tested7269 : Done 7269 7270 := one at7269
theorem at7270 : job kept 7270 = true := by decide +kernel
theorem tested7270 : Done 7270 7271 := one at7270
theorem at7271 : job kept 7271 = true := by decide +kernel
theorem tested7271 : Done 7271 7272 := one at7271
theorem at7272 : job kept 7272 = true := by decide +kernel
theorem tested7272 : Done 7272 7273 := one at7272
theorem at7273p0 : part 7273 0 = true := by decide +kernel
theorem at7273p1 : part 7273 1 = true := by decide +kernel
theorem at7273p2 : part 7273 2 = true := by decide +kernel
theorem at7273p3 : part 7273 3 = true := by decide +kernel
theorem tested7273 : Done 7273 7274 := one (join at7273p0 at7273p1 at7273p2 at7273p3)
theorem at7274 : job kept 7274 = true := by decide +kernel
theorem tested7274 : Done 7274 7275 := one at7274
theorem at7275 : job kept 7275 = true := by decide +kernel
theorem tested7275 : Done 7275 7276 := one at7275
theorem at7276p0 : part 7276 0 = true := by decide +kernel
theorem at7276p1 : part 7276 1 = true := by decide +kernel
theorem at7276p2 : part 7276 2 = true := by decide +kernel
theorem at7276p3 : part 7276 3 = true := by decide +kernel
theorem tested7276 : Done 7276 7277 := one (join at7276p0 at7276p1 at7276p2 at7276p3)
theorem at7277 : batch kept 7277 2 = true := by decide +kernel
theorem tested7277 : Done 7277 7279 := lane at7277
theorem at7279 : job kept 7279 = true := by decide +kernel
theorem tested7279 : Done 7279 7280 := one at7279
theorem at7280 : job kept 7280 = true := by decide +kernel
theorem tested7280 : Done 7280 7281 := one at7280
theorem at7281p0 : part 7281 0 = true := by decide +kernel
theorem at7281p1 : part 7281 1 = true := by decide +kernel
theorem at7281p2 : part 7281 2 = true := by decide +kernel
theorem at7281p3 : part 7281 3 = true := by decide +kernel
theorem tested7281 : Done 7281 7282 := one (join at7281p0 at7281p1 at7281p2 at7281p3)
theorem at7282 : job kept 7282 = true := by decide +kernel
theorem tested7282 : Done 7282 7283 := one at7282
theorem at7283 : job kept 7283 = true := by decide +kernel
theorem tested7283 : Done 7283 7284 := one at7283
theorem at7284 : job kept 7284 = true := by decide +kernel
theorem tested7284 : Done 7284 7285 := one at7284
theorem at7285 : job kept 7285 = true := by decide +kernel
theorem tested7285 : Done 7285 7286 := one at7285
theorem at7286 : batch kept 7286 2 = true := by decide +kernel
theorem tested7286 : Done 7286 7288 := lane at7286
theorem at7288p0 : part 7288 0 = true := by decide +kernel
theorem at7288p1 : part 7288 1 = true := by decide +kernel
theorem at7288p2 : part 7288 2 = true := by decide +kernel
theorem at7288p3 : part 7288 3 = true := by decide +kernel
theorem tested7288 : Done 7288 7289 := one (join at7288p0 at7288p1 at7288p2 at7288p3)
theorem at7289 : job kept 7289 = true := by decide +kernel
theorem tested7289 : Done 7289 7290 := one at7289
theorem at7290 : job kept 7290 = true := by decide +kernel
theorem tested7290 : Done 7290 7291 := one at7290
theorem at7291 : job kept 7291 = true := by decide +kernel
theorem tested7291 : Done 7291 7292 := one at7291
theorem at7292 : batch kept 7292 2 = true := by decide +kernel
theorem tested7292 : Done 7292 7294 := lane at7292
theorem at7294p0 : part 7294 0 = true := by decide +kernel
theorem at7294p1 : part 7294 1 = true := by decide +kernel
theorem at7294p2 : part 7294 2 = true := by decide +kernel
theorem at7294p3 : part 7294 3 = true := by decide +kernel
theorem tested7294 : Done 7294 7295 := one (join at7294p0 at7294p1 at7294p2 at7294p3)
theorem at7295 : job kept 7295 = true := by decide +kernel
theorem tested7295 : Done 7295 7296 := one at7295
theorem at7296p0 : part 7296 0 = true := by decide +kernel
theorem at7296p1 : part 7296 1 = true := by decide +kernel
theorem at7296p2 : part 7296 2 = true := by decide +kernel
theorem at7296p3 : part 7296 3 = true := by decide +kernel
theorem tested7296 : Done 7296 7297 := one (join at7296p0 at7296p1 at7296p2 at7296p3)
theorem at7297p0 : part 7297 0 = true := by decide +kernel
theorem at7297p1 : part 7297 1 = true := by decide +kernel
theorem at7297p2 : part 7297 2 = true := by decide +kernel
theorem at7297p3 : part 7297 3 = true := by decide +kernel
theorem tested7297 : Done 7297 7298 := one (join at7297p0 at7297p1 at7297p2 at7297p3)
theorem at7298 : batch kept 7298 2 = true := by decide +kernel
theorem tested7298 : Done 7298 7300 := lane at7298
theorem at7300p0 : part 7300 0 = true := by decide +kernel
theorem at7300p1 : part 7300 1 = true := by decide +kernel
theorem at7300p2 : part 7300 2 = true := by decide +kernel
theorem at7300p3 : part 7300 3 = true := by decide +kernel
theorem tested7300 : Done 7300 7301 := one (join at7300p0 at7300p1 at7300p2 at7300p3)
theorem at7301 : job kept 7301 = true := by decide +kernel
theorem tested7301 : Done 7301 7302 := one at7301
theorem at7302 : job kept 7302 = true := by decide +kernel
theorem tested7302 : Done 7302 7303 := one at7302
theorem at7303 : job kept 7303 = true := by decide +kernel
theorem tested7303 : Done 7303 7304 := one at7303
theorem at7304 : job kept 7304 = true := by decide +kernel
theorem tested7304 : Done 7304 7305 := one at7304
theorem at7305p0 : part 7305 0 = true := by decide +kernel
theorem at7305p1 : part 7305 1 = true := by decide +kernel
theorem at7305p2 : part 7305 2 = true := by decide +kernel
theorem at7305p3 : part 7305 3 = true := by decide +kernel
theorem tested7305 : Done 7305 7306 := one (join at7305p0 at7305p1 at7305p2 at7305p3)
theorem at7306p0 : part 7306 0 = true := by decide +kernel
theorem at7306p1 : part 7306 1 = true := by decide +kernel
theorem at7306p2 : part 7306 2 = true := by decide +kernel
theorem at7306p3 : part 7306 3 = true := by decide +kernel
theorem tested7306 : Done 7306 7307 := one (join at7306p0 at7306p1 at7306p2 at7306p3)
theorem at7307 : batch kept 7307 2 = true := by decide +kernel
theorem tested7307 : Done 7307 7309 := lane at7307
theorem at7309 : job kept 7309 = true := by decide +kernel
theorem tested7309 : Done 7309 7310 := one at7309
theorem at7310 : batch kept 7310 2 = true := by decide +kernel
theorem tested7310 : Done 7310 7312 := lane at7310
theorem at7312 : job kept 7312 = true := by decide +kernel
theorem tested7312 : Done 7312 7313 := one at7312
theorem at7313 : job kept 7313 = true := by decide +kernel
theorem tested7313 : Done 7313 7314 := one at7313
theorem at7314p0 : part 7314 0 = true := by decide +kernel
theorem at7314p1 : part 7314 1 = true := by decide +kernel
theorem at7314p2 : part 7314 2 = true := by decide +kernel
theorem at7314p3 : part 7314 3 = true := by decide +kernel
theorem tested7314 : Done 7314 7315 := one (join at7314p0 at7314p1 at7314p2 at7314p3)
theorem at7315 : job kept 7315 = true := by decide +kernel
theorem tested7315 : Done 7315 7316 := one at7315
theorem at7316 : job kept 7316 = true := by decide +kernel
theorem tested7316 : Done 7316 7317 := one at7316
theorem at7317 : job kept 7317 = true := by decide +kernel
theorem tested7317 : Done 7317 7318 := one at7317
theorem at7318 : job kept 7318 = true := by decide +kernel
theorem tested7318 : Done 7318 7319 := one at7318
theorem at7319 : job kept 7319 = true := by decide +kernel
theorem tested7319 : Done 7319 7320 := one at7319
theorem at7320 : job kept 7320 = true := by decide +kernel
theorem tested7320 : Done 7320 7321 := one at7320
theorem at7321p0 : part 7321 0 = true := by decide +kernel
theorem at7321p1 : part 7321 1 = true := by decide +kernel
theorem at7321p2 : part 7321 2 = true := by decide +kernel
theorem at7321p3 : part 7321 3 = true := by decide +kernel
theorem tested7321 : Done 7321 7322 := one (join at7321p0 at7321p1 at7321p2 at7321p3)
theorem at7322 : batch kept 7322 2 = true := by decide +kernel
theorem tested7322 : Done 7322 7324 := lane at7322
theorem at7324p0 : part 7324 0 = true := by decide +kernel
theorem at7324p1 : part 7324 1 = true := by decide +kernel
theorem at7324p2 : part 7324 2 = true := by decide +kernel
theorem at7324p3 : part 7324 3 = true := by decide +kernel
theorem tested7324 : Done 7324 7325 := one (join at7324p0 at7324p1 at7324p2 at7324p3)
theorem at7325 : job kept 7325 = true := by decide +kernel
theorem tested7325 : Done 7325 7326 := one at7325
theorem at7326 : job kept 7326 = true := by decide +kernel
theorem tested7326 : Done 7326 7327 := one at7326
theorem at7327 : batch kept 7327 2 = true := by decide +kernel
theorem tested7327 : Done 7327 7329 := lane at7327
theorem at7329p0 : part 7329 0 = true := by decide +kernel
theorem at7329p1 : part 7329 1 = true := by decide +kernel
theorem at7329p2 : part 7329 2 = true := by decide +kernel
theorem at7329p3 : part 7329 3 = true := by decide +kernel
theorem tested7329 : Done 7329 7330 := one (join at7329p0 at7329p1 at7329p2 at7329p3)
theorem at7330p0 : part 7330 0 = true := by decide +kernel
theorem at7330p1 : part 7330 1 = true := by decide +kernel
theorem at7330p2 : part 7330 2 = true := by decide +kernel
theorem at7330p3 : part 7330 3 = true := by decide +kernel
theorem tested7330 : Done 7330 7331 := one (join at7330p0 at7330p1 at7330p2 at7330p3)
theorem at7331 : job kept 7331 = true := by decide +kernel
theorem tested7331 : Done 7331 7332 := one at7331
theorem at7332 : job kept 7332 = true := by decide +kernel
theorem tested7332 : Done 7332 7333 := one at7332
theorem at7333 : batch kept 7333 2 = true := by decide +kernel
theorem tested7333 : Done 7333 7335 := lane at7333
theorem at7335 : job kept 7335 = true := by decide +kernel
theorem tested7335 : Done 7335 7336 := one at7335
theorem at7336p0 : part 7336 0 = true := by decide +kernel
theorem at7336p1 : part 7336 1 = true := by decide +kernel
theorem at7336p2 : part 7336 2 = true := by decide +kernel
theorem at7336p3 : part 7336 3 = true := by decide +kernel
theorem tested7336 : Done 7336 7337 := one (join at7336p0 at7336p1 at7336p2 at7336p3)
theorem at7337 : job kept 7337 = true := by decide +kernel
theorem tested7337 : Done 7337 7338 := one at7337
theorem at7338 : job kept 7338 = true := by decide +kernel
theorem tested7338 : Done 7338 7339 := one at7338
theorem at7339 : job kept 7339 = true := by decide +kernel
theorem tested7339 : Done 7339 7340 := one at7339
theorem at7340 : job kept 7340 = true := by decide +kernel
theorem tested7340 : Done 7340 7341 := one at7340
theorem at7341 : job kept 7341 = true := by decide +kernel
theorem tested7341 : Done 7341 7342 := one at7341
theorem at7342 : job kept 7342 = true := by decide +kernel
theorem tested7342 : Done 7342 7343 := one at7342
theorem at7343 : job kept 7343 = true := by decide +kernel
theorem tested7343 : Done 7343 7344 := one at7343
theorem at7344p0 : part 7344 0 = true := by decide +kernel
theorem at7344p1 : part 7344 1 = true := by decide +kernel
theorem at7344p2 : part 7344 2 = true := by decide +kernel
theorem at7344p3 : part 7344 3 = true := by decide +kernel
theorem tested7344 : Done 7344 7345 := one (join at7344p0 at7344p1 at7344p2 at7344p3)
theorem at7345p0 : part 7345 0 = true := by decide +kernel
theorem at7345p1 : part 7345 1 = true := by decide +kernel
theorem at7345p2 : part 7345 2 = true := by decide +kernel
theorem at7345p3 : part 7345 3 = true := by decide +kernel
theorem tested7345 : Done 7345 7346 := one (join at7345p0 at7345p1 at7345p2 at7345p3)
theorem at7346 : batch kept 7346 2 = true := by decide +kernel
theorem tested7346 : Done 7346 7348 := lane at7346
theorem at7348 : job kept 7348 = true := by decide +kernel
theorem tested7348 : Done 7348 7349 := one at7348
theorem at7349 : job kept 7349 = true := by decide +kernel
theorem tested7349 : Done 7349 7350 := one at7349
theorem at7350 : job kept 7350 = true := by decide +kernel
theorem tested7350 : Done 7350 7351 := one at7350
theorem at7351 : job kept 7351 = true := by decide +kernel
theorem tested7351 : Done 7351 7352 := one at7351
theorem at7352 : job kept 7352 = true := by decide +kernel
theorem tested7352 : Done 7352 7353 := one at7352
theorem at7353 : job kept 7353 = true := by decide +kernel
theorem tested7353 : Done 7353 7354 := one at7353
theorem at7354p0 : part 7354 0 = true := by decide +kernel
theorem at7354p1 : part 7354 1 = true := by decide +kernel
theorem at7354p2 : part 7354 2 = true := by decide +kernel
theorem at7354p3 : part 7354 3 = true := by decide +kernel
theorem tested7354 : Done 7354 7355 := one (join at7354p0 at7354p1 at7354p2 at7354p3)
theorem at7355 : job kept 7355 = true := by decide +kernel
theorem tested7355 : Done 7355 7356 := one at7355
theorem at7356p0 : part 7356 0 = true := by decide +kernel
theorem at7356p1 : part 7356 1 = true := by decide +kernel
theorem at7356p2 : part 7356 2 = true := by decide +kernel
theorem at7356p3 : part 7356 3 = true := by decide +kernel
theorem tested7356 : Done 7356 7357 := one (join at7356p0 at7356p1 at7356p2 at7356p3)
theorem at7357 : batch kept 7357 2 = true := by decide +kernel
theorem tested7357 : Done 7357 7359 := lane at7357
theorem at7359 : job kept 7359 = true := by decide +kernel
theorem tested7359 : Done 7359 7360 := one at7359
theorem at7360p0 : part 7360 0 = true := by decide +kernel
theorem at7360p1 : part 7360 1 = true := by decide +kernel
theorem at7360p2 : part 7360 2 = true := by decide +kernel
theorem at7360p3 : part 7360 3 = true := by decide +kernel
theorem tested7360 : Done 7360 7361 := one (join at7360p0 at7360p1 at7360p2 at7360p3)
theorem at7361 : job kept 7361 = true := by decide +kernel
theorem tested7361 : Done 7361 7362 := one at7361
theorem at7362 : job kept 7362 = true := by decide +kernel
theorem tested7362 : Done 7362 7363 := one at7362
theorem at7363 : job kept 7363 = true := by decide +kernel
theorem tested7363 : Done 7363 7364 := one at7363
theorem at7364 : job kept 7364 = true := by decide +kernel
theorem tested7364 : Done 7364 7365 := one at7364
theorem at7365 : job kept 7365 = true := by decide +kernel
theorem tested7365 : Done 7365 7366 := one at7365
theorem at7366p0 : part 7366 0 = true := by decide +kernel
theorem at7366p1 : part 7366 1 = true := by decide +kernel
theorem at7366p2 : part 7366 2 = true := by decide +kernel
theorem at7366p3 : part 7366 3 = true := by decide +kernel
theorem tested7366 : Done 7366 7367 := one (join at7366p0 at7366p1 at7366p2 at7366p3)
theorem at7367 : job kept 7367 = true := by decide +kernel
theorem tested7367 : Done 7367 7368 := one at7367
theorem at7368 : job kept 7368 = true := by decide +kernel
theorem tested7368 : Done 7368 7369 := one at7368
theorem at7369p0 : part 7369 0 = true := by decide +kernel
theorem at7369p1 : part 7369 1 = true := by decide +kernel
theorem at7369p2 : part 7369 2 = true := by decide +kernel
theorem at7369p3 : part 7369 3 = true := by decide +kernel
theorem tested7369 : Done 7369 7370 := one (join at7369p0 at7369p1 at7369p2 at7369p3)
theorem at7370 : batch kept 7370 2 = true := by decide +kernel
theorem tested7370 : Done 7370 7372 := lane at7370
theorem at7372p0 : part 7372 0 = true := by decide +kernel
theorem at7372p1 : part 7372 1 = true := by decide +kernel
theorem at7372p2 : part 7372 2 = true := by decide +kernel
theorem at7372p3 : part 7372 3 = true := by decide +kernel
theorem tested7372 : Done 7372 7373 := one (join at7372p0 at7372p1 at7372p2 at7372p3)
theorem at7373 : job kept 7373 = true := by decide +kernel
theorem tested7373 : Done 7373 7374 := one at7373
theorem at7374 : job kept 7374 = true := by decide +kernel
theorem tested7374 : Done 7374 7375 := one at7374
theorem at7375 : job kept 7375 = true := by decide +kernel
theorem tested7375 : Done 7375 7376 := one at7375
theorem at7376 : job kept 7376 = true := by decide +kernel
theorem tested7376 : Done 7376 7377 := one at7376
theorem at7377p0 : part 7377 0 = true := by decide +kernel
theorem at7377p1 : part 7377 1 = true := by decide +kernel
theorem at7377p2 : part 7377 2 = true := by decide +kernel
theorem at7377p3 : part 7377 3 = true := by decide +kernel
theorem tested7377 : Done 7377 7378 := one (join at7377p0 at7377p1 at7377p2 at7377p3)
theorem at7378 : job kept 7378 = true := by decide +kernel
theorem tested7378 : Done 7378 7379 := one at7378
theorem at7379 : job kept 7379 = true := by decide +kernel
theorem tested7379 : Done 7379 7380 := one at7379
theorem at7380p0 : part 7380 0 = true := by decide +kernel
theorem at7380p1 : part 7380 1 = true := by decide +kernel
theorem at7380p2 : part 7380 2 = true := by decide +kernel
theorem at7380p3 : part 7380 3 = true := by decide +kernel
theorem tested7380 : Done 7380 7381 := one (join at7380p0 at7380p1 at7380p2 at7380p3)
theorem at7381 : job kept 7381 = true := by decide +kernel
theorem tested7381 : Done 7381 7382 := one at7381
theorem at7382 : batch kept 7382 2 = true := by decide +kernel
theorem tested7382 : Done 7382 7384 := lane at7382
theorem at7384p0 : part 7384 0 = true := by decide +kernel
theorem at7384p1 : part 7384 1 = true := by decide +kernel
theorem at7384p2 : part 7384 2 = true := by decide +kernel
theorem at7384p3 : part 7384 3 = true := by decide +kernel
theorem tested7384 : Done 7384 7385 := one (join at7384p0 at7384p1 at7384p2 at7384p3)
theorem at7385 : job kept 7385 = true := by decide +kernel
theorem tested7385 : Done 7385 7386 := one at7385
theorem at7386p0 : part 7386 0 = true := by decide +kernel
theorem at7386p1 : part 7386 1 = true := by decide +kernel
theorem at7386p2 : part 7386 2 = true := by decide +kernel
theorem at7386p3 : part 7386 3 = true := by decide +kernel
theorem tested7386 : Done 7386 7387 := one (join at7386p0 at7386p1 at7386p2 at7386p3)
theorem at7387 : job kept 7387 = true := by decide +kernel
theorem tested7387 : Done 7387 7388 := one at7387
theorem at7388 : batch kept 7388 2 = true := by decide +kernel
theorem tested7388 : Done 7388 7390 := lane at7388
theorem at7390 : job kept 7390 = true := by decide +kernel
theorem tested7390 : Done 7390 7391 := one at7390
theorem at7391 : job kept 7391 = true := by decide +kernel
theorem tested7391 : Done 7391 7392 := one at7391
theorem at7392 : job kept 7392 = true := by decide +kernel
theorem tested7392 : Done 7392 7393 := one at7392
theorem at7393p0 : part 7393 0 = true := by decide +kernel
theorem at7393p1 : part 7393 1 = true := by decide +kernel
theorem at7393p2 : part 7393 2 = true := by decide +kernel
theorem at7393p3 : part 7393 3 = true := by decide +kernel
theorem tested7393 : Done 7393 7394 := one (join at7393p0 at7393p1 at7393p2 at7393p3)
theorem at7394 : job kept 7394 = true := by decide +kernel
theorem tested7394 : Done 7394 7395 := one at7394
theorem at7395 : job kept 7395 = true := by decide +kernel
theorem tested7395 : Done 7395 7396 := one at7395
theorem at7396p0 : part 7396 0 = true := by decide +kernel
theorem at7396p1 : part 7396 1 = true := by decide +kernel
theorem at7396p2 : part 7396 2 = true := by decide +kernel
theorem at7396p3 : part 7396 3 = true := by decide +kernel
theorem tested7396 : Done 7396 7397 := one (join at7396p0 at7396p1 at7396p2 at7396p3)

theorem page7202 : Done 7202 7397 :=
  (pair (pair (pair (pair (pair (pair (pair tested7202 tested7204) (pair tested7205 (pair tested7206 tested7207))) (pair (pair tested7209 tested7210) (pair tested7211 (pair tested7212 tested7213)))) (pair (pair (pair tested7215 tested7216) (pair tested7217 (pair tested7218 tested7219))) (pair (pair tested7220 (pair tested7222 tested7223)) (pair tested7224 (pair tested7225 tested7226))))) (pair (pair (pair (pair tested7228 tested7229) (pair tested7230 (pair tested7231 tested7232))) (pair (pair tested7233 (pair tested7234 tested7235)) (pair tested7236 (pair tested7237 tested7238)))) (pair (pair (pair tested7239 tested7240) (pair tested7241 (pair tested7242 tested7243))) (pair (pair tested7244 (pair tested7245 tested7246)) (pair tested7247 (pair tested7249 tested7250)))))) (pair (pair (pair (pair (pair tested7251 tested7252) (pair tested7253 (pair tested7254 tested7255))) (pair (pair tested7256 (pair tested7257 tested7258)) (pair tested7259 (pair tested7260 tested7261)))) (pair (pair (pair tested7262 tested7264) (pair tested7265 (pair tested7266 tested7267))) (pair (pair tested7268 (pair tested7269 tested7270)) (pair tested7271 (pair tested7272 tested7273))))) (pair (pair (pair (pair tested7274 tested7275) (pair tested7276 (pair tested7277 tested7279))) (pair (pair tested7280 (pair tested7281 tested7282)) (pair tested7283 (pair tested7284 tested7285)))) (pair (pair (pair tested7286 tested7288) (pair tested7289 (pair tested7290 tested7291))) (pair (pair tested7292 (pair tested7294 tested7295)) (pair tested7296 (pair tested7297 tested7298))))))) (pair (pair (pair (pair (pair (pair tested7300 tested7301) (pair tested7302 (pair tested7303 tested7304))) (pair (pair tested7305 tested7306) (pair tested7307 (pair tested7309 tested7310)))) (pair (pair (pair tested7312 tested7313) (pair tested7314 (pair tested7315 tested7316))) (pair (pair tested7317 (pair tested7318 tested7319)) (pair tested7320 (pair tested7321 tested7322))))) (pair (pair (pair (pair tested7324 tested7325) (pair tested7326 (pair tested7327 tested7329))) (pair (pair tested7330 (pair tested7331 tested7332)) (pair tested7333 (pair tested7335 tested7336)))) (pair (pair (pair tested7337 tested7338) (pair tested7339 (pair tested7340 tested7341))) (pair (pair tested7342 (pair tested7343 tested7344)) (pair tested7345 (pair tested7346 tested7348)))))) (pair (pair (pair (pair (pair tested7349 tested7350) (pair tested7351 (pair tested7352 tested7353))) (pair (pair tested7354 (pair tested7355 tested7356)) (pair tested7357 (pair tested7359 tested7360)))) (pair (pair (pair tested7361 tested7362) (pair tested7363 (pair tested7364 tested7365))) (pair (pair tested7366 (pair tested7367 tested7368)) (pair tested7369 (pair tested7370 tested7372))))) (pair (pair (pair (pair tested7373 tested7374) (pair tested7375 (pair tested7376 tested7377))) (pair (pair tested7378 (pair tested7379 tested7380)) (pair tested7381 (pair tested7382 tested7384)))) (pair (pair (pair tested7385 tested7386) (pair tested7387 (pair tested7388 tested7390))) (pair (pair tested7391 (pair tested7392 tested7393)) (pair tested7394 (pair tested7395 tested7396))))))))

end A366724.Junco
#print axioms A366724.Junco.page7202
