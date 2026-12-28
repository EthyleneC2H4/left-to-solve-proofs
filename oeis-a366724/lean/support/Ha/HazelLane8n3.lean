import HazelSieve
namespace A366724.Rowan.Hazel

def stored8n3 : List Ark.Mod := [
 ⟨5,3,0x1177196⟩,
 ⟨7,2,0x7ece78469117⟩,
 ⟨11,10,0x16f38b2dc7365bbe28f7dd516db8e2d⟩,
 ⟨13,11,0x431a455bb87c4c48fd09420a3690ba336299cbecf1⟩,
 ⟨17,8,0x1e8c566fa1ef2ef81779d66d9532661b96f7f61f7d5ff8debf7d7cfe7f46339a494abeb5c⟩,
 ⟨19,3,0x16f5fbc948362be9ccc719917f23be8a5b7e86de8dfd76b261e8aed668dcd0aedadc943bd17fa60fed57209c196⟩,
 ⟨23,18,0x1cc4222bbb0ab510da450d4ec816ebf0bf884c6974dbb0bbe6cdb4a84a2c603d506ff56d60f2449abc390825ef884456efe2c2a047778e2b5dd88b5a54804f081b63a⟩,
 ⟨29,10,0x16229eee63c248a7f579e2a6c1efe60195e17a24911ec0c464b15b05f1c29aabc05555cf3b3c6918ab78fb691e3b6208daa31d91de38fa90a7a7ad27ecfab743585d7785e269c601c11169e9b67d1368de167752d1e1161b9c7f780b481e5658cee01437d3ed0c8cea8⟩,
 ⟨31,1,0x1a8f7e487bf6557d54be19cb04ec2c62dcb7de201d269b5ee7d73d0f441bb005b1e2e1c9c36a0268f36b491a26013f291dd10ae63ff8dabd1d74ac1e42a5aef083ad7c8478d797ca9c5206e108aed7b53854c74c631bea9b959352212638e76b7750c9b24daae3c86dd876bb50e83a9c14859f28b015abc51⟩,
 ⟨37,22,0xebb5166f572415579aaaefa0c797fae80d8266c95e6950aaf3572416f31ac806313dad3bb9a94dde2f9769394d5d35d5be9610846346a4584c50dc01ccd8765844fedfa29d23ffa5ae912135236b406f054604af226e934046c622cd2ad4a1299653428dadb00b8f2b7f739d1f55967afc547f855b752e466c3b87f1412b2125ad94a5a465c19df5f6a639709e47f48e1228e5450235a4a2a81e2a9e871b4f1623604d94d24c526de02a09⟩,
 ⟨41,9,0x737d9c15a8b7b7fa17195faa7732b20a16eb7c2efb529dafd565ab6c093b3f27277db6f9a0e6265b77fe405868092b50737d9c4c8a6083bc949bd53b4f45fcfe9a7cb4f2769f7fb487067ff2e5ac821997d8950c0797bc93a7787df9770cee4912f7b6ba9b22ff075632d83e2e3c84493bd2937aa769d5c92b78af46fb8dfdeaeb3fa41ba7932df62c940bbb413898aa342e8b32e4fee4a9a35b43d52819c1643e56fd3ec742ff6f6a39fd356df5f58e98effd61701d0b5f2cd79feacb4d7d333874753c03b99528fa6ef6471fc15a839bec⟩,
 ⟨43,39,0x131f7f33711c9d6554d84b4f9b4c1acb2901fdd9c4008c623cda6181e90053b967748a8f0f20096a90b59e24eb55a0bfdb4afb33c245a285df2eefa382dea3a495dbc54fad553298e0dfdd2bfbb66d433e0666aefa834e23e66d92710dc28c46638b8e8a68fdf0a0ae7df8e2f8e5d3cfcc9b6e713f8f61beb35c1de08204d63f2ef3b3c95da590c28a4a6c1753d8734b9ee5972138b7fad7d753f3b1eedfcd476432574baef7ce2b150650d9ce4754f4cc9eb46cd372a097046b653beab6fd99ec5f8977dc2f996610058f33debcd1ed3a77b1fe8c66570085904b31ddf676229880475f3c86af7⟩,
 ⟨47,25,0x148814bf5947a80ef48924cc75f2a291f814d5f0fdb78d4122bb2ee44cf154a504c1526f3c86ed383ee1934483428cf9a6501366feb3588d8805452106b67f46768fa3cdd226fa6c3318f8d599aa45fb370c58cc9a34e4b10f875e2352a0122f25373e2c86ee29ddeacfc552730fbffb688aa9c854adc8fda0cc9e7078facf18d9345f2b22b437797390a99cfcadf3a65fa8a4f69406c1c958d2a3b9e84db79193be71977e7edbfb5768651514fc0939abef32a6d09aebc7c0a268ac1671a92a2deda3d6b018c2c3bc1a0a0d22fe6b0abf0df53343caafae6ff760e87e0452b0584f5145c729d4f7d21a8d897fde4349a5f041f2c6202b18e92f3012e90209cc6b70dd4cb36e8665d2425c8576598dc2f9795a2a7⟩,
 ⟨53,5,0x15c577a5ab1bf29af3948882274036e6b771f2a902fd03b7aa0d448373b26fa6154b284edf827fed6b1322b4e60fd4aa81b29c68614f7b0d2cbff25e008ca5cc7fc9040847ce2b9a613de55173c25db3520d9aae8ec9050a1130a697af41a882fd03b7aa70a8a166332a29b3880606e6612c9de82a862b5f0d55a14b21fb80a965677292f8cb779a8fece73c346d87fde2543d6871b9254ed0497439c94a422bd955123005952e3e9049cc18f97ebca02556b6519abbe47d0859682a998f339180847bd04aab91420e530263d4e6d3120a70973cb4642157f90046651a483ccaa643568ac8be06bb868fc5c3fd823c76c87d70c8f780c119ebc7bdfffa670eac3ee5cfceca3cb2abb67695e9def4b66e7ee05e75f95144168c4e678cca8de980f521ad52f43fe31d12a2b0f948f93ce90b1fa75a8c7f3a3e2801d9645aba506680f6ff35fc6751ef4618410248a31c99430ed454aa61bba67299d3d926d989e⟩,
 ⟨59,24,0x175e2fb5429e9bcfa5f8ff57ba472b74d91573571de2fea5e489c1bf2203e56dc2b41ce9820b5e0daaaad2ac82e5d0f6dca7acfeb500e19c50be65009e5ecf428bd5b2fb7472a0778cef9c6c29441afc647ab36735ad6dd8f7a9b0939dce61581d889b5cad1f39eaaab246ea2ca987ed22814e3df7d6e30e325db34918e690ca5ff9ac57c883bd329bb9d190b8eda2794a5cbac5c11af2941cf5bedeb053c4cf5d65536285cce12f6a3730a9bda8e4e549114f4836369d840875eee40589884b94cbb1482af8132ad3e1fd562c7af9de7c1846d45ba9217da05babfaa16336feb0c85446e6fdc157b1b68e3a205d9c9121db6b04bd5d7c3457f974ee2b9ee19d64ab9c978978fe64df14ec30b0784a5021ca03dd78d4f346ad55957cdbb7be1770e4864e0886bdbad040bc39b59f90878016474b6751323493e458dc0bf3892f89adf100578f9a26b22c0d19498de2ea3db97b2edb88e93d46fd16e657d86f3af650c9c53edf7e05ebd003328a81fa80eea196ce4b3d8da4e11ebbe8391a1e5dcd4eae6e28fb1846ea42697a94d510cc7aae993d6361f1fe9f733d1ab49a1db75f50fe8aff5e3f7c61a0befadb5e999206ed814⟩,
 ⟨61,21,0x1ea09aa2f90fb01fcf59d2d17d5d9c3cb42aa86176e231bc26f138b20b28d312c34cc3c57daaa29a3bd401672204da92c250fcbccf16d8d4b5fbaac1e5ce3893dbd64edfdd2f25e37fd0bd4cd33205f985ff45d7198d0591fe1d0356b682aa7e99bdfa569837153d832d7ebf6cf41236e7be82c71d1a3800b067b645ce394148e90a454c2c1243d64b2d071fdeeb35246b44f8571b1605d03c83d45c133e92ac1d4f92df6dd6240c67181e729170dc67ed4deee022bd03998957fcf66483040aa15d329c7eba34ace7623408a5848d9cba99f3c148d495ae82041b196f6a781a335c7005baf87be44a33c3aba6cb3b568995026b544effa2c8af5be6104819791f8732bb6dedc652ab60d7221132d84ba43698cf3f98fb13ac651257869f769dceff2457174036268514f37364eace43e3e359736f0bef48efa936dd45e98e164fa3693d0d1eaafaf7922a41648c2d8cf7c3a9e0d2731e0c6e389819d06aa45accbc85a8dc01dcb1310461ea8be39265d2ef6d28b3a7d85eb389ba2b33f926ecdc0a6d1cc2f9baee92f4fc981b478924c0f659f7c19da8ddb2e508024c800f7911b691302ee34f26c124d978d199cd937262c01fcc64e7918ef5e5edebee3220edf500b1b5b990c84ae1c79cd62fe8e8a21⟩,
 ⟨67,44,0x173d52ebbc9388ead9e703497609d9d3ffe5514199310b46a3b9f7db5d1a0b52b1fd84a28b71ddc783bf1e7b5427ff5cc8685fd04902f279d235cb4c807c35b33a9ae61c77ba05cc24575574fd6f5255880a4d86f0163666bdb7dd348dde380c4e5388a8506de6c95d2e49ad710a1d2d65c5f44a5b962743a777a456b034f352a8450ef595fc900a163633e5ae6b09ae10d249ff3d6fb95121bfee5f6da9ce8095266ee95d55669e8311faaea098e0a130e8db94153b964c49759ef1a66eed37cee36811fa84cbff2a8ac3ef3b53cf6bf060353b56569c2ecfffc5fabf70a12519fd1bb028735b298f5fd17f14d4db385951b18bd4e73ea1426d78aea52be23615402912a3834e65edd9a789201e9a71fa08ef3294c7f49fbce9f0be17a14df37f653061ced1fdae8cb8fdfad704469c8172e0d8da415517759fae44dc7faadc32f1eee6fe222df87ab5a4e6ec9bd1f31eef702485b3719a7ac54125cd6b7f405aa811f5f3c41d9bd905bf0371a092267e8c788fc1dc39dbe0845a2b12ea28ebe7aef1eaaaf385c6d7372259d0f06e6e0869a6467903f97e1f8f072eb8714a02e9ee7004e548288db32ba507d4111fedcff459698053f54aacf1a2a5eed4f0cd394aea5ab26088817edf8169e48c405e681f670eadd183462888570cc6381932be688418a2aa76ae75e360f2f4f4411752e7a2fa7ec44407ff5abcdd2c449da2bc0968a74548bb48f878b6e86fed31faeef4ad18d227eb72822fbb01334300bcb824dc9fb7b3ee6bee0822a9ce3bf3beefa⟩,
 ⟨71,20,0x1298fe921a8caa0a3abb49f63a7307e33becb52cfbdb108b65f08491d2b9a16d6fa7eb7bb5a1d731b2ce3191c2f2c72309b5f88df5ec3d94992c513afacdd72706179b877c97a7d4e5fcb05d83dd26d3e6cffc12d8711f7fe6032a07f251a8ae8d34a90d2eb64573f42db8510e98b0077807bb0b1dc4727f918e97ff3b5ba9a62cc247185d44af25c6160e34dbaa53d25e0b486d8736d6df5f11d7845ba90e551622f87f7654b3ab3b60e5ea3a0e2625a8f325ce49fc70824297ac64c2f6d48952cd9a19df69d823832c7b91b3e1a99725811fd6ecdde968ba50e19484792f003de78fb129b242bd84be2b81191ad0645ac0f28bd5eb536b5b426f4ea011121047de3a14023789ae4b407da03e3a14023789ae456ca0f07a142e00ab06926e1c33161029d2989fa723ee45f5ce95532cd2c0cea24faf8bb82f25b8ce4be9628ea54d7c557737a8c9c85cda45c7022d5f5b358ad12bebf9f5aa01479877170d80dd96373d2ea324966a98b1c6467f2ce179460093c1648ee0d8227b75b15544a92991057b7af924b94f10004c26c56ae39f94ada8f724b9b90cfa995c9e3f8e890002accd0a813489b94a08acbe82f1ca9fd3665a8b2fd82fe863fa5b47a7425111f900bdf02333831b25a3460af81a558e01fa22bd499cf2265051bae5b36b23eaa08e1ad522b8270623d5d4f2190f968e6ad823820e12f795956fff192311a62c0cdd7abf7b2d19d75ae5619a4e72f83759ed3132597c285c238e64a5f41816e169f902326d5810b902263c885dc5bcf3f3d05bff1483fca58919c0ca27004b6ae57f11cd6e3f3b3e61299349018ba11bfe972a11f4daa0c8f495d475ca6db535e896349f74cadaa8b922f5bbcad84232c18772a3052⟩,
 ⟨73,16,0x96773ff3f0786c7592b0900ef3b639081d5e8ea753d7c95bfcdb41ac3892bcb5696672880ca6c16a209a6df53401a3b2baa608d84c4faafa01fe3c317fa6711df32469dc5f850843adc333e605e4d045514995031a089b8dc8fa24fe5dccc023fc26e903c5e3ab95bca19f5657af9ac2f7a8502c488fdb42326cfe9839eed36f015d481550cd5a801b6ed8791a482fadd2eb8c8aedd896af8413a6ca5d046b7a0060d37ed9c75d9f0687ba4c943abfd19fc9dcb056c73807e2551fa3941486782b79bfd65fe5a95c58b28a5a7931b7e4b5e3bfc6f1a00d0eb8fcec4cf69c9b701ed625d827320dfd1ffeb4e4d9c19e7967b7f7a0f0bb322c83bdead5876dac8392ec84bac28f8410fe38c4a60d4052af3e561e0756141fb546bd9d26f7dccaf4957dc6648a0bfbf74a4099d345c986cb648b51d033fce6f18c575318cb1e93843c896cc32ec6e73af3d254119f9e97ad8ee98f95232989302e48b639c44fe5b619e4fcbe8eec0d347a02a503e007e17371754b2f04c184ffe7bc7b55f100d085950b51f31c7748bb2acfdf859533fc74aaa9f00f7537f90a39605ffb4dd80b6dda1427f73269423d702637a35d26ba1b75d736edf60057883e7390e9ef65036254f8cb449d03246538c0286b8493d0d8cd905dfd6fb08b1eeca3f5dcd2784e0e4fa58d6783c41bb2bb1601ba4c68d8232347cf263ec56d8ab7d37cb612b916f33b6096c6dc494824b0b1b546d8f387efcfe0eff5c36585cabf79f9c532adb53225dff70bb6f91c831ae53d65fad393664e641bfa3ffe842dff84562975bf83315536240651c10a5dd14b2d8c572dcdc81f457c1874f45000f792e2e5f2b1fd1f318acecd8c07229849e9bd724265f87fd4acba2b2c152d5d040a69be69061d4c26a74a16e094664a5d52686a93181e022cf3fafc144b28666df8⟩,
 ⟨79,42,0xad278a9818e2d9a36e0afb7d1cd3cc31843c1cb0f158503d810099b99d7957539000b31cdb78a92c1b6f49bba29ecad9acffdc3f56dc037e0e09d6cd2fc716049f5950540bc91b34ca10fadff53adfcde7083c79b158f7ebbcc60e1ea4a991e51d37c77f6d0050baf9b58b26286fe19899f720fa46e31bf94c2b83e1bead6ed1b3b2b508be25fb61451e83d7d2eff703170b4f7ddc4e219ed6daad3fb785f31a93769cb94fef2b58536df8040e3b26b070047b50a442d177c9becc85a2846923c7f0ec2ad1857784f0c1e906b9fb18f47994851c800bd8cfe4cd7e0db1ba86ae62e00664735e00618f72148c391c35dcef137733e0d1be68055969bb7b2307b28f8d67154c3d6ed499ce8e2df1343eb28ecef4a4b2ea7ad6c1913ddfb719809ac3dea2fdf39aef014fdcd3ab75cea272e8450a3587b19c193c92141d08b66a295aac430469bb2c7cfe2c32215614e89d66ab7563e712512706891b8b3f8d9484b49d4d51898edf470413181f498ff17c6d3e0d748e5e33ef1ef46d22a6dd60e352a800c5119a905ebe35770784a552e40fe634d763714dcf21152c80ff9172b1fe1ad815101b494342f68477034e19d78ca682e99d8b81ebe14d0617587d146ea4e30d3ad991bd6c07b9707c2ebff76756ad578fbcb0847c8504304daad3bddf68c8b05fab0f9a2ba17dea67df03d961f83537900d97b6da274376cc63dec60cb5e478286b814e59ebc774089d6e65e20818ca1ebc3255f74b1ad2b3a5f5773b3aa41510dd86504514b82228ef6d31168f228f7ceabec057f20aa304381cc7cdc49b2cf86948aefe169d69527ac85ef61f44e4e4a4ba18cc984eba1448fadbd450df9fde0ca7b950042e83e231b639c45db7c310129e2aa79922f8f0b00f2e20a850f159622fede2a7f4db430800408e7fde386a1a62a5f8003d4914d7435237b38dc10060da8f1ef832e9df2143dd3e06dd1fe10585b8c90f512459297f2061ceba9034429b310a79d5461bf4bcdc9858519fb4f07310bf51a5ce9abb16d59be1752332cddf7033936bf2745dd5028d94dc2a3791c6fb3940c9fc894814d6f879942db7c6743e473ba36fb6⟩,
 ⟨83,13,0xef2a005716f0460283a8ea435fec17e3e33f75bc1b95faf767b571b6bdc2b2f450669960d776b083e7dc9bbef0ddd87dd190add15829e7a2c2faa3cbf751f0618d0c21ea2317451c4ff8dc00b246a01fea76cbb301e4e58bcaba5a36156ea8c8a36287b0f6ef59edad6dcd43a2920c0e7e32f6182948d117fde9492cfbe50493f2b4c6b5dccb94e0e2994fbe9b64b1454f02f1bdff2a0cc5ccacb26fc1eca528b6fdc1167375c6f56797e48dddd29fca9f8fcbc90737d794b385f053a14886b3fc4ea236554aeddff6dae548d6c9173e9c778896871ef97425c950f7c2f302d901ba2e123b8174f391515081166397660367b3ecfb41f18adfbbe622e0d3fdab76ed46fa35349b87feab1ffa21e5092ea2b55eaddf3c530f1fb5e20fddea3930eff3b9e2b6862652d0eccc4ed216a8e0c1b13574dbdc51b0762dce0a1a4c4fd6e28570aa7e86ce679cf394b29ae8976b08819b9eddfbb8596cbc62bfa764680ae4358bf244f3dccd48d3790711b589b0a949299debd8695de58f5d104e6c700af2a88e68e0611da9d4f26c2586ef17c2cf4e5bcd02c733a6ab1671939d9df06f521dd33ca6b7fc71fb83f263cbc7305963ce0544f38daba68eee3aa8d81cd597c719e46679ac99f2d362d0daf28b019b128310e7a5e2c4db4d77bd66b8891fe1816c91c02363c1d9759cbf8e776e04da3d3da698cc58d23bbf460df1d756a65d26ebe62340481186bf381844445ae34e4ad9ad5f80012fe24787fc568243465b9dbe4a665e0c087d5d4910d1ecf5a68c9bed60de1e2534f76581440ce9be2ff0b4bf78dd6838314ad21b8adc301a07a84b876dd7708041e1419c382b5ac2daba05997ca12352e1b3f2c81f43aac5bd17250b82979bb8edeaed853984783796676594cdcb07275917c3735e96af30cc26951655f10c6b126a09f9276374546e37bb6ef8186cda7d6e6777896c1e2f9da491e380d970e0aa5a7a7895b451ab452f0f262e1bcbbd53bd1dcb4fcf53bb422d5d8b2b3d543de21dfa50aa325e4d34037dcc1c126b39e02513c9cc6e19e2c32058e59a1b08a2ad7b6eaedbf8ee15bc407bb4dd829cfe73d400d91d6b56d550d8533f505b826d3c2b53184b4de41aeb2efc9628903beedc5abdb5af74a72fc5d675e9a8e93e34b9e425d713287be087682daf8754f60b60fb7448500d51234cfc0da3b51b0087d313dc7f24df88⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion8n3i0 : (stored8n3.take 14).all (genuine 32 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion8n3i1 : ((stored8n3.drop 14).take 3).all (genuine 32 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion8n3i2 : ((stored8n3.drop 17).take 2).all (genuine 32 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion8n3i3 : (stored8n3.drop 19).all (genuine 32 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested8n3 : Valid 32 (-24) stored8n3 :=
  convert ((combine (n:=14) portion8n3i0 (combine (n:=3) portion8n3i1 (combine (n:=2) portion8n3i2 portion8n3i3))))

def hit8n3 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn1661 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-1661) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn1241 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-1241) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn821 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-821) 388=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn433 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-433) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn408 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-408) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn377 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-377) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn352 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-352) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn321 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-321) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn296 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-296) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn265 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-265) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn240 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-240) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn209 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-209) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atn184 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) (-184) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atp236 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) 236 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atp656 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) 656 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atp1076 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) 1076 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey8n3atp1496 : Ark.batch (row 19920000 8 (-24) hit8n3 stored8n3) 1496 166=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span8n3j0 (X : Verdict) (v : ∀ y ∈ hit8n3, X y.1 y.2.1 y.2.2) : Pane 19920000 8 (-3) (-1661) 3323 X :=
  (stitch (l:=(-1661)) (n:=1365) (r₀:=(-296)) (m:=1958) (j:=3323)
      (stitch (l:=(-1661)) (n:=1253) (r₀:=(-408)) (m:=112) (j:=1365)
      (stitch (l:=(-1661)) (n:=840) (r₀:=(-821)) (m:=413) (j:=1253)
      (stitch (l:=(-1661)) (n:=420) (r₀:=(-1241)) (m:=420) (j:=840)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=420) (b:=(-1661)) (by decide) tested8n3 survey8n3atn1661 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=420) (b:=(-1241)) (by decide) tested8n3 survey8n3atn1241 v) (by decide) (by decide))
      (stitch (l:=(-821)) (n:=388) (r₀:=(-433)) (m:=25) (j:=413)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=388) (b:=(-821)) (by decide) tested8n3 survey8n3atn821 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=25) (b:=(-433)) (by decide) tested8n3 survey8n3atn433 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-408)) (n:=56) (r₀:=(-352)) (m:=56) (j:=112)
      (stitch (l:=(-408)) (n:=31) (r₀:=(-377)) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=31) (b:=(-408)) (by decide) tested8n3 survey8n3atn408 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=25) (b:=(-377)) (by decide) tested8n3 survey8n3atn377 v) (by decide) (by decide))
      (stitch (l:=(-352)) (n:=31) (r₀:=(-321)) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=31) (b:=(-352)) (by decide) tested8n3 survey8n3atn352 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=25) (b:=(-321)) (by decide) tested8n3 survey8n3atn321 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-296)) (n:=112) (r₀:=(-184)) (m:=1846) (j:=1958)
      (stitch (l:=(-296)) (n:=56) (r₀:=(-240)) (m:=56) (j:=112)
      (stitch (l:=(-296)) (n:=31) (r₀:=(-265)) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=31) (b:=(-296)) (by decide) tested8n3 survey8n3atn296 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=25) (b:=(-265)) (by decide) tested8n3 survey8n3atn265 v) (by decide) (by decide))
      (stitch (l:=(-240)) (n:=31) (r₀:=(-209)) (m:=25) (j:=56)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=31) (b:=(-240)) (by decide) tested8n3 survey8n3atn240 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=25) (b:=(-209)) (by decide) tested8n3 survey8n3atn209 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-184)) (n:=840) (r₀:=656) (m:=1006) (j:=1846)
      (stitch (l:=(-184)) (n:=420) (r₀:=236) (m:=420) (j:=840)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=420) (b:=(-184)) (by decide) tested8n3 survey8n3atn184 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=420) (b:=236) (by decide) tested8n3 survey8n3atp236 v) (by decide) (by decide))
      (stitch (l:=656) (n:=420) (r₀:=1076) (m:=586) (j:=1006)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=420) (b:=656) (by decide) tested8n3 survey8n3atp656 v)
      (stitch (l:=1076) (n:=420) (r₀:=1496) (m:=166) (j:=586)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=420) (b:=1076) (by decide) tested8n3 survey8n3atp1076 v)
      (apply_pane (h:=19920000) (g:=8) (k:=(-3)) (n:=166) (b:=1496) (by decide) tested8n3 survey8n3atp1496 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset8n3 (X : Verdict) (v : ∀ y ∈ hit8n3, X y.1 y.2.1 y.2.2) : Strip 19920000 8 (-3) 1 X :=
  of_pane (span8n3j0 X v)

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset8n3
