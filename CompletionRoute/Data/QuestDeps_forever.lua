-- Completionist's Guide :: QuestDeps_forever.lua - GENERATED 2026-11-27 by tools/gen_quest_deps.py
-- Quest prerequisites (hard ones only) for quest-level skipping, Core/Skip.lua. Chains and names come from the
-- generated guides this client loads: Imported_Wiki_forever.lua (Warcraft Wiki, https://warcraft.wiki.gg, CC BY-SA 4.0,
-- see Guides/WIKI_DATA_LICENSE.md). Sources: Warcraft Wiki only.
-- Breadcrumbs (the wiki's own wording) are dropped from every prerequisite set. Generated, gitignored.
-- pre: q:p1;p2 = any one of p1, p2 opens q; q:p1&p2 = all of them.  free: q:p1,p2 = soft predecessors of q the
-- guides list.  crumb: breadcrumb quests.  never: quests the hard prerequisites make unobtainable.  name: q=title.
local _, NS = ...
if (NS.dataFlavor or NS.flavor) ~= "forever" then return end
NS.QuestDeps = { flavor = "forever", n = 1867, soft = 29,
pre = [==[
2:6383
6:18
7:783
10:82
11:239
13:12
14:13
15:7
17:2500
18:783
19:20
21:15
24:6383
29:27
30:29
31:30
32:113
35:40
37:35
38:36
39:71
45:37
49:48
50:49
51:50
53:51
55:325
57:56
58:57
59:71
61:60
62:54
63:220
67:66
68:67
69:68
70:69
71:45
72:70
74:72
75:74
76:62
77:650
78:75
79:78
80:79
81:77
82:992
84:86
86:85
87:84
89:125
93:5
96:100
97:80
98:97
99:424
100:63
105:5098
107:111
110:10
111:106
112:107
113:110
114:112
119:118
121:120
126:124
130:129
131:130
132:65
133:159
134:133
135:132
138:136
139:138
140:139
141:135
142:141
143:121
144:143
145:144
146:145
147:123
148:165
149:148
154:149
155:142
156:158
157:154
158:157
159:156
160:134
161:199
162:113
166:155
175:174
177:175
181:177
185:583
186:185
187:186
188:187
190:583
191:190
192:191
193:192
194:583
195:194
196:195
197:196
199:250
200:215
202:574
208:188;193;197
209:189
211:5097
214:155
217:263
218:182
220:1534
221:173
222:221
223:222
230:95
234:233
237:224
238:232
239:76
240:93
243:238
246:244
247:2;23;24
248:94
249:248
251:160
252:401
253:252
258:257
261:6141
262:230
263:237
265:262
266:265
268:453
269:323
270:269
273:302
274:161
275:277
276:463
277:276
278:274
280:278
282:218
283:280
289:288
290:289
291:287
292:290
293:292
295:294
296:295
301:298
302:301
304:472
306:305
309:454
311:310
318:317
319:318
320:319
321:270
322:324
323:268
324:321
325:322
328:200
329:328
330:329
331:330
336:335
338:583
339:338
340:338
341:338
342:338
344:343
345:344
346:347
347:345
350:393
353:1097
355:362
357:405
364:363
366:357
368:367
369:368
370:427
371:370
372:371
374:427
376:363
378:303
379:243
380:376
381:380
382:381
383:382
389:373
391:389
392:391
393:392
394:434
395:394
396:395
397:336
401:251
407:365
408:355
409:366
411:409
413:415
414:413
417:419
420:282
422:421
423:422
424:423
425:430;91921
426:404
427:383
429:428
430:429
434:2746
438:437
439:438
440:439
441:440
442:448
443:439
444:443
446:444
448:446
449:435
450:447
451:450
453:266
454:273
455:468
457:456
461:460
464:473
465:464
466:467
471:484
474:465
476:475
478:477
479:482
480:479
481:478
482:481
483:476
486:483
489:488
491:461
492:369
499:496
502:501
503:533
504:500
506:503
507:506
508:507
512:510
513:509
514:511
515:513
517:515
518:495
519:518
520:519
521:520
523:522
524:517
525:514
528:527
529:528
530:441
532:529
533:498
537:525
538:337
539:532
540:538
541:539
542:540
545:544
546:527
550:541
553:552
554:551
557:556
558:1479;1558;1687
559:536
560:559
561:560
562:561
563:562
566:549
569:568
571:570
572:571
573:572
574:203
578:616
582:581
584:582
585:584
586:584
588:585;586
589:588
590:8
591:589
592:591
597:595
599:597
600:605
601:578
602:601
603:602
604:599
608:604
610:603
611:610
613:609
618:8553
621:1118
623:617
625:624
626:625
630:594
632:631
633:632
634:633
639:638
640:639
641:640
643:641
644:643
645:644
646:645
648:351
650:649
654:379
656:692
657:658
658:659
660:657
661:660
664:663
665:663
666:665
667:670
668:666
669:668
670:669
672:655
673:671
674:672
675:674
677:676
678:677
679:678
680:678
683:637
686:683
687:653;688
689:686
691:690
692:687
693:691
694:693
695:694
696:695
697:696
699:698
700:689
701:675
702:701
704:739
711:710
712:711
714:713
715:714
717:732
721:720
722:720
723:722
724:723
725:724
726:725
727:709
728:709
729:730
731:729
733:718
734:712;714
735:727
736:728
737:735;736
738:707
739:738
741:731
750:747
751:749
753:752
754:748
755:753
756:754
757:755
758:756
759:758
760:759
762:726
763:757
767:763
771:767
772:771
773:772
775:773
776:775
777:734
778:777
780:750
793:782
794:792;1499
805:794
806:823
809:829
821:819
823:805
824:1918
825:784
827:828
828:806
829:827
831:830
836:485
838:5098
842:840
844:860
845:844
846:843
847:702
849:846
851:850
852:851
853:848
860:861
863:858
864:654
870:886
872:871
873:874
874:913
875:867
876:875
877:870
880:877
881:903
882:3261
888:892
890:887
892:890
900:894
901:900
902:901
903:845
905:881
906:879
907:882
910:172
911:172
913:907
914:1490
917:916
919:997
920:917
921:920
922:918;919
923:922
924:809
928:921
929:928
933:929
934:933
935:934
940:937
941:927
942:741
943:942
944:948
948:947
949:944
950:949
951:950
952:940
955:954
956:955
957:956
964:838
966:965
967:966
970:967
971:968
973:970
975:969
976:973
977:3783
978:3661
979:978
981:1143
985:984
986:985
990:994;995
993:986
994:993
995:993
1001:983
1002:1001
1003:1002
1009:1007
1012:1011
1017:1016
1020:1010
1023:991
1024:1023
1025:1023
1026:1024
1027:1026
1028:1027
1029:1055
1030:1029
1031:1021
1033:1020
1034:1033
1037:1022
1038:1037
1039:1038
1040:1039
1041:1040
1042:1041
1043:1042
1044:1043
1045:1030
1046:1045
1052:261
1053:1052
1055:1028
1059:1057
1060:876
1062:1061
1063:1062
1064:1063
1065:1064
1066:1065
1067:1066
1068:1062
1071:1085
1073:1072
1074:1073
1076:1075
1081:1082
1085:1070
1086:1067
1088:1087
1089:1088
1092:1090
1093:1483
1094:1093
1095:1094
1096:1095
1101:1100
1106:1104
1108:1106
1111:1110
1112:1111
1113:1109
1114:1112
1115:1114
1116:1115
1117:1116
1118:1117
1120:1119
1121:1119
1122:1120;1121
1123:1000
1124:1123;6762
1126:1125
1131:1130
1133:1132
1134:1008
1137:1108
1139:762
1140:973
1143:1167
1146:1145
1147:1146
1150:1149
1151:1150
1152:1151
1153:893
1154:1152
1159:6627
1160:1159
1167:1140
1178:1176
1180:1178
1181:1180
1182:1181
1183:1182
1184:1148
1185:6845
1188:1186
1189:1188
1194:1190
1196:1195
1197:1196
1200:1198
1202:1201
1204:1260
1240:1239
1241:1274
1242:1241
1243:1242
1244:1243
1245:1244
1246:1245
1247:1447
1248:1247
1249:1248
1250:1249
1258:1204
1261:1240
1262:1261
1264:1250
1265:1264
1266:1265
1267:1324
1302:1301
1324:1266
1338:1339
1358:1359
1359:3221
1362:1361
1364:1363
1369:1386
1370:1384
1371:1369
1373:1370
1374:1373
1375:1371
1380:1374
1381:1375
1383:1372
1384:1368;1382
1386:1367;1385
1388:1383
1391:1388
1394:6628
1395:1477
1398:1421
1420:1418
1421:1396
1422:699
1425:1398
1426:1422
1427:1426
1429:1424
1432:1431
1433:1432
1434:1433
1435:1433
1436:1434;1435
1438:1465
1439:1438
1440:1438
1444:1429
1445:1444
1447:1246
1449:1448
1450:1449
1452:1451
1454:1453
1455:1454
1456:1455
1457:1456
1458:1453
1459:1458
1465:1437
1466:1459
1467:1466
1469:1452
1471:1473
1473:1478
1474:1476
1475:1469
1476:1472
1481:1480
1482:1481
1484:1482
1488:1484
1489:880
1490:1489
1491:865
1498:1505
1499:1485
1501:1506
1502:1498
1503:1502
1504:1501
1508:1507
1509:1508
1510:1509
1511:1510
1512:1511
1513:1512
1515:1511
1517:1516
1518:1517
1520:1519
1521:1520
1524:1522
1525:1524
1526:1525
1527:1526
1530:1529
1534:1536
1535:1530
1536:1535
1559:705
1580:1579
1639:1638
1640:1639
1643:1642
1644:1643
1647:1646
1648:1647
1650:1649
1651:1650
1652:1651
1653:1651
1654:1653
1661:4485;4486
1665:1640
1666:1665
1667:1666
1678:1679
1680:1678
1681:1680
1682:1681
1683:1684
1686:1683
1688:1685
1689:1688
1691:1690
1692:1686
1693:1692
1699:1698
1700:1701
1701:1702
1702:1699
1703:1701
1704:1701
1705:1700
1706:1705
1708:1704
1709:1708
1710:1703
1711:1710
1712:1791
1713:1712
1716:1717
1719:1718
1738:1716
1739:1738
1758:1798
1778:1648
1779:1778
1780:1644
1781:1780
1782:1701
1783:1779
1784:1783
1785:1784
1786:1781
1787:1786
1788:1787
1791:1719
1792:1713
1795:1804;1805
1796:4736;4737;4738;4739
1799:4965;4967;4968;4969
1800:172
1801:2996;3001
1802:1758
1803:1801
1804:1802
1805:1803
1806:1654
1819:1818
1820:1819
1821:1820
1822:1821
1824:1823
1825:1824
1838:1825
1839:1838
1840:1838
1841:1838
1842:1839
1843:1842
1844:1840
1845:1844
1846:1841
1847:1846
1848:1838
1858:1963
1861:1860
1880:1879
1882:1881
1884:1883
1886:1885
1898:1886
1899:1898
1918:25
1920:1919
1921:1920
1938:1939
1940:1938
1941:1921
1942:1940
1944:1943
1945:1944
1946:1945
1948:1947
1949:1947
1950:1949
1951:1950
1952:1948;1951
1954:1953
1955:1954
1956:1955
1957:1956
1960:1959
1961:1960
1962:1961
1963:1859
1978:1899
1999:1998
2040:2041
2078:2098
2138:2118
2139:2138
2199:2198
2200:2199
2201:2200
2202:2258
2204:2201
2206:2205
2238:2218
2239:2238
2240:2398
2242:2241
2260:2259
2279:2278
2280:2278
2281:2260;2298
2282:2281
2284:2283
2298:2299
2318:2284
2338:2318
2341:2340
2359:2360
2361:2204
2379:2378;2380
2381:2382
2382:2379
2399:931
2439:2279
2440:2280
2458:2460
2459:2438
2478:2458
2479:2478
2480:2479
2498:923
2499:923
2501:17
2519:98391
2520:2518
2561:2541
2606:2605
2607:2359
2608:2607
2609:2608
2621:2784
2622:2621
2623:2622
2641:2606
2661:2641
2662:2661
2681:2801
2701:2702
2702:2681
2721:2681
2743:2721
2744:2743
2745:350
2746:2745
2752:2751
2753:2752
2754:2753
2755:2754
2757:2756
2759:2758
2760:2757;2759
2761:2760
2762:2760
2763:2760
2764:2761;2762;2763
2765:2761;2762;2763
2767:2766
2770:2769
2771:2764
2772:2764
2773:2764
2782:2742
2801:2623;2783
2843:2842
2845:2844
2846:2861
2853:2848;2849;2850;2851;2852
2858:2854
2860:2855;2856;2857;2858;2859
2865:2864
2867:2866
2869:3130
2870:2869
2871:2870
2873:2872
2874:2873
2879:2943
2922:2923
2926:2927
2930:2931
2934:2933
2935:2934
2936:2935
2937:2936
2938:2937
2940:2939
2941:2940
2942:2879
2943:2944
2944:2941
2946:2963
2947:2945
2948:2947
2949:2945
2950:2949
2952:2951;4601;4602
2954:2946;2966
2962:2926
2963:2439
2964:2977
2965:2440
2966:2965
2967:2954
2968:2967
2970:2969
2972:2970
2975:2981
2976:2974
2977:2954
2979:2978
2980:2975
2989:2988
2990:2989
2991:2990
2992:2991
2993:2992
2994:2993
3002:2979
3116:456
3117:456
3118:456
3119:456
3120:456
3122:3121
3123:3122
3124:3123
3128:3122
3141:2744
3182:3181
3201:3182
3221:449
3261:905
3281:869
3301:880
3365:3364
3368:3367
3369:6981
3370:6981
3371:3368
3372:3371
3374:3373
3378:3377
3385:3379
3402:3385
3442:3441
3443:3442
3444:3380;3445
3446:3444
3447:3444
3449:3448
3451:3450
3452:3443
3453:3452
3454:3453
3461:3449
3462:3454
3463:3462
3481:3463
3505:3504
3506:3505
3507:3506
3508:3141
3509:3508
3510:3509
3511:3510
3512:3374
3514:3513
3518:3517
3519:4495
3521:3519
3522:3521
3525:3523
3527:3520
3528:4787
3541:3517
3542:3517
3561:3517
3562:3518
3563:3541
3564:3542
3565:3561
3566:3372
3569:3568
3570:3569
3602:3511
3621:3602
3625:3621
3626:3625
3627:3626
3628:3627
3638:3526;3629;3633;4181
3639:3638
3640:3630;3632;3634
3701:3702
3761:936;3762;3784
3764:3763;3789;3790
3781:3764
3782:3761
3785:3781
3786:3782
3791:3785
3802:3801
3822:3821
3824:3823
3825:3824
3841:2972
3842:3841
3843:3842
3845:3844
3901:364
3902:376
3903:18
3904:3903
3905:3904
3907:3906
3908:3845
3909:3908
3912:3909
3913:3912
3914:3913
3921:902
3923:3922
3924:3923
3941:3914
3942:3941
3961:4005
3962:3961
3981:3906
3982:3981
4001:3982
4002:4001
4003:4002
4004:4003
4005:4084
4021:852
4024:4023
4062:4061
4063:4062
4084:3942
4121:4122
4122:4082
4125:4124
4126:4128
4127:4125
4129:4127
4130:4129
4131:4130
4134:4133
4135:4131
4136:4324
4142:4141
4143:4142
4144:4143
4146:4147
4147:4145
4148:4146
4183:4182
4184:4183
4185:4184
4186:4185
4223:4186
4224:4223
4241:4224
4242:4241
4244:4243
4245:4244
4261:4442
4263:4262
4264:4242
4265:4135
4266:4265
4267:4266
4282:4264
4294:4293
4297:3843
4298:4297
4322:4282
4341:3701
4342:4341
4361:4342
4362:4361
4363:4362
4441:939
4442:4441
4450:4449
4493:162
4494:32
4496:4493;4494
4505:6605
4506:4505
4507:4496
4508:4507
4509:4507
4510:4508
4511:4509
4513:4512
4605:2951;4601;4602
4606:2951;4601;4602
4621:1036
4642:4294
4681:3524
4721:4741
4734:4907
4735:4734
4741:4521
4743:4742
4761:984
4762:4761
4763:4762
4764:4766
4765:4764
4768:4769
4771:5531
4781:1796
4782:4781
4783:4782
4784:4783
4786:4784
4787:3527
4788:5065
4808:4726
4809:4808
4810:4808
4812:4811
4813:4812
4841:4542
4842:980
4863:4861
4864:4863
4865:4821
4883:4882
4901:979
4902:4901
4904:5062
4907:4810
4941:4903
4961:1799
4962:1799
4963:1799
4964:4976
4972:4971
4974:4941
4975:4976
4976:4961
4982:4981
4983:4982
4985:4984
4986:4985
4987:4985
5002:5001
5022:5021
5023:5021
5041:871
5048:5022
5049:5023
5050:5048;5049
5051:5050
5052:878
5055:5054
5056:5055
5061:30
5062:4865
5064:4841
5065:3528
5081:5002
5082:6603
5085:5084
5087:5086
5088:5062
5097:5092
5098:5096
5102:5089
5121:5087
5124:5103
5127:5126
5153:5152
5154:5153
5157:5155
5158:5157
5159:5158
5161:5160
5162:5161
5163:977
5164:5162
5165:5159
5181:5210
5203:5202
5204:5203
5211:5241
5213:5212
5216:5215
5219:5127
5220:5219
5222:5220
5223:5222
5225:5223
5226:5225
5228:5096
5229:5228
5230:5229
5231:5230
5232:5231
5233:5232
5234:5233
5235:5234
5236:5235
5238:5226
5244:5249
5245:5244
5246:5245
5247:5246
5248:5247
5252:5248
5253:5252
5261:783
5262:5251
5263:5262
5264:5263
5282:5281
5342:5341
5344:5343
5384:5515
5385:5204
5461:5384
5462:5461
5463:5462
5464:5463
5465:5464
5466:5465
5482:5481
5502:925
5505:5803
5511:5804
5514:964
5515:5382
5522:4735
5526:5527
5531:5522
5533:5097
5534:3601
5537:5533
5538:5537
5581:5381
5624:5623
5625:5626
5627:5628;5629;5630;5631;5633
5632:5627
5648:5649
5650:5651
5724:5722
5727:5726
5728:5727
5729:5728
5730:5729
5742:5542;5543;5544
5781:5742
5801:5538
5802:5514
5803:5801
5804:5802
5845:5781
5846:5845
5848:5846
5861:5848
5862:5861
5902:5901
5904:5903
5921:5923
5922:5926
5929:5921;5922
5931:5929
5932:5929
5944:5862
6001:5931
6002:5932
6022:5961
6023:6004
6025:6023
6027:5741
6042:5961
6061:6065
6062:6068
6064:6074;6075;6076
6081:6082
6082:6083
6083:6062
6084:6064
6085:6084
6086:6085
6087:6061
6088:6087
6089:6088
6101:6063
6102:6101
6103:6102
6122:6121
6123:6122
6124:6123
6125:6124
6127:6126
6128:6127
6129:6128
6130:6129
6133:5961
6135:6022;6042;6133
6136:6022;6042;6133
6144:6135;6136
6145:6144
6147:6146
6148:6147
6163:6135;6136
6183:6182
6184:6183
6185:6184
6186:6185
6187:6186
6261:6281
6281:6181
6283:6282
6285:6261
6322:6323
6323:6321
6324:6322
6341:6344
6342:6341
6343:6342
6362:6361
6363:6362
6364:6363
6381:6301
6383:235;742;6382
6384:6365
6385:6384
6386:6385
6388:6391
6389:5904
6390:5902
6391:6387
6392:6388
6395:376
6401:6026
6402:4322
6403:6402
6481:6421
6501:6403
6502:6501
6521:6522
6543:6541;6542
6563:6562
6565:6564
6566:4974
6567:6566
6568:6567
6569:6568
6570:6569
6582:6570
6583:6582
6584:6583
6585:6584
6601:6585
6602:6601
6610:6612
6621:216
6622:6623
6624:6625
6627:1154
6628:1160
6629:6548
6662:6661
6761:1015
6762:6761
6821:6804;6805
6822:6821
6823:6822
6824:6823
6844:1126
6845:6844
6983:7042
6984:6983
7043:6963
7045:7043
7046:7044
7061:6964
7063:7062
7163:7161
7164:7163
7165:7164
7166:7165
7167:7166
7168:7162
7169:7168
7170:7169
7171:7170
7172:7171
7201:3906
7486:6824
7488:7494
7489:7492
7491:7490
7496:7495
7508:7507
7509:7508
7541:1262
7563:7562
7564:7563
7602:7601
7603:7602
7623:7564
7624:7623
7625:7624
7626:7564
7627:7564
7628:7564
7629:7625;7630
7630:7626;7627;7628
7631:7629
7637:7670
7639:7637
7640:7639
7641:7670
7642:7641
7643:7648
7644:7643
7646:7644
7647:7646
7648:7642
7668:7667
7733:2821
7734:2822
7782:7781
7784:7783
7786:7785
7787:7786
7842:7841
7843:7842
7846:7845
7847:7846
7864:7863
7865:7864
7867:7866
7868:7867
7877:7461
8050:8049
8051:8050
8052:8051
8107:8106
8108:8107
8109:8108
8152:7790
8153:8151
8181:4788
8182:8181
8231:8153
8232:8231
8234:8233
8235:8234
8236:8235
8249:6681
8252:8251
8253:8252
8255:8254
8256:8255
8257:8256
8271:7141
8272:7142
8273:2782
8278:8277
8279:8285
8281:8280
8282:8278
8284:8321
8285:8284
8287:8279
8288:8286
8301:8288
8303:8301
8304:8321
8305:8303
8306:8304
8309:8304
8310:8304
8313:8307
8314:8309;8310
8315:8314
8316:8315
8317:8313
8321:8320
8323:8279
8332:8331
8348:8349
8349:8332
8376:8315
8377:8315
8378:8315
8379:8315
8380:8315
8381:8315
8382:8315
8409:8322
8412:8410
8413:8412
8414:8415
8416:8414
8418:8416
8421:8419
8422:8421
8423:8417
8424:8423
8425:8424
8447:8446
8462:8460
8484:8481
8485:8481
8519:8305
8553:8552
8555:8519
8575:8555
8576:8575
8577:8576
8578:8577
8584:8576
8585:8584
8586:8585
8587:8586
8597:8576
8598:8597
8606:8598
8620:8606
8729:8728
8730:8555
8733:8555
8734:8733
8735:8734
8736:8735
8741:8736
8743:8742
8745:8742
8748:8747
8749:8748
8750:8749
8751:8750
8753:8752
8754:8753
8755:8754
8756:8755
8759:8758
8761:8758
8798:5163
8802:8801
8883:8867
8903:8897;8899
8921:8922;8923
8922:8905;8906;8907;8908;8909;8910;8911;8912
8923:8913;8914;8915;8916;8917;8918;8919;8920
8924:8921
8925:8924
8926:8978
8927:8978
8928:8925
8929:8926
8930:8927
8945:8929;8930
8946:8945
8947:8946
8948:8947
8949:8948
8950:8949
8960:8951;8952;8953;8954;8955;8956;8957;8958
8961:8960;9032
8962:8961
8963:8961
8965:8961
8966:8962
8967:8963
8968:8965
8969:8965
8970:8966;8967;8968;8969
8978:8928
8979:8904
8980:8979
8982:8980
8983:8982
8984:8982
8985:8970
8986:8970
8987:8970
8988:8970
8989:8986
8990:8985
8991:8987
8992:8988
8994:8989;8990;8991;8992
8995:8994
8996:8995
8997:8996
8998:8996
8999:8997
9007:8998
9015:8950
9024:8903
9025:9024
9028:9027
9029:8984;9028
9032:9016;9017;9018;9019;9020;9021;9022;9023
9033:9121
9051:9052
9052:9063
9053:9051
9153:9154
9229:9033
9230:9229
9232:9033
9236:9033
9251:9250
9257:9251
9269:9251
9270:9251
9271:9251
9364:9362
9419:9415
9422:9416
65597:65593
65603:65602
65604:65610
65610:65601
90647:92335
91208:90902
91282:91209
91294:91285
91316:91294
91317:91294
91859:91858
91860:91859
91861:91860
91862:91861
91920:430
91921:91920
92110:92109
92169:90647
92335:96964
92422:99156
92434:545
92458:92432
92459:92458
92461:92460
92462:92460
92463:92462
92464:92461
92469:92465
92470:92471
92471:92469
92472:92470
92473:92471
92481:92461
92482:92461
92483:92461
92484:92461
92485:92461
92532:92461
92612:96131
92833:92169
93016:96018
93125:93394
93394:93016
93773:95006
93848:92833
94434:94427
94435:94434
94436:94435
94438:94436
94440:94438
94441:94440
94465:94449
94466:94465
94467:94466
94468:94467
94495:94494
94497:94495
94499:94497
94500:94499
94501:94500
94502:94501
94503:94502
94505:94503
94887:94885
94892:94887
94893:94892
94974:94973
94981:94980
95006:96209
95036:95034
95111:95036
95125:95111
95126:95125
95161:92415
95196:95194
95198:95196
95216:451
95262:95198
95263:95262;96381
95264:95263
95284:95283
95285:95284
95309:95285
95454:95309
95483:96369
95495:95494;95507
95508:95621
95621:95495
95647:95737
95682:95663
95795:95772
95803:91317
95809:95647
96010:92914
96018:96010
96047:96607
96131:96321
96204:91862
96209:92612
96332:95285
96334:95285
96335:95262
96337:96335
96369:95454
96376:96337
96377:96337
96379:96337
96381:95198
96390:96392
96391:96390
96393:96391
96607:96638;96652;96656
96638:92470
96656:382
96658:96607
96896:96899
96897:96895
96898:96895
96899:96897;96898
96930:93773
96931:96930
96964:96931
96984:92434
97243:98517
97244:97243
97245:97244
97249:97246
97257:97245
97275:97242
97282:97281
97287:96984
97289:97288
97290:97289
97291:97290
97292:97291
97326:97249
97986:8152
97987:98109
97988:98109
98109:97986
98191:98190
98298:99
98299:98298
98313:98310
98389:376
98403:932
98545:96896
98601:364
98815:484
98823:95664
98824:95810
99047:99046
99049:99048
99050:99047
99051:99049
99052:99051
99073:99050
99134:383
99141:383
99142:5482
99144:427
99156:356
99160:99159
99161:99160
99162:99160
99257:93394
]==],
free = [==[
33:5261
95:164
484:469
918:997
1125:1124
1275:3765
2038:2039
2518:2519
2924:2925
4861:6604
5092:5066,5090,5091
5096:5093,5094,5095
5621:5622
6063:6071
8867:8870,8871,8872,8873,8874,8875
90902:98601
91285:91282
92465:92464
96392:96408
99159:99158
]==],
crumb = "164,1124,2039,2519,2925,3765,5066,5090,5091,5093,5094,5095,5622,6604,8870,8871,8872,8873,8874,8875,96408",
never = "",
name = [==[
2=Sharptalon's Claw
5=Jitters' Growling Gut
6=Bounty on Garrick Padfoot
7=Kobold Camp Cleanup
8=A Rogue's Deal
10=The Scrimshank Redemption
11=Riverpaw Gnoll Bounty
12=The People's Militia
13=The People's Militia
14=The People's Militia
15=Investigate Echo Ridge
17=Uldaman Reagent Run
18=Brotherhood of Thieves
19=Tharil'zun
20=Blackrock Menace
21=Skirmish at Echo Ridge
23=Ursangous' Paw
24=Shadumbra's Head
25=Stonetalon Standstill
27=A Lesson to Learn
29=Trial of the Lake
30=Trial of the Sea Lion
31=Aquatic Form
32=Rise of the Silithid
35=Further Concerns
36=Westfall Stew
37=Find the Lost Guards
38=Westfall Stew
39=Deliver Thomas' Report
40=A Fishy Peril
45=Discover Rolf's Fate
48=Sweet Amber
49=Sweet Amber
50=Sweet Amber
51=Sweet Amber
53=Sweet Amber
54=Report to Goldshire
55=Morbent Fel
56=The Night Watch
57=The Night Watch
58=The Night Watch
59=Cloth and Leather Armor
60=Kobold Candles
61=Shipment to Stormwind
62=The Fargodeep Mine
63=Call of Water
65=The Defias Brotherhood
66=The Legend of Stalvan
67=The Legend of Stalvan
68=The Legend of Stalvan
69=The Legend of Stalvan
70=The Legend of Stalvan
71=Report to Thomas
72=The Legend of Stalvan
74=The Legend of Stalvan
75=The Legend of Stalvan
76=The Jasperlode Mine
77=A Sticky Situation
78=The Legend of Stalvan
79=The Legend of Stalvan
80=The Legend of Stalvan
81=Ripple Delivery
82=Noxious Lair Investigation
84=Back to Billy
85=Lost Necklace
86=Pie for Billy
87=Goldtooth
89=The Everstill Bridge
93=Dusky Crab Cakes
94=A Watchful Eye
95=Sven's Revenge
96=Call of Water
97=The Legend of Stalvan
98=The Legend of Stalvan
99=Arugal's Folly
100=Call of Water
105=Alas, Andorhal
106=Young Lovers
107=Note to William
110=Insect Part Analysis
111=Speak with Gramma
112=Collecting Kelp
113=Insect Part Analysis
114=The Escape
118=The Price of Shoes
119=Return to Verner
120=Messenger to Stormwind
121=Messenger to Stormwind
123=The Collector
124=A Baying of Gnolls
125=The Lost Tools
126=Howling in the Hills
129=A Free Lunch
130=Visit the Herbalist
131=Delivering Daffodils
132=The Defias Brotherhood
133=Ghoulish Effigy
134=Ogre Thieves
135=The Defias Brotherhood
136=Captain Sanders' Hidden Treasure
138=Captain Sanders' Hidden Treasure
139=Captain Sanders' Hidden Treasure
140=Captain Sanders' Hidden Treasure
141=The Defias Brotherhood
142=The Defias Brotherhood
143=Messenger to Westfall
144=Messenger to Westfall
145=Messenger to Darkshire
146=Messenger to Darkshire
147=Manhunt
148=Supplies from Darkshire
149=Ghost Hair Thread
154=Return the Comb
155=The Defias Brotherhood
156=Gather Rot Blossoms
157=Deliver the Thread
158=Zombie Juice
159=Juice Delivery
160=Note to the Mayor
161=A Dark Threat Looms
162=Rise of the Silithid
165=The Hermit
166=The Defias Brotherhood
172=Children's Week
173=Worgen in the Woods
174=Look To The Stars
175=Look To The Stars
177=Look To The Stars
181=Look To The Stars
182=The Troll Cave
185=Tiger Mastery
186=Tiger Mastery
187=Tiger Mastery
188=Tiger Mastery
189=Bloodscalp Ears
190=Panther Mastery
191=Panther Mastery
192=Panther Mastery
193=Panther Mastery
194=Raptor Mastery
195=Raptor Mastery
196=Raptor Prowess
197=Raptor Mastery
199=A Dark Threat Looms
200=Bookie Herod
202=Colonel Kurzen
203=The Second Rebellion
208=Big Game Hunter
209=Skullsplitter Tusks
211=Alas, Andorhal
214=Red Silk Bandanas
215=Jungle Secrets
216=Between a Rock and a Thistlefur
217=In Defense of the King's Lands
218=The Stolen Journal
220=Call of Water
221=Worgen in the Woods
222=Worgen in the Woods
223=Worgen in the Woods
224=In Defense of the King's Lands
230=Sven's Camp
232=Errand for Apothecary Zinge
233=Coldridge Valley Mail Delivery
234=Coldridge Valley Mail Delivery
235=The Ashenvale Hunt
237=In Defense of the King's Lands
238=Errand for Apothecary Zinge
239=Westbrook Garrison Needs Help!
240=Return to Jitters
243=Into the Field
244=Encroaching Gnolls
246=Assessing the Threat
247=The Hunt Completed
248=Looking Further
249=Morganth
250=A Dark Threat Looms
251=Translate Abercrombie's Note
252=Translation to Ello
253=Bride of the Embalmer
257=A Hunter's Boast
258=A Hunter's Challenge
261=Down the Scarlet Path
262=The Shadowy Figure
263=In Defense of the King's Lands
265=The Shadowy Search Continues
266=Inquire at the Inn
268=Return to Sven
269=Seeking Wisdom
270=The Doomed Fleet
273=Resupplying the Excavation
274=A Dark Threat Looms
275=Blisters on The Land
276=Tramping Paws
277=Fire Taboo
278=A Dark Threat Looms
280=A Dark Threat Looms
282=Senir's Observations
283=A Dark Threat Looms
287=Frostmane Hold
288=The Third Fleet
289=The Cursed Crew
290=Lifting the Curse
291=The Reports
292=The Eye of Paleth
293=Cleansing the Eye
294=Ormer's Revenge
295=Ormer's Revenge
296=Ormer's Revenge
298=Excavation Progress Report
301=Report to Ironforge
302=Powder to Ironband
303=The Dark Iron War
304=A Grim Task
305=In Search of The Excavation Team
306=In Search of The Excavation Team
309=Protecting the Shipment
310=Bitter Rivals
311=Return to Marleth
317=Stocking Jetsteam
318=Evershine
319=A Favor for Evershine
320=Return to Bellowfiz
321=Lightforge Iron
322=Blessed Arm
323=Proving Your Worth
324=The Lost Ingots
325=Armed and Ready
328=The Hidden Key
329=The Spy Revealed!
330=Princess Must Die!
331=Report to Doren
335=A Noble Brew
336=A Noble Brew
337=An Old History Book
338=The Green Hills of Stranglethorn
339=Chapter I
340=Chapter II
341=Chapter III
342=Chapter IV
343=Speaking of Fortitude
344=Brother Paxton
345=Ink Supplies
346=Return to Kristoff
347=Rethban Ore
350=Look to an Old Friend
351=Find OOX-17/TN!
353=Stormpike's Delivery
355=Speak with Sevren
356=Rear Guard Patrol
357=The Lich's Identity
362=The Haunted Mills
363=Rude Awakening
364=The Mindless Ones
365=Fields of Grief
366=Return the Book
367=A New Plague
368=A New Plague
369=A New Plague
370=At War With The Scarlet Crusade
371=At War With The Scarlet Crusade
372=At War With The Scarlet Crusade
373=The Unsent Letter
374=Proof of Demise
376=The Damned
378=The Fury Runs Deep
379=Slake That Thirst
380=Night Web's Hollow
381=The Scarlet Crusade
382=The Red Messenger
383=Vital Intelligence
389=Bazil Thredd
391=The Stockade Riots
392=The Curious Visitor
393=Shadow of the Past
394=The Head of the Beast
395=Brotherhood's End
396=An Audience with the King
397=You Have Served Us Well
401=Wait for Sirra to Finish
404=A Putrid Task
405=The Prodigal Lich
407=Fields of Grief
408=The Family Crypt
409=Proving Allegiance
411=The Prodigal Lich Returns
413=Shimmer Stout
414=Stout to Kadrell
415=Rejold's New Brew
417=A Pilot's Revenge
419=The Lost Pilot
420=Senir's Observations
421=Prove Your Worth
422=Arugal's Folly
423=Arugal's Folly
424=Arugal's Folly
425=Ivar the Foul
426=The Mills Overrun
427=At War With The Scarlet Crusade
428=Lost Deathstalkers
429=Wild Hearts
430=Return to Quinn
434=The Attack!
435=Escorting Erland
437=The Dead Fields
438=The Decrepit Ferry
439=Rot Hide Clues
440=The Engraved Ring
441=Raleigh and the Undercity
442=Assault on Fenris Isle
443=Rot Hide Ichor
444=Rot Hide Origins
446=Thule Ravenclaw
447=A Recipe For Death
448=Report to Hadrec
449=The Deathstalkers' Report
450=A Recipe For Death
451=A Recipe For Death
453=Finding the Shadowy Figure
454=After the Ambush
455=The Algaz Gauntlet
456=The Balance of Nature
457=The Balance of Nature
460=Resting in Pieces
461=The Hidden Niche
463=The Greenwarden
464=War Banners
465=Nek'rosh's Gambit
466=Search for Incendicite
467=Stonegear's Search
468=Report to Mountaineer Rockgar
471=Apprentice's Duties
472=Fall of Dun Modr
473=Report to Captain Stoutfist
474=Defeat Nek'rosh
475=A Troubling Breeze
476=Gnarlpine Corruption
477=Border Crossings
478=Maps and Runes
479=Ambermill Investigations
480=The Weaver
481=Dalar's Analysis
482=Dalaran's Intentions
483=The Relics of Wakening
484=Young Crocolisk Skins
485=Find OOX-09/HL!
486=Ursal the Mauler
488=Zenn's Bidding
489=Seek Redemption!
491=Wand to Bethor
492=A New Plague
495=The Crown of Will
496=Elixir of Suffering
498=The Rescue
499=Elixir of Suffering
500=Crushridge Bounty
501=Elixir of Pain
502=Elixir of Pain
503=Gol'dir
504=Crushridge Warmongers
506=Blackmoore's Legacy
507=Lord Aliden Perenolde
508=Taretha's Gift
509=Elixir of Agony
510=Foreboding Plans
511=Encrypted Letter
512=Noble Deaths
513=Elixir of Agony
514=Letter to Stormpike
515=Elixir of Agony
517=Elixir of Agony
518=The Crown of Will
519=The Crown of Will
520=The Crown of Will
521=The Crown of Will
522=Assassin's Contract
523=Baron's Demise
524=Elixir of Agony
525=Further Mysteries
527=Battle of Hillsbrad
528=Battle of Hillsbrad
529=Battle of Hillsbrad
530=A Husband's Revenge
532=Battle of Hillsbrad
533=Infiltration
536=Down the Coast
537=Dark Council
538=Southshore
539=Battle of Hillsbrad
540=Preserving Knowledge
541=Battle of Hillsbrad
542=Return to Milton
544=Prison Break In
545=Dalaran Patrols
546=Souvenirs of Death
549=WANTED: Syndicate Personnel
550=Battle of Hillsbrad
551=The Ensorcelled Parchment
552=Helcular's Revenge
553=Helcular's Revenge
554=Stormpike's Deciphering
556=Stone Tokens
557=Bracers of Binding
558=Jaina's Autograph
559=Farren's Proof
560=Farren's Proof
561=Farren's Proof
562=Stormwind Ho!
563=Reassignment
566=WANTED: Baron Vardus
568=The Defense of Grom'gol
569=The Defense of Grom'gol
570=Mok'thardin's Enchantment
571=Mok'thardin's Enchantment
572=Mok'thardin's Enchantment
573=Mok'thardin's Enchantment
574=Special Forces
578=The Stone of the Tides
581=Hunt for Yenniku
582=Headhunting
583=Welcome to the Jungle
584=Bloodscalp Clan Heads
585=Speaking with Nezzliok
586=Speaking with Gan'zulah
588=The Fate of Yenniku
589=The Singing Crystals
590=A Rogue's Deal
591=The Mind's Eye
592=Saving Yenniku
594=Message in a Bottle
595=The Bloodsail Buccaneers
597=The Bloodsail Buccaneers
599=The Bloodsail Buccaneers
600=Venture Company Mining
601=Water Elementals
602=Magical Analysis
603=Ansirem's Key
604=The Bloodsail Buccaneers
605=Singing Blue Shards
608=The Bloodsail Buccaneers
609=Voodoo Dues
610="Pretty Boy" Duncan
611=The Curse of the Tides
613=Cracking Maury's Foot
616=The Haunted Isle
617=Akiris by the Bundle
618=Facing Negolash
621=Zanzil's Secret
623=Akiris by the Bundle
624=Cortello's Riddle
625=Cortello's Riddle
626=Cortello's Riddle
630=Message in a Bottle
631=The Thandol Span
632=The Thandol Span
633=The Thandol Span
634=Plea To The Alliance
637=Sully Balloo's Letter
638=Trollbane
639=Sigil of Strom
640=The Broken Sigil
641=Sigil of Thoradin
643=Sigil of Arathor
644=Sigil of Trollbane
645=Trol'kalar
646=Trol'kalar
648=Rescue OOX-17/TN!
649=Ripple Recovery
650=Ripple Recovery
653=Myzrael's Allies
654=Tanaris Field Sampling
655=Hammerfall
656=Summoning the Princess
657=Hints of a New Plague?
658=Hints of a New Plague?
659=Hints of a New Plague?
660=Hints of a New Plague?
661=Hints of a New Plague?
663=Land Ho!
664=Drowned Sorrows
665=Sunken Treasure
666=Sunken Treasure
667=Death From Below
668=Sunken Treasure
669=Sunken Treasure
670=Sunken Treasure
671=Foul Magics
672=Raising Spirits
673=Foul Magics
674=Raising Spirits
675=Raising Spirits
676=The Hammer May Fall
677=Call to Arms
678=Call to Arms
679=Call to Arms
680=The Real Threat
683=Sara Balloo's Plea
686=A King's Tribute
687=Theldurin the Lost
688=Myzrael's Allies
689=A King's Tribute
690=Malin's Request
691=Worth Its Weight in Gold
692=The Lost Fragments
693=Wand over Fist
694=Trelane's Defenses
695=An Apprentice's Enchantment
696=Attack on the Tower
697=Malin's Request
698=Lack of Surplus
699=Lack of Surplus
700=A King's Tribute
701=Guile of the Raptor
702=Guile of the Raptor
704=Agmond's Fate
705=Pearl Diving
707=Ironband Wants You!
709=Solution to Doom
710=Study of the Elements: Rock
711=Study of the Elements: Rock
712=Study of the Elements: Rock
713=Coolant Heads Prevail
714=Gyro... What?
715=Liquid Stone
717=Tremors of the Earth
718=Mirages
720=A Sign of Hope
721=A Sign of Hope
722=Amulet of Secrets
723=Prospect of Faith
724=Prospect of Faith
725=Passing Word of a Threat
726=Passing Word of a Threat
727=To Ironforge for Yagyin's Digest
728=To the Undercity for Yagyin's Digest
729=The Absent Minded Prospector
730=Trouble in Darkshore?
731=The Absent Minded Prospector
732=Tremors of the Earth
733=Scrounging
734=This Is Going to Be Hard
735=The Star, the Hand and the Heart
736=The Star, the Hand and the Heart
737=Forbidden Knowledge
738=Find Agmond
739=Murdaloc
741=The Absent Minded Prospector
742=The Ashenvale Hunt
747=The Hunt Begins
748=Poison Water
749=The Ravaged Caravan
750=The Hunt Continues
751=The Ravaged Caravan
752=A Humble Task
753=A Humble Task
754=Winterhoof Cleansing
755=Rites of the Earthmother
756=Thunderhorn Totem
757=Rite of Strength
758=Thunderhorn Cleansing
759=Wildmane Totem
760=Wildmane Cleansing
762=An Ambassador of Evil
763=Rites of the Earthmother
767=Rite of Vision
771=Rite of Vision
772=Rite of Vision
773=Rite of Wisdom
775=Journey into Thunder Bluff
776=Rites of the Earthmother
777=This Is Going to Be Hard
778=This Is Going to Be Hard
780=The Battleboars
782=Broken Alliances
783=A Threat Within
784=Vanquish the Betrayers
792=Vile Familiars
793=Broken Alliances
794=Burning Blade Medallion
805=Report to Sen'jin Village
806=Dark Storms
809=Ak'Zeloth
819=Chen's Empty Keg
821=Chen's Empty Keg
823=Report to Orgnil
824=Je'neu of the Earthen Ring
825=From The Wreckage....
827=Skull Rock
828=Margoz
829=Neeru Fireblade
830=The Admiral's Orders
831=The Admiral's Orders
836=Rescue OOX-09/HL!
838=Scholomance
840=Conscript of the Horde
842=Crossroads Conscription
843=Gann's Reclamation
844=Plainstrider Menace
845=The Zhevra
846=Revenge of Gann
847=Guile of the Raptor
848=Fungal Spores
849=Revenge of Gann
850=Kolkar Leaders
851=Verog the Dervish
852=Hezrul Bloodmark
853=Apothecary Zamah
858=Ignition
860=Sergra Darkthorn
861=The Hunter's Way
863=The Escape
864=Return to Apothecary Zinge
865=Raptor Horns
867=Harpy Raiders
869=Raptor Thieves
870=The Forgotten Pools
871=Disrupt the Attacks
872=The Disruption Ends
873=Isha Awak
874=Mahren Skyseer
875=Harpy Lieutenants
876=Serena Bloodfeather
877=The Stagnant Oasis
878=Tribes at War
879=Betrayal from Within
880=Altered Beings
881=Echeyakee
882=Ishamuhale
886=The Barrens Oases
887=Southsea Freebooters
888=Stolen Booty
890=The Missing Shipment
892=The Missing Shipment
893=Weapons of Choice
894=Samophlange
900=Samophlange
901=Samophlange
902=Samophlange
903=Prowlers of the Barrens
905=The Angry Scytheclaws
906=Betrayal from Within
907=Enraged Thunder Lizards
910=Down at the Docks
911=Gateway to the Frontier
913=Cry of the Thunderhawk
914=Leaders of the Fang
916=Webwood Venom
917=Webwood Egg
918=Timberling Seeds
919=Timberling Sprouts
920=Tenaron's Summons
921=Crown of the Earth
922=Rellian Greenspyre
923=Tumors
924=The Demon Seed
925=Cairne's Hoofprint
927=The Moss-twined Heart
928=Crown of the Earth
929=Crown of the Earth
931=The Shimmering Frond
932=Twisted Hatred
933=Crown of the Earth
934=Crown of the Earth
935=Crown of the Earth
936=Assisting Arch Druid Runetotem
937=The Enchanted Glade
939=Flute of Xavaric
940=Teldrassil
941=Planting the Heart
942=The Absent Minded Prospector
943=The Absent Minded Prospector
944=The Master's Glaive
947=Cave Mushrooms
948=Onu
949=The Twilight Camp
950=Return to Onu
951=Mathystra Relics
952=Grove of the Ancients
954=Bashal'Aran
955=Bashal'Aran
956=Bashal'Aran
957=Bashal'Aran
964=Skeletal Fragments
965=The Tower of Althalaxx
966=The Tower of Althalaxx
967=The Tower of Althalaxx
968=The Powers Below
969=Luck Be With You
970=The Tower of Althalaxx
971=Knowledge in the Deeps
973=The Tower of Althalaxx
975=Cache of Mau'ari
976=Supplies to Auberdine
977=Are We There, Yeti?
978=Moontouched Wildkin
979=Find Ranshalla
980=The New Springs
981=The Tower of Althalaxx
983=Buzzbox 827
984=How Big a Threat?
985=How Big a Threat?
986=A Lost Master
990=Trek to Ashenvale
991=Raene's Cleansing
992=Gadgetzan Water Survey
993=A Lost Master
994=Escape Through Force
995=Escape Through Stealth
997=Denalan's Earth
1000=The New Frontier
1001=Buzzbox 411
1002=Buzzbox 323
1003=Buzzbox 525
1007=The Ancient Statuette
1008=The Zoram Strand
1009=Ruuzel
1010=Bathran's Hair
1011=Forsaken Diseases
1012=Insane Druids
1015=The New Frontier
1016=Elemental Bracers
1017=Mage Summoner
1020=Orendil's Cure
1021=Vile Satyr! Dryads in Danger!
1022=The Howling Vale
1023=Raene's Cleansing
1024=Raene's Cleansing
1025=An Aggressive Defense
1026=Raene's Cleansing
1027=Raene's Cleansing
1028=Raene's Cleansing
1029=Raene's Cleansing
1030=Raene's Cleansing
1031=The Branch of Cenarius
1033=Elune's Tear
1034=The Ruins of Stardust
1036=Avast Ye, Scallywag
1037=Velinde Starsong
1038=Velinde's Effects
1039=The Barrens Port
1040=Passage to Booty Bay
1041=The Caravan Road
1042=The Carevin Family
1043=The Scythe of Elune
1044=Answered Questions
1045=Raene's Cleansing
1046=Raene's Cleansing
1052=Down the Scarlet Path
1053=In the Name of the Light
1055=Raene's Cleansing
1057=Reclaiming the Charred Vale
1059=Reclaiming the Charred Vale
1060=Letter to Jin'Zil
1061=The Spirits of Stonetalon
1062=Goblin Invaders
1063=The Elder Crone
1064=Forsaken Aid
1065=Journey to Tarren Mill
1066=Blood of Innocents
1067=Return to Thunder Bluff
1068=Shredding Machines
1070=On Guard in Stonetalon
1071=A Gnome's Respite
1072=An Old Colleague
1073=Ineptitude + Chemicals = Fun
1074=Ineptitude + Chemicals = Fun
1075=A Scroll from Mauren
1076=Devils in Westfall
1081=Reception from Tyrande
1082=Update for Sentinel Thenysil
1085=On Guard in Stonetalon
1086=The Flying Machine Airport
1087=Cenarius' Legacy
1088=Ordanus
1089=The Den
1090=Gerenzo's Orders
1092=Gerenzo's Orders
1093=Super Reaper 6000
1094=Further Instructions
1095=Further Instructions
1096=Gerenzo Wrenchwhistle
1097=Elmore's Task
1100=Lonebrow's Journal
1101=The Crone of the Kraul
1104=Salt Flat Venom
1106=Martek the Exiled
1108=Indurium
1109=Going, Going, Guano!
1110=Rocket Car Parts
1111=Wharfmaster Dizzywig
1112=Parts for Kravel
1113=Hearts of Zeal
1114=Delivery to the Gnomes
1115=The Rumormonger
1116=Dream Dust in the Swamp
1117=Rumors for Kravel
1118=Back to Booty Bay
1119=Zanzil's Mixture and a Fool's Stout
1120=Get the Gnomes Drunk
1121=Get the Goblins Drunk
1122=Report Back to Fizzlebub
1123=Rabine Saturna
1124=Journey to Menethil Harbor!
1125=The Spirits of Southwind
1126=Journey to Theramore!
1130=Melor Sends Word
1131=Steelsnap
1132=Fiora Longears
1133=Journey to Astranaar
1134=Pridewings of Stonetalon
1137=News for Fizzle
1139=The Lost Tablets of Will
1140=The Tower of Althalaxx
1143=The Tower of Althalaxx
1145=The Swarm Grows
1146=The Swarm Grows
1147=The Swarm Grows
1148=Parts of the Swarm
1149=Test of Faith
1150=Test of Endurance
1151=Test of Strength
1152=Test of Lore
1153=A New Ore Sample
1154=Test of Lore
1159=Test of Lore
1160=Test of Lore
1167=The Tower of Althalaxx
1176=Load Lightening
1178=Goblin Sponsorship
1180=Goblin Sponsorship
1181=Goblin Sponsorship
1182=Goblin Sponsorship
1183=Goblin Sponsorship
1184=Parts of the Swarm
1185=Under the Chitin Was...
1186=Razzeric's Tweaking
1188=Safety First
1189=Safety First
1190=Keeping Pace
1194=Rizzle's Schematics
1195=The Sacred Flame
1196=The Sacred Flame
1197=The Sacred Flame
1198=In Search of Thaelrid
1200=Blackfathom Villainy
1201=Theramore Spies
1202=The Theramore Docks
1204=Mudrock Soup and Bugs
1239=The Severed Head
1240=The Troll Witchdoctor
1241=The Missing Diplomat
1242=The Missing Diplomat
1243=The Missing Diplomat
1244=The Missing Diplomat
1245=The Missing Diplomat
1246=The Missing Diplomat
1247=The Missing Diplomat
1248=The Missing Diplomat
1249=The Missing Diplomat
1250=The Missing Diplomat
1258=... and Bugs
1260=Morgan Stern
1261=Marg Speaks
1262=Report to Zor
1264=The Missing Diplomat
1265=The Missing Diplomat
1266=The Missing Diplomat
1267=The Missing Diplomat
1274=The Missing Diplomat
1301=James Hyal
1302=James Hyal
1324=The Missing Diplomat
1338=Stormpike's Order
1339=Mountaineer Stormpike's Task
1358=Sample for Helbrim
1359=Zinge's Delivery
1361=Regthar Deathgate
1362=The Kolkar of Desolace
1363=Mazen's Behest
1364=Mazen's Behest
1367=Magram Alliance
1368=Gelkis Alliance
1369=Broken Tears
1370=Stealing Supplies
1371=Gizmo for Warug
1372=Nothing But The Truth
1373=Ongeku
1374=Khan Jehn
1375=Khan Shaka
1380=Khan Hratha
1381=Khan Hratha
1382=Strange Alliance
1383=Nothing But The Truth
1384=Raid on the Kolkar
1385=Brutal Politics
1386=Assault on the Kolkar
1388=Nothing But The Truth
1391=Nothing But The Truth
1394=Final Passage
1395=Supplies for Nethergarde
1396=Encroaching Wildlife
1398=Driftwood
1418=Neeka Bloodscar
1420=Report to Helgrum
1421=The Lost Caravan
1422=Threat From the Sea
1424=Pool of Tears
1425=Deliver the Shipment
1426=Threat From the Sea
1427=Threat From the Sea
1429=The Atal'ai Exile
1431=Alliance Relations
1432=Alliance Relations
1433=Alliance Relations
1434=Befouled by Satyr
1435=The Burning of Spirits
1436=Alliance Relations
1437=Vahlarriel's Search
1438=Vahlarriel's Search
1439=Search for Tyranis
1440=Return to Vahlarriel
1444=Return to Fel'Zerul
1445=The Temple of Atal'Hakkar
1447=The Missing Diplomat
1448=In Search of The Temple
1449=To The Hinterlands
1450=Gryphon Master Talonaxe
1451=Rhapsody Shindigger
1452=Rhapsody's Kalimdor Kocktail
1453=Reclaimers' Business in Desolace
1454=The Karnitol Shipwreck
1455=The Karnitol Shipwreck
1456=The Karnitol Shipwreck
1457=The Karnitol Shipwreck
1458=Reagents for Reclaimers Inc.
1459=Reagents for Reclaimers Inc.
1465=Vahlarriel's Search
1466=Reagents for Reclaimers Inc.
1467=Reagents for Reclaimers Inc.
1469=Rhapsody's Tale
1471=The Binding
1472=Devourer of Souls
1473=Creature of the Void
1474=The Binding
1475=Into The Temple of Atal'Hakkar
1476=Hearts of the Pure
1477=Vital Supplies
1478=Halgar's Summons
1479=The Bough of the Eternals
1480=The Corrupter
1481=The Corrupter
1482=The Corrupter
1483=Ziz Fizziks
1484=The Corrupter
1485=Vile Familiars
1488=The Corrupter
1489=Hamuul Runetotem
1490=Nara Wildmane
1491=Smart Drinks
1498=Path of Defense
1499=Vile Familiars
1501=Creature of the Void
1502=Thun'grim Firegaze
1503=Forged Steel
1504=The Binding
1505=Veteran Uzzek
1506=Gan'rul's Summons
1507=Devourer of Souls
1508=Blind Cazul
1509=News of Dogran
1510=News of Dogran
1511=Ken'zigla's Draught
1512=Love's Gift
1513=The Binding
1515=Dogran's Captivity
1516=Call of Earth
1517=Call of Earth
1518=Call of Earth
1519=Call of Earth
1520=Call of Earth
1521=Call of Earth
1522=Call of Fire
1524=Call of Fire
1525=Call of Fire
1526=Call of Fire
1527=Call of Fire
1529=Call of Water
1530=Call of Water
1534=Call of Water
1535=Call of Water
1536=Call of Water
1558=The Stonewrought Dam
1559=Flash Bomb Recipe
1579=Gaffer Jacks
1580=Electropellers
1638=A Warrior's Training
1639=Bartleby the Drunk
1640=Beat Bartleby
1642=The Tome of Divinity
1643=The Tome of Divinity
1644=The Tome of Divinity
1646=The Tome of Divinity
1647=The Tome of Divinity
1648=The Tome of Divinity
1649=The Tome of Valor
1650=The Tome of Valor
1651=The Tome of Valor
1652=The Tome of Valor
1653=The Test of Righteousness
1654=The Test of Righteousness
1661=The Tome of Nobility
1665=Bartleby's Mug
1666=Marshal Haggard
1667=Dead-tooth Jack
1678=Vejrek
1679=Muren Stormpike
1680=Tormus Deepforge
1681=Ironband's Compound
1682=Grey Iron weapons
1683=Vorlus Vilehoof
1684=Elanaria
1685=Gakin's Summons
1686=The Shade of Elura
1687=Spooky Lighthouse
1688=Surena Caledon
1689=The Binding
1690=Wastewander Justice
1691=More Wastewander Justice
1692=Smith Mathiel
1693=Weapons of Elunite
1698=Yorus Barleybrew
1699=The Rethban Gauntlet
1700=Grimand Elmore
1701=Fire Hardened Mail
1702=The Shieldsmith
1703=Mathiel
1704=Klockmort Spannerspan
1705=Burning Blood
1706=Grimand's Armor
1708=Iron Coral
1709=Klockmort's Creation
1710=Sunscorched Shells
1711=Mathiel's Armor
1712=Cyclonian
1713=The Summoning
1716=Devourer of Souls
1717=Gakin's Summons
1718=The Islander
1719=The Affray
1738=Heartswood
1739=The Binding
1758=Tome of the Cabal
1778=The Tome of Divinity
1779=The Tome of Divinity
1780=The Tome of Divinity
1781=The Tome of Divinity
1782=Furen's Armor
1783=The Tome of Divinity
1784=The Tome of Divinity
1785=The Tome of Divinity
1786=The Tome of Divinity
1787=The Tome of Divinity
1788=The Tome of Divinity
1791=The Windwatcher
1792=Whirlwind Weapon
1795=The Binding
1796=Components for the Enchanted Gold Bloodrobe
1798=Seeking Strahad
1799=Fragments of the Orb of Orahil
1800=Lordaeron Throne Room
1801=Tome of the Cabal
1802=Tome of the Cabal
1803=Tome of the Cabal
1804=Tome of the Cabal
1805=Tome of the Cabal
1806=The Test of Righteousness
1818=Speak with Dillinger
1819=Ulag the Cleaver
1820=Speak with Coleman
1821=Agamand Heirlooms
1822=Heirloom Weapon
1823=Speak with Ruga
1824=Trial at the Field of Giants
1825=Speak with Thun'grim
1838=Brutal Armor
1839=Ula'elek and the Brutal Gauntlets
1840=Orm Stonehoof and the Brutal Helm
1841=Velora Nitely and the Brutal Legguards
1842=Satyr Hooves
1843=Brutal Gauntlets
1844=Chimaeric Horn
1845=Brutal Helm
1846=Dragonmaw Shinbones
1847=Brutal Legguards
1848=Brutal Hauberk
1858=The Shattered Hand
1859=Therzok
1860=Speak with Jennea
1861=Mirror Lake
1879=Speak with Bink
1880=Mage-tastic Gizmonitor
1881=Speak with Anastasia
1882=The Balnir Farmstead
1883=Speak with Un'thuwa
1884=Ju-Ju Heaps
1885=Mennet Carkad
1886=The Deathstalkers
1898=The Deathstalkers
1899=The Deathstalkers
1918=The Befouled Element
1919=Report to Jennea
1920=Investigate the Blue Recluse
1921=Gathering Materials
1938=Ur's Treatise on Shadow Magic
1939=High Sorcerer Andromath
1940=Pristine Spider Silk
1941=Manaweave Robe
1942=Astral Knot Garment
1943=Speak with Deino
1944=Waters of Xavian
1945=Laughing Sisters
1946=Nether-lace Garment
1947=Journey to the Marsh
1948=Items of Power
1949=Hidden Secrets
1950=Get the Scoop
1951=Rituals of Power
1952=Mage's Wand
1953=Return to the Marsh
1954=The Infernal Orb
1955=The Exorcism
1956=Power in Uldaman
1957=Mana Surges
1959=Report to Anastasia
1960=Investigate the Alchemist Shop
1961=Gathering Materials
1962=Spellfire Robes
1963=The Shattered Hand
1978=The Deathstalkers
1998=Fenwick Thatros
1999=Tools of the Trade
2040=Underground Assault
2041=Speak with Shoni
2078=Gyromast's Revenge
2098=Gyromast's Retrieval
2118=Plagued Lands
2138=Cleansing of the Infected
2139=Tharnariun's Hope
2198=The Shattered Necklace
2199=Lore for a Price
2200=Back to Uldaman
2201=Find the Gems
2202=Uldaman Reagent Run
2204=Restoring the Necklace
2205=Seek out SI: 7
2206=Snatch and Grab
2218=Road to Salvation
2238=Simple Subterfugin'
2239=Onin's Report
2240=The Hidden Chamber
2241=The Apple Falls
2242=Destiny Calls
2258=Badlands Reagent Run
2259=Erion Shadewhisper
2260=Erion's Behest
2278=The Platinum Discs
2279=The Platinum Discs
2280=The Platinum Discs
2281=Redridge Rendezvous
2282=Alther's Mill
2283=Necklace Recovery
2284=Necklace Recovery, Take 2
2298=Kingly Shakedown
2299=To Hulfdan!
2318=Translating the Journal
2338=Translating the Journal
2340=Deliver the Gems
2341=Necklace Recovery, Take 3
2359=Klaven's Tower
2360=Mathias and the Defias
2361=Restoring the Necklace
2378=Find the Shattered Hand
2379=Zando'zan
2380=To Orgrimmar!
2381=Plundering the Plunderers
2382=Wrenix of Ratchet
2398=The Lost Dwarves
2399=The Sprouted Fronds
2438=The Emerald Dreamcatcher
2439=The Platinum Discs
2440=The Platinum Discs
2458=Deep Cover
2459=Ferocitas the Dream Eater
2460=The Shattered Salute
2478=Mission: Possible But Not Probable
2479=Hinott's Assistance
2480=Hinott's Assistance
2498=Return to Denalan
2499=Oakenscowl
2500=Badlands Reagent Run
2501=Badlands Reagent Run II
2518=Tears of the Moon
2519=The Temple of the Moon
2520=Sathrah's Sacrifice
2541=The Sleeping Druid
2561=Druid of the Claw
2605=The Thirsty Goblin
2606=In Good Taste
2607=The Touch of Zanzil
2608=The Touch of Zanzil
2609=The Touch of Zanzil
2621=The Disgraced One
2622=The Missing Orders
2623=The Swamp Talker
2641=Sprinkle's Secret Ingredient
2661=Delivery for Marin
2662=Noggenfogger Elixir
2681=The Stones That Bind Us
2701=Heroes of Old
2702=Heroes of Old
2721=Kirith
2742=Rin'ji is Trapped!
2743=The Cover of Darkness
2744=The Demon Hunter
2745=Infiltrating the Castle
2746=Items of Some Consequence
2751=Barbaric Battlements
2752=On Iron Pauldrons
2753=Trampled Under Foot
2754=Horns of Frenzy
2755=Joys of Omosh
2756=The Old Ways
2757=Booty Bay or Bust!
2758=The Origins of Smithing
2759=In Search of Galvan
2760=The Mithril Order
2761=Smelt on, Smelt off
2762=The Great Silver Deceiver
2763=The Art of the Imbue
2764=Galvan's Finest Pupil
2765=Expert Blacksmith!
2766=Find OOX-22/FE!
2767=Rescue OOX-22/FE!
2769=The Brassbolts Brothers
2770=Gahz'rilla
2771=A Good Head On Your Shoulders
2772=The World At Your Feet
2773=The Mithril Kid
2782=Rin'ji's Secret
2783=Petty Squabbles
2784=Fall From Grace
2801=A Tale of Sorrow
2821=The Mark of Quality
2822=The Mark of Quality
2842=Chief Engineer Scooty
2843=Gnomer-gooooone!
2844=The Giant Guardian
2845=Wandering Shay
2846=Tiara of the Deep
2848=Wild Leather Shoulders
2849=Wild Leather Vest
2850=Wild Leather Helmet
2851=Wild Leather Boots
2852=Wild Leather Leggings
2853=Master of the Wild Leather
2854=Wild Leather Armor
2855=Wild Leather Shoulders
2856=Wild Leather Vest
2857=Wild Leather Helmet
2858=Wild Leather Boots
2859=Wild Leather Leggings
2860=Master of the Wild Leather
2861=Tabetha's Task
2864=Tran'rek
2865=Scarab Shells
2866=The Ruins of Solarsal
2867=Return to Feathermoon Stronghold
2869=Against the Hatecrest
2870=Against Lord Shalzaru
2871=Delivering the Relic
2872=Stoley's Debt
2873=Stoley's Shipment
2874=Deliver to MacKinley
2879=The Stave of Equinex
2922=Save Techbot's Brain!
2923=Tinkmaster Overspark
2926=Gnogaine
2927=The Day After
2930=Data Rescue
2931=Castpipe's Task
2933=Venom Bottles
2934=Undamaged Venom Sac
2935=Consult Master Gadrin
2936=The Spider God
2937=Summoning Shadra
2938=Venom to the Undercity
2939=In Search of Knowledge
2940=Feralas: A History
2941=The Borrower
2942=The Morrow Stone
2943=Return to Troyas
2944=The Super Snapper FX
2945=Grime-Encrusted Ring
2946=Seeing What Happens
2947=Return of the Ring
2948=Gnome Improvement
2949=Return of the Ring
2950=Nogg's Ring Redo
2951=The Sparklematic 5200!
2952=The Sparklematic 5200!
2954=The Stone Watcher
2962=The Only Cure is More Green Glow
2963=Portents of Uldum
2964=A Future Task
2965=Portents of Uldum
2966=Seeing What Happens
2967=Return to Thunder Bluff
2968=A Future Task
2969=Freedom for All Creatures
2970=Doling Justice
2972=Doling Justice
2974=A Grim Discovery
2975=The Ogres of Feralas
2976=A Grim Discovery
2977=Return to Ironforge
2978=The Gordunni Scroll
2979=Dark Ceremony
2980=The Ogres of Feralas
2981=A Threat in Feralas
2988=Witherbark Cages
2989=The Altar of Zul
2990=Thadius Grimshade
2991=Nekrum's Medallion
2992=The Divination
2993=Return to the Hinterlands
2994=Saving Sharpbeak
2996=Seeking Strahad
3001=Seeking Strahad
3002=The Gordunni Orb
3116=Simple Sigil
3117=Etched Sigil
3118=Encrypted Sigil
3119=Hallowed Sigil
3120=Verdant Sigil
3121=A Strange Request
3122=Return to Witch Doctor Uzer'i
3123=Testing the Vessel
3124=Hippogryph Muisek
3128=Natural Materials
3130=Against the Hatecrest
3141=Loramus
3181=The Horn of the Beast
3182=Proof of Deed
3201=At Last!
3221=Speak with Renferrel
3261=Jorn Skyseer
3281=Stolen Silver
3301=Mura Runetotem
3364=Scalding Mornbrew Delivery
3365=Bring Back the Mug
3367=Suntara Stones
3368=Suntara Stones
3369=In Nightmares
3370=In Nightmares
3371=Dwarven Justice
3372=Release Them
3373=The Essence of Eranikus
3374=The Essence of Eranikus
3377=Prayer to Elune
3378=Prayer to Elune
3379=Shadoweaver
3380=The Sunken Temple
3385=The Undermarket
3402=The Undermarket
3441=Divine Retribution
3442=The Flawless Flame
3443=Forging the Shaft
3444=The Stone Circle
3445=The Sunken Temple
3446=Into the Depths
3447=Secret of the Circle
3448=Passing the Burden
3449=Arcane Runes
3450=An Easy Pickup
3451=Signal for Pickup
3452=The Flame's Casing
3453=The Torch of Retribution
3454=The Torch of Retribution
3461=Return to Tymor
3462=Squire Maltrake
3463=Set Them Ablaze!
3481=Trinkets...
3504=Betrayed
3505=Betrayed
3506=Betrayed
3507=Betrayed
3508=Breaking the Ward
3509=The Name of the Beast
3510=The Name of the Beast
3511=The Name of the Beast
3512=In Eranikus' Own Words
3513=The Runed Scroll
3514=Horde Presence
3517=Stealing Knowledge
3518=Delivery to Magatha
3519=A Friend in Need
3520=Screecher Spirits
3521=Iverron's Antidote
3522=Iverron's Antidote
3523=Scourge of the Downs
3524=Washed Ashore
3525=Extinguishing the Idol
3526=Goblin Engineering
3527=The Prophecy of Mosh'aru
3528=The God Hakkar
3541=Delivery to Jes'rimon
3542=Delivery to Andron Gant
3561=Delivery to Archmage Xylem
3562=Magatha's Payment to Jediga
3563=Jes'rimon's Payment to Jediga
3564=Andron's Payment to Jediga
3565=Xylem's Payment to Jediga
3566=Rise, Obsidion!
3568=Seeping Corruption
3569=Seeping Corruption
3570=Seeping Corruption
3601=Kim'jael Indeed!
3602=Azsharite
3621=The Formation of Felbane
3625=Enchanted Azsharite Fel Weaponry
3626=Return to the Blasted Lands
3627=Uniting the Shattered Amulet
3628=You Are Rakh'likh, Demon
3629=Goblin Engineering
3630=Gnome Engineering
3632=Gnome Engineering
3633=Goblin Engineering
3634=Gnome Engineering
3638=The Pledge of Secrecy
3639=Show Your Work
3640=The Pledge of Secrecy
3661=Favored of Elune?
3701=The Smoldering Ruins of Thaurissan
3702=The Smoldering Ruins of Thaurissan
3761=Un'Goro Soil
3762=Assisting Arch Druid Runetotem
3763=Assisting Arch Druid Staghelm
3764=Un'Goro Soil
3781=Morrowgrain Research
3782=Morrowgrain Research
3783=Are We There, Yeti?
3784=Assisting Arch Druid Runetotem
3785=Morrowgrain Research
3786=Morrowgrain Research
3789=Assisting Arch Druid Staghelm
3790=Assisting Arch Druid Staghelm
3791=The Mystery of Morrowgrain
3801=Dark Iron Legacy
3802=Dark Iron Legacy
3821=Dreadmaul Rock
3822=Krom'Grul
3823=Extinguish the Firegut
3824=Gor'tesh the Brute Lord
3825=Ogre Head On A Stick = Party
3841=An Orphan Looking For a Home
3842=A Short Incubation
3843=The Newest Member of the Family
3844=It's a Secret to Everybody
3845=It's a Secret to Everybody
3901=Rattling the Rattlecages
3902=Scavenging Deathknell
3903=Milly Osworth
3904=Milly's Harvest
3905=Grape Manifest
3906=Disharmony of Flame
3907=Disharmony of Fire
3908=It's a Secret to Everybody
3909=The Videre Elixir
3912=Meet at the Grave
3913=A Grave Situation
3914=Linken's Sword
3921=Wenikee Boltbucket
3922=Nugget Slugs
3923=Rilli Greasygob
3924=Samophlange Manual
3941=A Gnome's Assistance
3942=Linken's Memory
3961=Linken's Adventure
3962=It's Dangerous to Go Alone
3981=Commander Gor'shak
3982=What Is Going On?
4001=What Is Going On?
4002=The Eastern Kingdoms
4003=The Royal Rescue
4004=The Princess Saved?
4005=Aquementas
4021=Counterattack!
4023=A Taste of Flame
4024=A Taste of Flame
4061=The Rise of the Machines
4062=The Rise of the Machines
4063=The Rise of the Machines
4082=KILL ON SIGHT: High Ranking Dark Iron Officials
4084=Silver Heart
4121=Precarious Predicament
4122=Grark Lorkrub
4124=The Missing Courier
4125=The Missing Courier
4126=Hurley Blackbreath
4127=Boat Wreckage
4128=Ragnar Thunderbrew
4129=The Knife Revealed
4130=Psychometric Reading
4131=The Woodpaw Gnolls
4133=Vivian Lagrave
4134=Lost Thunderbrew Recipe
4135=The Writhing Deep
4136=Ribbly Screwspigot
4141=Muigin and Larion
4142=A Visit to Gregan
4143=Haze of Evil
4144=Bloodpetal Sprouts
4145=Larion and Muigin
4146=Zapper Fuel
4147=Marvon's Workshop
4148=Bloodpetal Zapper
4181=Goblin Engineering
4182=Dragonkin Menace
4183=The True Masters
4184=The True Masters
4185=The True Masters
4186=The True Masters
4223=The True Masters
4224=The True Masters
4241=Marshal Windsor
4242=Abandoned Hope
4243=Chasing A-Me 01
4244=Chasing A-Me 01
4245=Chasing A-Me 01
4261=Ancient Spirit
4262=Overmaster Pyron
4263=Incendius!
4264=A Crumpled Up Note
4265=Freed from the Hive
4266=A Hero's Welcome
4267=Rise of the Silithid
4282=A Shred of Hope
4293=A Sample of Slime...
4294=... and a Batch of Ooze
4297=Food for Baby
4298=Becoming a Parent
4322=Jail Break!
4324=Yuka Screwspigot
4341=Kharan Mighthammer
4342=Kharan's Tale
4361=The Bearer of Bad News
4362=The Fate of the Kingdom
4363=The Princess's Surprise
4441=Felbound Ancients
4442=Purified!
4449=Caught!
4450=Ledger from Tanaris
4485=The Tome of Nobility
4486=The Tome of Nobility
4493=March of the Silithid
4494=March of the Silithid
4495=A Good Friend
4496=Bungle in the Jungle
4505=Well of Corruption
4506=Corrupted Sabers
4507=Pawn Captures Queen
4508=Calm Before the Storm
4509=Calm Before the Storm
4510=Calm Before the Storm
4511=Calm Before the Storm
4512=A Little Slime Goes a Long Way
4513=A Little Slime Goes a Long Way
4521=Wild Guardians
4542=Message to Freewind Post
4601=The Sparklematic 5200!
4602=The Sparklematic 5200!
4605=The Sparklematic 5200!
4606=The Sparklematic 5200!
4621=Avast Ye, Admiral!
4642=Melding of Influences
4681=Washed Ashore
4721=Wild Guardians
4726=Broodling Essence
4734=Egg Freezing
4735=Egg Collection
4736=In Search of Menara Voidrender
4737=In Search of Menara Voidrender
4738=In Search of Menara Voidrender
4739=In Search of Menara Voidrender
4741=Wild Guardians
4742=Seal of Ascension
4743=Seal of Ascension
4761=Thundris Windweaver
4762=The Cliffspring River
4763=The Blackwood Corrupted
4764=Doomrigger's Clasp
4765=Delivery to Ridgewell
4766=Mayara Brightwing
4768=The Darkstone Tablet
4769=Vivian Lagrave and the Darkstone Tablet
4771=Dawn's Gambit
4781=Components for the Enchanted Gold Bloodrobe
4782=Components for the Enchanted Gold Bloodrobe
4783=Components for the Enchanted Gold Bloodrobe
4784=Components for the Enchanted Gold Bloodrobe
4786=The Completed Robe
4787=The Ancient Egg
4788=The Final Tablets
4808=Felnok Steelspring
4809=Chillwind Horns
4810=Return to Tinkee
4811=The Red Crystal
4812=As Water Cascades
4813=The Fragments Within
4821=Alien Egg
4841=Pacify The Centaur
4842=Strange Sources
4861=Enraged Wildkin
4863=Enraged Wildkin
4864=Enraged Wildkin
4865=Serpent Wild
4882=Guarding Secrets
4883=Guarding Secrets
4901=Guardians of the Altar
4902=Wildkin of Elune
4903=Warlord's Command
4904=Free At Last
4907=Tinkee Steamboil
4941=Eitrigg's Wisdom
4961=Cleansing of the Orb of Orahil
4962=Shard of a Felhound
4963=Shard of an Infernal
4964=The Completed Orb of Dar'Orahil
4965=Knowledge of the Orb of Orahil
4967=Knowledge of the Orb of Orahil
4968=Knowledge of the Orb of Orahil
4969=Knowledge of the Orb of Orahil
4971=A Matter of Time
4972=Counting Out Time
4974=For The Horde!
4975=The Completed Orb of Noh'Orahil
4976=Returning the Cleansed Orb
4981=Operative Bijou
4982=Bijou's Belongings
4983=Bijou's Reconnaissance Report
4984=The Wildlife Suffers Too
4985=The Wildlife Suffers Too
4986=Glyphed Oaken Branch
4987=Glyphed Oaken Branch
5001=Bijou's Belongings
5002=Message to Maxwell
5021=Better Late Than Never
5022=Better Late Than Never
5023=Better Late Than Never
5041=Supplies for the Crossroads
5048=Good Natured Emma
5049=The Jeremiah Blues
5050=Good Luck Charm
5051=Two Halves Become One
5052=Blood Shards of Agamaggan
5054=Ursius of the Shardtooth
5055=Brumeran of the Chillwind
5056=Shy-Rotam
5061=Aquatic Form
5062=Sacred Fire
5064=Grimtotem Spying
5065=The Lost Tablets of Mosh'aru
5081=Maxwell's Mission
5082=Threat of the Winterfall
5084=Falling to Corruption
5085=Mystery Goo
5086=Toxic Horrors
5087=Winterfall Runners
5088=Arikara
5089=General Drakkisath's Command
5092=Clear the Way
5096=Scarlet Diversions
5097=All Along the Watchtowers
5098=All Along the Watchtowers
5102=General Drakkisath's Demise
5103=Hot Fiery Death
5121=High Chief Winterfall
5124=Fiery Plate Gauntlets
5126=Lorax's Tale
5127=The Demon Forge
5152=Auntie Marlene
5153=A Strange Historian
5154=The Annals of Darrowshire
5155=Forces of Jaedenar
5157=Collection of the Corrupt Water
5158=Seeking Spiritual Aid
5159=Cleansed Water Returns to Felwood
5160=The Matron Protectorate
5161=Wrath of the Blue Flight
5162=Wrath of the Blue Flight
5163=Are We There, Yeti?
5164=Catalogue of the Wayward
5165=Dousing the Flames of Protection
5181=Villains of Darrowshire
5202=A Strange Red Key
5203=Rescue From Jaedenar
5204=Retribution of the Light
5210=Brother Carlin
5211=Defenders of Darrowshire
5212=The Flesh Does Not Lie
5213=The Active Agent
5215=The Scourge Cauldrons
5216=Target: Felstone Field
5219=Target: Dalson's Tears
5220=Return to Chillwind Camp
5222=Target: Writhing Haunt
5223=Return to Chillwind Camp
5225=Target: Gahrron's Withering
5226=Return to Chillwind Camp
5228=The Scourge Cauldrons
5229=Target: Felstone Field
5230=Return to the Bulwark
5231=Target: Dalson's Tears
5232=Return to the Bulwark
5233=Target: Writhing Haunt
5234=Return to the Bulwark
5235=Target: Gahrron's Withering
5236=Return to the Bulwark
5238=Mission Accomplished!
5241=Uncle Carlin
5244=The Ruins of Kel'Theril
5245=Troubled Spirits of Kel'Theril
5246=Fragments of the Past
5247=Fragments of the Past
5248=Tormented By the Past
5249=To Winterspring!
5251=The Archivist
5252=Remorseful Highborne
5253=The Crystal of Zin-Malor
5261=Eagan Peltskinner
5262=The Truth Comes Crashing Down
5263=Above and Beyond
5264=Lord Maxwell Tyrosus
5281=The Restless Souls
5282=The Restless Souls
5341=Barov Family Fortune
5342=The Last Barov
5343=Barov Family Fortune
5344=The Last Barov
5381=Hand of Iruxos
5382=Doctor Theolen Krastinov, the Butcher
5384=Kirtonos the Herald
5385=The Remains of Trey Lightforge
5461=The Human, Ras Frostwhisper
5462=The Dying, Ras Frostwhisper
5463=Menethil's Gift
5464=Menethil's Gift
5465=Soulbound Keepsake
5466=The Lich, Ras Frostwhisper
5481=Gordo's Task
5482=Doom Weed
5502=A Warden of the Horde
5505=The Key to Scholomance
5511=The Key to Scholomance
5514=Mold Rhymes With...
5515=Krastinov's Bag of Horrors
5522=Leonid Barthalomew
5526=Shards of the Felvine
5527=A Reliquary of Purity
5531=Betina Bigglezink
5533=Scholomance
5534=Kim'jael's "Missing" Equipment
5537=Skeletal Fragments
5538=Mold Rhymes With...
5542=Demon Dogs
5543=Blood Tinged Skies
5544=Carrion Grubbage
5581=Portals of the Legion
5623=In Favor of the Light
5624=Garments of the Light
5625=Garments of the Light
5626=In Favor of the Light
5627=Stars of Elune
5628=Returning Home
5629=Returning Home
5630=Returning Home
5631=Returning Home
5632=Returning Home
5633=Returning Home
5648=Garments of Spirituality
5649=In Favor of Spirituality
5650=Garments of Darkness
5651=In Favor of Darkness
5722=Searching for the Lost Satchel
5724=Returning the Lost Satchel
5726=Hidden Enemies
5727=Hidden Enemies
5728=Hidden Enemies
5729=Hidden Enemies
5730=Hidden Enemies
5741=Sceptre of Light
5742=Redemption
5781=Of Forgotten Memories
5801=Fire Plume Forged
5802=Fire Plume Forged
5803=Araj's Scarab
5804=Araj's Scarab
5845=Of Lost Honor
5846=Of Love and Family
5848=Of Love and Family
5861=Find Myranda
5862=Scarlet Subterfuge
5901=A Plague Upon Thee
5902=A Plague Upon Thee
5903=A Plague Upon Thee
5904=A Plague Upon Thee
5921=Moonglade
5922=Moonglade
5923=Heeding the Call
5926=Heeding the Call
5929=Great Bear Spirit
5931=Back to Darnassus
5932=Back to Thunder Bluff
5944=In Dreams
5961=The Champion of the Banshee Queen
6001=Body and Heart
6002=Body and Heart
6004=Unfinished Business
6022=To Kill With Purpose
6023=Unfinished Business
6025=Unfinished Business
6026=That's Asking A Lot
6027=Book of the Ancients
6042=Un-Life's Little Annoyances
6061=Taming the Beast
6062=Taming the Beast
6063=Taming the Beast
6064=Taming the Beast
6065=The Hunter's Path
6068=The Hunter's Path
6074=The Hunter's Path
6075=The Hunter's Path
6076=The Hunter's Path
6081=Training the Beast
6082=Taming the Beast
6083=Taming the Beast
6084=Taming the Beast
6085=Taming the Beast
6086=Training the Beast
6087=Taming the Beast
6088=Taming the Beast
6089=Training the Beast
6101=Taming the Beast
6102=Taming the Beast
6103=Training the Beast
6121=Lessons Anew
6122=The Principal Source
6123=Gathering the Cure
6124=Curing the Sick
6125=Power over Poison
6126=Lessons Anew
6127=The Principal Source
6128=Gathering the Cure
6129=Curing the Sick
6130=Power over Poison
6133=The Ranger Lord's Behest
6135=Duskwing, Oh How I Hate Thee...
6136=The Corpulent One
6141=Brother Anton
6144=The Call to Command
6145=The Crimson Courier
6146=Nathanos' Ruse
6147=Return to Nathanos
6148=The Scarlet Oracle, Demetria
6163=Ramstein
6181=A Swift Message
6182=The First and the Last
6183=Honor the Dead
6184=Flint Shadowmore
6185=The Eastern Plagues
6186=The Blightcaller Cometh
6187=Order Must Be Restored
6261=Dungar Longdrink
6281=Continue to Stormwind
6282=Harpies Threaten
6283=Bloodfury Bloodline
6285=Return to Lewis
6301=Cycle of Rebirth
6321=Supplying the Sepulcher
6322=Michael Garrett
6323=Ride to the Undercity
6324=Return to Morris
6341=The Bounty of Teldrassil
6342=Flight to Auberdine
6343=Return to Nessa
6344=Nessa Shadowsong
6361=A Bundle of Hides
6362=Ride to Thunder Bluff
6363=Tal the Wind Rider Master
6364=Return to Jahan
6365=Meats to Orgrimmar
6381=New Life
6382=The Ashenvale Hunt
6383=The Ashenvale Hunt
6384=Ride to Orgrimmar
6385=Doras the Wind Rider Master
6386=Return to the Crossroads.
6387=Honor Students
6388=Gryth Thurden
6389=A Plague Upon Thee
6390=A Plague Upon Thee
6391=Ride to Ironforge
6392=Return to Brock
6395=Marla's Last Wish
6401=When Smokey Sings, I Get Violent
6402=Stormwind Rendezvous
6403=The Great Masquerade
6421=Boulderslide Ravine
6481=Earthen Arise
6501=The Dragon's Eye
6502=Drakefire Amulet
6521=An Unholy Alliance
6522=An Unholy Alliance
6541=Report to Kadrak
6542=Report to Kadrak
6543=The Warsong Reports
6548=Avenge My Village
6562=Trouble in the Deeps
6563=The Essence of Aku'Mai
6564=Allegiance to the Old Gods
6565=Allegiance to the Old Gods
6566=What the Wind Carries
6567=The Champion of the Horde
6568=Mistress of Deception
6569=Oculus Illusions
6570=Emberstrife
6582=The Test of Skulls, Scryer
6583=The Test of Skulls, Somnus
6584=The Test of Skulls, Chronalis
6585=The Test of Skulls, Axtroz
6601=Ascension...
6602=Blood of the Black Dragon Champion
6603=Trouble in Winterspring!
6605=A Strange One
6610=Clamlette Surprise
6612=I Know A Guy...
6621=King of the Foulweald
6622=Triage
6623=Horde Trauma
6624=Triage
6625=Alliance Trauma
6627=Test of Lore
6628=Test of Lore
6629=Kill Grundig Darkcloud
6661=Deeprun Rat Roundup
6662=Me Brother, Nipsy
6681=The Manor, Ravenholdt
6761=The New Frontier
6762=Rabine Saturna
6804=Poisoned Water
6805=Stormers and Rumblers
6821=Eye of the Emberseer
6822=The Molten Core
6823=Agent of Hydraxis
6824=Hands of the Enemy
6844=Umber, Archivist
6845=Uncovering Past Secrets
6963=Stolen Winter Veil Treats
6964=The Reason for the Season
6981=The Glowing Shard
6983=You're a Mean One...
6984=A Smokywood Pastures' Thank You!
7042=Stolen Winter Veil Treats
7043=You're a Mean One...
7044=Legends of Maraudon
7045=A Smokywood Pastures' Thank You!
7046=The Scepter of Celebras
7061=The Feast of Winter Veil
7062=The Reason for the Season
7063=The Feast of Winter Veil
7141=The Battle of Alterac
7142=The Battle for Alterac
7161=Proving Grounds
7162=Proving Grounds
7163=Rise and Be Recognized
7164=Honored Amongst the Clan
7165=Earned Reverence
7166=Legendary Heroes
7167=The Eye of Command
7168=Rise and Be Recognized
7169=Honored Amongst the Guard
7170=Earned Reverence
7171=Legendary Heroes
7172=The Eye of Command
7201=The Last Element
7461=The Madness Within
7486=A Hero's Reward
7488=Lethtendris's Web
7489=Lethtendris's Web
7490=Victory for the Horde
7491=For All To See
7492=Camp Mojache
7494=Feathermoon Stronghold
7495=Victory for the Alliance
7496=Celebrating Good Times
7507=Nostro's Compendium
7508=The Forging of Quel'Serrar
7509=The Forging of Quel'Serrar
7541=Service to the Horde
7562=Mor'zul Bloodbringer
7563=Rage of Blood
7564=Wildeyes
7601=What Niby Commands
7602=Flawless Fel Essence
7603=Kroshius' Infernal Core
7623=Lord Banehollow
7624=Ulathek the Traitor
7625=Xorothian Stardust
7626=Bell of Dethmoora
7627=Wheel of the Black March
7628=Doomsday Candle
7629=Imp Delivery
7630=Arcanite
7631=Dreadsteed of Xoroth
7637=Emphasis on Sacrifice
7639=To Show Due Judgment
7640=Exorcising Terrordale
7641=The Work of Grimand Elmore
7642=Collection of Goods
7643=Ancient Equine Spirit
7644=Blessed Arcanite Barding
7646=The Divination Scryer
7647=Judgment and Redemption
7648=Grimand's Finest Work
7667=Material Assistance
7668=The Darkreaver Menace
7670=Lord Grayson Shadowbreaker
7733=Improved Quality
7734=Improved Quality
7781=The Lord of Blackrock
7782=The Lord of Blackrock
7783=The Lord of Blackrock
7784=The Lord of Blackrock
7785=Examine the Vessel
7786=Thunderaan the Windseeker
7787=Rise, Thunderfury!
7790=River Ends
7841=Message to the Wildhammer
7842=Another Message to the Wildhammer
7843=The Final Message to the Wildhammer
7845=Kidnapped Elder Torntusk!
7846=Recover the Key!
7847=Return to Primal Torntusk
7863=Sentinel Basic Care Package
7864=Sentinel Standard Care Package
7865=Sentinel Advanced Care Package
7866=Outrider Basic Care Package
7867=Outrider Standard Care Package
7868=Outrider Advanced Care Package
7877=The Treasure of the Shen'dralar
8049=The Eye of Zuldazar
8050=The Eye of Zuldazar
8051=The Eye of Zuldazar
8052=The All-Seeing Eye of Zuldazar
8106=Kezan's Taint
8107=Kezan's Taint
8108=Kezan's Taint
8109=Kezan's Unstoppable Taint
8151=The Hunter's Charm
8152=Rapid Escape
8153=Courser Antlers
8181=Confront Yeh'kinya
8182=The Hand of Rastakhan
8231=Wavethrashing
8232=The Green Drake
8233=A Simple Request
8234=Sealed Azure Bag
8235=Encoded Fragments
8236=The Azure Key
8249=Junkboxes Needed
8251=Magic Dust
8252=The Siren's Coral
8253=Destroy Morphaz
8254=Cenarion Aid
8255=Of Coursers We Know
8256=The Ichor of Undeath
8257=Blood of Morphaz
8271=Hero of the Stormpike
8272=Hero of the Frostwolf
8273=Oran's Gratitude
8277=Deadly Desert Venom
8278=Noggle's Last Hope
8279=The Twilight Lexicon
8280=Securing the Supply Lines
8281=Stepping Up Security
8282=Noggle's Lost Satchel
8284=The Twilight Mystery
8285=The Deserter
8286=What Tomorrow Brings
8287=A Terrible Purpose
8288=Only One May Rise
8301=The Path of the Righteous
8303=Anachronos
8304=Dearest Natalia
8305=Long Forgotten Memories
8306=Into The Maw of Madness
8307=Desert Recipe
8309=Glyph Chasing
8310=Breaking the Code
8313=Sharing the Knowledge
8314=Unraveling the Mystery
8315=The Calling
8316=Armaments of War
8317=Kitchen Assistance
8320=Twilight Geolords
8321=Vyral the Vile
8322=Rotten Eggs
8323=True Believers
8331=Aurel Goldleaf
8332=Dukes of the Council
8348=Signet of the Dukes
8349=Bor Wildmane
8376=Armaments of War
8377=Armaments of War
8378=Armaments of War
8379=Armaments of War
8380=Armaments of War
8381=Armaments of War
8382=Armaments of War
8409=Ruined Kegs
8410=Elemental Mastery
8412=Spirit Totem
8413=Da Voodoo
8414=Dispelling Evil
8415=Chillwind Camp
8416=Inert Scourgestones
8417=A Troubled Spirit
8418=Forging the Mightstone
8419=An Imp's Request
8421=The Wrong Stuff
8422=Trolls of a Feather
8423=Warrior Kinship
8424=War on the Shadowsworn
8425=Voodoo Feathers
8446=Shrouded in Nightmare
8447=Waking Legends
8460=Timbermaw Ally
8462=Speak to Nafien
8481=The Root of All Evil
8484=The Brokering of Peace
8485=The Brokering of Peace
8519=A Pawn on the Eternal Board
8552=The Monogrammed Sash
8553=The Captain's Cutlass
8555=The Charge of the Dragonflights
8575=Azuregos's Magical Ledger
8576=Translating the Ledger
8577=Stewvul, Ex-B.F.F.
8578=Scrying Goggles? No Problem!
8584=Never Ask Me About My Business
8585=The Isle of Dread!
8586=Dirge's Kickin' Chimaerok Chops
8587=Return to Narain
8597=Draconic for Dummies
8598=rAnS0m
8606=Decoy!
8620=The Only Prescription
8728=The Good News and The Bad News
8729=The Wrath of Neptulon
8730=Nefarius's Corruption
8733=Eranikus, Tyrant of the Dream
8734=Tyrande and Remulos
8735=The Nightmare's Corruption
8736=The Nightmare Manifests
8741=The Champion Returns
8742=The Might of Kalimdor
8743=Bang a Gong!
8745=Treasure of the Timeless One
8747=The Path of the Protector
8748=The Path of the Protector
8749=The Path of the Protector
8750=The Path of the Protector
8751=The Protector of Kalimdor
8752=The Path of the Conqueror
8753=The Path of the Conqueror
8754=The Path of the Conqueror
8755=The Path of the Conqueror
8756=The Qiraji Conqueror
8758=The Path of the Invoker
8759=The Path of the Invoker
8761=The Grand Invoker
8798=A Yeti of Your Own
8801=C'Thun's Legacy
8802=The Savior of Kalimdor
8867=Lunar Fireworks
8883=Valadar Starsong
8897=Dearest Colara,
8899=Dearest Colara,
8903=Dangerous Love
8904=Dangerous Love
8905=An Earnest Proposition
8906=An Earnest Proposition
8907=An Earnest Proposition
8908=An Earnest Proposition
8909=An Earnest Proposition
8910=An Earnest Proposition
8911=An Earnest Proposition
8912=An Earnest Proposition
8913=An Earnest Proposition
8914=An Earnest Proposition
8915=An Earnest Proposition
8916=An Earnest Proposition
8917=An Earnest Proposition
8918=An Earnest Proposition
8919=An Earnest Proposition
8920=An Earnest Proposition
8921=The Ectoplasmic Distiller
8922=A Supernatural Device
8923=A Supernatural Device
8924=Hunting for Ectoplasm
8925=A Portable Power Source
8926=Just Compensation
8927=Just Compensation
8928=A Shifty Merchant
8929=In Search of Anthion
8930=In Search of Anthion
8945=Dead Man's Plea
8946=Proof of Life
8947=Anthion's Strange Request
8948=Anthion's Old Friend
8949=Falrin's Vendetta
8950=The Instigator's Enchantment
8951=Anthion's Parting Words
8952=Anthion's Parting Words
8953=Anthion's Parting Words
8954=Anthion's Parting Words
8955=Anthion's Parting Words
8956=Anthion's Parting Words
8957=Anthion's Parting Words
8958=Anthion's Parting Words
8960=Bodley's Unfortunate Fate
8961=Three Kings of Flame
8962=Components of Importance
8963=Components of Importance
8965=Components of Importance
8966=The Left Piece of Lord Valthalak's Amulet
8967=The Left Piece of Lord Valthalak's Amulet
8968=The Left Piece of Lord Valthalak's Amulet
8969=The Left Piece of Lord Valthalak's Amulet
8970=I See Alcaz Island In Your Future...
8978=Return to Mokvar
8979=Fenstad's Hunch
8980=Zinge's Assessment
8982=Tracing the Source
8983=Tracing the Source
8984=The Source Revealed
8985=More Components of Importance
8986=More Components of Importance
8987=More Components of Importance
8988=More Components of Importance
8989=The Right Piece of Lord Valthalak's Amulet
8990=The Right Piece of Lord Valthalak's Amulet
8991=The Right Piece of Lord Valthalak's Amulet
8992=The Right Piece of Lord Valthalak's Amulet
8994=Final Preparations
8995=Mea Culpa, Lord Valthalak
8996=Return to Bodley
8997=Back to the Beginning
8998=Back to the Beginning
8999=Saving the Best for Last
9007=Saving the Best for Last
9015=The Challenge
9016=Anthion's Parting Words
9017=Anthion's Parting Words
9018=Anthion's Parting Words
9019=Anthion's Parting Words
9020=Anthion's Parting Words
9021=Anthion's Parting Words
9022=Anthion's Parting Words
9023=Anthion's Parting Words
9024=Aristan's Hunch
9025=Morgan's Discovery
9027=Tracing the Source
9028=The Source Revealed
9029=A Bubbling Cauldron
9032=Bodley's Unfortunate Fate
9033=Echoes of War
9051=Toxic Test
9052=Bloodpetal Poison
9053=A Better Ingredient
9063=Torwa Pathfinder
9121=The Dread Citadel - Naxxramas
9153=Under the Shadow
9154=Light's Hope Chapel
9229=The Fate of Ramaladni
9230=Ramaladni's Icy Grasp
9232=The Only Song I Know...
9236=Icebane Breastplate
9250=Frame of Atiesh
9251=Atiesh, the Befouled Greatstaff
9257=Atiesh, Greatstaff of the Guardian
9269=Atiesh, Greatstaff of the Guardian
9270=Atiesh, Greatstaff of the Guardian
9271=Atiesh, Greatstaff of the Guardian
9362=Warlord Krellian
9364=Fragmented Magic
9415=Report to Marshal Bluewall
9416=Report to General Kirika
9419=Scouring the Desert
9422=Scouring the Desert
65593=Hearts of the Lovers
65597=The Binding
65601=Love Hurts
65602=What Is Love?
65603=The Binding
65604=The Binding
65610=Wish You Were Here
90647=The Staff of the Mountain
90902=Rediscovering the Light
91208=Coming to Terms
91209=Continue Your Training
91282=A Second Home
91285=Murlocs at the Gates
91294=Touring the Grounds
91316=Making Repairs
91317=The Tarnished
91858=Diplomatic Incident
91859=A Curious Pair
91860=A Grim Fate
91861=Into Fenris Keep
91862=Lumina Windsinger
91920=Wild Eyes
91921=Return to Quinn (Again)
92109=My First Alchemy Set
92110=My First Real Potion
92169=Paying Back the Pact
92335=Ashes of the Legion Ascent
92415=Remember That I Love You
92422=The Wrath of Rath'mael
92432=An Alarming Request
92434=Blood in the Streets
92458=Heart of Disruption
92459=Friend of the Kirin Tor
92460=Coming of Age
92461=Harmony in Balance
92462=Infestation Investigation
92463=The Cirrusfly Queen
92464=Elemental Unrest
92465=Agitators
92469=Return to Rorian
92470=Foul Matriarch
92471=Aetheen of the Gales
92472=The Next Step
92473=Aggressive Encroachment
92481=A Student of the Arcane
92482=The Way of the Hunter
92483=At Home in the Shadows
92484=Embracing the Elements
92485=A Student of Nature
92532=The Warrior's Path
92612=Aid from Moonglade
92833=Ve'han's Fall
92914=Strange Pylons
93016=A Brief History Lesson
93125=Going Home
93394=Meeting the Magister
93773=The Pact
93848=Work Well Done
94427=A Lesson in Divinity
94434=A Lesson in Divinity
94435=A Lesson in Divinity
94436=A Lesson in Divinity
94438=A Lesson in Divinity
94440=A Lesson in Divinity
94441=A Lesson in Divinity
94449=Call of Fire
94465=Call of Fire
94466=Call of Fire
94467=Call of Fire
94468=Call of Fire
94494=Call of Water
94495=Call of Water
94497=Call of Water
94499=Call of Water
94500=Call of Water
94501=Call of Water
94502=Call of Water
94503=Call of Water
94505=Call of Water
94885=Field Marshal's Log
94887=Saving Marshal Ryan
94892=Dying Wish
94893=Delivering Closure
94973=Krol'dok Moulding
94974=Key Ingredients
94980=Krol'dok Moulding
94981=Key Ingredients
95006=Stolen Power
95034=The Debt
95036=A Moon-Kissed Blade
95111=An Underrated Talent
95125=Ott's Masterwork
95126=The Moonsilver Blade
95161=Remember That I Love You
95194=Our Man in Theramore
95196=Watch Yer Back
95198=The Return of the King?
95216=The New Plague
95262=The Secret Prison
95263=Somber News
95264=Shaw Needs To Know
95283=The Missing Kor'kron
95284=The Elite of the Elite
95285=Right Place, Wrong Time
95309=No Orc Left Behind
95454=The Honor of the Kor'kron
95483=Thrall Needs to Know
95494=Bruised Pride and Lion Hides
95495=The Hermit Tanner
95507=Vrang's Game
95508=Unwelcome Guests
95621=Trouble in the Valley
95647=Lost in the Thicket Things
95663=Dragonmaw Rumors
95664=Elder Knowledge
95682=Open the Maw
95737=Seeking Caitlin
95772=Songblade Search
95795=Fallen in the Fen
95803=A Token of Good Faith
95809=Heartwoven
95810=Lost Relic Carry
96010=Fragments of the Pylons
96018=Powering the Pylons
96047=Camping 101: First Aid
96131=An Oldstone But An Old Friend
96204=The Windshaper's Wrath
96209=The Ancient, Orokai
96321=The Dying God
96332=A Little Payback
96334=Blood Red Bandanas
96335=The Man in the Iron Chains
96337=More Valuable Than Gold
96369=Bad News for Folkar
96376=State Secrets
96377=State Secrets
96379=State Secrets
96381=A Bit of Wet Work
96390=Nip 'Em in the Bud
96391=Underground Map
96392=Farsen's Watch
96393=Old Ironforge Incursion
96607=The Great Outdoors
96638=The Adventurer
96652=The Adventurer
96656=The Adventurer
96658=Camping 101: Cooking
96895=The Argent Emissary
96896=A Righteous Cause
96897=The Cult of the Damned
96898=Remnants of War
96899=Bandarion Keep
96930=The Capricious Corvid
96931=Heading Up the Mountain
96964=A Clever Creature
96984=Heart of Disruption
97242=Yelmak's Medley
97243=Call of Fire
97244=Call of Fire
97245=Call of Fire
97246=Meal Appeal
97249=Favorite Food
97257=Call of Fire
97275=Whuut's the Rush
97281=A Simmering Storm
97282=Stormy Potential
97287=Shrewd Negotiations
97288=Unending Torment
97289=Unending Torment
97290=Unending Torment
97291=Unending Torment
97292=Unending Torment
97326=Rocks to Rests
97986=Argent Arbiter
97987=Stormwind's High Order
97988=Orgrimmar's Windshapers
98109=Bleeding Edge
98190=A Friend of the Family
98191=A Friend of the Family
98298=Arugal's Folly
98299=Stop the Spread
98310=For Further Study
98313=For Further Study
98389=A Light in the Darkness
98391=The Sisterhood of Elune
98403=Twisted Hatred
98517=Call of Fire
98545=Leonid's Letter
98601=A Difficult Path
98815=Highland Hides
98823=Earthen Echo
98824=Prehistoric Prism
99046=The Lost Runner
99047=Not Dead Yet
99048=A Missing Hand
99049=Threat from Below
99050=The Great Tree Provides
99051=Threat from Below
99052=Threat from Below
99073=Easing Suffering
99134=Discipline
99141=Patience
99142=Tomb Weed
99144=Seeking Refuge
99156=Rear Guard Patrol
99159=Finding Warmth
99160=Rime's Wrath
99161=Rime's Wrath
99162=Treacherous Cold
99257=A Heart of Crystal
]==] }
