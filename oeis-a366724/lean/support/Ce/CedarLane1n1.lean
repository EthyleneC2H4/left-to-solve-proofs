import CedarSieve
namespace A366724.Cedar

def stored1n1 : List Ark.Mod := [
 ⟨5,3,0x1adeb5e⟩,
 ⟨7,2,0x1fef779ebe46⟩,
 ⟨11,10,0xb26da2811d4a9de69d1661149ee5f7⟩,
 ⟨13,11,0x10f16bdf07c6334752a7bd6dfae533d714e80df6fde⟩,
 ⟨17,8,0x1fb0d99c5aa94b4733e7f532666dda7aaf22ddad456c5f463f0b462f20cf7f1bcc5fcc998⟩,
 ⟨19,3,0x17d27ecb27b243de66e41cacde9d02cbbf1b3d451b09fd6d67a86fcfbbf6f86efd62dea986cf6edd78ffe55bc6f⟩,
 ⟨23,18,0x22378f3a2306e4718c40654a67576eb8ee878ab6d1b221b3c907860c5d7ef430b194b501bfb23b6edede38d37b9fa59c5bc02aa30ac0e49f2ef4b58c17c299f26176⟩,
 ⟨29,10,0x935cad58e2d2e099efb936489aa0fd7cd261b153ac0582c0d91573f56cba33e94cd58b2fedd7502e16bd7acef7e4284392e6ec3f768bfb4f953f35de1789809fbd200f5567fedb04e706d1fc1d46204beca403b6e86b0a8761469084a373d60c082ca03db86c1171a1⟩,
 ⟨31,1,0x13ba26d350f0b470e52a7cfb02b02d14bab8050e97f486be09f06c1f6ac4d2d2c501a9432909ade0521ea479dc42d4d1bbd1857709c5cd484b4dc9d57c2dc823d5a6c0527fdf864f210dfb316cbf0b5f0befa26d367582bff4f20e3ffadaf5c97732ff40705eab2824efc1de549eaefb6b50d871d3ecc5e9d⟩,
 ⟨37,22,0x1c7202d5056ed28a44aae399a5ed5c9ffadaea07721f4359a1dee36547bafde5e4ac44fe53b78fc48279595343bdc4f378fc481fca74ac4575fbcbcc75343bdc6cd0d40ee43feb6bab93f8e6697b5555bb4a2916a82f1c8096fc5daaba6c48d9aeb8b9f21c4f65b2fbf3aed55bc8af84475283ebf8793bb66b911aeabfbb3f7a93339ecfdea4c55fce446bc9ddb37e1e23a941f58f96aade45bf3af2d979f21c4f45e6c48d9aeb5756fc5da⟩,
 ⟨41,9,0x16853ba1f6b44be1d9d824a8325a17b5c7bb4e4441a34b532af13e628c31342c1292e7f4f7f579dab62f37f679d2e7e794766b9b9ac985ee6f94c8a6083b4fc27a594ae5c94fdf0f039becf0ad693c5a47ddafa4493b98771cb3e9f72ba59ea84053a3207c098a973ea04aca83b50737d9e3a17fb7b5043847518afd108cd38e366a9ac28b7973fa6b04a6a8e6fb382a9e01dcca952ae9e675eb9bbf6bf6450eb66c7d5db073029578555c42b147abb4fbfd93cb2d845bc7c5f0b17c8face53dbf1af0934dd4521b43ab196c1fc847555e28d⟩,
 ⟨43,39,0xe2cc38baceb9e48745fac5cfec1ab8f144850925d534a048cd0f0fef854df1e819aff25d2efb394c1df2ae6cd074e533ebe44c12c62cd1cded26c59ca23a9bb823e418c6f9d0b66c6ab070560909193ced307fb587d7a3fa8bad7bdddd43f61f02a6578501e01d775df525e678774a5afa8bbecb652273b6bd6e6c1f1412f93a8f065906ed05ebc8aead9cfd2f3792d45ef87d69d8f5b3b7b7ca8c37fc41640e798e577966010b86190801ced55a8f2ea32a23f9d75019e935fb0c65483f7920b2ec4f4b45972c5f275417ba49c82128d19a6a9c422c5153a747c661b458fbc30b4ace9c598717⟩,
 ⟨47,25,0xbea5f23caa61d98fd01ea6086ab64ea7be1ed49ad734de9300759394e819e48aecbb913aace5218d7a3727ee175372f53ee6326431bc8d663d7e4c16bd1ce3af627ca6904d677334bc6048cc4f4805c505564938e86ff06389109b8ffebfe75c18ca0012c3c3f5d391f1bee6967a7e486c57752e9fd1956b44a096771658430a5553f4ea567363ec6f11a48dec92eaadafe27c63fc58a60a2b9598efa2d2614894857a986e6a8a8a7e048710e722b35c8b2e8d905814bb090e1933cd910e2d2ff17b3c5581d519e56aabb57cdf515f0f72d8878383f0171a6ef70254961c9205290d694d1727907875de04b9a5a7a192134de231f7572f3a97c731fd7db28e7038a58d8c214e08fed8914a69829b1f65b143bf2d⟩,
 ⟨53,5,0x3499db76a2e26c3e31578864332be8321068b90a91f70f6122ab428e1534b11be5b4e9ae4b3fe596e8af87d909f448146e2d44a69c639989049b207db11976cddc7bec0b5a86520330c33f469acb17e8d4e83337f8be9a333f1a3af4f331a346ff5bf61a8d66c712d8eb228fccfc552d665d9d67b284568abc0ea4a098b4461a1d4eea253f41cc7ae448b28d5bfa5875764bbfed3a340ff4c637b62ed9a2c05cc4c35527519a8a17cd9cbef576025e998941c9bdd3df620e4c5feb1b3e3b7b2a06e6282b45da009e62fb4865991f1a8872856c007304858f5d86aa72bb5168c55d1f15d7dd853ae3eb4473eb80334e65160931ad01b6d69bbcb07cb95149bd4f392ab1eb09c9d1038f5be75b68098e3a931cbc6a703daf77d67eb26e61fca50366ceea4711a7fc75ce1b1d3910a80c615b8c4cb31ab04faea5c20b9d62c9510c4e6fb5530266c25811fb13ca46fbd792aaf1583ba6849c18ff64a66bc1be02⟩,
 ⟨59,24,0x4a6091879a686d5dba8686102da11c4d61c7cf27e9f40e76bd410fda4391bd478c8199805941407358a8d95d5592cef7b625e8a6127290f6ff6ca939be522ce728ec51354c6db355d14d3221533418695dfa0e5363fa815fc6bd54a6eb22ca4ba5991195b6577daa4d9d24ece5649bf630aa1d620e00ae1ff22d30831fc8da8b7527f9f066ac6336126e518008f2f6f251b4213bf119259be97a567bae92c3fea62c6aa8b06414e3c07ec130c50d192b178672887a41a0af1925691ced2b6dd7b5e55bd74ad7938f721ddb23aec900b0f91c926bcff667bc1edecad05e489b9b535b80c5ecf3add77e6f0102f34afa7db1feb1879f262f6c57a7f61ba099669ab35330da6fcdf352fd43549ee7ae43a4b5fdf4da85fb1e27d59f5cc7f69d782b2daac459f029a7f91698418feae1f70199f6e3996eb417f4ed9280d4d04e85f248c19710708da8b752f79f04b6efc81113a05268b917f3ba4d8f24ea3a727ffec3e70b0a05cf614fb6ff87c82935c1d7f6d600522d2ed7fe3244a71ad71c3ea86d4fb8766695f44a53f5302c77c85bf2d4f5e6369f9fa1ce6a3ebe28d8e50fe277b70d86f2eff9d21d0d9c8a36a2dd49de7c18⟩,
 ⟨61,21,0x1ccfa355ac8a799a104acb7ffaddb3ed6e8a65ac5b1b2377294372a5e50da69cc86ab93a92606866214160c7bf4b6f3fe1ad1a0eeea4e3395f5b16b88fd470a5e8fcd591001c492f43e84501f7ac716647cc94dd2d25bfc443d396134fa553b6eb37c1879b96e005d95cbc325045df18612a02525393c078cd3ba3bbbe600b638e08830dcb543541310d41f998998d418802114efebe753d12d61ae98d48a9b9cfacde6d33d170ef3d43636ebf3a9d5b020b6193e23de728d44a7ef1530799f2d3e1bf2ea62c1a91a11f2847aaa6fb56b7315b0e49f0d79d33f8d998c5950387133d7f5d7f6495c9d561339301e7b53df55e13ba6d89a63bfd8f5fca436b6e3c9dc23d262f0be9a46edf96cec65e4a4e3e48d4f8d8040bb066e8fa337a3d62f9d27532f4a1d3a5f64b106bf4ee6b1e2eb77e9b7901f3bb6a6dc42f3e4f81c1c920527000f1ea20ff610cc8c7eba32a5ed56ed96eaed251a0e9eb9493e136ce5b5a8a05fb996430a4907d2641ee7c2e66c17902a62a9d7bde1371862cc59c8d93ce4eec1203db50d7b6be73e121d84d14a234052697ced4133e443b7f57b65734491a1610df8cacedf549464c6bf4ee6b1e2eb7329ada1a3025fe341bb6f733cf8ea69ce54b0432e6c45a822c16256ea1151⟩,
 ⟨67,44,0xf00524cc14b4b6fd84d275da0da06edd50e9de9bad3d163a3c77a77f90ad3dc6b7533dd9ec31547c8219bfed3e30eebf11c3dc43b184094d7f2be1f90da20929627671c96164b50e967fb74a1d71e3c0a8b96223988e638f63b98d3ab12864d555c72573ba7bec1d573cc65533ffaa2372778ecbe2fc6c5cd9be5f2b62f7a6f3313e29efe7e2cb986d9d8def8b66093dcce647f375287c79659e003673f7dece3d75e5ec2fcf2e4a718e95676d975f63a6467873177ce9cae8e5a5d3964433defe234c31170ac7e3eceea2bbfd0e2a629db7a2164732158932c302eeffda4722b6ff05c90ab832bcbaba35f45fbaed9ae9a0a64bbd770395667240a889019a77e730a62d2f260bb976d7a6bce4f4d9f72d0c3fdb24def236033b4494da508d8744156d3db00a1cd6cae3d7e45d85728c5b32d992e77a8752c2f7390495d9a7a90b99df1a98b0a7afbfe05d2b9ead548aff6ebd7fd38b2e9c419b2dfd3d0dfaf21cd6ca63d7e45d817c1e00bb681030cd577cf0c9b3e3dd181465803e74c9aa3f90b796e9f0b5bc1a258f131a9db78efb30a32922e1ffd0111b61af990bb097e404f13d633389e790486c1d63d7e45d81439ad95a74beb81e7b81dad3ac70e0a89d879b1b09fc55ff5b82a2f7c301e95e9861e4eb5b6e1a8f0c593b3c989fd37587d55abe59d3640da4b82ce9ddb873f740e96f5e7ab4ebc95a4609df02419448c91b55c6f66012b7295f3fc747e638febec29c63a559db654f56d0e9c6ad669cdd4adbb20fdf8d955f7ca39be33244bfb3⟩,
 ⟨71,20,0x19db4433a114a7e72038669541635260829c391e7754b701d4c1d00077807bb08a21d3173be85e5f6aa1941ecc82f46e244f5bf8396a0401cf126b99cc4295292cbf473989dc8a7e642f658601be19e29556791b351bff40d1af3179ecebd3aa3b4ecf8642f1a8b355eb4764e120a3a926c68c5bc604e1965a92aa96ea9d55cb3faff85dd2573527a2675b51feb0132162eb6ad138fbd6a48231a1ab95722176ba953ac0b4ef6f57c5de710ce1e040453da277b7abe2ba953ac0b5d0f953c4fe30d9b9342e696e65f5d968406d0b353774b1c00232036cd4ac717479726c3d29408cde772fdb6fea758863c608a8a98709f09fad06310cfd4761bf4efc61a4143bfbe520e0be42128d42f3af02b47a73959c083c71930808c7eb0216364949bb679b9ba1bd8f2cc2c3d78a93c870532b93c7f1d120013ec9d79be272210021afce24d7b5265682f0444fcebafcd15ac2c0a5b43b3ea9341deaea24f3fa923a32fbff164eeeb9bd069cf527bd563cb032c68887ed55cc9ab619ee6463f4c644f32221e0f8bb191ed6be43481c6528d3659dd453ffc477a9f26c58eb3ee11c90f810fc239308aa6568f7823a8386a78a5c9a4e0a28d073221efbe309e3f3926beb7175e5bfa116a85e68018eb59d10a0682525e98ad1d90a308e440084cecfb13054b45bfaaee88847c45b7e5ba2770367a2b524bb6189a7bae3df6e212ec4e7d3a2b5b2c4dd42df9f2680c042b9c70fa6f11d7007148e086bcca52602c14cb3de72179d9af188684f65340a6495399945522223d7795a4eb482de007bcf1f625364b8772b67cc76db32437c3ddd986e876722e0d4f07322501df96c585a494e47be89695e77901e625a0fd14106ec4ff71dc78ea04b4e7⟩,
 ⟨73,16,0x1c6d7be1ccbe62192cbeb1939bb0fce2fc37d8f39b0dd998234a5f3637d3e1cd4e6c6846dd4769581e4ca4486b30612935389d431701ea24ac67ca1b7ee4694c4d74b54f4c231e9e498d199970374b93897d95fd45ba706ae5880521793f17e6ebdc0f7710f386fe21a4ce1dc1ae500b54b6cc528a46e66e4625a51530c4a38234b569ea48e1a04539a573ca376fdb056edc0d83aab0826467542ba99ca8fe2cf933a0666516e03006f70939e508ba3afde5ec0495eaebb2c69b7289e8fd522744dd4d637b5310a950798a505236c49418fcfc954db5e095807d9a2ca3e82efeb7d8458f78d742c671bccefbb4b590c3351174c16850bab26dcd9ccd119b10c03f83c48a66cd4128fed880a251f97281ae1c645702b52df66fee37cd81d66c6a95506021ea480de9efd7174aeafe2ff7cdc3b0ca8cbd2e9bd21ce3b3596db243a9bc6ce98df60ab9ee7bde05c28a4cb9379d1ccb01a190579ac8f0cdfe5d154728604aa4bf7eaa46ab115c3a27719dc8bec532c1fb41a27018d893af65e48653ffd26fbc5a87a570628ef64fc4eccc9e31852469dc5f850843acf9a6292b19f286dfb91a7f78a235beec0fb730bd03eb7fd1242dea4b3f54e869b0ebfdc1f3de3e18c5db57391ccb3ad9196c65f37cf68ac26e7cbae692e4aedb6873dda6db42326cfe98538b05807a99e317063ea6a9cc19b8817b6ab8b317936f73f7890d6c1096c6a11a4a5777146b79720bb32897f7731db4fbb17af41a17877c2b983f5289c3bed6fcd1893cd0980c5422be374ce8bc677eed95f43a88463ecda73595474a559881ac21deab93ed63cdca8376c60df58fd879badc0c4456bd4352d9621cfed2d8598c8ce18219d0290ef946269953721f2141f79d23d001e113684b8bc1cd284f8cbae497bafa22a32e1e6deca3ef3656c69f88fea0660f8⟩,
 ⟨79,42,0x13c2d4dc1a95c3eda2e9a3b6f7dfa75c159bc6a9eab4c536f4a78a3d935733547cfc7252af5999771bb240507e9f475c966a8ffd300cf3661840ef8532ff7bcb2e3aba378376b3a5b6876e739c250bcdf40c485fe55f951d09e1ac98e8e7818a309a4720b5e4bcda6b0b13853e8f92e36103c4f1396c9b556364db048358571cd944a9c47187e218bd43b0f5e366a5dcf9ef50b3d284be322ebd549eaa35b5eb01eff3b1cbb20bfe525f382d85d504cb4df846a782afcdb3d2b33c861073fcaa9a83f7997a7e04a81dfafd7eab99b22fc014c6e3ba44d8bad1bf68b604094f3e1e565b52bcd01c68ff4c6f38328b6f487a33272181994fb7665e64da6d4e82db9be8dcea3e55abb603f7669fb567a9baab69292653f7fb0dae93192a1dd0eff0ada1da256a498fe75a828b1023bb2c2026e5bdfdfca0e5cf704bf62099cef6a1b73a793ccaf043480b0777f13dd6833c979bc1bb1ee541943ae0561dc2d96055af8ffa111dcb99445c4240ef033bc231b3bfad4a1be977d520d3f8e5b7964c2a19a20283f4fa3ae4b351bb3129818453b6bf65796075b1af52ce6419d018b38d5384caf8a340821247d36dbae660cff4dc8047f80e000b64341159c9afc657791574ccc543e3ebc41c45f07416bef1137bbeef71571b55c6b68d4e8a59df288019d9c3e0d6c9d66e5730fac187cc9e9dd9eb2c0ab460183c54e05a3a5459e7e1b829ececce2ca5c92402882efe847dc33b87d9e2f92f1b5c124847452d50f20b48f9648f7dec78a6f74f98889ee1cb74bb8486771d124fdf991dde3a70eb24818c1f2e8b1738e93d8c501c918a379892788d85fb2d61f4f2339d3145adc87fd0f4c10c676a874b1fac3cb7a7aacbc7f0413e3864e2f5c42bc248f0ba16f68f44c8ecda8e38012ec0570da4a77408e342ecf0aeda7e425604ae04a15a4a79ce635bdb7427d65a78c9d0dfed5a2c8955f6b3d68fbec3cb40eb74ec0b96809a0385389d6a5a439de1182f689ed628d408b0cc2e998ebc72d390733a0f7c60ee05028f01566c2db94e9f2c5ffc69f85387cb50ab3b0f11b8ec4c52d9541f80b613aaecd7876b0842600c33ad0761e⟩,
 ⟨83,13,0x147c8e86c09949bb1be0e1c40ce985e0497b17dca52291fa586f5a8106b0352d0669b8b6a23210bbbbe254af204a7757844aa9cad754a30317137b7b1a49e9b505b9808ee220d385c4e9389ad9a4115fc92d0c0bca28edae724875ea81ee76970d143a77ed307b5f4abca271df99f8eb21b16c9e2d2abbfe16580694ff49316e6bf9b9cccf32f1ca61228c645e398628a95e48041919e3f544432f2173f3ad5148db4e42426e179e4aac59aa3789d8f0eb4ef1c21e9a6de5dfbf94b4f41843c3fe6b3f9da30528c21c91536a65ed73256592d5a415feffbabc22bc8bdd58b7678085631656f2d6fd266e5b5c366075049529ad78e26aa1f014f81cc48fdd12f10e01c8f4af77258ff53da15868c98e626ac6721e5ebbe41e03d3c9ec2e368f99b4f7d4e91f98ea70580febc4b9c8ac5cd29d008f09095d33015eaa8f72b728a053d352db7b9cca05f48f9a345c20f2053f801cb83d8f85177e1c44e4352b0a8287e60f45c5fa7854665dde73b452cac1dae087fe9f4079555c88face23e6fff3a71cde136e815a8466fd031672ac09ecc3805195119d66b7f9d59ca04b7a20911b4bfdaa0c08acdf00e353c1319f4dc52f247b95525d664049b61a747778d4fad1e7b25010d363cb6a74c2d6c596143680c2a18680767b741e07031fcd2e16a617ea6b6b78b86d93aa8df6d92e6e26733cff19767ae2e84d04afc10e17022c30a8668559d6beae8578d4b1d65dd94a37f7d98a2efe040bb2530922ba0d10df2af3e57bab7194aaebee772bd1c3167b7106c752363eef48b45ed56809f3c9003d68e41c1b83f4244227bd313d7f14b34925aa37125803fb23f64d3b0c7a3f16171f7f60c3288da723ab591fc18fa05fdc0435a6684a5409e800650ad9e5d7d11fd07d2d64f6f8ac02c218014a56199d2000c1bf0e8e3edc89d3684d816f7ddbf73f08cf1a5cd841f823749e477d20689338b33c26e70608bd290e1c2201ed2f9b152a3099922dfbdd91053053bbd36a9382af7aef840fa07c7329989643c85fad91f0c582dd232b77d9714615316e56a72035e8d26dc4b2529637324724f45c8f025146600f2b47aa9a8e5e41ff2e4809e012e761d03c94b8ad2151b2e2d41faa12d6a2f4cb7cf4fc357ea7b42b0d19d2bddc9638495550485ff9dd472a0155a3b9a615c4330c10706ea9be776bcc115b7c0b9a50eda8b6137da2daf59f⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n1i0 : (stored1n1.take 14).all (genuine 32 (-1))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n1i1 : ((stored1n1.drop 14).take 3).all (genuine 32 (-1))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n1i2 : ((stored1n1.drop 17).take 2).all (genuine 32 (-1))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n1i3 : (stored1n1.drop 19).all (genuine 32 (-1))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n1 : Valid 32 (-1) stored1n1 :=
  convert ((combine (n:=14) portion1n1i0 (combine (n:=3) portion1n1i1 (combine (n:=2) portion1n1i2 portion1n1i3))))

def hit1n1 : Ark.Hits := [
  (8481313,-150,-1)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn652 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-652) 149=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn503 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-503) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn466 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-466) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn424 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-424) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn386 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-386) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn346 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-346) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn307 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-307) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn267 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-267) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn248 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-248) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn230 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-230) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn211 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-211) 23=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn188 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-188) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn171 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-171) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn152 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-152) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn134 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-134) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn115 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-115) 23=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn92 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-92) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn75 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-75) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn56 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-56) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn38 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-38) 34=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atn4 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) (-4) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp37 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 37 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp74 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 74 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp116 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 116 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp153 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 153 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp192 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 192 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp232 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 232 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n1atp269 : Ark.batch (row 15630000 1 (-1) hit1n1 stored1n1) 269 384=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n1j0 (X : Verdict) (v : ∀ y ∈ hit1n1, X y.1 y.2.1 y.2.2) : Pane 15630000 1 (-1) (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=518) (r₀:=(-134)) (m:=787) (j:=1305)
      (stitch (l:=(-652)) (n:=385) (r₀:=(-267)) (m:=133) (j:=518)
      (stitch (l:=(-652)) (n:=228) (r₀:=(-424)) (m:=157) (j:=385)
      (stitch (l:=(-652)) (n:=149) (r₀:=(-503)) (m:=79) (j:=228)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=149) (b:=(-652)) (by decide) tested1n1 survey1n1atn652 v)
      (stitch (l:=(-503)) (n:=37) (r₀:=(-466)) (m:=42) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=37) (b:=(-503)) (by decide) tested1n1 survey1n1atn503 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=42) (b:=(-466)) (by decide) tested1n1 survey1n1atn466 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-424)) (n:=78) (r₀:=(-346)) (m:=79) (j:=157)
      (stitch (l:=(-424)) (n:=38) (r₀:=(-386)) (m:=40) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=38) (b:=(-424)) (by decide) tested1n1 survey1n1atn424 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=40) (b:=(-386)) (by decide) tested1n1 survey1n1atn386 v) (by decide) (by decide))
      (stitch (l:=(-346)) (n:=39) (r₀:=(-307)) (m:=40) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=39) (b:=(-346)) (by decide) tested1n1 survey1n1atn346 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=40) (b:=(-307)) (by decide) tested1n1 survey1n1atn307 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-267)) (n:=56) (r₀:=(-211)) (m:=77) (j:=133)
      (stitch (l:=(-267)) (n:=19) (r₀:=(-248)) (m:=37) (j:=56)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=19) (b:=(-267)) (by decide) tested1n1 survey1n1atn267 v)
      (stitch (l:=(-248)) (n:=18) (r₀:=(-230)) (m:=19) (j:=37)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=18) (b:=(-248)) (by decide) tested1n1 survey1n1atn248 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=19) (b:=(-230)) (by decide) tested1n1 survey1n1atn230 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-211)) (n:=40) (r₀:=(-171)) (m:=37) (j:=77)
      (stitch (l:=(-211)) (n:=23) (r₀:=(-188)) (m:=17) (j:=40)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=23) (b:=(-211)) (by decide) tested1n1 survey1n1atn211 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=17) (b:=(-188)) (by decide) tested1n1 survey1n1atn188 v) (by decide) (by decide))
      (stitch (l:=(-171)) (n:=19) (r₀:=(-152)) (m:=18) (j:=37)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=19) (b:=(-171)) (by decide) tested1n1 survey1n1atn171 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=18) (b:=(-152)) (by decide) tested1n1 survey1n1atn152 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-134)) (n:=171) (r₀:=37) (m:=616) (j:=787)
      (stitch (l:=(-134)) (n:=59) (r₀:=(-75)) (m:=112) (j:=171)
      (stitch (l:=(-134)) (n:=19) (r₀:=(-115)) (m:=40) (j:=59)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=19) (b:=(-134)) (by decide) tested1n1 survey1n1atn134 v)
      (stitch (l:=(-115)) (n:=23) (r₀:=(-92)) (m:=17) (j:=40)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=23) (b:=(-115)) (by decide) tested1n1 survey1n1atn115 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=17) (b:=(-92)) (by decide) tested1n1 survey1n1atn92 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-75)) (n:=37) (r₀:=(-38)) (m:=75) (j:=112)
      (stitch (l:=(-75)) (n:=19) (r₀:=(-56)) (m:=18) (j:=37)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=19) (b:=(-75)) (by decide) tested1n1 survey1n1atn75 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=18) (b:=(-56)) (by decide) tested1n1 survey1n1atn56 v) (by decide) (by decide))
      (stitch (l:=(-38)) (n:=34) (r₀:=(-4)) (m:=41) (j:=75)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=34) (b:=(-38)) (by decide) tested1n1 survey1n1atn38 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=41) (b:=(-4)) (by decide) tested1n1 survey1n1atn4 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=37) (n:=116) (r₀:=153) (m:=500) (j:=616)
      (stitch (l:=37) (n:=37) (r₀:=74) (m:=79) (j:=116)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=37) (b:=37) (by decide) tested1n1 survey1n1atp37 v)
      (stitch (l:=74) (n:=42) (r₀:=116) (m:=37) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=42) (b:=74) (by decide) tested1n1 survey1n1atp74 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=37) (b:=116) (by decide) tested1n1 survey1n1atp116 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=153) (n:=79) (r₀:=232) (m:=421) (j:=500)
      (stitch (l:=153) (n:=39) (r₀:=192) (m:=40) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=39) (b:=153) (by decide) tested1n1 survey1n1atp153 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=40) (b:=192) (by decide) tested1n1 survey1n1atp192 v) (by decide) (by decide))
      (stitch (l:=232) (n:=37) (r₀:=269) (m:=384) (j:=421)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=37) (b:=232) (by decide) tested1n1 survey1n1atp232 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-1)) (n:=384) (b:=269) (by decide) tested1n1 survey1n1atp269 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n1 (X : Verdict) (v : ∀ y ∈ hit1n1, X y.1 y.2.1 y.2.2) : Strip 15630000 1 (-1) 1 X :=
  of_pane (span1n1j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1n1
