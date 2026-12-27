import Count54P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 16384
namespace E54.Count
open E54.Lower54 (E)

theorem b150 : cntBlock 512 (E >>> 1228800) 16 = 65 := by decide +kernel
theorem t150 : cnt (fun n => E.testBit n) 1236992 = 70904 := stepCnt' t149 b150 (by decide) (by decide)
theorem b151 : cntBlock 512 (E >>> 1236992) 16 = 59 := by decide +kernel
theorem t151 : cnt (fun n => E.testBit n) 1245184 = 70963 := stepCnt' t150 b151 (by decide) (by decide)
theorem b152 : cntBlock 512 (E >>> 1245184) 16 = 57 := by decide +kernel
theorem t152 : cnt (fun n => E.testBit n) 1253376 = 71020 := stepCnt' t151 b152 (by decide) (by decide)
theorem b153 : cntBlock 512 (E >>> 1253376) 16 = 39 := by decide +kernel
theorem t153 : cnt (fun n => E.testBit n) 1261568 = 71059 := stepCnt' t152 b153 (by decide) (by decide)
theorem b154 : cntBlock 512 (E >>> 1261568) 16 = 38 := by decide +kernel
theorem t154 : cnt (fun n => E.testBit n) 1269760 = 71097 := stepCnt' t153 b154 (by decide) (by decide)
theorem b155 : cntBlock 512 (E >>> 1269760) 16 = 42 := by decide +kernel
theorem t155 : cnt (fun n => E.testBit n) 1277952 = 71139 := stepCnt' t154 b155 (by decide) (by decide)
theorem b156 : cntBlock 512 (E >>> 1277952) 16 = 21 := by decide +kernel
theorem t156 : cnt (fun n => E.testBit n) 1286144 = 71160 := stepCnt' t155 b156 (by decide) (by decide)
theorem b157 : cntBlock 512 (E >>> 1286144) 16 = 18 := by decide +kernel
theorem t157 : cnt (fun n => E.testBit n) 1294336 = 71178 := stepCnt' t156 b157 (by decide) (by decide)
theorem b158 : cntBlock 512 (E >>> 1294336) 16 = 8 := by decide +kernel
theorem t158 : cnt (fun n => E.testBit n) 1302528 = 71186 := stepCnt' t157 b158 (by decide) (by decide)
theorem b159 : cntBlock 512 (E >>> 1302528) 16 = 9 := by decide +kernel
theorem t159 : cnt (fun n => E.testBit n) 1310720 = 71195 := stepCnt' t158 b159 (by decide) (by decide)
theorem b160 : cntBlock 512 (E >>> 1310720) 16 = 10 := by decide +kernel
theorem t160 : cnt (fun n => E.testBit n) 1318912 = 71205 := stepCnt' t159 b160 (by decide) (by decide)
theorem b161 : cntBlock 512 (E >>> 1318912) 16 = 11 := by decide +kernel
theorem t161 : cnt (fun n => E.testBit n) 1327104 = 71216 := stepCnt' t160 b161 (by decide) (by decide)
theorem b162 : cntBlock 512 (E >>> 1327104) 16 = 24 := by decide +kernel
theorem t162 : cnt (fun n => E.testBit n) 1335296 = 71240 := stepCnt' t161 b162 (by decide) (by decide)
theorem b163 : cntBlock 512 (E >>> 1335296) 16 = 36 := by decide +kernel
theorem t163 : cnt (fun n => E.testBit n) 1343488 = 71276 := stepCnt' t162 b163 (by decide) (by decide)
theorem b164 : cntBlock 512 (E >>> 1343488) 16 = 19 := by decide +kernel
theorem t164 : cnt (fun n => E.testBit n) 1351680 = 71295 := stepCnt' t163 b164 (by decide) (by decide)
theorem b165 : cntBlock 512 (E >>> 1351680) 16 = 20 := by decide +kernel
theorem t165 : cnt (fun n => E.testBit n) 1359872 = 71315 := stepCnt' t164 b165 (by decide) (by decide)
theorem b166 : cntBlock 512 (E >>> 1359872) 16 = 27 := by decide +kernel
theorem t166 : cnt (fun n => E.testBit n) 1368064 = 71342 := stepCnt' t165 b166 (by decide) (by decide)
theorem b167 : cntBlock 512 (E >>> 1368064) 16 = 24 := by decide +kernel
theorem t167 : cnt (fun n => E.testBit n) 1376256 = 71366 := stepCnt' t166 b167 (by decide) (by decide)
theorem b168 : cntBlock 512 (E >>> 1376256) 16 = 23 := by decide +kernel
theorem t168 : cnt (fun n => E.testBit n) 1384448 = 71389 := stepCnt' t167 b168 (by decide) (by decide)
theorem b169 : cntBlock 512 (E >>> 1384448) 16 = 27 := by decide +kernel
theorem t169 : cnt (fun n => E.testBit n) 1392640 = 71416 := stepCnt' t168 b169 (by decide) (by decide)
theorem b170 : cntBlock 512 (E >>> 1392640) 16 = 22 := by decide +kernel
theorem t170 : cnt (fun n => E.testBit n) 1400832 = 71438 := stepCnt' t169 b170 (by decide) (by decide)
theorem b171 : cntBlock 512 (E >>> 1400832) 16 = 19 := by decide +kernel
theorem t171 : cnt (fun n => E.testBit n) 1409024 = 71457 := stepCnt' t170 b171 (by decide) (by decide)
theorem b172 : cntBlock 512 (E >>> 1409024) 16 = 20 := by decide +kernel
theorem t172 : cnt (fun n => E.testBit n) 1417216 = 71477 := stepCnt' t171 b172 (by decide) (by decide)
theorem b173 : cntBlock 512 (E >>> 1417216) 16 = 20 := by decide +kernel
theorem t173 : cnt (fun n => E.testBit n) 1425408 = 71497 := stepCnt' t172 b173 (by decide) (by decide)
theorem b174 : cntBlock 512 (E >>> 1425408) 16 = 15 := by decide +kernel
theorem t174 : cnt (fun n => E.testBit n) 1433600 = 71512 := stepCnt' t173 b174 (by decide) (by decide)
theorem b175 : cntBlock 512 (E >>> 1433600) 16 = 15 := by decide +kernel
theorem t175 : cnt (fun n => E.testBit n) 1441792 = 71527 := stepCnt' t174 b175 (by decide) (by decide)
theorem b176 : cntBlock 512 (E >>> 1441792) 16 = 16 := by decide +kernel
theorem t176 : cnt (fun n => E.testBit n) 1449984 = 71543 := stepCnt' t175 b176 (by decide) (by decide)
theorem b177 : cntBlock 512 (E >>> 1449984) 16 = 8 := by decide +kernel
theorem t177 : cnt (fun n => E.testBit n) 1458176 = 71551 := stepCnt' t176 b177 (by decide) (by decide)
theorem b178 : cntBlock 512 (E >>> 1458176) 16 = 8 := by decide +kernel
theorem t178 : cnt (fun n => E.testBit n) 1466368 = 71559 := stepCnt' t177 b178 (by decide) (by decide)
theorem b179 : cntBlock 512 (E >>> 1466368) 16 = 6 := by decide +kernel
theorem t179 : cnt (fun n => E.testBit n) 1474560 = 71565 := stepCnt' t178 b179 (by decide) (by decide)
theorem b180 : cntBlock 512 (E >>> 1474560) 16 = 6 := by decide +kernel
theorem t180 : cnt (fun n => E.testBit n) 1482752 = 71571 := stepCnt' t179 b180 (by decide) (by decide)
theorem b181 : cntBlock 512 (E >>> 1482752) 16 = 4 := by decide +kernel
theorem t181 : cnt (fun n => E.testBit n) 1490944 = 71575 := stepCnt' t180 b181 (by decide) (by decide)
theorem b182 : cntBlock 512 (E >>> 1490944) 16 = 6 := by decide +kernel
theorem t182 : cnt (fun n => E.testBit n) 1499136 = 71581 := stepCnt' t181 b182 (by decide) (by decide)
theorem b183 : cntBlock 512 (E >>> 1499136) 16 = 7 := by decide +kernel
theorem t183 : cnt (fun n => E.testBit n) 1507328 = 71588 := stepCnt' t182 b183 (by decide) (by decide)
theorem b184 : cntBlock 512 (E >>> 1507328) 16 = 4 := by decide +kernel
theorem t184 : cnt (fun n => E.testBit n) 1515520 = 71592 := stepCnt' t183 b184 (by decide) (by decide)
theorem b185 : cntBlock 512 (E >>> 1515520) 16 = 4 := by decide +kernel
theorem t185 : cnt (fun n => E.testBit n) 1523712 = 71596 := stepCnt' t184 b185 (by decide) (by decide)
theorem b186 : cntBlock 512 (E >>> 1523712) 16 = 8 := by decide +kernel
theorem t186 : cnt (fun n => E.testBit n) 1531904 = 71604 := stepCnt' t185 b186 (by decide) (by decide)
theorem b187 : cntBlock 512 (E >>> 1531904) 16 = 5 := by decide +kernel
theorem t187 : cnt (fun n => E.testBit n) 1540096 = 71609 := stepCnt' t186 b187 (by decide) (by decide)
theorem b188 : cntBlock 512 (E >>> 1540096) 16 = 5 := by decide +kernel
theorem t188 : cnt (fun n => E.testBit n) 1548288 = 71614 := stepCnt' t187 b188 (by decide) (by decide)
theorem b189 : cntBlock 512 (E >>> 1548288) 16 = 10 := by decide +kernel
theorem t189 : cnt (fun n => E.testBit n) 1556480 = 71624 := stepCnt' t188 b189 (by decide) (by decide)
theorem b190 : cntBlock 512 (E >>> 1556480) 16 = 7 := by decide +kernel
theorem t190 : cnt (fun n => E.testBit n) 1564672 = 71631 := stepCnt' t189 b190 (by decide) (by decide)
theorem b191 : cntBlock 512 (E >>> 1564672) 16 = 3 := by decide +kernel
theorem t191 : cnt (fun n => E.testBit n) 1572864 = 71634 := stepCnt' t190 b191 (by decide) (by decide)
theorem b192 : cntBlock 512 (E >>> 1572864) 16 = 5 := by decide +kernel
theorem t192 : cnt (fun n => E.testBit n) 1581056 = 71639 := stepCnt' t191 b192 (by decide) (by decide)
theorem b193 : cntBlock 512 (E >>> 1581056) 16 = 7 := by decide +kernel
theorem t193 : cnt (fun n => E.testBit n) 1589248 = 71646 := stepCnt' t192 b193 (by decide) (by decide)
theorem b194 : cntBlock 512 (E >>> 1589248) 16 = 9 := by decide +kernel
theorem t194 : cnt (fun n => E.testBit n) 1597440 = 71655 := stepCnt' t193 b194 (by decide) (by decide)
theorem b195 : cntBlock 512 (E >>> 1597440) 16 = 8 := by decide +kernel
theorem t195 : cnt (fun n => E.testBit n) 1605632 = 71663 := stepCnt' t194 b195 (by decide) (by decide)
theorem b196 : cntBlock 512 (E >>> 1605632) 16 = 9 := by decide +kernel
theorem t196 : cnt (fun n => E.testBit n) 1613824 = 71672 := stepCnt' t195 b196 (by decide) (by decide)
theorem b197 : cntBlock 512 (E >>> 1613824) 16 = 11 := by decide +kernel
theorem t197 : cnt (fun n => E.testBit n) 1622016 = 71683 := stepCnt' t196 b197 (by decide) (by decide)
theorem b198 : cntBlock 512 (E >>> 1622016) 16 = 5 := by decide +kernel
theorem t198 : cnt (fun n => E.testBit n) 1630208 = 71688 := stepCnt' t197 b198 (by decide) (by decide)
theorem b199 : cntBlock 512 (E >>> 1630208) 16 = 1 := by decide +kernel
theorem t199 : cnt (fun n => E.testBit n) 1638400 = 71689 := stepCnt' t198 b199 (by decide) (by decide)
theorem b200 : cntBlock 512 (E >>> 1638400) 16 = 3 := by decide +kernel
theorem t200 : cnt (fun n => E.testBit n) 1646592 = 71692 := stepCnt' t199 b200 (by decide) (by decide)
theorem b201 : cntBlock 512 (E >>> 1646592) 16 = 0 := by decide +kernel
theorem t201 : cnt (fun n => E.testBit n) 1654784 = 71692 := stepCnt' t200 b201 (by decide) (by decide)
theorem b202 : cntBlock 512 (E >>> 1654784) 16 = 2 := by decide +kernel
theorem t202 : cnt (fun n => E.testBit n) 1662976 = 71694 := stepCnt' t201 b202 (by decide) (by decide)
theorem b203 : cntBlock 512 (E >>> 1662976) 16 = 2 := by decide +kernel
theorem t203 : cnt (fun n => E.testBit n) 1671168 = 71696 := stepCnt' t202 b203 (by decide) (by decide)
theorem b204 : cntBlock 512 (E >>> 1671168) 16 = 1 := by decide +kernel
theorem t204 : cnt (fun n => E.testBit n) 1679360 = 71697 := stepCnt' t203 b204 (by decide) (by decide)
theorem b205 : cntBlock 512 (E >>> 1679360) 16 = 5 := by decide +kernel
theorem t205 : cnt (fun n => E.testBit n) 1687552 = 71702 := stepCnt' t204 b205 (by decide) (by decide)
theorem b206 : cntBlock 512 (E >>> 1687552) 16 = 4 := by decide +kernel
theorem t206 : cnt (fun n => E.testBit n) 1695744 = 71706 := stepCnt' t205 b206 (by decide) (by decide)
theorem b207 : cntBlock 512 (E >>> 1695744) 16 = 2 := by decide +kernel
theorem t207 : cnt (fun n => E.testBit n) 1703936 = 71708 := stepCnt' t206 b207 (by decide) (by decide)
theorem b208 : cntBlock 512 (E >>> 1703936) 16 = 3 := by decide +kernel
theorem t208 : cnt (fun n => E.testBit n) 1712128 = 71711 := stepCnt' t207 b208 (by decide) (by decide)
theorem b209 : cntBlock 512 (E >>> 1712128) 16 = 4 := by decide +kernel
theorem t209 : cnt (fun n => E.testBit n) 1720320 = 71715 := stepCnt' t208 b209 (by decide) (by decide)
theorem b210 : cntBlock 512 (E >>> 1720320) 16 = 3 := by decide +kernel
theorem t210 : cnt (fun n => E.testBit n) 1728512 = 71718 := stepCnt' t209 b210 (by decide) (by decide)
theorem b211 : cntBlock 512 (E >>> 1728512) 16 = 6 := by decide +kernel
theorem t211 : cnt (fun n => E.testBit n) 1736704 = 71724 := stepCnt' t210 b211 (by decide) (by decide)
theorem b212 : cntBlock 512 (E >>> 1736704) 16 = 6 := by decide +kernel
theorem t212 : cnt (fun n => E.testBit n) 1744896 = 71730 := stepCnt' t211 b212 (by decide) (by decide)
theorem b213 : cntBlock 512 (E >>> 1744896) 16 = 4 := by decide +kernel
theorem t213 : cnt (fun n => E.testBit n) 1753088 = 71734 := stepCnt' t212 b213 (by decide) (by decide)
theorem b214 : cntBlock 512 (E >>> 1753088) 16 = 2 := by decide +kernel
theorem t214 : cnt (fun n => E.testBit n) 1761280 = 71736 := stepCnt' t213 b214 (by decide) (by decide)
theorem b215 : cntBlock 512 (E >>> 1761280) 16 = 4 := by decide +kernel
theorem t215 : cnt (fun n => E.testBit n) 1769472 = 71740 := stepCnt' t214 b215 (by decide) (by decide)
theorem b216 : cntBlock 512 (E >>> 1769472) 16 = 4 := by decide +kernel
theorem t216 : cnt (fun n => E.testBit n) 1777664 = 71744 := stepCnt' t215 b216 (by decide) (by decide)
theorem b217 : cntBlock 512 (E >>> 1777664) 16 = 1 := by decide +kernel
theorem t217 : cnt (fun n => E.testBit n) 1785856 = 71745 := stepCnt' t216 b217 (by decide) (by decide)
theorem b218 : cntBlock 512 (E >>> 1785856) 16 = 4 := by decide +kernel
theorem t218 : cnt (fun n => E.testBit n) 1794048 = 71749 := stepCnt' t217 b218 (by decide) (by decide)
theorem b219 : cntBlock 512 (E >>> 1794048) 16 = 3 := by decide +kernel
theorem t219 : cnt (fun n => E.testBit n) 1802240 = 71752 := stepCnt' t218 b219 (by decide) (by decide)
theorem b220 : cntBlock 512 (E >>> 1802240) 16 = 1 := by decide +kernel
theorem t220 : cnt (fun n => E.testBit n) 1810432 = 71753 := stepCnt' t219 b220 (by decide) (by decide)
theorem b221 : cntBlock 512 (E >>> 1810432) 16 = 1 := by decide +kernel
theorem t221 : cnt (fun n => E.testBit n) 1818624 = 71754 := stepCnt' t220 b221 (by decide) (by decide)
theorem b222 : cntBlock 512 (E >>> 1818624) 16 = 1 := by decide +kernel
theorem t222 : cnt (fun n => E.testBit n) 1826816 = 71755 := stepCnt' t221 b222 (by decide) (by decide)
theorem b223 : cntBlock 512 (E >>> 1826816) 16 = 0 := by decide +kernel
theorem t223 : cnt (fun n => E.testBit n) 1835008 = 71755 := stepCnt' t222 b223 (by decide) (by decide)
theorem b224 : cntBlock 512 (E >>> 1835008) 16 = 1 := by decide +kernel
theorem t224 : cnt (fun n => E.testBit n) 1843200 = 71756 := stepCnt' t223 b224 (by decide) (by decide)
theorem b225 : cntBlock 512 (E >>> 1843200) 16 = 1 := by decide +kernel
theorem t225 : cnt (fun n => E.testBit n) 1851392 = 71757 := stepCnt' t224 b225 (by decide) (by decide)
theorem b226 : cntBlock 512 (E >>> 1851392) 16 = 3 := by decide +kernel
theorem t226 : cnt (fun n => E.testBit n) 1859584 = 71760 := stepCnt' t225 b226 (by decide) (by decide)
theorem b227 : cntBlock 512 (E >>> 1859584) 16 = 5 := by decide +kernel
theorem t227 : cnt (fun n => E.testBit n) 1867776 = 71765 := stepCnt' t226 b227 (by decide) (by decide)
theorem b228 : cntBlock 512 (E >>> 1867776) 16 = 7 := by decide +kernel
theorem t228 : cnt (fun n => E.testBit n) 1875968 = 71772 := stepCnt' t227 b228 (by decide) (by decide)
theorem b229 : cntBlock 512 (E >>> 1875968) 16 = 9 := by decide +kernel
theorem t229 : cnt (fun n => E.testBit n) 1884160 = 71781 := stepCnt' t228 b229 (by decide) (by decide)
theorem b230 : cntBlock 512 (E >>> 1884160) 16 = 5 := by decide +kernel
theorem t230 : cnt (fun n => E.testBit n) 1892352 = 71786 := stepCnt' t229 b230 (by decide) (by decide)
theorem b231 : cntBlock 512 (E >>> 1892352) 16 = 14 := by decide +kernel
theorem t231 : cnt (fun n => E.testBit n) 1900544 = 71800 := stepCnt' t230 b231 (by decide) (by decide)
theorem b232 : cntBlock 512 (E >>> 1900544) 16 = 16 := by decide +kernel
theorem t232 : cnt (fun n => E.testBit n) 1908736 = 71816 := stepCnt' t231 b232 (by decide) (by decide)
theorem b233 : cntBlock 512 (E >>> 1908736) 16 = 13 := by decide +kernel
theorem t233 : cnt (fun n => E.testBit n) 1916928 = 71829 := stepCnt' t232 b233 (by decide) (by decide)
theorem b234 : cntBlock 512 (E >>> 1916928) 16 = 15 := by decide +kernel
theorem t234 : cnt (fun n => E.testBit n) 1925120 = 71844 := stepCnt' t233 b234 (by decide) (by decide)
theorem b235 : cntBlock 512 (E >>> 1925120) 16 = 15 := by decide +kernel
theorem t235 : cnt (fun n => E.testBit n) 1933312 = 71859 := stepCnt' t234 b235 (by decide) (by decide)
theorem b236 : cntBlock 512 (E >>> 1933312) 16 = 9 := by decide +kernel
theorem t236 : cnt (fun n => E.testBit n) 1941504 = 71868 := stepCnt' t235 b236 (by decide) (by decide)
theorem b237 : cntBlock 512 (E >>> 1941504) 16 = 7 := by decide +kernel
theorem t237 : cnt (fun n => E.testBit n) 1949696 = 71875 := stepCnt' t236 b237 (by decide) (by decide)
theorem b238 : cntBlock 512 (E >>> 1949696) 16 = 5 := by decide +kernel
theorem t238 : cnt (fun n => E.testBit n) 1957888 = 71880 := stepCnt' t237 b238 (by decide) (by decide)
theorem b239 : cntBlock 512 (E >>> 1957888) 16 = 1 := by decide +kernel
theorem t239 : cnt (fun n => E.testBit n) 1966080 = 71881 := stepCnt' t238 b239 (by decide) (by decide)
theorem b240 : cntBlock 512 (E >>> 1966080) 16 = 1 := by decide +kernel
theorem t240 : cnt (fun n => E.testBit n) 1974272 = 71882 := stepCnt' t239 b240 (by decide) (by decide)
theorem b241 : cntBlock 512 (E >>> 1974272) 16 = 1 := by decide +kernel
theorem t241 : cnt (fun n => E.testBit n) 1982464 = 71883 := stepCnt' t240 b241 (by decide) (by decide)
theorem b242 : cntBlock 512 (E >>> 1982464) 16 = 1 := by decide +kernel
theorem t242 : cnt (fun n => E.testBit n) 1990656 = 71884 := stepCnt' t241 b242 (by decide) (by decide)
theorem b243 : cntBlock 512 (E >>> 1990656) 16 = 0 := by decide +kernel
theorem t243 : cnt (fun n => E.testBit n) 1998848 = 71884 := stepCnt' t242 b243 (by decide) (by decide)
theorem b244 : cntBlock 512 (E >>> 1998848) 16 = 1 := by decide +kernel
theorem t244 : cnt (fun n => E.testBit n) 2007040 = 71885 := stepCnt' t243 b244 (by decide) (by decide)
theorem b245 : cntBlock 512 (E >>> 2007040) 16 = 6 := by decide +kernel
theorem t245 : cnt (fun n => E.testBit n) 2015232 = 71891 := stepCnt' t244 b245 (by decide) (by decide)
theorem b246 : cntBlock 512 (E >>> 2015232) 16 = 1 := by decide +kernel
theorem t246 : cnt (fun n => E.testBit n) 2023424 = 71892 := stepCnt' t245 b246 (by decide) (by decide)
theorem b247 : cntBlock 512 (E >>> 2023424) 16 = 5 := by decide +kernel
theorem t247 : cnt (fun n => E.testBit n) 2031616 = 71897 := stepCnt' t246 b247 (by decide) (by decide)
theorem b248 : cntBlock 512 (E >>> 2031616) 16 = 3 := by decide +kernel
theorem t248 : cnt (fun n => E.testBit n) 2039808 = 71900 := stepCnt' t247 b248 (by decide) (by decide)
theorem b249 : cntBlock 512 (E >>> 2039808) 16 = 1 := by decide +kernel
theorem t249 : cnt (fun n => E.testBit n) 2048000 = 71901 := stepCnt' t248 b249 (by decide) (by decide)
theorem b250 : cntBlock 512 (E >>> 2048000) 16 = 8 := by decide +kernel
theorem t250 : cnt (fun n => E.testBit n) 2056192 = 71909 := stepCnt' t249 b250 (by decide) (by decide)
theorem b251 : cntBlock 512 (E >>> 2056192) 16 = 5 := by decide +kernel
theorem t251 : cnt (fun n => E.testBit n) 2064384 = 71914 := stepCnt' t250 b251 (by decide) (by decide)
theorem b252 : cntBlock 512 (E >>> 2064384) 16 = 8 := by decide +kernel
theorem t252 : cnt (fun n => E.testBit n) 2072576 = 71922 := stepCnt' t251 b252 (by decide) (by decide)
theorem b253 : cntBlock 512 (E >>> 2072576) 16 = 7 := by decide +kernel
theorem t253 : cnt (fun n => E.testBit n) 2080768 = 71929 := stepCnt' t252 b253 (by decide) (by decide)
theorem b254 : cntBlock 512 (E >>> 2080768) 16 = 11 := by decide +kernel
theorem t254 : cnt (fun n => E.testBit n) 2088960 = 71940 := stepCnt' t253 b254 (by decide) (by decide)
theorem b255 : cntBlock 512 (E >>> 2088960) 16 = 17 := by decide +kernel
theorem t255 : cnt (fun n => E.testBit n) 2097152 = 71957 := stepCnt' t254 b255 (by decide) (by decide)
theorem b256 : cntBlock 512 (E >>> 2097152) 16 = 11 := by decide +kernel
theorem t256 : cnt (fun n => E.testBit n) 2105344 = 71968 := stepCnt' t255 b256 (by decide) (by decide)
theorem b257 : cntBlock 512 (E >>> 2105344) 16 = 11 := by decide +kernel
theorem t257 : cnt (fun n => E.testBit n) 2113536 = 71979 := stepCnt' t256 b257 (by decide) (by decide)
theorem b258 : cntBlock 512 (E >>> 2113536) 16 = 8 := by decide +kernel
theorem t258 : cnt (fun n => E.testBit n) 2121728 = 71987 := stepCnt' t257 b258 (by decide) (by decide)
theorem b259 : cntBlock 512 (E >>> 2121728) 16 = 8 := by decide +kernel
theorem t259 : cnt (fun n => E.testBit n) 2129920 = 71995 := stepCnt' t258 b259 (by decide) (by decide)
theorem b260 : cntBlock 512 (E >>> 2129920) 16 = 3 := by decide +kernel
theorem t260 : cnt (fun n => E.testBit n) 2138112 = 71998 := stepCnt' t259 b260 (by decide) (by decide)
theorem b261 : cntBlock 512 (E >>> 2138112) 16 = 4 := by decide +kernel
theorem t261 : cnt (fun n => E.testBit n) 2146304 = 72002 := stepCnt' t260 b261 (by decide) (by decide)
theorem b262 : cntBlock 512 (E >>> 2146304) 16 = 2 := by decide +kernel
theorem t262 : cnt (fun n => E.testBit n) 2154496 = 72004 := stepCnt' t261 b262 (by decide) (by decide)
theorem b263 : cntBlock 512 (E >>> 2154496) 16 = 0 := by decide +kernel
theorem t263 : cnt (fun n => E.testBit n) 2162688 = 72004 := stepCnt' t262 b263 (by decide) (by decide)
theorem b264 : cntBlock 512 (E >>> 2162688) 16 = 1 := by decide +kernel
theorem t264 : cnt (fun n => E.testBit n) 2170880 = 72005 := stepCnt' t263 b264 (by decide) (by decide)
theorem b265 : cntBlock 512 (E >>> 2170880) 16 = 0 := by decide +kernel
theorem t265 : cnt (fun n => E.testBit n) 2179072 = 72005 := stepCnt' t264 b265 (by decide) (by decide)
theorem b266 : cntBlock 512 (E >>> 2179072) 16 = 1 := by decide +kernel
theorem t266 : cnt (fun n => E.testBit n) 2187264 = 72006 := stepCnt' t265 b266 (by decide) (by decide)
theorem b267 : cntBlock 512 (E >>> 2187264) 16 = 2 := by decide +kernel
theorem t267 : cnt (fun n => E.testBit n) 2195456 = 72008 := stepCnt' t266 b267 (by decide) (by decide)
theorem b268 : cntBlock 512 (E >>> 2195456) 16 = 1 := by decide +kernel
theorem t268 : cnt (fun n => E.testBit n) 2203648 = 72009 := stepCnt' t267 b268 (by decide) (by decide)
theorem b269 : cntBlock 512 (E >>> 2203648) 16 = 1 := by decide +kernel
theorem t269 : cnt (fun n => E.testBit n) 2211840 = 72010 := stepCnt' t268 b269 (by decide) (by decide)
theorem b270 : cntBlock 512 (E >>> 2211840) 16 = 5 := by decide +kernel
theorem t270 : cnt (fun n => E.testBit n) 2220032 = 72015 := stepCnt' t269 b270 (by decide) (by decide)
theorem b271 : cntBlock 512 (E >>> 2220032) 16 = 6 := by decide +kernel
theorem t271 : cnt (fun n => E.testBit n) 2228224 = 72021 := stepCnt' t270 b271 (by decide) (by decide)
theorem b272 : cntBlock 512 (E >>> 2228224) 16 = 5 := by decide +kernel
theorem t272 : cnt (fun n => E.testBit n) 2236416 = 72026 := stepCnt' t271 b272 (by decide) (by decide)
theorem b273 : cntBlock 512 (E >>> 2236416) 16 = 3 := by decide +kernel
theorem t273 : cnt (fun n => E.testBit n) 2244608 = 72029 := stepCnt' t272 b273 (by decide) (by decide)
theorem b274 : cntBlock 512 (E >>> 2244608) 16 = 13 := by decide +kernel
theorem t274 : cnt (fun n => E.testBit n) 2252800 = 72042 := stepCnt' t273 b274 (by decide) (by decide)
theorem b275 : cntBlock 512 (E >>> 2252800) 16 = 2 := by decide +kernel
theorem t275 : cnt (fun n => E.testBit n) 2260992 = 72044 := stepCnt' t274 b275 (by decide) (by decide)
theorem b276 : cntBlock 512 (E >>> 2260992) 16 = 4 := by decide +kernel
theorem t276 : cnt (fun n => E.testBit n) 2269184 = 72048 := stepCnt' t275 b276 (by decide) (by decide)
theorem b277 : cntBlock 512 (E >>> 2269184) 16 = 6 := by decide +kernel
theorem t277 : cnt (fun n => E.testBit n) 2277376 = 72054 := stepCnt' t276 b277 (by decide) (by decide)
theorem b278 : cntBlock 512 (E >>> 2277376) 16 = 2 := by decide +kernel
theorem t278 : cnt (fun n => E.testBit n) 2285568 = 72056 := stepCnt' t277 b278 (by decide) (by decide)
theorem b279 : cntBlock 512 (E >>> 2285568) 16 = 2 := by decide +kernel
theorem t279 : cnt (fun n => E.testBit n) 2293760 = 72058 := stepCnt' t278 b279 (by decide) (by decide)
theorem b280 : cntBlock 512 (E >>> 2293760) 16 = 0 := by decide +kernel
theorem t280 : cnt (fun n => E.testBit n) 2301952 = 72058 := stepCnt' t279 b280 (by decide) (by decide)
theorem b281 : cntBlock 512 (E >>> 2301952) 16 = 0 := by decide +kernel
theorem t281 : cnt (fun n => E.testBit n) 2310144 = 72058 := stepCnt' t280 b281 (by decide) (by decide)
theorem b282 : cntBlock 512 (E >>> 2310144) 16 = 0 := by decide +kernel
theorem t282 : cnt (fun n => E.testBit n) 2318336 = 72058 := stepCnt' t281 b282 (by decide) (by decide)
theorem b283 : cntBlock 512 (E >>> 2318336) 16 = 1 := by decide +kernel
theorem t283 : cnt (fun n => E.testBit n) 2326528 = 72059 := stepCnt' t282 b283 (by decide) (by decide)
theorem b284 : cntBlock 512 (E >>> 2326528) 16 = 2 := by decide +kernel
theorem t284 : cnt (fun n => E.testBit n) 2334720 = 72061 := stepCnt' t283 b284 (by decide) (by decide)
theorem b285 : cntBlock 512 (E >>> 2334720) 16 = 3 := by decide +kernel
theorem t285 : cnt (fun n => E.testBit n) 2342912 = 72064 := stepCnt' t284 b285 (by decide) (by decide)
theorem b286 : cntBlock 512 (E >>> 2342912) 16 = 0 := by decide +kernel
theorem t286 : cnt (fun n => E.testBit n) 2351104 = 72064 := stepCnt' t285 b286 (by decide) (by decide)
theorem b287 : cntBlock 512 (E >>> 2351104) 16 = 1 := by decide +kernel
theorem t287 : cnt (fun n => E.testBit n) 2359296 = 72065 := stepCnt' t286 b287 (by decide) (by decide)
theorem b288 : cntBlock 512 (E >>> 2359296) 16 = 2 := by decide +kernel
theorem t288 : cnt (fun n => E.testBit n) 2367488 = 72067 := stepCnt' t287 b288 (by decide) (by decide)
theorem b289 : cntBlock 512 (E >>> 2367488) 16 = 3 := by decide +kernel
theorem t289 : cnt (fun n => E.testBit n) 2375680 = 72070 := stepCnt' t288 b289 (by decide) (by decide)
theorem b290 : cntBlock 512 (E >>> 2375680) 16 = 3 := by decide +kernel
theorem t290 : cnt (fun n => E.testBit n) 2383872 = 72073 := stepCnt' t289 b290 (by decide) (by decide)
theorem b291 : cntBlock 512 (E >>> 2383872) 16 = 4 := by decide +kernel
theorem t291 : cnt (fun n => E.testBit n) 2392064 = 72077 := stepCnt' t290 b291 (by decide) (by decide)
theorem b292 : cntBlock 512 (E >>> 2392064) 16 = 2 := by decide +kernel
theorem t292 : cnt (fun n => E.testBit n) 2400256 = 72079 := stepCnt' t291 b292 (by decide) (by decide)
theorem b293 : cntBlock 512 (E >>> 2400256) 16 = 3 := by decide +kernel
theorem t293 : cnt (fun n => E.testBit n) 2408448 = 72082 := stepCnt' t292 b293 (by decide) (by decide)
theorem b294 : cntBlock 512 (E >>> 2408448) 16 = 4 := by decide +kernel
theorem t294 : cnt (fun n => E.testBit n) 2416640 = 72086 := stepCnt' t293 b294 (by decide) (by decide)
theorem b295 : cntBlock 512 (E >>> 2416640) 16 = 8 := by decide +kernel
theorem t295 : cnt (fun n => E.testBit n) 2424832 = 72094 := stepCnt' t294 b295 (by decide) (by decide)
theorem b296 : cntBlock 512 (E >>> 2424832) 16 = 5 := by decide +kernel
theorem t296 : cnt (fun n => E.testBit n) 2433024 = 72099 := stepCnt' t295 b296 (by decide) (by decide)
theorem b297 : cntBlock 512 (E >>> 2433024) 16 = 5 := by decide +kernel
theorem t297 : cnt (fun n => E.testBit n) 2441216 = 72104 := stepCnt' t296 b297 (by decide) (by decide)
theorem b298 : cntBlock 512 (E >>> 2441216) 16 = 7 := by decide +kernel
theorem t298 : cnt (fun n => E.testBit n) 2449408 = 72111 := stepCnt' t297 b298 (by decide) (by decide)
theorem b299 : cntBlock 512 (E >>> 2449408) 16 = 5 := by decide +kernel
theorem t299 : cnt (fun n => E.testBit n) 2457600 = 72116 := stepCnt' t298 b299 (by decide) (by decide)
end E54.Count
