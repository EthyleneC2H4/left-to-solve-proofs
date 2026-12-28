import RowanSieve
namespace A366724.Rowan

def stored3n4 : List Ark.Mod := [
 ⟨5,1,0x13dbcfd⟩,
 ⟨7,3,0x6e144f39ec69⟩,
 ⟨11,7,0x196f8b5c56e2bf05be2d71fb8adcd6e⟩,
 ⟨13,8,0x73b17aaa8a63d5b1a067e58863f2dd9fcdb8bc6f84⟩,
 ⟨17,14,0x1b9d2b196e3e3372bbefb9fbee4bdd22a87497383dfd47fa3721e5a7feb6fcdfb5e075fe2⟩,
 ⟨19,1,0x1f94cd337624d24cd857c3a358a8be2350b8608f9a7544308552f7ade9b8c5940b24fa9366b73ba99a50f641d7f⟩,
 ⟨23,6,0x13cb53697098dbaaafc58e5a3616909d97b096397cd09bc390829b3cb5300a239930481660fa9cd18036539fbc738465727e8ec24c40346a7e6b38ddf21f292977054⟩,
 ⟨29,13,0x1b6386ffe247a8470b9e9f96aea03e1f5f01846dc111b3293f1931e66e4e7a2c5ea1ddfde9d0a78f815f797ff3a76ad8d2e04ec360ee65c281a0fb8eeadac5de9fd8ffb50f5a333eba438ff6b8c40debce04bc15cbc2d452cc5f83546d8d2a31911c6465eed685c6fbf⟩,
 ⟨31,21,0x1f83f3bea0852ca6c4cf025f91b9294902924c70798948896d7fbad02d2aecaf3d611d62962c09a41cf2c382a155827604fc455ec9af215ecbb00e3b849dabd260ebfd67da0e7bda6c2e9ccdc712476d9e8ea48389745d776169065bfa398136e591557f4cf25dae87f2ca7d7702f59f0f83b4a84b1045997⟩,
 ⟨37,32,0x19f80b8c5e28b7c4747405c62f67cd92a9116266e80cc5b8b5fddab58ecd17b29cf068963123df55bcdebe7529bbc71a1781d6c03e8ed1282d4b4a0fbcdcba9726881076c6c384cd7fec7d497436b3faf07f8a89391a01db01f079c6d09e27adcc54cf1b26cfa31b112cd3133304b8ffc75eae9a1d6066a02d3b3b274ad15cbe13bac58bd4adf8648bcb3a1a49884d96b2c3c1572cd3bbb3a4115d50f6ccd9f9bd0bcdfda0b58bdde26f28e⟩,
 ⟨41,3,0x1deb75e2ab854e84bef69b29a9338bcd72f06517e2fa95f1924c2dadf29e535ebfb1f2f883419e38af45e97cfaba6ebcc47f86e978227b62c7a0f92ce55e87ae74cef781b14caeb1d2db8b84bbc62fecadfaab987f9bde7ae4ab48a83edbb5b1e6234782fddfa2c9263ea57ceb43799aad3daea2f9b5af9f477af71168c3326617e1b2010e950b9ff27fccf8e1566e7a2a7aecc14ce3b4990769ad7a4528fc5e5316d6f94df66b19fbee1c86b0f0b12237a3ba915370a828e47aed7b8eaa5fffe865a3feeee691ce2cd4a730d147d4af8c926⟩,
 ⟨43,13,0x83f43755e6e9eb439f3abbbb1f2ecabbfa3ede8a9a93a7b282ac5b78350cf7e4f181275b83a7d8e960d74752b5bfa76b31abe7b3c40091988d9ad1d58b9fac871fa1ba1fd3cea90b9b8a7850348d6c50fb8db83d977a6dceb5b4d1310a98963097a664bc767cb33ca8294b66d6afa63f4e30a1797aa0181eef8443f31433fb637e1deed3ac0dc86caa9ae46b8c783290cd661298cb6c21841444bade8f25ca09e79cf883e49940434ea079c617a9f0b3a845b07f0e4aa8889c8fdca1e82a481338980c40bace869446aadf492c41d1f729f171b0c578984bf35845009f42f7f346ec035f63640c⟩,
 ⟨47,24,0xda8446b889c3ecf6b2e6d305a20c309ac436a04c033138f0a434ca14f42ce6a5b99c73b4589dd6379969254915d1e8b1dd353e6fd451cc57882d56f7c3a2381f4c3d48c2f5cb6b71658430a551c8afbfdd98c917f2137411cb4c413d81a5c39930ad0e84738ebda0b5eaaa9963191d2b364ea7be10c620780d4a4e89b2068c9a972f912e66a809913e131eba506b179335d3114d2bd85fc1a7dccd7db1322c71b8e4417dc55fea874e42b2b1044dde9736094266b89857728839de985f5c9d087fffa53ddd5a33015d56a4779c3c8f3fd905f336e6de29dac46d3ebbce7876d30cf9e3dbc833c6dda75e088416ce067f28fc6bfe1bd2b9373401c21be60efe4c29ff2c4016fe3485f5fa8e41b81b29b426b9f799⟩,
 ⟨53,37,0x17c6def4cc3a2db6b0cb6af4c23e69335049646874e87f424f78ffc18bd5de7a7a30530090fe99f676fc1b97c59515f535e3cabbcd03d95dd1077cace4b565ae18796e91c40583b2ebeee6dade581fb47f3ac02d3ec2e4a86bcb2d478bf37673b918f2cdd1dfbb3e1a7002fb93f20fcbe9a39b64b609623987abb9c8c020290f07f00b7204a17b6211c865766b6ca066edad17d8a6352e326f6cb9c3fcf3192015337b7e3f9fa6e11e32277d93006baa8dca0a4424789b55770f07b62bd03473d4e3d28748d5b641c68c042393c7051f47ec7c76f8af491a6f82bfac32dabd308f68d6f4736bf5bd3f93a50167524a01b43084f2d348ea93b4d0654dbfc31ef1436af8d6f51c19c756022e2d335537fb364e6ebe3d3cd7b98eeec6d353612eed42b491f3f94c8c3348e45685d22c3a42f02b29740064554688dfecaaccb4709034e2dd74ae698cc61644453511826de4e0d46338036fffb9acbb827957a0833⟩,
 ⟨59,8,0x14d4508149a8e2964729af69adaee91ef04afdc1ad48f433377c3f2edea67114b36370347422056624b1f944a24ea87410866eee603c068afdf80944d71399557a1838900efef74d2cd0e42e1f88bf041afede37da11e95c8a5bceaafcd86c1e890ae41c9a79650929e195b42bde434bbbe539820cb4006bee204ee3164292a6949f0d5017e470ec3d52e85f4f77caaf5f85cc21d0f7ee938e8cbde7dc3f6413b8caf142d9dd504dae44119c684a2dbc687f7c4b77b52edc93e986d591606d1bf6257ba6875b0ebab2ca018304ad569c1c03f8e309c2224447664f8706a5b18934002ff8aa9d942a80eeedcbe70d21828b99865465d6f252cd370cccf59ed4fa3d984072b2e9d4a73f9a6df7c43cf0c0f5ac5ea719e18ff0f0162bbbb57a1ae2cd2408c167be7b048ee9b56ead251b262dfcfa4db473ccb9a9cc7dd1db7be0c236a2dd49de3e9d53d1ca1cc57732bec379d7b2854186433330f5e617cf6dbb34eb79d51223e10fb8a009bc68bcb24343fab5b9a769ea8d2866b0fa03ded2df3349390abe203e38d690531bed61204f96471e3b2c1a69403d2918b78dd799ed2e059c51379bf485221430b10b12436cccfa5deb3⟩,
 ⟨61,7,0x3025920ff6418ea9ff7f4a8c97794074f3de7c1ad27dd89eb110c6175928e8402ba739524d57352adea9ef42ae365afd69837151d835fe70b81ea7e72dfbfe141f6e3c65cd2ada0aa9fa66f790f7f80d473aa81e3b6485a468bd26f931f18cd53d9dc116abf38905f1aa6b3f9e68a635c8df336db4a517b37133d77a468f29c3eeccfd24bf397d25f4829725c4cc591824ae510d421339db50e8c7d025787bec6317f3f7a57ac38b5f3cce516bce6b52f702cc7f37ddc7552547e6c09722479e12998256246b56ea713f9bd87a2e2103ffcba68f978a6be4585912741bd6f3dabe54c7acaa65bf314f5056f0914f193bbcf713dbfe04794787643737866c495cb9add0f8b8413053033e41a7cb294601b7ac38aba004fb2505ea14561184d97d237e65ecbf4bbe3a03f1d8124a0df86e65f0d3f5bc4672e6c36ce5ef39463c9931e9656383b3e85c5edfdf1ab25b4b79e3ed38cf0bb5c99666310037dd1de4293d40a9de60544e7173602e817c3a2bea78883825cecfcceceae3b5df167488d08d09f21791b0a9430f1d68479bd8da039b64d5a10bbd659cbaab92a76106323afc1c328facc6642ff27d45f7e59701a14e1e1fcdaee4b91a7dcaa9389f6b43ab63bc193f1292f21343383f7f6485e30056⟩,
 ⟨67,37,0x1aa11a1b039244bfb0ba8ca06df6a0a034e8632a238ecc45d0e53ff4794d046addc62fd6a0185dfd765c9dfadb19d354d33b1d061d34b5f5744e3db43fb0f8a6d30858bf19e0f013c83a2866413acac1a7ed1f1c6cdac384a3b9e92eeec7782ddb922522628d16a528d811b35c38ca6d670a06e89fa9f35790a50853db36d47d7f27011b0a7a142a8d076343273028702a93cb10ec2c0b895c280a7cc234d9ca58338a82856da8c4324c9ac9bcbc4cfce4b6fe179a8baf24d7f19045ffac59dc809dfb464a3a7e5f299ff4f1f3b8a20c26a580ba692ee5090787c364a0235495ed7e5584cc3b372de5cf92dff08527ef1bfe8f6f950324bcae55743d573fb592ccfe63182aa2c2ca94a5f25c749480658d2921fb079c00e2aa35a802fdf7a0a7e52573f43f68cbe1a1e78c7d068bee1daa8e7cae8c2a25fc90db46e03f8d0687b23d01b1a9f4511336f03588dfd7442a6ec355bb2cca90eeaa6ffb4be0fa4b24e05e0f0e922f2025dc1bbfb89d7323797e28036604023d9ef4c21fb357791110c05ced2eb1669041d279538ce9fac11b1e18baeaf6a5fa8c8f5abe02c32ba7f672c79f6adc7d87a46bb8800d97e62cbbb39b32dde0d9331482e10af5a3b15a1e73d7263309fde10729c158c63a0f1567aafc15432ae178c4219fe88c868a54ca95129afe9dc27eb5ef68677519dc9d191fb6cf366828cc665d46cff16d53e349c3ecfbdbaf99a7582f4d1715ac8b9425a7d21a0ac6e94d132e9196a26de501a5066d4bc1f9d1e2a6efe02e06203f4668f6d⟩,
 ⟨71,54,0x14322affcef5895ba7d4ecdfab2bcfe3b12af138f70b7d19a76e55776a771bb18792a9b8c5bd09f3c83e9fbbb82e5edb1dcc49f548b65fcdad6614f7c74d763c827398f0ca838fdfdc96ba060636cf650828b9d12ed63483cbad018c5561aa99de47d5acd433d71719b41d7d27b84820b665af849caeb4b6a29e375dac5ac9c24147524d8d19a0c97092e95a402a49bdbbad76d094e5b504c5d411657dde2e4fe8f4047ce2d78cd632352253f1bda55bd01ab00e19dc914b19fd024d1cbc3c28e157a0e4bdd66ea2d9a6245ed264d1a60d9688515142b5cfee9279449fdb146a2ba34d019503f944f232138c3fbc4a6a782c977b921065a9dfd0fe258c70eb52f2909f7c49de95c6514e6c3756a3a11262c32c9df7e65ef46c66458dffda8e996137365d5b98bae40c5c2e1c5d716159ebd272ba90cfcfa77320652c81fbe404f01f32472215edad71dced9c002a267e5cd6cec3754d6e101e71bb05fd0c7f4b66a2cbfb7d20ca7078d4a05208100b14b79a1dbc512705affcc85b702c02e25aa230ec7d1f351f53c7d4ebe369b16b843cef1142b457c3a618fe71d705d02e55d4db0bd919414f6f6500c515d437524b6e2205944c90b405099c1b97d9384828ea49b1a316e403743afd8540a045adbeb819e109cfc82416ab4d8d3f8496bfb2e4b394f4ab9dfc0d05e9017e3f3ccc61882e42a778f022cb528fe05802d1db9650172a698dd847c360ee8924aac2dfef20dcf34c1304fb4d850a8949a9dad691221d1228b4fa7ea50f5fce820c58822858817224a1bfb00ffc96d6be128fb6f1fcf3d922980f4589e659a4a5072b526426102fac64ac023224acf6020d911fd988b60bdc5419afb1ce631fc8ed4934611c8801099d9f6⟩,
 ⟨73,54,0x8ac293307be21e71a5250528cfcfc60a48db28d6f1d2a1ca801be4e3de48fa836867a09550a835946a6eca110578ce3799df76968d742c4c2fedb7d22061cf7d35347e411de7e3f13688d182e8e15f593cc36a4dd07a7ea3afde5aad3bfd17dbca1fd64a70f7a75c8b6af60f43dbd696c37977a9e69714acd5f1b87e68d78e112b88702bee77507029d77d38ef9307cb4dd076d60c056fc7d3305351743bd886950761f7b28e9bf4226288953217096a88138a53978a5fe4f84ff0d5043b7516f4d333dcb1f72cf49fb9f30c8aebdf9ae4483d3fb87f9863b98a38c265488a32217ecb8a78568f7d92fff0c1d4b8a671451c5552c179c76f8137c4fdb2896eabf6c6f68f88e32d2fdeee3260cf9d3e27cce65dea79a5c77ad2d86fc0628dcf442a9662019c888e98c38df66401c1f4d697690d1024dc30f93870023e5dc206f0a4fcf240515c93110a9ff8c7b07b7ba0d6c9d5bbfd182ee65e3d869c29f04158677e003a6664474705fb7a976eec068c4838f9a016afd2de29a65f3693ca90ec94d0ee2f54da5842c455924812de2052db1566326ee4141733b5c19c3908baf9d728f63220ae293816e599d54fe3076b8644bc3ed165dacbb4e236b6198c4a6b27f50770347edff1764c07dacb7413c0804894ced0d95bb24f76761059e74c389fd03a789dcc560b7e0d328df675d76c2eb2401beddb7f5bec22c7bb28fa0aab4dc0930bcca08b7b00ed491432fc5796dd5b04f08172fb6b62d1623c115852596babdb625b30cbb1b9ceb88792950178b2c0ddc50f84b5faea247049cf669b2ea188d18a7d26e8e28515ab4e1879f866a079f31766c772e07bebf78f1ed0bbc7f4a051c4f8cbae497bae0e694113eea66b85b7351d9b452527536f9cdfb749db3e055f16035636dc88ea885632d5f4a218c0dbcde73a17e6e68a⟩,
 ⟨79,14,0x1f83941ff9bbea41ce02347081ee228939c79271faabb37bb39186e4752d46cc5ecc3a42ad9fdeee2463c858ffaae89d0b0b5a893a421bb2cdd9d6a52c29e2aa76ccc8ff9a19edc5fb30c4f4a375e5dc0013c7989cd429e30a09e5ab599580ba0c0dea164953598f62b782a017e142b95de763390a00204449fa5eb80d6370c69d42829b66673faf2bcf489c56f8f6e3e304c99fc55cf844e261bc2712500a119a11850c57edefe1558af148e7a68163774d5eb6913db4cc138cd6ff34dd1606270cd05bc13be6d996f31c8693459832df9adf58c440d292c343a5529497ecfe780430dbcdaf32c14880b7237d046ebdb3adb971033de7966eb1f554c7c8ee3a30ac11814d019499a6d7de4fff1026574204503861ac7f26cd80e51860f9e6f6d8366b36a6f28bbb229ba716ccb8a3c7fe79c384c00b7a1bcf752063fcc88cd633edf06af0fb917545864552049fcc82953702267772afbcf6edbc9671a0330d7c912f017de6a87ca4e3644d125756dbe4e97b5cb9df0281591d7c41f2843ae5414fbd945ac1cc188b9218918bd45d050d0a08e655db3e30467d7a5e7ea658a406e59e7139d10838f5cefb775e1fc34831e35f0fde9431db0f1c61f45af6b10bcbf31d32b5e574c61b6e7a366bb71df9332dc436b5db7de77576508ec9e2ad48eca1eeb896aba0412e61f989efc5aad752b8fc5941f53900e96d9e46b27aa0d4fbce42a7a841d73ddcd3b9dba7265df8614e94af9df6cd3d9b7ec47424dbd83da08285ec649c135d90ddc49fe3a076004559b5a90b39758c0428e077f27197a2d5fe11cd503f322570e89162d5754c647de007b4d4308875896572ac0539db48985ac4e4fa9765bfb9edd344f594f37af5a65705f33e301c234cd77c80e599e6b751ceb4332684611d27c87f56d5d8e76cf0bc164f5fcc1c352e181e49f78262ef328805d5784a0c79f06abaceb24d4069eba1811de407c28294b8b4e94e5e4484f64b01985496007703187125c18fd03e383d32e93d69018276170a0044c5293f8468f83de2ab9e40b432767a5fb0cd41cdf58c9f1d25dd5213ce5dd720498b4e739825fbcfeba39bf57da90⟩,
 ⟨83,32,0x1943455637164b70206c18708cf63d38fe6117dc11a5c219966e71837ea3c065da0d667329f48bf5a941ef5250be8818817a326d8a901ebbb1ed643c0dece5fe7216f101e7e627020f1c02c34aef2c7ae8827364028dbb71e46c93882c4f02921f23ad431c15a1ab0bf31b54e5fcf252be56378354aac393a205cb50792227841136744af67441c46351d4cd974c2cb20813e4137bad0e1b7f262ec26dec2646a06b86d43e239fa764680ae70b3d978c54abb4da5593f5c67e5a22b5a106bfe2c7b477a48ed3a87569cf421f738a910ac0e99cee42a70e3f555fc37afda0c833646139843ec231f4a81c961171ce0c0de8b6168a70bc212616655ddc5c9f7c0b4d165c7f3b8ac687ab5caa640dd8c7c66a0c41b7dbc25fbceeaa68d88aac045730e50fc3c53fa26747df872bcdaa5d474ddd8a19598fb2962472121db97edb407d5e4ce77f5e19c759607bd6dd456e458677296648817a4391e5344d96d9bc676c6ce1486494a767398a59c43b3dd2fddd8743922c7b11320177c8a0b713912ad467af35301bdb01aa5b6d7d88cc1d0a785ce48c88c4a19f97c7c62a24cd3c7ad67fa0e6bf63949abda4f717168d5a64faee9eff499a5aa55c40034a12837046608c9aa9c9917de42bfaf7f9db970dc243de5a771ad5b128767d38ae9a434e11fc8c34beb5bca4b37350166f32fd8cc8c9a40852e31e92986a24f6a77ea5006291b8b24dd45055d44eb9cdc97a2eb6acf987363704c87950a1e34dea8fea264cec454dffbd8f8b56f8813152d288247156a7de4f8691e40c41a6c23b51794152fae9ad6ac57874d645334af8ed93a75c155eea8c89c705bc05ec8cf8b16e4a2a29cf5e988c1886127ffe26f57364d7cc55101d73cdbd1197145e2d2b0d80443027994c69014bdee60bcba009c77bb5399ef21ded5ccf4a7ab15998737f6dbd966baecb59e1a68f1bed29421c6447c7a41dbb07bb0fbb35d38bbc93daca12ae4276f423995daf471608defd20cb0b9b378bdeed3675aafa450b79967fb67d0c79aab342734e921747ac01ab4be4150b755c52d930e8b1ac1a9265d5608dba115b1cf98272c8a7f3876a6cf96d7ead448b42245640903224649affd70b29e9f792f93d2c1aee45bf05bff951edc68e7b137b0b4305c9f44c16ea7dee2e64a1f049895c5784d1ae64540edfd655858170e70ab58a7e35c8da681d29b3b6c83⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i0 : (stored3n4.take 14).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i1 : ((stored3n4.drop 14).take 3).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i2 : ((stored3n4.drop 17).take 2).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i3 : (stored3n4.drop 19).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n4 : Valid 96 (-12) stored3n4 :=
  convert ((combine (n:=14) portion3n4i0 (combine (n:=3) portion3n4i1 (combine (n:=2) portion3n4i2 portion3n4i3))))

def hit3n4 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn864 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-864) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn444 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-444) 188=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn256 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-256) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn242 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-242) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn228 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-228) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn214 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-214) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn200 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-200) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn186 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-186) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn172 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-172) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn158 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-158) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn144 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-144) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn130 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-130) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn116 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-116) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn102 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-102) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn88 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-88) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn74 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-74) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn60 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-60) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn46 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-46) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn32 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-32) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn18 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-18) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn4 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) (-4) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp10 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) 10 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp430 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) 430 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp850 : Ark.batch (row 10360000 3 (-12) hit3n4 stored3n4) 850 15=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n4j0 (X : Verdict) (v : ∀ y ∈ hit3n4, X y.1 y.2.1 y.2.2) : Pane 10360000 3 (-4) (-864) 1729 X :=
  (stitch (l:=(-864)) (n:=748) (r₀:=(-116)) (m:=981) (j:=1729)
      (stitch (l:=(-864)) (n:=664) (r₀:=(-200)) (m:=84) (j:=748)
      (stitch (l:=(-864)) (n:=622) (r₀:=(-242)) (m:=42) (j:=664)
      (stitch (l:=(-864)) (n:=420) (r₀:=(-444)) (m:=202) (j:=622)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=420) (b:=(-864)) (by decide) tested3n4 survey3n4atn864 v)
      (stitch (l:=(-444)) (n:=188) (r₀:=(-256)) (m:=14) (j:=202)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=188) (b:=(-444)) (by decide) tested3n4 survey3n4atn444 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-256)) (by decide) tested3n4 survey3n4atn256 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-242)) (n:=14) (r₀:=(-228)) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-242)) (by decide) tested3n4 survey3n4atn242 v)
      (stitch (l:=(-228)) (n:=14) (r₀:=(-214)) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-228)) (by decide) tested3n4 survey3n4atn228 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-214)) (by decide) tested3n4 survey3n4atn214 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-200)) (n:=42) (r₀:=(-158)) (m:=42) (j:=84)
      (stitch (l:=(-200)) (n:=14) (r₀:=(-186)) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-200)) (by decide) tested3n4 survey3n4atn200 v)
      (stitch (l:=(-186)) (n:=14) (r₀:=(-172)) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-186)) (by decide) tested3n4 survey3n4atn186 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-172)) (by decide) tested3n4 survey3n4atn172 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-158)) (n:=14) (r₀:=(-144)) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-158)) (by decide) tested3n4 survey3n4atn158 v)
      (stitch (l:=(-144)) (n:=14) (r₀:=(-130)) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-144)) (by decide) tested3n4 survey3n4atn144 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-130)) (by decide) tested3n4 survey3n4atn130 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-116)) (n:=84) (r₀:=(-32)) (m:=897) (j:=981)
      (stitch (l:=(-116)) (n:=42) (r₀:=(-74)) (m:=42) (j:=84)
      (stitch (l:=(-116)) (n:=14) (r₀:=(-102)) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-116)) (by decide) tested3n4 survey3n4atn116 v)
      (stitch (l:=(-102)) (n:=14) (r₀:=(-88)) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-102)) (by decide) tested3n4 survey3n4atn102 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-88)) (by decide) tested3n4 survey3n4atn88 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-74)) (n:=14) (r₀:=(-60)) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-74)) (by decide) tested3n4 survey3n4atn74 v)
      (stitch (l:=(-60)) (n:=14) (r₀:=(-46)) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-60)) (by decide) tested3n4 survey3n4atn60 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-46)) (by decide) tested3n4 survey3n4atn46 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-32)) (n:=42) (r₀:=10) (m:=855) (j:=897)
      (stitch (l:=(-32)) (n:=14) (r₀:=(-18)) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-32)) (by decide) tested3n4 survey3n4atn32 v)
      (stitch (l:=(-18)) (n:=14) (r₀:=(-4)) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-18)) (by decide) tested3n4 survey3n4atn18 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=14) (b:=(-4)) (by decide) tested3n4 survey3n4atn4 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=10) (n:=420) (r₀:=430) (m:=435) (j:=855)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=420) (b:=10) (by decide) tested3n4 survey3n4atp10 v)
      (stitch (l:=430) (n:=420) (r₀:=850) (m:=15) (j:=435)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=420) (b:=430) (by decide) tested3n4 survey3n4atp430 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-4)) (n:=15) (b:=850) (by decide) tested3n4 survey3n4atp850 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n4 (X : Verdict) (v : ∀ y ∈ hit3n4, X y.1 y.2.1 y.2.2) : Strip 10360000 3 (-4) 1 X :=
  of_pane (span3n4j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset3n4
