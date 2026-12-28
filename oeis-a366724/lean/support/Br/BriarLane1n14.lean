import BriarSieve
namespace A366724.Briar

def stored1n14 : List Ark.Mod := [
 ⟨5,3,0x1bb7bb5⟩,
 ⟨7,2,0x1d5d8c9e8a817⟩,
 ⟨11,10,0x2b9e956f9d4d9fb9d1f8618df5fb71⟩,
 ⟨13,11,0x4235697950646e074bb078fc7b8611b6577b5fcc43⟩,
 ⟨17,8,0x1bad393f97c0d97bf2fa54e3f4b17f29e3f4a8faf7e36f80fe53eeb4aa227c9127c9044aa⟩,
 ⟨19,3,0x74831ac2076b2239a7a55722f2ecf5edaff1f572918bad39f0bc790ebd5e76f4f3f63b5bbd42dd80ca7957e653⟩,
 ⟨23,18,0x140a15a0cbf381446ccba590bce98cd6befcbf668c42c3751878db761577367613cbdddf915bda48866ad4f5d2c8cbd5f11fb4c3863f99dcbecef2dac1930490b20d7⟩,
 ⟨29,10,0xc9abfc5f837509ab1fcf35f4a2e8d45c8d901c441f813a6d9c6826e620b6c985f0306ba0b69453134fe21be8a1c3662efebb41482d93678089ff3336ed99146c3e4f3331f0dcfd9db1813498e22d3d33bcdf36aa37342258afd936176e868043f6579c2f24e1314bd3⟩,
 ⟨31,1,0xa474273e3714a2feb48188c71c11d51e59ce64ac15ffa7d4fad28c3d00174b2cb53fae91132c5e4df9bd2e8902dc9e6d43dacb27df6c1abba57347c08ab095292efcf577db4fc033ddb9c283e553ad283542e3c125e69b29713aa1c705eb844528cef9d49602f560e8954bc0b77fb9731b372bbd7ecc5b2f⟩,
 ⟨37,22,0xf5305601ade5ad4021c93f44af3de8ddca83cb7ff28a615f2f4f17cf25b67e361acbd9a89bcf08b87e511217d7a826805efaba86046133b8cf4e0e2a0aacea4b026e5ce0959f6ffa7b41333aedf94b27e321bf75036cbdfbae04a599b7f1ea6de2bb077fdb1e70d3296f9af1b35e492485d0924f169b392f17f706d9ef9f9ff85c933ae1ee3669b04560ced7a7b7c93923842d5fb06b89144dee1656d0b810f72f0e98a4d2f89f27b3998e⟩,
 ⟨41,9,0x1887c21968372e2113d5f78df8ef2e0664cb727daef9ebfb89f09c19e77692059415c616576fb2f76d4a9fd53666e405da8fe65beb433159563ccc11c182831875967df7cd52df217bf97cd44e32c65f22acbdee33cb23a5692eb73cae890d93347f0e47efd54932ec720872f83a9c20fa2e9aa1c30232f3454efa2b0ea4364c2ad43cdf6704625ce7e9ec55cba26f34e81dbdb6911cc73d7c98cd32cd05414c7fce5e54e2b9b3fdff2e57a968d514d120cab76ab413c7acca7d04c987df136892a7963f3f857d99e0d2493ede5b42e689dc7⟩,
 ⟨43,39,0xeeae19d87db1ffbd9e788600618fd97df7a2d1ddda8c456f17358415151a6c167d60fd76630fef5636c0428284481a2fd89b402a8994cfa6bb11091f19392ac60468f04ac9d96902d5e2a461b0e44c5550134ac61a0f1e09593b119f7ad45440d03f6708b9f2079db5eb736585d35a24318f585e5b52070ac9bde78d66c0848dd1a2ad9e32606e1e81401717728c69cb51aa21e407226b2fe019de60cedfad1e1ec3f37491e0d486633b6757c2af0b2fd3cc200db71ca86fb765efd91860c5f2bf8c6e0617661d79bc96a2f551575d1be40ab0d547e0dd41dd3c9df4b16a74634b50919a1e1d28⟩,
 ⟨47,25,0xb378f64c1b33946380d41469ce254e940352d98e3cc40481fe961df6df310b9b969bd708875a881e4690e0b3f76975ef84351ba750f8123e00722f682d7a39c7561d687023475314e5b3c47cd7631fe3b14cacd316c0c62fbff9dbc6838b341394fa12aa6cc0fdfc660772b22d0a9bb45de0834ea5180e63cc7f2c96eb562050b232422e6969e88f785964075d5d70022fa706d5134f9f1b5416555efa5e0d5856c2b50a8aeced62b0ef77966c50e6178ab66b1c229a447193229e207b9c6f69cc3495846dcc08a6e34e671f56389d77bb57e1fede50c09b0c084b90aecb31df81daead146956704de471df382d982048ed4bebfe88cf9b5d71e6be1a7f40e645f353afa6d49e56e0480bfcfba59490671e7fbf5⟩,
 ⟨53,5,0x4a8cc0b44cd9fdc9000b7989afa524a8f41aa411499b1bc70e55996aaf16dded54b5787b4e7da2b10f90c74fd0ae676273db0de098b1efdf461d65cba6ca4e90763be43dccca3ed0e561b614b129291da30a50e779b3446494869f812d4abf078e68c30642860e163fa4a88e83680a17618233d78f7bff7658b060d4229a6daa40a526b23f5a36016da8cb01ed258e5a84ae4a6cbbdc6e095407554fd81e538e699005e601e05931a3e11ac95d0de7c6710f5b0665eeb1127a2d134dc00a2975a1b0639ce5854f6ff35fc833406f966896890041c256aced23df7fa04c595b576f118ec5695022954c3f910ecf1bace737f159eed32a58e4af53eb5f9c21d792a0c01205362b2752988b41c077542aac7d6853e7537cc0c8f86f52b51bafc2fc965001eea38d946eeb1a32f7690a1a6a7e7606011cd94314557235f5a7fc7d0e35fa762d28dd530fe443b3b429643f770d54cda19ef8bfb652e033f6888adc⟩,
 ⟨59,24,0x11ccb75b70199f6ebf3dc4db14aabe9dc8932cffe7a079b3d7f21153f8ac2ab9f8e2c84209bb1fc65e17859e00c7f570ff9169844251f94dafb078938f4967630c31f002dbeb9a11c74ecb8c61bc1d8506edf32dca680f9f5eb7d2779f0611b51de7c1846d45ba91eeadb9a2eb801d455014eb46cd06ac06ac6336126e50303f119870923baf5e5b0a163cf0e282edc7950b7e85c1bfe2266fe009d7e91f29fdca3bdc883e5f7a3609c3fa334d5a52b1f5d999fb3d7d09d2fcfdc15e18cf2420f853993471ea0042e7c38780d0ee483ad406b076a14c4e296e35fbe6a0f7f6273f7d53c5693f0f778d9e4d88a6dcbe8387cbb4ea1e71cee9eacac9e88fe4b0153bb430e9eeadb9a2eb80dc9e884af136fdd52b74f03ec33c120e3345d8ffdea5bd5f4b61c4cc3080c276a2dd49de7df3ba73e74d3a9f2b240b4bdac6de72af9013db1f2fbab927b5f0aff60aa23bff17df1982a7b5db1e743f1d3eec6a20bee464bb7a65de254c6832020e017ec61543ac4b6e1f5fe4f4226a3090aa9b810e7a492128f5bc149d01bd35a760f637efdbbfb8242b164107c2ebb644a413129604ebb9bab06a73652f66f18bebc4a232ae27a4943⟩,
 ⟨61,21,0x61069539d688d9dc41da77eb53ba495da4a34d56ed96eac5c7340cbc0c04c105a1feeda1f7079055855a7618308a6b3ee6ad62b4b8cd289ea135ad87e780e65e36a7e23ef9fc4805216ec06160b887d3e30b5854cdfd4238f27f7459bbe53fbbaa5c8d562ad509fb6f36e997586b1ceca895b860ae2777b45d0a5073e28efa1a1934a790f27ca37d704ff8b2f497d89d113dee2bf7b7e947070a3737641f9ee636ab7f5409f28155dd8b2639410c6452692cab3ba136f9d603c024498e2ce1486e600c1c3ea8fed9f52bc0f8fa02d0cc4282c18f7e9d332cc6d87873ed2607813f5f126f5385522801a72e644c0ea130cc59b6cb84ffecdc8497de8deb3fc0c0b001053f6a0593acd91804d34bf1395ef58ae8bebcf287b63c2e40f88657d1fa47bd47a0bb302674c95cdc23e71e7819668c57dc92ad8d0db14836a243901e5599e4845d9a144cdd9e5b91021aca5acadf9bb2da3650ba66fca2518fad824ea5462f8e6d0a0d0ce3486754b2fa2a98662b19096307c69935fee752fd7c02105583b5f04b63c252483e9320f72b7b4ca945525e08b730ba421c30a2669327bd07c813687431973c387caa649d46a1bc0a1787579804d39f60eda934fec280a66ce3db1c3b6112ba7f1dc2209a80e0e6b735⟩,
 ⟨67,44,0x1fd8e1f9eb868ab79e4962baf266510f3693a6ebfba18056bf412878e03cb354486a0165fcc83173a90c1cb087297490871059e9473c170f28271fd7ebac586ff18cad7f0c7bc315024513d00f394b711cc15527116bf6395c2a25f05edd8212972bd25f1a027751b59562bfc7f964da32f756225b53f730914d30fff66d2fc677fcac21cbb16ff9fcb12b8da658e97609d9d3ffbce069527b9eddad09cfc7e364a476fc28b9a741b01aada1183792cbc86ec7830567d5c03871a83483630c55e50e2a89f5a0dd571f8a10a5039e9e3754e1e8aa2bb58b3e6d5c552922df770f31bfc8c859b1b81cfd98fd34645c4fe12f8579331408bd1c722be440d7d6c34904c37c674855af8f6969cd3f23d0a5e4ca1d51cf89c49ec26548665136fde24e8f1b9b2c46a0e6b6531ebf22ec0a07b250b733ea01c2cc1c598b8f043c1428ce622a0b2b2b3c7438c8c370b08f40c299b05552d2b06549a3e4a945adbb548ee64a345427ab3cf6bb8c12d8036b6ce42a24b77e2d03bbb3defc1cc9737024986ccbe810585dc24f70394896569da4717148a3328d9f69c29f13424e1e3b94cffbadcf251c952361e9f5e0ebe8dbe4a5c3359552563e1e2dba1bfb4c7e8d49e8d4acc345abd234b62ab00927c5b6ef13ae3a0f388cb451f84ac7ad5cfd5d6083314b29a5c25ea48a024bad05e979c57a27525577d9d9abe79cf01c19b78def145aff4db7373d6d134efbd0c411811c635527314add5edb28188aef71dadb2112652172dc84f7e795400e43e98d160be31e785⟩,
 ⟨71,20,0xad31f7e4ea974f46b939b142596fedad14f801c8057ebd9e051df846a8e81f6fb8a92ddcac2a7c9b94d15e6c48330f9669a04227671700ef4704c426f188a2e2a3381d1a79cb762d5425be31a50fd891808ec7a3a50cc2d308f803a1ae56b099684e98771fa43227db2a10264d227fe61efccff23a585c71e670866d254ac8d4d8573e714d9c305d491b2dfa546b6ee7ccb113feda6c115f6bdf7c86866588ef238068285f737970a7a8ac910b8867bc2a0dc0dcfb3ed7f0e9f5650f97a1a1ba6fc396f529b1d56f99d759fc4f4681896033d3a272e68ae2618ed1c19f664356d2f77a4a83be0eeaf1597b85af9ecb105a05b17cab62eb0e90b73da30317221d2c64bcb2e9a855c59993cfe7ecaf4d93954f214fe8e6fa8215ef9b4a8e5340a929b11eafb34adef5992adb9850f0106c9c63ec7987ad10e97aed8fb3b45f47ce2d1971dc94e8db587ffac07bc9daad06bd21e5caa5556ab161ee97010880bf29a5d57feb9720a308e8c88aeec74edd7e2a46b37728d09abbe87efd1f222df52753533b78f5d3c1d3c1353efa34ee972ff541ffed418b653381673651553c46cb481f73e57efec1f6a00860e11775aaa6b2069fdb08200a0dec74d15d4a6ec949057801523afe3870029d885cb700f7ff368d9a8335e986e83aa37ec29ead69f4ec3d59c79c4e06d27b1f55b236fb79e143e68ef910d860706409181bfef5e50ebf663a2dbab0e23899f3278659417d5b3978fbb42e7bcf4e24eca986bacff5b0cf5c2d2bb7d502e707a07c83365984d977f022c8e52e6d6351fdd8ef7eebf65221534707d2a86b554743f526977f5c9aebdc0df7ae2a3c790f8496d01c5ec575b86d625b44f98778f6690302ec17ab0ddca96e7a2bd0⟩,
 ⟨73,16,0x2248238e6a4bb35d80d2b53d1906477e1a2266501492e04ab9beb84bc99a77bb999f763972374464043d3f7202d049819b2ca0ff55130074327ae22e9a4ec79c32557182ff346329860a93e958157aca3aec72f978aa82ea68d92a9affac8b1d09e42e344959214241e21af766156c8afaf6734e4c824ebc03fc5e87ebf26fe494cd60880d51d33deaa774e64c197a90ab0bebed0d3a565626722cf52af7c987f1679309011e5fd3c4009878641b45391f371c4de6220ffb4e9f0c1b40b9893916348ee085b15065e32b0de149a3ee63ec6b79a8a8a8077d083b05fae812a7266af3afa4c67966376116e94c88fad0698fc18f45770ae2bbe5b649f84b5e7f0969fabe44125adc266beb9a257bc7a6c6f7e5d2b487364860b3a4fa949ad6f913c8f4c34e544bf0f864c85a3c129e303f803224b3314c6a3ed3cdd9f1770546453a58a958e06d0b2e2b603f132bb1bf9861e9aea0845fac7c329a0324eed0fb3ed0396d0e1968e8df92afe246eda175ad3d924d7a0e1602aed797c031afec5b67e06c1d1c8bd9d15f9a71b65cffcff0a942050bed1125aaa2f5183b10253d729c3fe0b9c7419fd889c6d34f4b5670df90a5eea41d7c1b4c5caf22ffd0d3e22aad2327a8442b06b1fc44036a2338be7d02673efa8024ccea97cbd7179cfaca81681a851521ef564663beed91793f1029346c42d92465521220f08ecae3f868c2c499be5980cca2cb6df8ad307575bb356d152a3a53c58e7fafb9c9d4782b67521086bd203691fee423852e871316a9f8a89f8d23376d4d9d9a79fe66cd594d72aedf3665b92179fc3af9da6035ac6ed9456a8e9f9dea5746db7535aa4684fbbc3d50278a5448f5ecdb2268343b16703ffa3b53bd21165616952ca6462cc84c1d25ac5bbc1758f3bc1a47d995b3feae5657774b24636395f4f91ca1⟩,
 ⟨79,42,0xd5db35b571f71fd431fcd01f966194ba491b39ab86f09ce13690af237afebb4b0b25b1eb012a263df118502a6eab83a97e3bcded7477f035767b8c8efbc6a320b28ec0eb3596cc3a8cf4c8c3d421c737b35b55399cf63df7b33aa3aa8bbf7080c916176f0e87950c9076004fdef2a805d9a2c17162f37a3fe782406cf1461d8bacee83c43be6825a51d61c5385a4d4856db8d795099b4c02da0215fdbab7536e3d0b68410a25dfcc8abcacefbcb7345bb52dfa5e6e4c2d0279d5461be2c390faa79aeef3266fea94f0af3dad8ee8e25ef3d2ec52ef48c2790efaf83f073d1e3377eb4c8fdf5dc5363fa7db362bf3bf899c8c426eef4e9753428c4a03a1a719c5533e71832e1ec8d9d90f5df7df97c5a6269c277ea814b66a91f627af8ead76ee3b6cb84bf5a5b81390b33ba2d667e7615d83c0b23c35bf2c001897f78e3ed40b7021a66030c6883e871a70fceef557dd470bbb12a1054469a62ee3e2aa42c9ce0ccec76f1592d0594ae78a00de1ab0656ea039cea78309ba5ec20e13d71b7ffb521bf4bcdc985a04f3aa8d10cadee89c7acd321260c73da2af34d0b5e5bda4a0397fb4bc27b1b4854b8b25f52b573bfb4d8c8d5df051273e9eff8d3193387431f03f1a1ba5025186011c35794db3b6db40229d1d19a8dd53086c5f024efff6a18ec84557ad11edb77e04012f41f88ada716fb20d82578f6a729f83d8d5abbaa22a4151664fb78e3160fd6e99c14bc858d42c5e81a473629ae4c4099cb63b7e18b3b1f6133cbdb771ddf3b16bc82d55fadce3600d59aa7596e077003dd7e2384943b2b088a07cbc0052bb610ca3fbfb2ef4935eea9f84206ed2323c0fc0596746d566eba568ab552e66f19fb6488f2c1bef2580425dedcf2f030615ad84f075eec012d0279d5461bf4bcdc983ce3891d472b1cc452362329eac84de2f6aabb3309f71161f716d604db002ef92afac0a6257030026ee17a031857f32e6460aefe9c91de1ccb56b7dc28fdfaa378d792bdcaf2f674dfcbe97122ca1eca9b15158bbd8d4bfaeffca4e37b4369fcd978c21f407fcf74d4d6e2781220df9714b56329642ae26d8109f71161f716d60⟩,
 ⟨83,13,0x4fab56a328bbfe4d525963756a613952a47c2e095c26108337cc0137f027296349a089936081f37166fa513f40142e980f1c05c9dd5c7277e61ff1ce5b0c2561345505a703e0f9e39022a944352b152a5936e2609aa2317e092bbe6148af81086352f775743cb333554eff8f492ba75ebb49d374d988ee55486ff57451d4ae738f40050207d2d8404d46a2a10d22e9ada5e0bd35ed9d380ef491209e99d2717cdfe327660a3fce84b3d45e7762dbe2431d1b69ea281526a090609cfbe2adec112f1af1f1e2f488b1e2784a8714f21c8ae5f0c12079ffcd9745df87a09aa7f020ea47f4fa8c73262bf50780c47e0a31ad5679c53c1393ce0157c516bc0cf95fd55d257ca2d55ec7c02ad5f99cb57c79e4b18e00f3023638a8ef29104746a4a9a60306041fc5a2a8a5b77651983bf563a88c00bdbeaaadbdf1c37bc660b14300b390934d107b1aecd70b1c05833aa6d88f8f1a26c81a7bf6c76cc4e5ad6cb7762e80a7af59b34d651cb0fc7281b96d0d53ff179174ddd212a5790253babc22554f7ab5ab5c4d5cf2a0f98e1450ba3e5e4bbc8400f56ece26ff9681235f9d076a341368f305e83aa030bcf367c52213e0c20ebe1f3d660cfe822d886dbcb22fc717841f9dcd5162c38c87db757ab962766ac3c1c85a7da6d736fadf700b550f2c99fb2ec60fad9e69bc9866ff7bb85071186b82a19e26a097dc14126be3e98dc96b742c5b68138721fd803119ba572dabfe1fdc63886d198a3dedf6556ad30c4179132883a9a652ddbe4f25b6cdc128bf9151e18a0efb7beffc3d4aa61c9edf1580584300294ac9eca526003b79c59cfa1256657ea4cf2103f7d2a02a41a7e4bdd75001af5990cc585e842d6b2112b83f4a9724e2fbaa3152f5228fd0319434e6cb067f0f1e88b85ad4b2089a05c0cb29eeaafde2335ee07d2075ec44244391e7be18dc282ce45fa3d90f613aca12f75d2b7cd449d7d830e68c35c1c9866ff7bb85071b2a79ddcdb168ea6cc8b5067bb6e05ae3f2fb84610a02738ce43c353da2dfbd40cfcec1cd082ec49046755c9118fb179a52010dfe5caad33afbac42453f26a8dc49600fec8fd924922dbcbceb3bc1068c7c1a667acfc1b51e359427e072f8b8f691cc8f2322ceddd5cc96a4a84360a499b4592390dad1d5d16f2632df6419c22e788546ec346d0127b2e8e654655a6d580933056aaf8c2933f1f96f⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n14i0 : (stored1n14.take 14).all (genuine 32 (-14))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n14i1 : ((stored1n14.drop 14).take 3).all (genuine 32 (-14))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n14i2 : ((stored1n14.drop 17).take 2).all (genuine 32 (-14))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n14i3 : (stored1n14.drop 19).all (genuine 32 (-14))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n14 : Valid 32 (-14) stored1n14 :=
  convert ((combine (n:=14) portion1n14i0 (combine (n:=3) portion1n14i1 (combine (n:=2) portion1n14i2 portion1n14i3))))

def hit1n14 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn1517 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn1097 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn677 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-677) 392=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn285 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-285) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn229 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-229) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn173 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-173) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn117 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-117) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn61 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-61) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atn5 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) (-5) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp51 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 51 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp107 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 107 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp163 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 163 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp219 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 219 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp275 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 275 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp331 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 331 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp387 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 387 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp443 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 443 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp499 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 499 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp555 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 555 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp975 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 975 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n14atp1395 : Ark.batch (row 8340000 1 (-14) hit1n14 stored1n14) 1395 123=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n14j0 (X : Verdict) (v : ∀ y ∈ hit1n14, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-14) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1624) (r₀:=107) (m:=1411) (j:=3035)
      (stitch (l:=(-1517)) (n:=1344) (r₀:=(-173)) (m:=280) (j:=1624)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=504) (j:=1344)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=420) (b:=(-1517)) (by decide) tested1n14 survey1n14atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=420) (b:=(-1097)) (by decide) tested1n14 survey1n14atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=392) (r₀:=(-285)) (m:=112) (j:=504)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=392) (b:=(-677)) (by decide) tested1n14 survey1n14atn677 v)
      (stitch (l:=(-285)) (n:=56) (r₀:=(-229)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=(-285)) (by decide) tested1n14 survey1n14atn285 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=(-229)) (by decide) tested1n14 survey1n14atn229 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-173)) (n:=112) (r₀:=(-61)) (m:=168) (j:=280)
      (stitch (l:=(-173)) (n:=56) (r₀:=(-117)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=(-173)) (by decide) tested1n14 survey1n14atn173 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=(-117)) (by decide) tested1n14 survey1n14atn117 v) (by decide) (by decide))
      (stitch (l:=(-61)) (n:=56) (r₀:=(-5)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=(-61)) (by decide) tested1n14 survey1n14atn61 v)
      (stitch (l:=(-5)) (n:=56) (r₀:=51) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=(-5)) (by decide) tested1n14 survey1n14atn5 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=51) (by decide) tested1n14 survey1n14atp51 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=107) (n:=280) (r₀:=387) (m:=1131) (j:=1411)
      (stitch (l:=107) (n:=112) (r₀:=219) (m:=168) (j:=280)
      (stitch (l:=107) (n:=56) (r₀:=163) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=107) (by decide) tested1n14 survey1n14atp107 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=163) (by decide) tested1n14 survey1n14atp163 v) (by decide) (by decide))
      (stitch (l:=219) (n:=56) (r₀:=275) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=219) (by decide) tested1n14 survey1n14atp219 v)
      (stitch (l:=275) (n:=56) (r₀:=331) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=275) (by decide) tested1n14 survey1n14atp275 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=331) (by decide) tested1n14 survey1n14atp331 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=387) (n:=168) (r₀:=555) (m:=963) (j:=1131)
      (stitch (l:=387) (n:=56) (r₀:=443) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=387) (by decide) tested1n14 survey1n14atp387 v)
      (stitch (l:=443) (n:=56) (r₀:=499) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=443) (by decide) tested1n14 survey1n14atp443 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=56) (b:=499) (by decide) tested1n14 survey1n14atp499 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=555) (n:=420) (r₀:=975) (m:=543) (j:=963)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=420) (b:=555) (by decide) tested1n14 survey1n14atp555 v)
      (stitch (l:=975) (n:=420) (r₀:=1395) (m:=123) (j:=543)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=420) (b:=975) (by decide) tested1n14 survey1n14atp975 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-14)) (n:=123) (b:=1395) (by decide) tested1n14 survey1n14atp1395 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n14 (X : Verdict) (v : ∀ y ∈ hit1n14, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-14) 1 X :=
  of_pane (span1n14j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n14
