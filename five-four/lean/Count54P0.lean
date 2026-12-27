import Count54Defs
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 16384
namespace E54.Count
open E54.Lower54 (E)

theorem tStart : cnt (fun n => E.testBit n) 0 = 0 := rfl
theorem b0 : cntBlock 512 (E >>> 0) 16 = 3895 := by decide +kernel
theorem t0 : cnt (fun n => E.testBit n) 8192 = 3895 := stepCnt' tStart b0 (by decide) (by decide)
theorem b1 : cntBlock 512 (E >>> 8192) 16 = 3128 := by decide +kernel
theorem t1 : cnt (fun n => E.testBit n) 16384 = 7023 := stepCnt' t0 b1 (by decide) (by decide)
theorem b2 : cntBlock 512 (E >>> 16384) 16 = 3070 := by decide +kernel
theorem t2 : cnt (fun n => E.testBit n) 24576 = 10093 := stepCnt' t1 b2 (by decide) (by decide)
theorem b3 : cntBlock 512 (E >>> 24576) 16 = 2875 := by decide +kernel
theorem t3 : cnt (fun n => E.testBit n) 32768 = 12968 := stepCnt' t2 b3 (by decide) (by decide)
theorem b4 : cntBlock 512 (E >>> 32768) 16 = 2460 := by decide +kernel
theorem t4 : cnt (fun n => E.testBit n) 40960 = 15428 := stepCnt' t3 b4 (by decide) (by decide)
theorem b5 : cntBlock 512 (E >>> 40960) 16 = 2206 := by decide +kernel
theorem t5 : cnt (fun n => E.testBit n) 49152 = 17634 := stepCnt' t4 b5 (by decide) (by decide)
theorem b6 : cntBlock 512 (E >>> 49152) 16 = 2230 := by decide +kernel
theorem t6 : cnt (fun n => E.testBit n) 57344 = 19864 := stepCnt' t5 b6 (by decide) (by decide)
theorem b7 : cntBlock 512 (E >>> 57344) 16 = 2260 := by decide +kernel
theorem t7 : cnt (fun n => E.testBit n) 65536 = 22124 := stepCnt' t6 b7 (by decide) (by decide)
theorem b8 : cntBlock 512 (E >>> 65536) 16 = 1922 := by decide +kernel
theorem t8 : cnt (fun n => E.testBit n) 73728 = 24046 := stepCnt' t7 b8 (by decide) (by decide)
theorem b9 : cntBlock 512 (E >>> 73728) 16 = 1976 := by decide +kernel
theorem t9 : cnt (fun n => E.testBit n) 81920 = 26022 := stepCnt' t8 b9 (by decide) (by decide)
theorem b10 : cntBlock 512 (E >>> 81920) 16 = 1697 := by decide +kernel
theorem t10 : cnt (fun n => E.testBit n) 90112 = 27719 := stepCnt' t9 b10 (by decide) (by decide)
theorem b11 : cntBlock 512 (E >>> 90112) 16 = 1733 := by decide +kernel
theorem t11 : cnt (fun n => E.testBit n) 98304 = 29452 := stepCnt' t10 b11 (by decide) (by decide)
theorem b12 : cntBlock 512 (E >>> 98304) 16 = 1368 := by decide +kernel
theorem t12 : cnt (fun n => E.testBit n) 106496 = 30820 := stepCnt' t11 b12 (by decide) (by decide)
theorem b13 : cntBlock 512 (E >>> 106496) 16 = 1435 := by decide +kernel
theorem t13 : cnt (fun n => E.testBit n) 114688 = 32255 := stepCnt' t12 b13 (by decide) (by decide)
theorem b14 : cntBlock 512 (E >>> 114688) 16 = 1104 := by decide +kernel
theorem t14 : cnt (fun n => E.testBit n) 122880 = 33359 := stepCnt' t13 b14 (by decide) (by decide)
theorem b15 : cntBlock 512 (E >>> 122880) 16 = 1260 := by decide +kernel
theorem t15 : cnt (fun n => E.testBit n) 131072 = 34619 := stepCnt' t14 b15 (by decide) (by decide)
theorem b16 : cntBlock 512 (E >>> 131072) 16 = 891 := by decide +kernel
theorem t16 : cnt (fun n => E.testBit n) 139264 = 35510 := stepCnt' t15 b16 (by decide) (by decide)
theorem b17 : cntBlock 512 (E >>> 139264) 16 = 1117 := by decide +kernel
theorem t17 : cnt (fun n => E.testBit n) 147456 = 36627 := stepCnt' t16 b17 (by decide) (by decide)
theorem b18 : cntBlock 512 (E >>> 147456) 16 = 982 := by decide +kernel
theorem t18 : cnt (fun n => E.testBit n) 155648 = 37609 := stepCnt' t17 b18 (by decide) (by decide)
theorem b19 : cntBlock 512 (E >>> 155648) 16 = 1082 := by decide +kernel
theorem t19 : cnt (fun n => E.testBit n) 163840 = 38691 := stepCnt' t18 b19 (by decide) (by decide)
theorem b20 : cntBlock 512 (E >>> 163840) 16 = 1021 := by decide +kernel
theorem t20 : cnt (fun n => E.testBit n) 172032 = 39712 := stepCnt' t19 b20 (by decide) (by decide)
theorem b21 : cntBlock 512 (E >>> 172032) 16 = 1036 := by decide +kernel
theorem t21 : cnt (fun n => E.testBit n) 180224 = 40748 := stepCnt' t20 b21 (by decide) (by decide)
theorem b22 : cntBlock 512 (E >>> 180224) 16 = 1056 := by decide +kernel
theorem t22 : cnt (fun n => E.testBit n) 188416 = 41804 := stepCnt' t21 b22 (by decide) (by decide)
theorem b23 : cntBlock 512 (E >>> 188416) 16 = 1130 := by decide +kernel
theorem t23 : cnt (fun n => E.testBit n) 196608 = 42934 := stepCnt' t22 b23 (by decide) (by decide)
theorem b24 : cntBlock 512 (E >>> 196608) 16 = 914 := by decide +kernel
theorem t24 : cnt (fun n => E.testBit n) 204800 = 43848 := stepCnt' t23 b24 (by decide) (by decide)
theorem b25 : cntBlock 512 (E >>> 204800) 16 = 1025 := by decide +kernel
theorem t25 : cnt (fun n => E.testBit n) 212992 = 44873 := stepCnt' t24 b25 (by decide) (by decide)
theorem b26 : cntBlock 512 (E >>> 212992) 16 = 776 := by decide +kernel
theorem t26 : cnt (fun n => E.testBit n) 221184 = 45649 := stepCnt' t25 b26 (by decide) (by decide)
theorem b27 : cntBlock 512 (E >>> 221184) 16 = 846 := by decide +kernel
theorem t27 : cnt (fun n => E.testBit n) 229376 = 46495 := stepCnt' t26 b27 (by decide) (by decide)
theorem b28 : cntBlock 512 (E >>> 229376) 16 = 701 := by decide +kernel
theorem t28 : cnt (fun n => E.testBit n) 237568 = 47196 := stepCnt' t27 b28 (by decide) (by decide)
theorem b29 : cntBlock 512 (E >>> 237568) 16 = 738 := by decide +kernel
theorem t29 : cnt (fun n => E.testBit n) 245760 = 47934 := stepCnt' t28 b29 (by decide) (by decide)
theorem b30 : cntBlock 512 (E >>> 245760) 16 = 643 := by decide +kernel
theorem t30 : cnt (fun n => E.testBit n) 253952 = 48577 := stepCnt' t29 b30 (by decide) (by decide)
theorem b31 : cntBlock 512 (E >>> 253952) 16 = 480 := by decide +kernel
theorem t31 : cnt (fun n => E.testBit n) 262144 = 49057 := stepCnt' t30 b31 (by decide) (by decide)
theorem b32 : cntBlock 512 (E >>> 262144) 16 = 477 := by decide +kernel
theorem t32 : cnt (fun n => E.testBit n) 270336 = 49534 := stepCnt' t31 b32 (by decide) (by decide)
theorem b33 : cntBlock 512 (E >>> 270336) 16 = 508 := by decide +kernel
theorem t33 : cnt (fun n => E.testBit n) 278528 = 50042 := stepCnt' t32 b33 (by decide) (by decide)
theorem b34 : cntBlock 512 (E >>> 278528) 16 = 608 := by decide +kernel
theorem t34 : cnt (fun n => E.testBit n) 286720 = 50650 := stepCnt' t33 b34 (by decide) (by decide)
theorem b35 : cntBlock 512 (E >>> 286720) 16 = 457 := by decide +kernel
theorem t35 : cnt (fun n => E.testBit n) 294912 = 51107 := stepCnt' t34 b35 (by decide) (by decide)
theorem b36 : cntBlock 512 (E >>> 294912) 16 = 333 := by decide +kernel
theorem t36 : cnt (fun n => E.testBit n) 303104 = 51440 := stepCnt' t35 b36 (by decide) (by decide)
theorem b37 : cntBlock 512 (E >>> 303104) 16 = 464 := by decide +kernel
theorem t37 : cnt (fun n => E.testBit n) 311296 = 51904 := stepCnt' t36 b37 (by decide) (by decide)
theorem b38 : cntBlock 512 (E >>> 311296) 16 = 602 := by decide +kernel
theorem t38 : cnt (fun n => E.testBit n) 319488 = 52506 := stepCnt' t37 b38 (by decide) (by decide)
theorem b39 : cntBlock 512 (E >>> 319488) 16 = 595 := by decide +kernel
theorem t39 : cnt (fun n => E.testBit n) 327680 = 53101 := stepCnt' t38 b39 (by decide) (by decide)
theorem b40 : cntBlock 512 (E >>> 327680) 16 = 347 := by decide +kernel
theorem t40 : cnt (fun n => E.testBit n) 335872 = 53448 := stepCnt' t39 b40 (by decide) (by decide)
theorem b41 : cntBlock 512 (E >>> 335872) 16 = 429 := by decide +kernel
theorem t41 : cnt (fun n => E.testBit n) 344064 = 53877 := stepCnt' t40 b41 (by decide) (by decide)
theorem b42 : cntBlock 512 (E >>> 344064) 16 = 475 := by decide +kernel
theorem t42 : cnt (fun n => E.testBit n) 352256 = 54352 := stepCnt' t41 b42 (by decide) (by decide)
theorem b43 : cntBlock 512 (E >>> 352256) 16 = 410 := by decide +kernel
theorem t43 : cnt (fun n => E.testBit n) 360448 = 54762 := stepCnt' t42 b43 (by decide) (by decide)
theorem b44 : cntBlock 512 (E >>> 360448) 16 = 319 := by decide +kernel
theorem t44 : cnt (fun n => E.testBit n) 368640 = 55081 := stepCnt' t43 b44 (by decide) (by decide)
theorem b45 : cntBlock 512 (E >>> 368640) 16 = 548 := by decide +kernel
theorem t45 : cnt (fun n => E.testBit n) 376832 = 55629 := stepCnt' t44 b45 (by decide) (by decide)
theorem b46 : cntBlock 512 (E >>> 376832) 16 = 605 := by decide +kernel
theorem t46 : cnt (fun n => E.testBit n) 385024 = 56234 := stepCnt' t45 b46 (by decide) (by decide)
theorem b47 : cntBlock 512 (E >>> 385024) 16 = 463 := by decide +kernel
theorem t47 : cnt (fun n => E.testBit n) 393216 = 56697 := stepCnt' t46 b47 (by decide) (by decide)
theorem b48 : cntBlock 512 (E >>> 393216) 16 = 371 := by decide +kernel
theorem t48 : cnt (fun n => E.testBit n) 401408 = 57068 := stepCnt' t47 b48 (by decide) (by decide)
theorem b49 : cntBlock 512 (E >>> 401408) 16 = 349 := by decide +kernel
theorem t49 : cnt (fun n => E.testBit n) 409600 = 57417 := stepCnt' t48 b49 (by decide) (by decide)
theorem b50 : cntBlock 512 (E >>> 409600) 16 = 351 := by decide +kernel
theorem t50 : cnt (fun n => E.testBit n) 417792 = 57768 := stepCnt' t49 b50 (by decide) (by decide)
theorem b51 : cntBlock 512 (E >>> 417792) 16 = 351 := by decide +kernel
theorem t51 : cnt (fun n => E.testBit n) 425984 = 58119 := stepCnt' t50 b51 (by decide) (by decide)
theorem b52 : cntBlock 512 (E >>> 425984) 16 = 333 := by decide +kernel
theorem t52 : cnt (fun n => E.testBit n) 434176 = 58452 := stepCnt' t51 b52 (by decide) (by decide)
theorem b53 : cntBlock 512 (E >>> 434176) 16 = 289 := by decide +kernel
theorem t53 : cnt (fun n => E.testBit n) 442368 = 58741 := stepCnt' t52 b53 (by decide) (by decide)
theorem b54 : cntBlock 512 (E >>> 442368) 16 = 315 := by decide +kernel
theorem t54 : cnt (fun n => E.testBit n) 450560 = 59056 := stepCnt' t53 b54 (by decide) (by decide)
theorem b55 : cntBlock 512 (E >>> 450560) 16 = 202 := by decide +kernel
theorem t55 : cnt (fun n => E.testBit n) 458752 = 59258 := stepCnt' t54 b55 (by decide) (by decide)
theorem b56 : cntBlock 512 (E >>> 458752) 16 = 218 := by decide +kernel
theorem t56 : cnt (fun n => E.testBit n) 466944 = 59476 := stepCnt' t55 b56 (by decide) (by decide)
theorem b57 : cntBlock 512 (E >>> 466944) 16 = 327 := by decide +kernel
theorem t57 : cnt (fun n => E.testBit n) 475136 = 59803 := stepCnt' t56 b57 (by decide) (by decide)
theorem b58 : cntBlock 512 (E >>> 475136) 16 = 285 := by decide +kernel
theorem t58 : cnt (fun n => E.testBit n) 483328 = 60088 := stepCnt' t57 b58 (by decide) (by decide)
theorem b59 : cntBlock 512 (E >>> 483328) 16 = 244 := by decide +kernel
theorem t59 : cnt (fun n => E.testBit n) 491520 = 60332 := stepCnt' t58 b59 (by decide) (by decide)
theorem b60 : cntBlock 512 (E >>> 491520) 16 = 172 := by decide +kernel
theorem t60 : cnt (fun n => E.testBit n) 499712 = 60504 := stepCnt' t59 b60 (by decide) (by decide)
theorem b61 : cntBlock 512 (E >>> 499712) 16 = 134 := by decide +kernel
theorem t61 : cnt (fun n => E.testBit n) 507904 = 60638 := stepCnt' t60 b61 (by decide) (by decide)
theorem b62 : cntBlock 512 (E >>> 507904) 16 = 125 := by decide +kernel
theorem t62 : cnt (fun n => E.testBit n) 516096 = 60763 := stepCnt' t61 b62 (by decide) (by decide)
theorem b63 : cntBlock 512 (E >>> 516096) 16 = 170 := by decide +kernel
theorem t63 : cnt (fun n => E.testBit n) 524288 = 60933 := stepCnt' t62 b63 (by decide) (by decide)
theorem b64 : cntBlock 512 (E >>> 524288) 16 = 242 := by decide +kernel
theorem t64 : cnt (fun n => E.testBit n) 532480 = 61175 := stepCnt' t63 b64 (by decide) (by decide)
theorem b65 : cntBlock 512 (E >>> 532480) 16 = 196 := by decide +kernel
theorem t65 : cnt (fun n => E.testBit n) 540672 = 61371 := stepCnt' t64 b65 (by decide) (by decide)
theorem b66 : cntBlock 512 (E >>> 540672) 16 = 151 := by decide +kernel
theorem t66 : cnt (fun n => E.testBit n) 548864 = 61522 := stepCnt' t65 b66 (by decide) (by decide)
theorem b67 : cntBlock 512 (E >>> 548864) 16 = 147 := by decide +kernel
theorem t67 : cnt (fun n => E.testBit n) 557056 = 61669 := stepCnt' t66 b67 (by decide) (by decide)
theorem b68 : cntBlock 512 (E >>> 557056) 16 = 117 := by decide +kernel
theorem t68 : cnt (fun n => E.testBit n) 565248 = 61786 := stepCnt' t67 b68 (by decide) (by decide)
theorem b69 : cntBlock 512 (E >>> 565248) 16 = 126 := by decide +kernel
theorem t69 : cnt (fun n => E.testBit n) 573440 = 61912 := stepCnt' t68 b69 (by decide) (by decide)
theorem b70 : cntBlock 512 (E >>> 573440) 16 = 138 := by decide +kernel
theorem t70 : cnt (fun n => E.testBit n) 581632 = 62050 := stepCnt' t69 b70 (by decide) (by decide)
theorem b71 : cntBlock 512 (E >>> 581632) 16 = 144 := by decide +kernel
theorem t71 : cnt (fun n => E.testBit n) 589824 = 62194 := stepCnt' t70 b71 (by decide) (by decide)
theorem b72 : cntBlock 512 (E >>> 589824) 16 = 126 := by decide +kernel
theorem t72 : cnt (fun n => E.testBit n) 598016 = 62320 := stepCnt' t71 b72 (by decide) (by decide)
theorem b73 : cntBlock 512 (E >>> 598016) 16 = 118 := by decide +kernel
theorem t73 : cnt (fun n => E.testBit n) 606208 = 62438 := stepCnt' t72 b73 (by decide) (by decide)
theorem b74 : cntBlock 512 (E >>> 606208) 16 = 146 := by decide +kernel
theorem t74 : cnt (fun n => E.testBit n) 614400 = 62584 := stepCnt' t73 b74 (by decide) (by decide)
theorem b75 : cntBlock 512 (E >>> 614400) 16 = 173 := by decide +kernel
theorem t75 : cnt (fun n => E.testBit n) 622592 = 62757 := stepCnt' t74 b75 (by decide) (by decide)
theorem b76 : cntBlock 512 (E >>> 622592) 16 = 168 := by decide +kernel
theorem t76 : cnt (fun n => E.testBit n) 630784 = 62925 := stepCnt' t75 b76 (by decide) (by decide)
theorem b77 : cntBlock 512 (E >>> 630784) 16 = 174 := by decide +kernel
theorem t77 : cnt (fun n => E.testBit n) 638976 = 63099 := stepCnt' t76 b77 (by decide) (by decide)
theorem b78 : cntBlock 512 (E >>> 638976) 16 = 170 := by decide +kernel
theorem t78 : cnt (fun n => E.testBit n) 647168 = 63269 := stepCnt' t77 b78 (by decide) (by decide)
theorem b79 : cntBlock 512 (E >>> 647168) 16 = 113 := by decide +kernel
theorem t79 : cnt (fun n => E.testBit n) 655360 = 63382 := stepCnt' t78 b79 (by decide) (by decide)
theorem b80 : cntBlock 512 (E >>> 655360) 16 = 60 := by decide +kernel
theorem t80 : cnt (fun n => E.testBit n) 663552 = 63442 := stepCnt' t79 b80 (by decide) (by decide)
theorem b81 : cntBlock 512 (E >>> 663552) 16 = 80 := by decide +kernel
theorem t81 : cnt (fun n => E.testBit n) 671744 = 63522 := stepCnt' t80 b81 (by decide) (by decide)
theorem b82 : cntBlock 512 (E >>> 671744) 16 = 116 := by decide +kernel
theorem t82 : cnt (fun n => E.testBit n) 679936 = 63638 := stepCnt' t81 b82 (by decide) (by decide)
theorem b83 : cntBlock 512 (E >>> 679936) 16 = 143 := by decide +kernel
theorem t83 : cnt (fun n => E.testBit n) 688128 = 63781 := stepCnt' t82 b83 (by decide) (by decide)
theorem b84 : cntBlock 512 (E >>> 688128) 16 = 149 := by decide +kernel
theorem t84 : cnt (fun n => E.testBit n) 696320 = 63930 := stepCnt' t83 b84 (by decide) (by decide)
theorem b85 : cntBlock 512 (E >>> 696320) 16 = 157 := by decide +kernel
theorem t85 : cnt (fun n => E.testBit n) 704512 = 64087 := stepCnt' t84 b85 (by decide) (by decide)
theorem b86 : cntBlock 512 (E >>> 704512) 16 = 128 := by decide +kernel
theorem t86 : cnt (fun n => E.testBit n) 712704 = 64215 := stepCnt' t85 b86 (by decide) (by decide)
theorem b87 : cntBlock 512 (E >>> 712704) 16 = 117 := by decide +kernel
theorem t87 : cnt (fun n => E.testBit n) 720896 = 64332 := stepCnt' t86 b87 (by decide) (by decide)
theorem b88 : cntBlock 512 (E >>> 720896) 16 = 127 := by decide +kernel
theorem t88 : cnt (fun n => E.testBit n) 729088 = 64459 := stepCnt' t87 b88 (by decide) (by decide)
theorem b89 : cntBlock 512 (E >>> 729088) 16 = 116 := by decide +kernel
theorem t89 : cnt (fun n => E.testBit n) 737280 = 64575 := stepCnt' t88 b89 (by decide) (by decide)
theorem b90 : cntBlock 512 (E >>> 737280) 16 = 198 := by decide +kernel
theorem t90 : cnt (fun n => E.testBit n) 745472 = 64773 := stepCnt' t89 b90 (by decide) (by decide)
theorem b91 : cntBlock 512 (E >>> 745472) 16 = 217 := by decide +kernel
theorem t91 : cnt (fun n => E.testBit n) 753664 = 64990 := stepCnt' t90 b91 (by decide) (by decide)
theorem b92 : cntBlock 512 (E >>> 753664) 16 = 154 := by decide +kernel
theorem t92 : cnt (fun n => E.testBit n) 761856 = 65144 := stepCnt' t91 b92 (by decide) (by decide)
theorem b93 : cntBlock 512 (E >>> 761856) 16 = 122 := by decide +kernel
theorem t93 : cnt (fun n => E.testBit n) 770048 = 65266 := stepCnt' t92 b93 (by decide) (by decide)
theorem b94 : cntBlock 512 (E >>> 770048) 16 = 120 := by decide +kernel
theorem t94 : cnt (fun n => E.testBit n) 778240 = 65386 := stepCnt' t93 b94 (by decide) (by decide)
theorem b95 : cntBlock 512 (E >>> 778240) 16 = 102 := by decide +kernel
theorem t95 : cnt (fun n => E.testBit n) 786432 = 65488 := stepCnt' t94 b95 (by decide) (by decide)
theorem b96 : cntBlock 512 (E >>> 786432) 16 = 93 := by decide +kernel
theorem t96 : cnt (fun n => E.testBit n) 794624 = 65581 := stepCnt' t95 b96 (by decide) (by decide)
theorem b97 : cntBlock 512 (E >>> 794624) 16 = 86 := by decide +kernel
theorem t97 : cnt (fun n => E.testBit n) 802816 = 65667 := stepCnt' t96 b97 (by decide) (by decide)
theorem b98 : cntBlock 512 (E >>> 802816) 16 = 79 := by decide +kernel
theorem t98 : cnt (fun n => E.testBit n) 811008 = 65746 := stepCnt' t97 b98 (by decide) (by decide)
theorem b99 : cntBlock 512 (E >>> 811008) 16 = 113 := by decide +kernel
theorem t99 : cnt (fun n => E.testBit n) 819200 = 65859 := stepCnt' t98 b99 (by decide) (by decide)
theorem b100 : cntBlock 512 (E >>> 819200) 16 = 143 := by decide +kernel
theorem t100 : cnt (fun n => E.testBit n) 827392 = 66002 := stepCnt' t99 b100 (by decide) (by decide)
theorem b101 : cntBlock 512 (E >>> 827392) 16 = 210 := by decide +kernel
theorem t101 : cnt (fun n => E.testBit n) 835584 = 66212 := stepCnt' t100 b101 (by decide) (by decide)
theorem b102 : cntBlock 512 (E >>> 835584) 16 = 171 := by decide +kernel
theorem t102 : cnt (fun n => E.testBit n) 843776 = 66383 := stepCnt' t101 b102 (by decide) (by decide)
theorem b103 : cntBlock 512 (E >>> 843776) 16 = 134 := by decide +kernel
theorem t103 : cnt (fun n => E.testBit n) 851968 = 66517 := stepCnt' t102 b103 (by decide) (by decide)
theorem b104 : cntBlock 512 (E >>> 851968) 16 = 128 := by decide +kernel
theorem t104 : cnt (fun n => E.testBit n) 860160 = 66645 := stepCnt' t103 b104 (by decide) (by decide)
theorem b105 : cntBlock 512 (E >>> 860160) 16 = 149 := by decide +kernel
theorem t105 : cnt (fun n => E.testBit n) 868352 = 66794 := stepCnt' t104 b105 (by decide) (by decide)
theorem b106 : cntBlock 512 (E >>> 868352) 16 = 161 := by decide +kernel
theorem t106 : cnt (fun n => E.testBit n) 876544 = 66955 := stepCnt' t105 b106 (by decide) (by decide)
theorem b107 : cntBlock 512 (E >>> 876544) 16 = 127 := by decide +kernel
theorem t107 : cnt (fun n => E.testBit n) 884736 = 67082 := stepCnt' t106 b107 (by decide) (by decide)
theorem b108 : cntBlock 512 (E >>> 884736) 16 = 91 := by decide +kernel
theorem t108 : cnt (fun n => E.testBit n) 892928 = 67173 := stepCnt' t107 b108 (by decide) (by decide)
theorem b109 : cntBlock 512 (E >>> 892928) 16 = 83 := by decide +kernel
theorem t109 : cnt (fun n => E.testBit n) 901120 = 67256 := stepCnt' t108 b109 (by decide) (by decide)
theorem b110 : cntBlock 512 (E >>> 901120) 16 = 83 := by decide +kernel
theorem t110 : cnt (fun n => E.testBit n) 909312 = 67339 := stepCnt' t109 b110 (by decide) (by decide)
theorem b111 : cntBlock 512 (E >>> 909312) 16 = 87 := by decide +kernel
theorem t111 : cnt (fun n => E.testBit n) 917504 = 67426 := stepCnt' t110 b111 (by decide) (by decide)
theorem b112 : cntBlock 512 (E >>> 917504) 16 = 136 := by decide +kernel
theorem t112 : cnt (fun n => E.testBit n) 925696 = 67562 := stepCnt' t111 b112 (by decide) (by decide)
theorem b113 : cntBlock 512 (E >>> 925696) 16 = 135 := by decide +kernel
theorem t113 : cnt (fun n => E.testBit n) 933888 = 67697 := stepCnt' t112 b113 (by decide) (by decide)
theorem b114 : cntBlock 512 (E >>> 933888) 16 = 140 := by decide +kernel
theorem t114 : cnt (fun n => E.testBit n) 942080 = 67837 := stepCnt' t113 b114 (by decide) (by decide)
theorem b115 : cntBlock 512 (E >>> 942080) 16 = 142 := by decide +kernel
theorem t115 : cnt (fun n => E.testBit n) 950272 = 67979 := stepCnt' t114 b115 (by decide) (by decide)
theorem b116 : cntBlock 512 (E >>> 950272) 16 = 175 := by decide +kernel
theorem t116 : cnt (fun n => E.testBit n) 958464 = 68154 := stepCnt' t115 b116 (by decide) (by decide)
theorem b117 : cntBlock 512 (E >>> 958464) 16 = 158 := by decide +kernel
theorem t117 : cnt (fun n => E.testBit n) 966656 = 68312 := stepCnt' t116 b117 (by decide) (by decide)
theorem b118 : cntBlock 512 (E >>> 966656) 16 = 154 := by decide +kernel
theorem t118 : cnt (fun n => E.testBit n) 974848 = 68466 := stepCnt' t117 b118 (by decide) (by decide)
theorem b119 : cntBlock 512 (E >>> 974848) 16 = 126 := by decide +kernel
theorem t119 : cnt (fun n => E.testBit n) 983040 = 68592 := stepCnt' t118 b119 (by decide) (by decide)
theorem b120 : cntBlock 512 (E >>> 983040) 16 = 75 := by decide +kernel
theorem t120 : cnt (fun n => E.testBit n) 991232 = 68667 := stepCnt' t119 b120 (by decide) (by decide)
theorem b121 : cntBlock 512 (E >>> 991232) 16 = 60 := by decide +kernel
theorem t121 : cnt (fun n => E.testBit n) 999424 = 68727 := stepCnt' t120 b121 (by decide) (by decide)
theorem b122 : cntBlock 512 (E >>> 999424) 16 = 62 := by decide +kernel
theorem t122 : cnt (fun n => E.testBit n) 1007616 = 68789 := stepCnt' t121 b122 (by decide) (by decide)
theorem b123 : cntBlock 512 (E >>> 1007616) 16 = 85 := by decide +kernel
theorem t123 : cnt (fun n => E.testBit n) 1015808 = 68874 := stepCnt' t122 b123 (by decide) (by decide)
theorem b124 : cntBlock 512 (E >>> 1015808) 16 = 116 := by decide +kernel
theorem t124 : cnt (fun n => E.testBit n) 1024000 = 68990 := stepCnt' t123 b124 (by decide) (by decide)
theorem b125 : cntBlock 512 (E >>> 1024000) 16 = 105 := by decide +kernel
theorem t125 : cnt (fun n => E.testBit n) 1032192 = 69095 := stepCnt' t124 b125 (by decide) (by decide)
theorem b126 : cntBlock 512 (E >>> 1032192) 16 = 120 := by decide +kernel
theorem t126 : cnt (fun n => E.testBit n) 1040384 = 69215 := stepCnt' t125 b126 (by decide) (by decide)
theorem b127 : cntBlock 512 (E >>> 1040384) 16 = 154 := by decide +kernel
theorem t127 : cnt (fun n => E.testBit n) 1048576 = 69369 := stepCnt' t126 b127 (by decide) (by decide)
theorem b128 : cntBlock 512 (E >>> 1048576) 16 = 134 := by decide +kernel
theorem t128 : cnt (fun n => E.testBit n) 1056768 = 69503 := stepCnt' t127 b128 (by decide) (by decide)
theorem b129 : cntBlock 512 (E >>> 1056768) 16 = 126 := by decide +kernel
theorem t129 : cnt (fun n => E.testBit n) 1064960 = 69629 := stepCnt' t128 b129 (by decide) (by decide)
theorem b130 : cntBlock 512 (E >>> 1064960) 16 = 95 := by decide +kernel
theorem t130 : cnt (fun n => E.testBit n) 1073152 = 69724 := stepCnt' t129 b130 (by decide) (by decide)
theorem b131 : cntBlock 512 (E >>> 1073152) 16 = 77 := by decide +kernel
theorem t131 : cnt (fun n => E.testBit n) 1081344 = 69801 := stepCnt' t130 b131 (by decide) (by decide)
theorem b132 : cntBlock 512 (E >>> 1081344) 16 = 52 := by decide +kernel
theorem t132 : cnt (fun n => E.testBit n) 1089536 = 69853 := stepCnt' t131 b132 (by decide) (by decide)
theorem b133 : cntBlock 512 (E >>> 1089536) 16 = 65 := by decide +kernel
theorem t133 : cnt (fun n => E.testBit n) 1097728 = 69918 := stepCnt' t132 b133 (by decide) (by decide)
theorem b134 : cntBlock 512 (E >>> 1097728) 16 = 47 := by decide +kernel
theorem t134 : cnt (fun n => E.testBit n) 1105920 = 69965 := stepCnt' t133 b134 (by decide) (by decide)
theorem b135 : cntBlock 512 (E >>> 1105920) 16 = 66 := by decide +kernel
theorem t135 : cnt (fun n => E.testBit n) 1114112 = 70031 := stepCnt' t134 b135 (by decide) (by decide)
theorem b136 : cntBlock 512 (E >>> 1114112) 16 = 74 := by decide +kernel
theorem t136 : cnt (fun n => E.testBit n) 1122304 = 70105 := stepCnt' t135 b136 (by decide) (by decide)
theorem b137 : cntBlock 512 (E >>> 1122304) 16 = 75 := by decide +kernel
theorem t137 : cnt (fun n => E.testBit n) 1130496 = 70180 := stepCnt' t136 b137 (by decide) (by decide)
theorem b138 : cntBlock 512 (E >>> 1130496) 16 = 87 := by decide +kernel
theorem t138 : cnt (fun n => E.testBit n) 1138688 = 70267 := stepCnt' t137 b138 (by decide) (by decide)
theorem b139 : cntBlock 512 (E >>> 1138688) 16 = 55 := by decide +kernel
theorem t139 : cnt (fun n => E.testBit n) 1146880 = 70322 := stepCnt' t138 b139 (by decide) (by decide)
theorem b140 : cntBlock 512 (E >>> 1146880) 16 = 44 := by decide +kernel
theorem t140 : cnt (fun n => E.testBit n) 1155072 = 70366 := stepCnt' t139 b140 (by decide) (by decide)
theorem b141 : cntBlock 512 (E >>> 1155072) 16 = 42 := by decide +kernel
theorem t141 : cnt (fun n => E.testBit n) 1163264 = 70408 := stepCnt' t140 b141 (by decide) (by decide)
theorem b142 : cntBlock 512 (E >>> 1163264) 16 = 43 := by decide +kernel
theorem t142 : cnt (fun n => E.testBit n) 1171456 = 70451 := stepCnt' t141 b142 (by decide) (by decide)
theorem b143 : cntBlock 512 (E >>> 1171456) 16 = 39 := by decide +kernel
theorem t143 : cnt (fun n => E.testBit n) 1179648 = 70490 := stepCnt' t142 b143 (by decide) (by decide)
theorem b144 : cntBlock 512 (E >>> 1179648) 16 = 48 := by decide +kernel
theorem t144 : cnt (fun n => E.testBit n) 1187840 = 70538 := stepCnt' t143 b144 (by decide) (by decide)
theorem b145 : cntBlock 512 (E >>> 1187840) 16 = 51 := by decide +kernel
theorem t145 : cnt (fun n => E.testBit n) 1196032 = 70589 := stepCnt' t144 b145 (by decide) (by decide)
theorem b146 : cntBlock 512 (E >>> 1196032) 16 = 45 := by decide +kernel
theorem t146 : cnt (fun n => E.testBit n) 1204224 = 70634 := stepCnt' t145 b146 (by decide) (by decide)
theorem b147 : cntBlock 512 (E >>> 1204224) 16 = 59 := by decide +kernel
theorem t147 : cnt (fun n => E.testBit n) 1212416 = 70693 := stepCnt' t146 b147 (by decide) (by decide)
theorem b148 : cntBlock 512 (E >>> 1212416) 16 = 71 := by decide +kernel
theorem t148 : cnt (fun n => E.testBit n) 1220608 = 70764 := stepCnt' t147 b148 (by decide) (by decide)
theorem b149 : cntBlock 512 (E >>> 1220608) 16 = 75 := by decide +kernel
theorem t149 : cnt (fun n => E.testBit n) 1228800 = 70839 := stepCnt' t148 b149 (by decide) (by decide)
end E54.Count
