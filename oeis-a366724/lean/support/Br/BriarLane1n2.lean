import BriarSieve
namespace A366724.Briar

def stored1n2 : List Ark.Mod := [
 ⟨5,3,0x1362e39⟩,
 ⟨7,2,0x74dd97f6ea22⟩,
 ⟨11,10,0x34e3161006cab50f50ecbafdf31b6e⟩,
 ⟨13,11,0xff0dfd40799b69fe2b7ae9f7ad621fa503251d6d7b⟩,
 ⟨17,8,0xfa3166fd87293a873854671c1645ef26c634ea434ed8f248bde4e3851b0ea1cc81cb7ed9⟩,
 ⟨19,3,0x172fd91fd7d02a405779a86dd7876e646e5b1683dd9ee8bfc603cedfccc55fd8eda69c2fb186b3489991769af75⟩,
 ⟨23,18,0x7c302dc6ad9d46e8526730cbc88a68ba2e2fbe6be4d0c61ed24740dffddd856c600edf1e7c66500c2408f38721045e3d4420c63a271b01f0599d84fa23d44bad39bc⟩,
 ⟨29,10,0x19c43e69eef4f520658914af40aebad512a227f0019666bf49bd848c98fc04f892955d6dde4dfa8d185dba1a7f595280da4a95208db8f1e38f88fdeb8567e220216837d83fd1b0f922a59f155d19f694ccdc88de71eebdcd6c5de32641a6a21d851a7dc926a46d060af⟩,
 ⟨31,1,0xa9be6079ccdccf907e609ab60df009a70a1e16917ddf712dabcddd19e16e313a549b0c21722a9b7b14f39d1743503ff9c727b2a85b7d10cff0127ba54ce79ce64bc9c734d94dcd947cfb1406a588fcd9585c45fbde3ddd8e5dbdf0cdb2792b1f01c2ed1464c45b14272800e3fa03dd99e3850f0b0c6ff7d5⟩,
 ⟨37,22,0xc5dec8bb6e58a121aa6253efd57be4ef946fc63547072fd69ae333c9470c8a06ff3bd672c032ff16eac4e0b303d47d4fad380cc71ac6e10bf836759efcbcf08b86fcc98dfd29d90298699a45c5bad3c5aef01c7ad3fc9735fb57a28b932466f28af446e67b7c9c8a7ed82b69e03077e8edddad1859534bbde7b024feb0f632b71c5b6e6b6e44a999502a02c10a7e3ce186dbca43f0476b17367acd6bfd47a2bf65881b9283662dd5376eaa⟩,
 ⟨41,9,0x1ab78eab5ee61a09a8f43d86f2b3c6df72fd20323a17fce0f635beaffb4d424342720483d661c1072a7a59e5ce3618e6d2a8f6258dfd1c1349ba58519f630d9f80898b510ffb90b35ef5780cf7e384d5be8a4ecef71041c9862f64d3043d574ee2a1242475a52e4246b7d7601bb9ce73bb3eee6523d8f00f9ac0769ea5a3545ca4ee562e42c53f5e93c6e6324e59d1400d1334928a9742061c2ab03dffbdb63e7a1a1dc6582b50737d9951042cf40b08dade73a7ad638ac0d72b0af38cf649c0e7847ce10d26e5a1be0323d370e6455f5e035⟩,
 ⟨43,39,0xbe28a4302ed9cd07e37b9c23354afdef73f5e45756d0b22413d903c1fe87210dd6f7d8d99d32bcefe1309e6031718cf41164ff0359973a66d3f4f0925e6e168428c7ac2f2da970457b8ded907ef24165dfad3cf2be4b4796720a818a89addcd09b6a72026609b7328786b2dd0ed0858f3e1fef5636c0518ad5d0cec0e1d6d5685f4c5971c3ce8caffa8c5fd84f2bcefe131cde0fb9e723b1a4b0de38c2d42ea5b0920c324e583fbedbcb9d812750dbbff58b448f30cbd8ff402210ce6329e935fb02355b472904f6c31ca05d23f7b14eb1a2f4b7b2098b6da4156ab279e980a0fbabbfd00f19ef⟩,
 ⟨47,25,0xb0282cba36418db63a5a3ab976929d6d22e638549f785205d2ffbc86935e33af4fb74d8914a69829b3a364eafbe10d43cf5ce0fbbddc26ab15107434e2f109efd877608adf0491cdad12ae17c1586324967c3778243aeed9b07643770cf52244d9c2999c0b48ac06f924c527d3e2cdcbc75138e9c2cfcb6795c0e69f69ac1ba329bf9c16cc1024b570e4ea3c346184d621da209e17c0d182cb1bf83a807f21d7ed3a0bc34ce3da03817579e1f9b400607b77b40c559779f9f3b92be312ffb917b4e1d4120043f6ef02a4422adc1b4fd5522109548567e6057a9413c7e5ac812e29eaad2301affd683aa4759a55d6a76ff13d204077f906304fcd6f463446dfbf07e18b2d95f38d75542bae2f89c56632f271cf9f⟩,
 ⟨53,5,0x5700ea32c6d5f40d94e3430a2ac6ed29c9ce262c88b3efa639067faa1098ac4013daf937291ff81fd81b0fd2cb27a32b38a19418618f95480db9add52af26a4190582e1a7b54806ea5d6b68d0f1d4fb0bad784731f3d6f1fb20992ade4fdf5638496bd8aeef61d779dc01e2f9ce62c43f82c4f81217565d5b3487796e2db7da808b8f2f7430a64e314496e72de1ead6a2df090b959f9616658be0af7e267f86c0df03416e8254f8eed676c048c940eb0db25ce9def4b66eb4af43d4c6cf4d5493bdc323f69412ff4e395bdf08d11392cac8233881a060f2fc807a321769e1137010b8b77723fd98d913188dce1a6101aa462c6872c5f9f0004c35939434d4f32f76914730c27fdc2708561336905c572704974799a10e72845427dd6bc71790697f9460a13eeb5f9ca11d0c03e4c718ff1d746f598a9d44e8b9f23be7f8dd4a6240a6c56499d984c3c4440788e39a463124396d8065625fcb6cd2e1d81d192⟩,
 ⟨59,24,0xf19c7de8592535b6a2dd49de7c1842e16535978ac9f9f24209fb82bc318d94fc652a7a9185df78f33f83f9e267727409200f472b13262102c275f5c5d7ade632b98b2669732ae29d03221119b644b3a2596f3aa8cdf27e5ef8d7ef9a83c714b5d8f1be4f8c164fbe35df6c9b0d2d810051dada22e6b9eeb712b831d2b5ea0b42ef95e24752ac02b791f973e9ebfd5756e4ee43a3d88d8951760a87c8fcb9f4aac02b4d4d8a43667cc9fb739d106298c4502f95307c5ec78a1e2a14ae201fa6453f879f262f6c57dfc013f06ff889919eaa8c418536d77f987042dfa3e6325570760c5b9ae87f4aabffcf1e71aefa334d5a52b1f4c878b5ed2f9de9bf4d770451a6b0041e58a8c02fd3ac97bd010398f1edef70037cdd2dae64149ae0ebfbf879f490fe73595747e931376d5cfe250fae63fb4ebc155b823d6b4a9df1aaa2dd49de7c1856ce4d67e9203bf501331aa279e43c806d1a671895ffa339f0631b516ea4ee3ea754a889ece6f1b87cddd7020f4ce472eff9d21d0d677023bc2d0ccb6b0d01b6ab303c8acf92ffa3470e9967decd2e77d21f54af6050e7afa0cc6b685cd7f2df132ac6336126e5180aa12ec2d03614ad⟩,
 ⟨61,21,0x100a3852f47e6ac8737a08c530598f0606e59595e9040f7c37e5d4c583f2d23e4177b1fcc9a72d4822f9b76bffda7e2aabeb18aeb1be00f29cc34d5ff874a89ff16b0b0701ca4d593c1074c9a659878fa2255a6b1d64e0dfd2d3bc385da0f2336950ff1a400479e6a3169b9e9ef6cf51a5a427478d6772fd6376b8a7f5073511a2ebd6db89bf4be06b9eea2687ce5ea25a9710763a4ecd34d2c6bedd7c1fd48b9f0ff926fb22aca95c53ef396df20168b4ad6338fd8ce0cea705bddc369a1b14716c8607bb2e4d3ee5efeec680d7a2441cf2712d58008482a791ca26243c9048bde472ad02af8986cbe8fde8dd653d2232c36df30532d62d8d91b5ba366a8771dab1fd061c1123efac7f7937a961052d93d750bf33355465889c748810f86f36dfc9f403b6b405f760837ed2b250c008a2c893f6657d88c1fed40766f1200c128b60be3eb9acf13498b209cb92718dc2577f793d1ce46ddf7d3ca257ec830a5a11aa3856cda2bfc4fe39b9c835ff9d44bb75974255400c350784fa50fb0d9131dbb6ee50db2e0676eb0ae048fb0b85a452f7f80d234d1862664a61bcbbcc40ad04baa05ee6babd70ce6ff44708c9ac22365719426297bce801fba771dc1e42d8cb71d77a07f5e39a9a3f79e950eed6b49f6⟩,
 ⟨67,44,0x1e7470c7de296b40db62e2bb8658309d8dd67e49d648cb6e93a88624b28fbc4ec7a60f02b7c6bbc98078fcac6c05e26f0b8a2eca021af2f9f71c784db88de49c6a0afd2aab74f6fe1e0672e8b00e83b58ea57f84976ea97d29f494b2f3b044681a57f1222e84ccca1eb3337aad57b3b452f22e6b22d7acdbefe013fe2c7c387cb28084c91593305fc0f54f9544a9baa18d2d7a2eb732f751bbb6189c27d18d75b9f58f377d39731d9ed62c3b243650aa9f6499039de5e3ea4b3085e6f806a46b25adae7aa5d7792711d9fd3de04ca8a6eeec4d1ea2fd7bba41dd56b187f1b557cc77129bd722004194356c9d9ffa9c2499886db1c3fef9a27523a3c924ac4cd1ecf8433821fdae8cb8fdfad71c1bdd8acd855ecfe56f6e5ce6583d89eb51b64aaabfeb3a6e7f83ad72ef1871001b613665b5bf53d4cf933289b50fa745c5feeb73c950f1dca67ff696a433c07a627991c26911334e10ca2d40bbd019d6debc408cf946343ab8e9df9e706f53af997f4aee95ed68b97fc756ede9c883e33fc24da73ac2fb32b1660626e71ed10ee019b880b28839b2c433e50143a8d671a61b0746b0616f5e298c2df182ef655fbbc0e5854d49aac7afc8bb02873db2be1229abd1ceb84649174220dd3aa0834f615faa1a25f4086869779dc79156acf8247daffaa26fae62e30145deecc90fce772e37c48322d0513ae30afa7c029ebfc47ee410efa90f1a725cc592afb65f4d4ac55718273f85fb9d5305c52f906181b5a166549440783478b35f682dee94bc3171137e2⟩,
 ⟨71,20,0xbdadef5676aae1bcc7bea0d0c932a71d9fa962e02238324eda60cefd4af4e40e7282bd76fc8bf3f6990e11e63b7d92197241e8001d651cb58e5d815dbf9c22e273dd2b601718c12e9bdc1fe35ed573447dc3f8824a9fbbb26c3d32639e49df5ff39c43d892a4ee23e51848cdd6ebae49d9f1b4e5320c7d7529a744400ed844647263ea1a67eb87de69d61bc711c8c3b040d8df06e9704f368f449c28d3298f6928c49f0a88fd48c89f2722d1a59d3aaa46dfaa17cbc625621a722b9c7d23cb1991e851ed0f4dc16996ae5b67ad70d955cf9b640630d09d18d7f3b32a9775527d3cb6b3e6da4e40835eebd94daf7366b57bd955c08dc68ab200746b352827617d391f62394d02a4a6c47ae8861fad44ccddb24b6ad0c55547fe7c7afac88ed172350c93b0b8a5d774c5b8a75e2f0362d923310cbc59d3073662e7be7878608624f37841b2247434468180327d8cf2891e7cda2b1d03c0b784bd58765076040956484f6bfa50d6351de6eade07cfc5707af5385ab5f352f2406388eb91837345d37db9e8e1f79c41e8e2c2ac30f496629c42fda02308216a5788640195c675b7969f705ef7a2fe0da2d0f35faa3714d5f40610ff936fe924b632313fa954203cd155afe0fc468c68ec49ff7a85d37bbae057881dd7d2c19f5e4842ca0ac48944a99d85861bd314aafed76c3f44358399cb44c9240302855fbaa1365c89df5d7c34dfcd7004896c39ce7ec461880eb3032c3126c348a800251167f82177f65b8eff66be822a85481bb971b5c9e623c78298460be02bf0b9b4dd9f9cf7ecfd984ca4201a75202eb37489701b459194ea3f4980e3b5a9fdf09e9340f75dc2e6ffbfa7274ac60beefe04591ca5c5ac7604b869f7c2167d8495⟩,
 ⟨73,16,0x115ef18c9a4a50e3f5c503922dc89105de0b0b169fc3b0ccf50187b08aa2196b511c6669b34a116c1e414ea7543e2ce1bcd5ec5229471c91504a41fbbe909ed2f55f21a7eb179c2bf4c914b40f2dd80bc130bf1e3bb47d9a7c974ee015104a3447ca3bec52173a26bfeb22c74279f483a0870b6cc3125f8e4c1380473e17d49bd575c82edcbd231e8420bd3bdedd20b049515c22373d7a0e2bb1337b9c6e4eed4c1c5f879e5e4cd3bddcccfbb1ca0467fe6f68a0c9de5d6892778fadf7bbaf1193f62eb646cda49fe2278ed36d99a785d1f8f680fc5f765a7fb4b4a4be7d1c5b25d515c33f5c4efffb4435212f9221bb19a798e22652effeaf014ae59f792692356edc93f66730e8720320b0687ccdbf612165b64beca4e1c34288fc23e4714dd5deb3ecd7dd934c7edfe2f404f1fe9dff72ff118db18b3729b77995109396f809987c7a73adb3cdfe8bfb0b8256ee803587c2e5a5a83aa43db934182b0f4409a4e35b69aff57523ef1154364c5cb0391efff4a78360d0b4c066d788f7dcfabff596524de34384b3b625e1cff0e33967f213a35a3417795d0ba0cb630da7880a4033f144a6889f905ad6968db1e37d1e60b0e73f10017636e6919aff4bad6a5a68df79a901a2815e1d7871793548720ae66ed31b404c0567384a8999f49fd6d2ba60bfa727e0f2acc372bda491d57bed0b865c2b24b5fb418cddf884a979454a914ad347feeebd775ec43345961916d735bdb026a0c1e76db03bb8efe7d9d6a2817f47de6473ba7cd608364af04cd022ad8e445d3d376f76a3f5572d1b03dc16f0a3f04aa3ce2e35d4f11a0b2e423ef98e35b4f756eb2b6c287d69fcdaafe22bdc63028d433196bb2b676c3bf725f2faec69d99799d06608b18af01ffba0d8dd248f049c9a4bc700862e810a9cd3e819c25d6f1e38e50b8e86b64⟩,
 ⟨79,42,0x1350ab4358d975ef9a5e91a58b6931f367aebd4a9993ae3a6a25c532362c0e01f23e18287f1a8a49ffd7c91e692c773d23bf7a6927332bb4f5104c2b0642ccee8b599f9d857ec4157107cd67a28929b15a00cd315ef45fdda80129bbf7f23f7a679d3ba9445bcaea6d3ad15e277bef4d7a9c49a8c045bede59b3e711c3e1e25cf179bb30b409e755186fd75797b2b5f19fd3f42e595f2f3f9ad79f5d7483c16813ceaa32dfa5e6e4e80fee7e06b5463eef4a081db6dcaff59ffbb4c7e670f52d24f9a2df76e3b2f202dbb65b291f72a26d4cdf0c224d88c976c514bdfd475d26c35c254532b7f543ff11fa9651b2a4fb3dc19cdfb4e21e050160a9e1233df04ca3d8fc4a53e39363ca5f306b2ea81bf2be41ef63dce19e98f0d06ba74a4315a1e8a5847e89de5ae87c95fde5595f19c3cb5fce979b932b409e755186f13723c7d0b0fb18050a8013a0555ead312bb04b097d7f739c98c9bf8a74948cb9b1eb4ff5b631641d1ed16d9dba1c83ca2abb610ca3fbfb2ef800a0ed1f4f3579aae56c602ad5c5389257f536978d63e90c55d3fac1da798cbf186009451f169aa9baed41469cf3c0bceb7c7095851eb05751f1faf5c76b82d74e4e9fe94cf45ca28124aa142a72acedb44c9bf6e437a721c05ff136ac195ba80e73a9e0c74f2d1e29fb01fe40d70fae28600b27f8bb16864ff4e553ff0f924cbc0dcc5f5b3be176ddb64e6e7d31517067c5f5cd063ef8f0368eb415b0fca8de71b1f3b16bc82d55fada9e945523a1b2d1205de5bc672a73bdc7f5a2e2b9f31e17c7ee9527b0ea020d2ed3753e9dd808b8be15dc4992dda34b02c18f64c7ce69defd628ce2bcdc05c1ca075ce48b1fd867b2aff7d4dc371436078fbeee8c460f6913bb4b70722fb0ea7dc11aaaabaa32f2ed9fde214db2a2ad17cd0e2668d03ea51b392ae2ebb16fdbe4b4856c042adae0d826a77b9a0f65169ee76ccd96b8de26a1805598cf20345421f329635a30d87f57f5d72b6efd95c508a9f4390562093fb8479565f8af717520fa97a9cc6306b35ee3eaa79cc6dceb96b9ffa51d3f67d4e51c672568f3a41723184def3b16bc82d55fadce363⟩,
 ⟨83,13,0x14a0a3f13d29cd9a9d04443294d121086d8f255992e31793b1d238cf507fc7d8398575271909e1201d90f7c0adf4de8b8a191677102fc0f220260afe37f73aa2224f4252387716f6d3320a87c81e14752620b463a1088b0a06eea7b02c31cabfc61b1be1ae30caa57727ae5f3c09a95694264f7a8a2e6def016af2507b004dfc09ca61308419be4f47774b42ccbeb38c200843dcdd57c7459d28659773c650929af6976c829684af7b5a804ddbbd9d53c8c7497b927a488dcaad74e0bbfb2b090c5916909e652e417a7997af6482544dc3aba976eb6af09ae16a9538da8bd997d4c145c49f50b7b08f903d54a6ffa36f1812d18ef2219dcf10ab7033492354a9b037d821526907fccff856f71a6cbca3094c44a4ee49ad0a721b87722fd5356dc77a6ac66379ca44ea581c5c18756fe9d6717f050a6043047a55e5138efccfc7590d12ebcd44ef482c7bb8e19bfc8754672c302b928171984e4c75126580184faed19dd660a9000a7f2e4c108d4929b09160143b57b38e626c3b24da7be956382ac75243f6fe9a28b75946a81c179451db5ce490ebc65f4db0560a6085e4523e8a12bec4267fdedfb092cf901bfcf884e47f2e5e10aacfadc63dc9697d94b126be01668c62ac7cdea22a6aa9b5af511d174cc33ac16aa60c35788c3ca70d259cb2ea17ddad4535318789db417c1839e58e80371c4fbd7ac75e8a779e853a0c4591f8b698140e88d55b7bfd58ea23002f6fa1c2238ea9af93d49012c6324741bce1498ceeacd83cc115b7c0b9dd537ceed402094d630a4a8969acee71316c9209d546030cc6701cf3fb61ee3366e275c8bdf52ce8799631ff70616fc8430d9bc8a8922641eae3063e5a419458596c01d9b2561b9d33dd923caab4fed984c2807f6647f9f78ccbb3885bf287e3527b217e025149f35c3f871fe722e375f7471e2ecfa60e470221e4af9c9f7aefebe46eb337af52d8616bee4e5f0b514dfe71c1c9c6c08fa2f485cde5fa36e20c09f75655499d416224eb133a24456e3983864ded21facfad5bb8373749e95c1b0a30df44409d76816a183cc21e225d248699a7cd686d1313e2254a0ca0f8ad238d967a7ad1d1d1ccfd2a46848a48423eae55d1de5fa36e20c11f45e90b9cf8ffb6a8c5f0fc0bd2f6e25a5c9ff8e6906a8a26853be5ef21b96c3f5c07c5b1ae4220d422e27aefbfdc714309af094ad3df8fd⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n2i0 : (stored1n2.take 14).all (genuine 32 (-2))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n2i1 : ((stored1n2.drop 14).take 3).all (genuine 32 (-2))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n2i2 : ((stored1n2.drop 17).take 2).all (genuine 32 (-2))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n2i3 : (stored1n2.drop 19).all (genuine 32 (-2))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n2 : Valid 32 (-2) stored1n2 :=
  convert ((combine (n:=14) portion1n2i0 (combine (n:=3) portion1n2i1 (combine (n:=2) portion1n2i2 portion1n2i3))))

def hit1n2 : Ark.Hits := [
  (3705484,-77,-2),
  (4057306,232,-2)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn1517 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn1097 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn677 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-677) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn621 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-621) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn565 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-565) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn509 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-509) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn453 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-453) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn397 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-397) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn341 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-341) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn285 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-285) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn229 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-229) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn173 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-173) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn117 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-117) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn61 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-61) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atn5 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) (-5) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp51 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 51 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp107 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 107 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp163 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 163 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp219 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 219 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp275 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 275 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp331 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 331 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp387 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 387 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp443 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 443 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp499 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 499 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp555 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 555 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp611 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 611 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp667 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 667 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp723 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 723 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp779 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 779 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp835 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 835 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp891 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 891 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp947 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 947 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp1003 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 1003 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp1059 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 1059 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp1115 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 1115 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp1171 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 1171 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n2atp1227 : Ark.batch (row 8340000 1 (-2) hit1n2 stored1n2) 1227 291=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n2j0 (X : Verdict) (v : ∀ y ∈ hit1n2, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-2) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1736) (r₀:=219) (m:=1299) (j:=3035)
      (stitch (l:=(-1517)) (n:=1232) (r₀:=(-285)) (m:=504) (j:=1736)
      (stitch (l:=(-1517)) (n:=952) (r₀:=(-565)) (m:=280) (j:=1232)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=112) (j:=952)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=420) (b:=(-1517)) (by decide) tested1n2 survey1n2atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=420) (b:=(-1097)) (by decide) tested1n2 survey1n2atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=56) (r₀:=(-621)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-677)) (by decide) tested1n2 survey1n2atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-621)) (by decide) tested1n2 survey1n2atn621 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-565)) (n:=112) (r₀:=(-453)) (m:=168) (j:=280)
      (stitch (l:=(-565)) (n:=56) (r₀:=(-509)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-565)) (by decide) tested1n2 survey1n2atn565 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-509)) (by decide) tested1n2 survey1n2atn509 v) (by decide) (by decide))
      (stitch (l:=(-453)) (n:=56) (r₀:=(-397)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-453)) (by decide) tested1n2 survey1n2atn453 v)
      (stitch (l:=(-397)) (n:=56) (r₀:=(-341)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-397)) (by decide) tested1n2 survey1n2atn397 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-341)) (by decide) tested1n2 survey1n2atn341 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-285)) (n:=224) (r₀:=(-61)) (m:=280) (j:=504)
      (stitch (l:=(-285)) (n:=112) (r₀:=(-173)) (m:=112) (j:=224)
      (stitch (l:=(-285)) (n:=56) (r₀:=(-229)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-285)) (by decide) tested1n2 survey1n2atn285 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-229)) (by decide) tested1n2 survey1n2atn229 v) (by decide) (by decide))
      (stitch (l:=(-173)) (n:=56) (r₀:=(-117)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-173)) (by decide) tested1n2 survey1n2atn173 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-117)) (by decide) tested1n2 survey1n2atn117 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-61)) (n:=112) (r₀:=51) (m:=168) (j:=280)
      (stitch (l:=(-61)) (n:=56) (r₀:=(-5)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-61)) (by decide) tested1n2 survey1n2atn61 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=(-5)) (by decide) tested1n2 survey1n2atn5 v) (by decide) (by decide))
      (stitch (l:=51) (n:=56) (r₀:=107) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=51) (by decide) tested1n2 survey1n2atp51 v)
      (stitch (l:=107) (n:=56) (r₀:=163) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=107) (by decide) tested1n2 survey1n2atp107 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=163) (by decide) tested1n2 survey1n2atp163 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=219) (n:=504) (r₀:=723) (m:=795) (j:=1299)
      (stitch (l:=219) (n:=224) (r₀:=443) (m:=280) (j:=504)
      (stitch (l:=219) (n:=112) (r₀:=331) (m:=112) (j:=224)
      (stitch (l:=219) (n:=56) (r₀:=275) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=219) (by decide) tested1n2 survey1n2atp219 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=275) (by decide) tested1n2 survey1n2atp275 v) (by decide) (by decide))
      (stitch (l:=331) (n:=56) (r₀:=387) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=331) (by decide) tested1n2 survey1n2atp331 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=387) (by decide) tested1n2 survey1n2atp387 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=443) (n:=112) (r₀:=555) (m:=168) (j:=280)
      (stitch (l:=443) (n:=56) (r₀:=499) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=443) (by decide) tested1n2 survey1n2atp443 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=499) (by decide) tested1n2 survey1n2atp499 v) (by decide) (by decide))
      (stitch (l:=555) (n:=56) (r₀:=611) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=555) (by decide) tested1n2 survey1n2atp555 v)
      (stitch (l:=611) (n:=56) (r₀:=667) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=611) (by decide) tested1n2 survey1n2atp611 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=667) (by decide) tested1n2 survey1n2atp667 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=723) (n:=280) (r₀:=1003) (m:=515) (j:=795)
      (stitch (l:=723) (n:=112) (r₀:=835) (m:=168) (j:=280)
      (stitch (l:=723) (n:=56) (r₀:=779) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=723) (by decide) tested1n2 survey1n2atp723 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=779) (by decide) tested1n2 survey1n2atp779 v) (by decide) (by decide))
      (stitch (l:=835) (n:=56) (r₀:=891) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=835) (by decide) tested1n2 survey1n2atp835 v)
      (stitch (l:=891) (n:=56) (r₀:=947) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=891) (by decide) tested1n2 survey1n2atp891 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=947) (by decide) tested1n2 survey1n2atp947 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1003) (n:=112) (r₀:=1115) (m:=403) (j:=515)
      (stitch (l:=1003) (n:=56) (r₀:=1059) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=1003) (by decide) tested1n2 survey1n2atp1003 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=1059) (by decide) tested1n2 survey1n2atp1059 v) (by decide) (by decide))
      (stitch (l:=1115) (n:=56) (r₀:=1171) (m:=347) (j:=403)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=1115) (by decide) tested1n2 survey1n2atp1115 v)
      (stitch (l:=1171) (n:=56) (r₀:=1227) (m:=291) (j:=347)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=56) (b:=1171) (by decide) tested1n2 survey1n2atp1171 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-2)) (n:=291) (b:=1227) (by decide) tested1n2 survey1n2atp1227 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n2 (X : Verdict) (v : ∀ y ∈ hit1n2, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-2) 1 X :=
  of_pane (span1n2j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n2
