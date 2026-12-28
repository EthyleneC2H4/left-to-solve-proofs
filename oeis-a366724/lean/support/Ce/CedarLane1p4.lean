import CedarSieve
namespace A366724.Cedar

def stored1p4 : List Ark.Mod := [
 ⟨5,3,0x1adeb5e⟩,
 ⟨7,2,0x194a3e1a6c4e7⟩,
 ⟨11,10,0x1af72d79116f770ed9dee5f3536fd02⟩,
 ⟨13,11,0x1733953db07c9f7c7a3afeb51b0c55245de3d6b9fae⟩,
 ⟨17,8,0x181772e9fa2b77ecc5a582e69ea317eff73a07d8f3050fc464cd93bdefabcb399f46211e6⟩,
 ⟨19,3,0x386b7ddfcb2c9f872b2a32e92d9efe676948b738b01ad1c4adea67a87d4767f4dcc73643f0f38315dbef940f4e⟩,
 ⟨23,18,0x1d06a3d2c4c49f341aed7c2840d23bbc27777bae5bf926b7b048467c776e926d8a38e42748baf4eb5afde87eec9768d9c9f1bcacbabdb27c7c5fadf6c9403a7354e65⟩,
 ⟨29,10,0x4e91a3081732d7b0eed899d28a0ce40d1c5ecc7c9e66ce75e747b420238509fbd7f0707f323894945e8144fe258415d4bc2ce9b5d99c201d0f538ef58ed1ff169cf24eabd286b0bb7d9480730feb2a52febc47d6762b108f0e1af5f0b7e76f8b3a7522e101a48017c7⟩,
 ⟨31,1,0x44c2a4abf8395b0d99dde64a160addf4c17a90ef71186a745d0d40814270e3435d5c03ec6d00d34ccfc7c4547c1138c9029a1ae2702ee3b59fd7b8d1c3da7117ef7bc9dcb63e5a13026db9ba882cc4cc6c18738faf4ffbf014182cb48b4654fad350f6bf33a60bd48267612265193c4a700f2563fa002e94⟩,
 ⟨37,22,0x3bbf89ff84c3c6d029eb8ddf08ae16ed0ea13e745e474bef216d990b956ff7cdfbe228529df7e2cfdf7b5acf8e8a4a0beb8d7ef2f31eee9a1dee169b3206a78b68ebce1f38da3af38753c66cc810ef70b3a6bf79798f778c52505f4cf8efbdadf7e2cfd4ecdfbe22853ef90b956e42db34bef7ce8bc8e1295c2dda1f7c253d71b0f1b41f0900eefe27c74f8d5a7b53f7b8cb3d5340459716877b85952e3534045b196793f7bf1ab4f6f4⟩,
 ⟨41,9,0x16097f35fcbc900093eabdeb7b48f9a475ee6dd090ff28fddf8a4b45c4a8e412e7d409594b47b5c310b1d9ff1e7d3efa0579eb3b386b50737d1a9345ffbe6c02d7e36b33e0aeb986c02d7e36b379450e27fed007d3b106caf70d1385f8f8f6886d3742a9ec4ef0594aa7e13d41cff670569f300dad54571af5ffb8d91c82ddd28bbf1e22ebb7c80b0d013eb68647ca0a03a16be617fe9ac1292e73e7d2995d92e280855e6d6410ccbec05918628cf9c55a839befb4f9eef142e4a9a35a7ff6bb429dd0bc6d26aa6838f3e9bbd900a7c4c2dad⟩,
 ⟨43,39,0x195ff518bfb20230ac379bb84aec36fce9f03aa9e551f2653a276f4292d0449ec4156ab26db4449fb12471e47b1999ab1b66ee1a1a7fb2281f283cef5e983fdac3701e32b54227f5529010ce3409140d5a7dc87f5ef0d3d46d280113112da908606ca8382622d58588ade2e781043c73e96ae04a8291777e9eb1672a8b61f6ac92944182b49cb38bbd52b3879eb7e1f5a76aabaf1aa1a9ccb86ef6692e55f0296cfaaaf142498c3a9f84197600d3ef5a8a89d960137f9898a62f5e2436d3339392553622b4c3090c6dd721bd205a3378c679746979e1072b16a74634b6e8f6c31ca0466f18cf216⟩,
 ⟨47,25,0x170e04894b491056700eb3c7126f4311d5a9edbe07fa5877edc943a4c3b5b7be8537f24ebd0a82546728daeecc245fc4486eda7709e7e0bc3ecbe71f61cda84ed1da650b9cfc96557b9c81bf1c8128278fcb5c9d200d05df66cb810ae044c78f5bbf2f746d34520b308ed6d2345cea55d035c62565a9e654da135cf9002b8ed51f4938e86ff0639b45bf985b572e2e0b7eba3d76a5f5ff4467bd9fd3a057afe71191f64eebde2ee1c3ed7898c1d87bb90785a1741a24bac3a5fd6f66985378fe028d517cd08c7dd63a9ef84351b236fbe952f58f30a7fcb077f27ba797173f9acb9c854ce7ee76eed103b2800c0e787e6d2df70ae63af57ad60882d6f19840a1bd7ef398f5c996302f943207fa3e99a7380ec4716⟩,
 ⟨53,5,0x6fe7617480fea74b0d777c1f395b6a397b40f01add0096793031f6ab760e0ddaad24db00ade1a538ea7d27c8fdb761d57c179f9c3c16a0c2e91c598ae08b743ec2766150047386dc0edfa9423846056b6ceb7e11cf37d8cdc9bd3fd95ae0cf378d47550819f489e8e1f92e519400f902bca1e2f5cd5769d27aaa4f5efb102c0ade06ab97c7a340a8e2d864f4453096ea9ec4978ac7e1b6b43cc5f690cb3208980252bffad5f6076f8232c074bb1a5c91754a827ac0612225c0be55fe83c5be32c9d85e4a19201e36500065cd68bd9d7919ae741a1bd02a7e3c225c93cf85a64fa2e1b66ee12c90b3d20ca6af67ac5b9fa06128bc78712d69147e67e014443c7981abb1a679a7e79fd830159758b230629e517c087fa5fe3d0f75ee4dd9fb54f4839b026e791b3c000fd46cb127bf73ba53e662cf66a55a87b2374721b5eb2a94ad0dfa64e39f764d4b97781821aaa75245f24f132e7c8823aa5c8118977f7a⟩,
 ⟨59,24,0x5fe6fb5bb25d17978a893b83fcbe827d02721f234b7a9dd9f908653a898bb7931d276fd696ef864b6603f992b4deade5a78e1398ba679fd6a100b904f5e4c5f9068b42461e69a1b525367517152b8a1aadd40726b3f4901dec86eead51a8b9771e0bf5a95a948bef5d2b5e4fdaf2ad7a8c8449f0520ddfb4aac37d287a0e053bf379fed67ad87c6bbed9361a1fda75e0aacfae60bfa76c9406a685af0dffacf1d3766ceb20f7068ff0976e803d832f3479981b2c22a01e97ab96cff5f5a2b670b3a396bd71e21d7afe422a7f15a6c375bc3f0f2165cbc6b051c5509fe2c795fda0d0365836e624e2ca6d65e6fa9601744c20fe6f4f9c556310a7131e743f1d3ef6bbcc8eb66d4d24c921e38a5b8d7ef9a9de0476ede4eebe76186eabcedff63d7a2bc8f46f665411185dda21acdcf75dcf40b7ceb57bfa039b8c4df1f5e7b461215537020046ff196520186fc1846d45ba93bc881856375997b676fd08a0bb71e542e223e693a6e72a321bbab546a2e5d10fae7decd2e77dfc55ed0fd93bbabbdb86c36e50fe27dffe5c707155e6fb6c9fa34fb8b3e11b516ea4ef3e0ca149033eebafc26f51df2dda8596a4f8308da8bf5277⟩,
 ⟨61,21,0x888d49a83c611a413ffb372125f7a37c3fc351e3c36d30ad60caa3d03ae520533671ecd3fb0aecd76dcaa5f28c1faac58339492917f68ffb873d9cd5294cb2dd951e6f2f4e2b95d1a6de2de866e98d89d950001e57a006565de750d50b405cef8b98f35a3fe454b01c1a1e6c17902a62a9d726fbde173cc5a79b1f02ef12fc5f530d46c2cf3a12ccfff3cd1dc11f0c7ff6591e6b3af8fa0d82326b088d95c64ee255e4f5b9406a29e6cdf7bc2e798b43e9320f73e12924d040c1df884f45ee015708137727d9b0d357fe1c01e538675e674866afed9f3e2ff8c8395c26df6345a7f3aade17d2c7bbf50924a7a21434490fa063e35db1b0af3572b9f1bd14f97e2acdff2dd8440a1dcd5d86910db871bb8fe5de6c71025f2a22344b93441bd0f5e871b5f18a453f6692254639b2899798e2fa859485f7887000e566e5437f7207b92bd5e53eaabce6e3b563fa0366a863c03cfe4bf1051fa8e8b24413e482e62e35d0ffb8234a23ce7197a586260282fc1d70db21e7948c2524e972054cbf7926a99cfbd5b0b88b45755b06cc3cfaef2c86e56ec72a980aec3bde4452e62f5ffa3cde52c3ce20a8f29ee8f8bd3f182f18e73780b7d45b36a1c558c25342be00e11efa3e6503cebfd05c1149606de0c42505⟩,
 ⟨67,44,0x1df3fdab74c402a5aae295226a9b88342fb8ca302770da6443acde725634f320502d05772f717d9f8563ea0b84270b7d97823b552a18ad17f028a885f069794d46bda07b67c21e627dd2e080b7cd8bfd0c9ddf59da38dc62032e2aa64e79c6d4818e5b405fb799e866123bc785657f7d525e1ec2b854e468fc80abf6b8073023138aed9120bf9e7e743ac5d419cef9e48fa5e4472482cd7d703cf703b5a69d2f07b4573b57bde6b421a67bb3d862a8f935ff0c8125a5efd9bc5b32d992e778ae51fefde297759473cb1f31f347f5dbbab8cd2a302a0e8afb872c2969ce6fd952f6fd549d705081cf654e25fbf22ec0a1cd6ca62ff81e9f7e3760f61df1b4875b70334465db2a636eb65878ceb5114f46c1dd41b0ceb8ec296e250c672bdff3a79e62c245ff54380abde4d89584a20a112386a486e62f5ab7d039bc6fbb901e26353b6f1df66147c73d677f819a44e1e42d38acbc9e13034532a79a324eba1f4322388aea4488d6a9ebac5072abaf248ffd527eb62f9302f68de79c84fb51ce0e338103afed0ebd8c3fc53e28089888272ff7b56b51f183fcec37a3cf38da9031cb680b82a771b24c0d00cdf661c8fb75d752994f45bc65d02b49da57c0d4112cae7a18a5789f064d9e18a25f9d9ede6f690472ca112ec0a1cd6ca63d7e45bb11d3aa025daab2e3b6d7d560d12d39d85439ad94c7afc8bb2efc4f4569c9f77d5013c4f7cc85d84bf3679731537d66a67dbc4af19ffac5e9715bad823864bfd2fd30dc32fd005a0da67df3ed41d6244a34c8a⟩,
 ⟨71,20,0x566b69a7dd6c59e3eea202a4f3fc64cd7e7f4e10b5d3475843163d484bae3f7356719ddeedebe0e159a6157d5e74ea03d7de27419999efd8f25a2f124051d2283fc6acf0925724376a4694d0005691b09b483a858a4de61d08d4dc1ab08213a505a726725d506f8ade99211feec48da2ce63e83d4f9359dd453ffc473e153d73c4bf3e084a59974c412ffb859007e7ca93677ec0d2f12f8decec3754d6e101e65197aac71efb6e16b0e71912954b3629d867b7c3a2fed0ddec11bb8a86ad6f7bd36225d3c8f3b5480e0776a4a3feb10852013cfe7649dbb275e33626dd10333220a60b8ce77a5e141fb08758402b8d1ba5b6382b4fc2475a6704261224119c7b1e93fef863610aa28cfb209ba0921cbafcf2d0da785f4cd5ae1be62feb98b0db68359eaa5b924e4f334eb7b785752b3b9c3166dd64cc910097954df34c313ec4016fb9a2cca7fd97881a0fb0c1bd09731101ef3c7d894d9216f0ebfcb27fb1986b69b5d162799679ec914c057e409d32e52d41b8fb9b7d3bfc919fb509ea105b3e405bb919fd68f975a1b965db8d8c3e76ae7084fead5e56ba30a68b63599b8d728fdb90931db3da675638f8c80b5000f30be0b0f74cf540e5ec9c197d814c64278c8db4a5eb92e724fe38412140a300a8e7a918c595e99673748aaf185418c684de841df7b777fad0e46296646b9782484ab2c6d79512528f15432d35e4664b070d80dbc2a075fcfdc029d945cbd9a9420e374a928b472232b0d716f6ee6cbf336aa1366b737fc520ff2e79f9e82dd2c8a0b312d317a7f7ff2d6a76f0114e1b20cb4d791992c1c360a3bade8d0ef042ff607845f675fe678c6eadf11b969db32753e73a87a9c0b9f9e5ee1dd6054ee640ca5903f7c8⟩,
 ⟨73,16,0x16fc1a651be89dcc5615c99f3ce73b6d2fc9a2ed15100dde296149931ec6c9df4dc29b62fa56731e4200d92d782e64b08fec39e7583b8561fe43e4ff8aedc20b4861ffd1e6fc84816ac959b2a9f78f634e7cc78a9addfb4d007fce83c7ec5aa7df0fe29ea7f3d80ac468622c123b21872f5838adc5380d7725654937a56d6a7b356893f19473c6bd3b56b54edc9a3005b42ac211c4832a5d92d348959ce021642ce08f52aed229b7e47d903edc40e744424d7a8807b947b81ea68a6841a1c687379af1c2e537a739bd1cff9379dbcb65554e4da4a9badc8578f9247b82067d104dbbf8af4c55520249732da19e147de7a22a32e1e6decf617be736051bbc28b939906fe8fff5a726cdd935352a8dabca3047b7022ce47bcd5fc5d9c7ec3dfa1ba27711a70641e9a55d1d9d0fc0e48a7dc02c50ec3b4d33f2bd073804eb878ea86443c24178e7f49c5dc6b9623764ad83d05b7121c80072d06ca3e442beaee128c0b6b8e59f0687ba4c942ce3af9e74c389fd03a7b0827303e6d8b7c1bb671f3e4164dd267fa215adbdafac2bcd17ea774af9c0275c3c74cfcaf41d5cdffd266f3c328a1d01fb76466fef4f7c12f10071338c36a7220cc34a127ea900c0d1ee0085c5d2e17c35dbdcbf58308b1057f12f01b61f9f51c466e3f46b25807a99e3170629c581e4391f1168c13a8aedb0cc62576b2ed388d830225f6dbfa191fbcfb6e1ab57bdc1344c9ac4e0dcb29c61e167820e1f9e56f440f4ced757e724e6874ef55cb498f34cb3bea1b916429b3ea700cf4a76bc5a98c02d74e4e5c1e43b702087c50d7484dd271e6526bb2cef18d47fff6d4bd9254d49dd7e56a1562d99d612f44880fd8d3ed9aa9609db3af39f01afd2156ccfbd1704689a1881b374a3b11fcf40ddee3ce54907524260d706dbf6ef0400b323f8d8dc67d4fa⟩,
 ⟨79,42,0x77524d8ffb458ae149ba258a7c33ccedb78c0c69358eac59c1030ed31eb7b3c2c6d656e91a89a46636641c2217549b2e91814b8822ea83caed34218ce9366244f45bc3f27b30fef712c318fd3ac943624debf652a4722b81d88236f3bc775e7239ae3fd917300505480adcd822313d84e71ada75112015680031dcc3cc2e924a7f514c561f88b029293f8a02c5875afb5b694b3a784d6fffbc8f6655c890fe2b8fb4985bb6fc28bdee4433b62da0256e59d8a11528a25e1a88a7d1a8626d9bbd4fa021d8692657ac76c8c8131b224124e898acd08e7d77bc89267f016fed94f7b03239f5f88f9c097932afe1d71bd6b3eb12f78bd222b95c4670a3049d374b854076e739c250bcd674b6d39ebf3984e27e6ab1e4ae0e4e7fe280578cb6b75e0674772e65117109038e63ef78b32e40e5db2211a5bbd9d923e654fd0dac1196ba27c1e3233ff627a2cbf7a19f9bf497d346403c96e5c99f1729f625ac06c3d7496410585f340b2d48c423f31ca7116b53a1e69a8a1135654015ef948f6f02dd5fef069ca1131cd0e45f0f91c2bea6d1c8577379117bbe13874661630872215041dd19b8b2e242f8e7a57de2d3ee2ff4c65b0a48b9700a7a1a18f8034a47686b4e11e507424e9750314d2aafd281ed0a9d6d11f231e2e6ee9f014744288fed66347f39985ab27698710a408b93874e06a00e8fad1007d418a0c8bb614d3e7dedecde7e101d1e2f588d5ea330332f0ad40bb439601f047cdc02644e226fbbe9872bd80d2665fbc3b06b745ed31877d7fcd8ab99bbb2ab1c6373c72844b3d85901fe63e0a92af736ba2e6743a3ffd011984eb8ebb43ae22ea247b4810c8f1d63ac5774a095d9c2f110b6bc148d52e954106ce783504b23a1ad67dde3317796b4af33cf6bd05837a3d9d59279515334e594964da18b65a42d0e98a8318a1f7643df98d2609f46b3d93e3f2202af086ddbe8afac331630cc2b4a5845cce11148dcc39e3620db4c23702af766fa0c68eb4d8cf42a8c8ec787c28c08dca8f2169a09277f78886952ffc6265967b897c5dde623fcc7c15255ee6d6164230011ed05098beb7e8a37327bfba05e306fee8b⟩,
 ⟨83,13,0x12c0e066d79c1552be66da5e56f64faa2aac0af6b3de23df252f1852b7717a41902c1e39f939e888659f36fe76fd290592b13bade76ae75a4a200ca348fcb7fa94842b761aa3211221f9d966ed31df8f1bdf01d37a2e286459dc7be056ee673e951f7bac56bc9ed378e4010263b432670d031b5b575e1678f746637164f6aac47732689a5d1502269a0308f9257bb6e60796fd8a02738ce43c353dae517085c7f83d240dc448e3ca68868dd155b779ee0c0a3b1a3b9013688fcb8867920ee2cb9e0ad0bdfc4161aa17376c24a4b941e684761c6067de1fba09982f3b9b2e72d0138a1039d1df7153e3da318aae7e9687db71a70d8c7e3b3e8d337eb988addbe7ee5cd2182224a9adb32e8541374f5eb1d7a29de7a1b8e27dcc4d9ffaef82251cc29ab41e07031fcd30d00ecf6c46534b756d79ca6b7dfe9d5005f0b947b81420ce1286775ede7c23f6b2dc521b3a49d310e051da704e40028afdc1afbb337e7fcd01f94c28f1e57cab8a98bf5a93e8274db96bc6ae06472c4e3e18d74460e13a17a07d40c1bc6a3a22cf899e44832b89c7b876a0a083463e0d32dbcbceb3bdf8f4fbe9fe4324632f11270a0a7d9cbcde56da70c07a3f0382324a99ee278847176b413b628585de6790d6d1009c861c6ef0f1a32ea91496b7cbe6ff2669e119eded96c0e58573396f94cf225498ce2ea7693c31e8fc585c7dfd830e9d80015afe3ee69130eb7a2b31a88b7853c5e86dd6f98644f79315497514a4848bad49363b1fbe720d5c17982214991b661688e99efd773e7ebcc7209d2906db298b79b72e552f6175b21d08d5eb51c06b40b3441b828dd46db74098b27a890bd2be18b2e23ed867e077a7cf2d75e2124ddca897e84a58250766f089e9606e224e517085c7f83d2444cb656db292f2f3e1bb5572b53dd6abbf7126cb5797d466d5595106ee51b74b66e966288cdfd67563b56057c435f334d425c7bc880b466d71cff688c9b643ec74a1ffb61837f3e27e0e0f4fc4fe1aab9c5e7bcc7956ffed8f17a1f0588a133631f14e446e13400d9e18e17b1011ff351698a91c65f4db0560a6085e4085939b727d16607d5defbab730ffc6c106fcce646e3d818e9ddbc49e278e166306b6ffb2cd412784a5b3afbac42453f27cb955a99d9cedcfc558be97adccc6e50130dc17be827ce3c5d95dc51a18c1494928fe2162fe40f197032b1e12⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i0 : (stored1p4.take 14).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i1 : ((stored1p4.drop 14).take 3).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i2 : ((stored1p4.drop 17).take 2).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i3 : (stored1p4.drop 19).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p4 : Valid 32 4 stored1p4 :=
  convert ((combine (n:=14) portion1p4i0 (combine (n:=3) portion1p4i1 (combine (n:=2) portion1p4i2 portion1p4i3))))

def hit1p4 : Ark.Hits := [
  (476748,-392,4),
  (611562,-89,4),
  (6257802,239,4)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn652 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-652) 167=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn485 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-485) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn425 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-425) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn369 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-369) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn309 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-309) 48=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn261 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-261) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn232 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-232) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn201 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-201) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn173 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-173) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn145 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-145) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn116 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-116) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn85 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-85) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn56 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-56) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn25 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) (-25) 32=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp7 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) 7 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp63 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) 63 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp123 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) 123 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp183 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) 183 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp239 : Ark.batch (row 15630000 1 4 hit1p4 stored1p4) 239 414=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p4j0 (X : Verdict) (v : ∀ y ∈ hit1p4, X y.1 y.2.1 y.2.2) : Pane 15630000 1 4 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=507) (r₀:=(-145)) (m:=798) (j:=1305)
      (stitch (l:=(-652)) (n:=343) (r₀:=(-309)) (m:=164) (j:=507)
      (stitch (l:=(-652)) (n:=227) (r₀:=(-425)) (m:=116) (j:=343)
      (stitch (l:=(-652)) (n:=167) (r₀:=(-485)) (m:=60) (j:=227)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=167) (b:=(-652)) (by decide) tested1p4 survey1p4atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=60) (b:=(-485)) (by decide) tested1p4 survey1p4atn485 v) (by decide) (by decide))
      (stitch (l:=(-425)) (n:=56) (r₀:=(-369)) (m:=60) (j:=116)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=56) (b:=(-425)) (by decide) tested1p4 survey1p4atn425 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=60) (b:=(-369)) (by decide) tested1p4 survey1p4atn369 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-309)) (n:=77) (r₀:=(-232)) (m:=87) (j:=164)
      (stitch (l:=(-309)) (n:=48) (r₀:=(-261)) (m:=29) (j:=77)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=48) (b:=(-309)) (by decide) tested1p4 survey1p4atn309 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=29) (b:=(-261)) (by decide) tested1p4 survey1p4atn261 v) (by decide) (by decide))
      (stitch (l:=(-232)) (n:=31) (r₀:=(-201)) (m:=56) (j:=87)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=31) (b:=(-232)) (by decide) tested1p4 survey1p4atn232 v)
      (stitch (l:=(-201)) (n:=28) (r₀:=(-173)) (m:=28) (j:=56)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=28) (b:=(-201)) (by decide) tested1p4 survey1p4atn201 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=28) (b:=(-173)) (by decide) tested1p4 survey1p4atn173 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-145)) (n:=152) (r₀:=7) (m:=646) (j:=798)
      (stitch (l:=(-145)) (n:=60) (r₀:=(-85)) (m:=92) (j:=152)
      (stitch (l:=(-145)) (n:=29) (r₀:=(-116)) (m:=31) (j:=60)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=29) (b:=(-145)) (by decide) tested1p4 survey1p4atn145 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=31) (b:=(-116)) (by decide) tested1p4 survey1p4atn116 v) (by decide) (by decide))
      (stitch (l:=(-85)) (n:=29) (r₀:=(-56)) (m:=63) (j:=92)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=29) (b:=(-85)) (by decide) tested1p4 survey1p4atn85 v)
      (stitch (l:=(-56)) (n:=31) (r₀:=(-25)) (m:=32) (j:=63)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=31) (b:=(-56)) (by decide) tested1p4 survey1p4atn56 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=32) (b:=(-25)) (by decide) tested1p4 survey1p4atn25 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=7) (n:=116) (r₀:=123) (m:=530) (j:=646)
      (stitch (l:=7) (n:=56) (r₀:=63) (m:=60) (j:=116)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=56) (b:=7) (by decide) tested1p4 survey1p4atp7 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=60) (b:=63) (by decide) tested1p4 survey1p4atp63 v) (by decide) (by decide))
      (stitch (l:=123) (n:=60) (r₀:=183) (m:=470) (j:=530)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=60) (b:=123) (by decide) tested1p4 survey1p4atp123 v)
      (stitch (l:=183) (n:=56) (r₀:=239) (m:=414) (j:=470)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=56) (b:=183) (by decide) tested1p4 survey1p4atp183 v)
      (apply_pane (h:=15630000) (g:=1) (k:=4) (n:=414) (b:=239) (by decide) tested1p4 survey1p4atp239 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p4 (X : Verdict) (v : ∀ y ∈ hit1p4, X y.1 y.2.1 y.2.2) : Strip 15630000 1 4 1 X :=
  of_pane (span1p4j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p4
