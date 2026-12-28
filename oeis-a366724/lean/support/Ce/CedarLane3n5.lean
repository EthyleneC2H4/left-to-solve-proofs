import CedarSieve
namespace A366724.Cedar

def stored3n5 : List Ark.Mod := [
 ⟨5,1,0x1b9cef3⟩,
 ⟨7,3,0xa6ffdb5daf2c⟩,
 ⟨11,7,0x1ecbb6022e4f1c2f96d990bd457ed⟩,
 ⟨13,8,0x17206774c11e8075d92b325fef0dbd337542a79d109⟩,
 ⟨17,14,0x1b3cd76977ef07ef6be40642375f73f3a4ad8cb8f299a2e27496da636ac9b7b57c0f480de⟩,
 ⟨19,1,0xa2e8f6bbfff48348cae7d4882fcdf79ec6c0cea21b22e8d3a766e6c2b3695f6fb1a0bdcc9a6e5d317ff8a126ce⟩,
 ⟨23,6,0x11666618e9e2830f6c21e81ba6f6d7688975bd769d9af85fd623f881834b6a4bf2bd383b867dc6fedfded225d7d53a76d9d51e50dfe9aa273e6d0589d042ffae2da59⟩,
 ⟨29,13,0xe1df764f2ef2e95b6f90ed34990366c27ac8754618acd0d2ee8540574d88e7749038d4e13f6db3bbee7a245f9eea8cdced386ee832ed263012f9c709ee0a5fd87e8e4be4afe229b855110d7741c256d70b51396f0adff15eda1a13fc8ce5d74d7fc1d7c7f9ddb7873e⟩,
 ⟨31,21,0x580c3e07c1d71d8a301716534e401a4a4a479337bcbcd84f033eca174cb74e35533acac2addb7e1f7b36c56277ed4bc7f9660823b7411abd01b8f0866eb3c250325508ee7959ee0884757a037064e184c4a6538463393b4091b912cf48b471964cfb69e8e6344b345165996915fd4fd2da4cf7734e8432a8⟩,
 ⟨37,32,0x196d6799be0b2ae877beb3ccdf65b62c9807e87f9bf34d19c9725cb67de8a76c48ee8cd84f99ef2e22b9b0568c4e4355756fc5e240a58fb1752862d26e8bc8e13e677cff4fc2877b85953eec75e521269a40ccd5ff443fc2294c6811fc47f5298d045ff443fc34d2066689d79487dd8b2a6877b8c33be7fa7a2f2384f9d0c5a4d7538fb1120522ed55d5bf60ad189c8b2e22b9cf6c27c3ba3312fbd14ed9c9725cb64df9a689fe01fa6c593⟩,
 ⟨41,3,0x764e057f9863ea57c64933f7cdf66b1e77fb6c0e94a7ae191c1a2b4fb477f5c871fb7a277d2bb5ae5e71f2f3b35495f1924c7d4fe27e6cce8b6d22870a3c63b7afaf61c7982c17abb6c544576adee776e2ebf00f679025ef1665d5fa675e177b99663ea57c6489f05fd539a5334cc0d77dcc9f5a3f0aacd4a730d1b14ffad2adaac276a7cbbe44632564fab3e785f531288bc3ba6efbb18c5b3bba0dcd5e4fbfee9733a5558849c433839a75dff07928accc799f5a3f0ae64a730b9c4f04026c3f25c675cc3fcded3905d93d153347b97eae⟩,
 ⟨43,13,0x137fe58587772ceb7ba92596db156ed3fff7f1a88699d1697b7913e1ef8d172d0858f284047369bd30cf123093ce35fa2cb4ba03761239062f837cea37bf12c6b9df0501979eb0e99c966f7513bbd9982c2aea314adf28a80d06cb176afc09f6550bd5eab8d7f194ef2c6753931f018d52545c837ebaa0a1c2de758e35d4a6a1dc373dae072dbfe0824868c4bbe62a028123ad97919497957e0857559a1baad5dc6461807347abbd0b010d05b77e7e961b57e0ae698b9de84a8f568120d9cbd80fafb1461b5699d143fb2342c1bafd60c9a1fb78dd70df2b8248aa871ad8d3e6df3cb3305944eef⟩,
 ⟨47,24,0x8e4f56757f1dd2ea28fb4b3c4f080f8e163dba7e621e3d342a6ac2b615b86fecdcc9769afdf08bbd6a41605059746d5012be44b99b97308dfc52eefc881ed3447dbb0ccd78cda2f10362ec4d723d911bdddd0781f7816c6d807c3af11a95391ae6b4de714fabc2481e0c703057be03cf61c8defc777b3a7ecbb8b52e9b78cebd3ead3b614d79230767718513b3e674a8c86b45f12b070963655e575203df6254eea6d3ffbf029d7ca8a4568b13bac6f369169c04bb975d19f99d5f2f64be2f94fea84425ff26003492a754b51893955def3dc0384e697ea1733b7dea101e4e0eaedd416e4b3537d952665ad36b0e5c2ba76fde926c55f9ec8f950cf13ff4b0efb6f813a9ef84351b3698b51509260ebcc1b00ae6⟩,
 ⟨53,37,0xc42061fc0e065f4b760ba36c3030ab1ec30162619038b232fb13325a682fa9e55d1e45d68306720355f51b2e702a3c45aa158c3953a2f3eb5fccb8e1e6b71a8e60bd47bf1ceebec3b8aec53e9d3f09fced7c689fda16830a2a2954775589a5c4cb570fa43e864ee54ae1b1f9841c42f31848337d21d1da7e1531f82f679bccd044501e896082ff873387fdc70c725d00747cccaf81fc77d53956cee93ee141c8b4228647845c128860e22ccf3bef6992d0eef58b9a0bc7cac8e22656086135b95c44073a732b60515cf5d115e4968199afd0575eba2c88efcaa7498468a9dd04794a46cea8aa86471117b1dbfab49f126b2ef259be8055f60f38e11dacbd8f54a25dcbe3ff03788edf632926b4565ca8239b69b5a0ed0cc0ebb4edbae07b916fee8edca6ec034185392cbcae8cd8d05c8274391d9cec8cfc659d3f7d902caf8d472af78e888d7f590f851a3dc2ae707b33daad27ceb72f0a2d38d23c4c7af4⟩,
 ⟨59,8,0x1827a85a965ebc4907bd28e67d926b3ebbe8cd35694ac2a8ff884254653144234da43970f66a34cbe5000d8d1e54aa35e16eab56cc59c5d7ade632bcd2ee657a0fcebab66d4d24c93991883805fb18550eb6149ebddfe4b3fac054eed0f447f263f8b4b6bf14ac7418d118327b34d10d198095938dee1d84aff2ab458b15941e5d146da1f93af08e27fdcb4217dccd3e7a30f90718891a67c6e145088d7ad3f0cfe21b8b34eddced7df27020f4e370f9bba389ff72d085d785bab3bcf8308da89d5a448e87ad06f66d1620a7ff6eaac3cfbce475b438c130c50d192b17dc1aa2a80a75a366d36c8e05d8ba58633ff073686e0fd5de7d1846d45ba91fc4ef6e1b0db94b0faad545e5b2c8dc43bb229ef5d729a825fb78bdf3b5bf56c4e58e87ff5bf975ae9e42ad1081613afab13262f9bf6e35c84a7168da39b19956940ec7d29e237283be3c714b71afdf3516efa2786a754db0c1971069d0be49a5d51a3c90df1161ef0662d321262a6f4068da440333e6fb5bb25d178bfbaa9da091b92a79d0c9c4534744bef3ebc8f84f79c5b7750c2a41556b92fa5991195b6577c11b86733c4ff8b96ceae5b3fd7d68f9f0611b516ea4e⟩,
 ⟨61,7,0xabdecac3fb03cbfc9d74186141416493e3c92094ca137c8bfba2e793760f4bc8f6e7d38f8e1b54e310d50c2577cfbf1b57be732ac91dfb91ec88f7d20ac2fa98b95dd80c5b7c328f8eba6a802a58d8c625a7a23abc9b1c13b77563d17245823caf718443e1c2b46260e3e5f65153a174aafca509d6d2e8868b7525d6e1dd295af7497de50c137ea453abda05e2374e1c7a7712b8d358c29a0d76dcaa5f28c1f6526dee787130f644b2cea35ef5391f9a9f9fd67902964ef785f395d91dfb81ba1e13831100ceeb215e452ccfc3694400c29352dfb699c4a80eb5581e70d13d573a9cf76cef6c6c2bcd5cae7e866e82f15a4cb990de092c108e7a66f8e92ba05ae2dba52942e57958433427c16e91fe152d9899cd3c87c97f9a75387c23e3832316a32e48a38b64303dd8fdd6eecb22eb70314fc903ac801ce244b477480181e67ce3cf032cdcdc227f15ef32e1193bed875c1fa0a79e1340d3f400797db09a307f9127eccafb3851b9bb20fcf731030615c63ee12ddca346e14d4662f3d9587f60797eabdd40a8daadfd5027d2ff5fdb40b378ed7b6601df1fd5c8926b6868c097f8c6796a79b8328dd31adf30b29e911961b4e97d92c465e94399d36a4dc977fa90afc6db1a22ea0db05a99045136018f⟩,
 ⟨67,37,0x9de59a2f94162f76dd6aa05f20877eff1fb776724ce31fc7b570a06e8bfaf194dac5257eb94c27bcf16fab9a32429f4a16736ab1a6fff318f8cf9f90452c34739ee8e83fcfa94ede38cfc5f6d666d843727f712c7f20fbd15076bfea75fdc91783f7fb1ec7425792868cac7dcc596fa7f609a8558541e9bed0e421d0578703fcac04831ced80f5018b7bd2073fdf258b284b4367d11a6bb5901fd948f88ff046b595e045f54a4938863b8745f9fb7b59a34ea2e49f79a9be28b783d6b3def56e7de46fdd8d4ccf9f4afc8c86d2718f1d6a35dca79e9b1914fee7bebdf3d0ed30af20ed33839692865a89347d566d2e391cffee48e158868fd574be426f79353bf11a9b0ea5d03fefaf2ab578bb26d5b9efd176867b2cd11ce4d299570f06733e25cc19f356e322f16bc06099dbb1f364c3cfbb40c5ddeca8de45017e72b43ba51efdfc69e714d847b3e0eaf624dfe43f58ae124e04e6ed44fd78ca6d670a06e93f5e329b59c281ba97c47384b84161a8bae3aad8d83a737359724c59e54c985f0bd1724fbcd4df1a34e6988b303b6b84b63f0aa859dd474afa7807bf965617e58b9c8bd059f8615f894b2c43ee371d45e5376efa420ed5dca9e28301c3dea0ff4cef452a2670db477e051e004d27cc1bba252045a14ac57988318068e91eb23dc6ec7b82b2d0a8299a4197a8179b674eb33fa7fbbb44577d93474d318e9e587bad96af5cac16c5cae88a852ce0d68e2134ff7d3b67dd61d9987336ef213041ae093fd7f93c5df54977779c3dad8ed849f1⟩,
 ⟨71,54,0x124e5fabf37452d9d26ceb754079d6d9864635cbd47da4dbd1e6132b085bc7df1df2555637f1e034207154e21232e1ee457e840a7df2ad3634fe125afec0b61d4b7371f4750b1f2771e3a812d39e27fb8bba63c268004fa52c8e6b4becae5ae96ac4d37ddf3ae50d926fb2e374a928b97b35284211a269e23344584973cb0e4d218356a4b5408e15ad4fa8066b1323b06facb64bf3944da307f5f2d12f66130791416625a62f4fef4bd00d57a33b24fa6724a5a2962b20b4a63ee40895164c4de59a3a93a32fbff1649e7f5242d4bd38945c0610fe0dac3223a1c0d122f3839e2e5f4317b4c6486bb55c9d7a89a86b90798a4716aa14ed5a45bd4819db008d0498c06549a8ac0cb6855240a5b3a4c9397eafcddd4fdc7a5f146bad5e5723981410f531c23f3092034e101be5584c877d6c2aca7d19e7bf57e20d8131a3ed91876ec1b26f2aaa1596137981ba9ae4f8128dbf1a53a0e89bda7023968b6a473f7a05cca53005d97ae2ee757922ef26563ec3e46a69ba2c76005c6acc761ca3331cc8b0649fa17b3d408cea67e5e27c234851cbe13a199c3bff33073de32fbe2fb1d9b1b9a92f2df5ac541452ea87023c93579e6d47f2548b860ad18a3893fde53ed7e02bbe87e3191c36b43ae636581c0cacf45882c47cd12bc21c34c59c90424a6bf973fdd8a4f131f5fce820c58822d4a1f161964c3756a3a1125f1ecbc91b442b1c0abb76948341a5d76e8fb49d4602944043336ed7201e498ed3b955cbc1b5d30050b97ed1883b4029e13c05611b3add2b96bfd52830141ce4a91d0a63bbd2284ae00960a8c4a77fbbd7af26906fa46a6d6ec9e2d34955c9392f027435f083fd4fe955f28046f135c9680f8e81f1255c84ace6b2dff⟩,
 ⟨73,54,0xecdf1619b14e6bd4554668bbe646e655eefabaf05bebc44aa43181fac69bd636880bf26ce43200a5a9f40a079f4afa4555dba9ca95c0f9c5fd252c27ab74abfe7b87c14816514dc5605619fb2ca108f0c5b209101eb1baccf249432e3bb68dbb47aa08bad5e8a20def6dbccda5f23b0af6c20bdc7d35c82be24f78aa905e61692923b636906dccf1225c170dc1b192d6b831fb79a79e609ba1e0bde64b08fec39e7583b804f2081d8c47f4b848596825ed8591ae5d21101a793c5708c16ec255cbd25533abc2abe008ac9b7367334466c4321c8821a4183bfe7c9184a7f25141f6208157007ee61a820f94396e590bdf1ed8a8a808100d7891105bbefc7f7b4222b682db73861f004f118f94ec8c842820c132b3eb9faf8c00984daa3dd4d0daa09f3855a9a1b5413e70a9aa3d5cece212f19580f5e4544f61934834227f5a736f1dd2e8de18abc8f87302f292a05343cd45d3276e2b1743b6a3be582b639eaff467f275cdd5a7df16a93e05bffa571e4be30b0398903dd947d05dfd6fb08b03a99ac6cc6975d3232f343b1a5e88e04e4cd7aa6d2c217b25343b87dc0fff090594e9ee4c560b7e0d328df44ee544c4b1ce450e610bb3b2d3e0c9f71cbeeb8510fb817642a2e6c1129bb7423f7000950cbfd3a83e735d45bdb6a6d855bc5ce9195c797d695d40760056acc2aa052ac9da8d7ca2d351ec8b51d033fce4c365b2d476514d02507c3bc83784b4262556e29b161ee9639d9da8577d1e9c9a9c928f948e0272e1e621a7188ea02543f7b815d26391107be790290f55573a6e3098d03ee7e4a45fb62fe6ce15c20a8fd46b2076f1d6f596ff05871ec6638e534ec1c8c83cd0f0d1062277f4e7c9d9a648369e88b7b97019bf0ecca2b338a96333ca79eceece72f653a1c7ae8655e61807c8a5b4600dbbc5bfa78cc005a5⟩,
 ⟨79,14,0x16e061224e69e404b51d90d7cfc635f8cd0f3ccaaca22fa7f286515d3364b560c717c79a84d6c217cd11d3f306fb5acdf1190e2f2c6933d2bca481094cfbcdb3c3ec4491b091168150366b7b117522d078082ca9c6a6264d135044c1f14d2dd238cd0c8b6ead4a2c7294e4ade7bdb9a76a405b46dcc22679de967f3e26dbefe02954b01378cde7ea4e8ce70f7743404e4e917e10b57bb48da436f2bb20e796910dd2a674485305346d7c7e00030306b10739398cf31a7ddb5ddd4332546584100075c035e7fc2164e4933a184b5772a28b4a75ce18553ab39b76116c59726171104e906ba85eea029ea96e7af180bac169308a3f05d17e84d0172e12c760b1cc843cf994f64894cd89fd0c522625bf4ef880fd48252422fea7f111c69fc5a1875fc04124dc180cb427eaed03dbc4a7dea00fbe4d073a8e54cef423d17d73db0fd61165106d0dfcf868833903098e4227195edf6b866e449f87edbce6b910329d61d4acf800f96ece0bef911f4b745829b87bdf76d68073e0f43d1034c24f66b5da83229cd554e9199c64829bf12605d8cb8889c6d276451e13d56fdf6b1d4e9a9ca5b5dbff3ddd648a6c75ff5e5020871970ea035e9b36597e093a0963a448c6867544bdc3171d6fa3b52f086ae8e0e3214fb9a51760f87373003692babd06863eb2a2af5c3850fc086132f682a4bd7cad2d4506a453e4e3ee8a66ff7a3d6913051b089365ec4af3fa585dfd6f92092fb9eb4709d33b20c6609fdd7a0592ec0fc00194246b6d93fc7a42203b08a5f30de5bfa7c4c260253ba5d4d23c7d4e8df5a3a61dcca1238fee4c22a552cb82c0a9b41b1c41edddde62e4299311cee413e236f8edaba2469404ab8ec5c6653c266f50ec88b281a8deafb3d3b1eb06fa50da192c8282c3b8d276b3f88a9eeeef14048ac868c12078641f3bfdbcbb80c77c479c0f0564d7ad49272fdd7829abd89efcbd3bf0f5aed4de163b17a777b41e9326fa189bfe399c9f4f56b9a3ce3a1e5ab4a001e28140ee0c7ed0d9aa2b7d1da97843574707192c92acf667209090747767640732b22a27f7671a7d8de2511f22598a20d3b98ce999f4e4ecf5a5b⟩,
 ⟨83,32,0x1d1b64243bcf49566a3c31dc06b48e0e8eb7ef5fdddf03b2bc9c8c79ea9a3f89debf58195cdf1597badd38fd256a852815518a91f7d1a78770112cdd96a2933e6505d96124f725df401600140d97b342b3e1f9baff2ede4d6da9dec8548fdfb9ce1cf41bcdb9c7317d9f866e6659249be56ef1dc361f3adf9a2657bf4f078b2436c14310b5f4f0bfc26444cd5992a29c96e74bbdba721a66e633c60e8fc27f068552cba17e7345cc6481950d206e1dfa7fcc6826d1e60bd07540612e7544171b62d5a0ed42d24e139d39c199eb70471700a32a20c59cab027b30d5efe87ba59f68571b017e850e1b0ff2c891f884467274e140fefafc330dacdcf01886f83f5a48f588b3bee46334885bf5e31aa4da90641197c3532873951e8b324a6adbbbe5a26faa0d61844c2ad15e285c68fcb8cd382006bbb9778fdf66d617764e24fac9ed70b08f3e7f34d5b53a3beede70fd41dfc2b9eb2283ba3e8ed13cdcd73dc84be87d9eb64a41b7769e87ed1067ac5e857427b82318957d37a2e286459dc7be0575379d364951d6f1b4ef0849b61639653fd2e79bafafe491a92b207663cbcfc9937c436d2d583f081e8122d4b7f83293c60683a4b486673934eeffcb8c49cfdb0c1bf9f13e3ec74a1eed9a31b56bd27f13ec0e9cab3e7bea4a07fc9346da9f947b3943199f5cea6ba2b2ec842d3d801275375ccb7ac9655322568a515ceea14a4d55357cf3345d0cf95fd55d257cb8a2d78cafb36c3baf1085f9a2a16ba8b6ab9b086ecf6ded81471ccab36cc333604a401baddc862345a7bca70018f96906516165b005718159f71c8310905680abfc446d0a1c361fe59123f139bc5499d4f373167b54fd841f823749e4779e34b8135e1295a7bf1fb71c50dc882d110b0c5623ac7a614628cbb209338912ee1d37e5991d1b1d32b027cce1d888d10e83ed8f2d7c44e974dc31206d33490695b2ec3186b4618383a7c4a146d427597117031d9c3138476b1957e82a98ddcbafd1254109d1faf7de28ae3b5bd0dbbbaa69212e2366815706249237bdc9daa99e9152acccb3ee2427276f2c8beb3067f4116c43746511f3c8f9b8ced97c3a66e95dd26959dd79171db9c8ccc14ad80b7e5ee0a390e7924f1078b614d27ca8db6f1b192c0f686698fce01033116fdea5ee7ba60cabcb421d3f23f983ae4c605c56f3306a87427955439aababa72f26001c0⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n5i0 : (stored3n5.take 14).all (genuine 96 (-15))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n5i1 : ((stored3n5.drop 14).take 3).all (genuine 96 (-15))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n5i2 : ((stored3n5.drop 17).take 2).all (genuine 96 (-15))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n5i3 : (stored3n5.drop 19).all (genuine 96 (-15))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n5 : Valid 96 (-15) stored3n5 :=
  convert ((combine (n:=14) portion3n5i0 (combine (n:=3) portion3n5i1 (combine (n:=2) portion3n5i2 portion3n5i3))))

def hit3n5 : Ark.Hits := [
  (15373826,199,-15)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn1355 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn935 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-935) 348=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn587 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-587) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn549 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-549) 22=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn527 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-527) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn509 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-509) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn490 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-490) 33=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn457 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-457) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn415 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-415) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn378 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-378) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn341 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-341) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn301 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-301) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn262 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-262) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn222 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-222) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn185 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-185) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn146 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-146) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn106 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-106) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn67 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-67) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atn26 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) (-26) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp11 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 11 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp51 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 51 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp90 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 90 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp130 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 130 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp167 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 167 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp206 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 206 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp246 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 246 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp285 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 285 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp326 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 326 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp363 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 363 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp403 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 403 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp442 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 442 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp482 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 482 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp519 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 519 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n5atp939 : Ark.batch (row 32511000 3 (-15) hit3n5 stored3n5) 939 417=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n5j0 (X : Verdict) (v : ∀ y ∈ hit3n5, X y.1 y.2.1 y.2.2) : Pane 32511000 3 (-5) (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1288) (r₀:=(-67)) (m:=1423) (j:=2711)
      (stitch (l:=(-1355)) (n:=940) (r₀:=(-415)) (m:=348) (j:=1288)
      (stitch (l:=(-1355)) (n:=828) (r₀:=(-527)) (m:=112) (j:=940)
      (stitch (l:=(-1355)) (n:=768) (r₀:=(-587)) (m:=60) (j:=828)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=348) (j:=768)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=420) (b:=(-1355)) (by decide) tested3n5 survey3n5atn1355 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=348) (b:=(-935)) (by decide) tested3n5 survey3n5atn935 v) (by decide) (by decide))
      (stitch (l:=(-587)) (n:=38) (r₀:=(-549)) (m:=22) (j:=60)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=38) (b:=(-587)) (by decide) tested3n5 survey3n5atn587 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=22) (b:=(-549)) (by decide) tested3n5 survey3n5atn549 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-527)) (n:=37) (r₀:=(-490)) (m:=75) (j:=112)
      (stitch (l:=(-527)) (n:=18) (r₀:=(-509)) (m:=19) (j:=37)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=18) (b:=(-527)) (by decide) tested3n5 survey3n5atn527 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=19) (b:=(-509)) (by decide) tested3n5 survey3n5atn509 v) (by decide) (by decide))
      (stitch (l:=(-490)) (n:=33) (r₀:=(-457)) (m:=42) (j:=75)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=33) (b:=(-490)) (by decide) tested3n5 survey3n5atn490 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=42) (b:=(-457)) (by decide) tested3n5 survey3n5atn457 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-415)) (n:=153) (r₀:=(-262)) (m:=195) (j:=348)
      (stitch (l:=(-415)) (n:=74) (r₀:=(-341)) (m:=79) (j:=153)
      (stitch (l:=(-415)) (n:=37) (r₀:=(-378)) (m:=37) (j:=74)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=(-415)) (by decide) tested3n5 survey3n5atn415 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=(-378)) (by decide) tested3n5 survey3n5atn378 v) (by decide) (by decide))
      (stitch (l:=(-341)) (n:=40) (r₀:=(-301)) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=(-341)) (by decide) tested3n5 survey3n5atn341 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=(-301)) (by decide) tested3n5 survey3n5atn301 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-262)) (n:=77) (r₀:=(-185)) (m:=118) (j:=195)
      (stitch (l:=(-262)) (n:=40) (r₀:=(-222)) (m:=37) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=(-262)) (by decide) tested3n5 survey3n5atn262 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=(-222)) (by decide) tested3n5 survey3n5atn222 v) (by decide) (by decide))
      (stitch (l:=(-185)) (n:=39) (r₀:=(-146)) (m:=79) (j:=118)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=(-185)) (by decide) tested3n5 survey3n5atn185 v)
      (stitch (l:=(-146)) (n:=40) (r₀:=(-106)) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=(-146)) (by decide) tested3n5 survey3n5atn146 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=(-106)) (by decide) tested3n5 survey3n5atn106 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-67)) (n:=313) (r₀:=246) (m:=1110) (j:=1423)
      (stitch (l:=(-67)) (n:=157) (r₀:=90) (m:=156) (j:=313)
      (stitch (l:=(-67)) (n:=78) (r₀:=11) (m:=79) (j:=157)
      (stitch (l:=(-67)) (n:=41) (r₀:=(-26)) (m:=37) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=41) (b:=(-67)) (by decide) tested3n5 survey3n5atn67 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=(-26)) (by decide) tested3n5 survey3n5atn26 v) (by decide) (by decide))
      (stitch (l:=11) (n:=40) (r₀:=51) (m:=39) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=11) (by decide) tested3n5 survey3n5atp11 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=51) (by decide) tested3n5 survey3n5atp51 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=90) (n:=77) (r₀:=167) (m:=79) (j:=156)
      (stitch (l:=90) (n:=40) (r₀:=130) (m:=37) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=90) (by decide) tested3n5 survey3n5atp90 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=130) (by decide) tested3n5 survey3n5atp130 v) (by decide) (by decide))
      (stitch (l:=167) (n:=39) (r₀:=206) (m:=40) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=167) (by decide) tested3n5 survey3n5atp167 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=206) (by decide) tested3n5 survey3n5atp206 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=246) (n:=157) (r₀:=403) (m:=953) (j:=1110)
      (stitch (l:=246) (n:=80) (r₀:=326) (m:=77) (j:=157)
      (stitch (l:=246) (n:=39) (r₀:=285) (m:=41) (j:=80)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=246) (by decide) tested3n5 survey3n5atp246 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=41) (b:=285) (by decide) tested3n5 survey3n5atp285 v) (by decide) (by decide))
      (stitch (l:=326) (n:=37) (r₀:=363) (m:=40) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=326) (by decide) tested3n5 survey3n5atp326 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=363) (by decide) tested3n5 survey3n5atp363 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=403) (n:=79) (r₀:=482) (m:=874) (j:=953)
      (stitch (l:=403) (n:=39) (r₀:=442) (m:=40) (j:=79)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=39) (b:=403) (by decide) tested3n5 survey3n5atp403 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=40) (b:=442) (by decide) tested3n5 survey3n5atp442 v) (by decide) (by decide))
      (stitch (l:=482) (n:=37) (r₀:=519) (m:=837) (j:=874)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=37) (b:=482) (by decide) tested3n5 survey3n5atp482 v)
      (stitch (l:=519) (n:=420) (r₀:=939) (m:=417) (j:=837)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=420) (b:=519) (by decide) tested3n5 survey3n5atp519 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-5)) (n:=417) (b:=939) (by decide) tested3n5 survey3n5atp939 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n5 (X : Verdict) (v : ∀ y ∈ hit3n5, X y.1 y.2.1 y.2.2) : Strip 32511000 3 (-5) 1 X :=
  of_pane (span3n5j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3n5
