summarize

reghdfe 资产收益率A sd_ESG_in , absorb(Stkcd Year Indcd1 ) vce(cluster Stkcd)
reghdfe 资产收益率A sd_ESG_in Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year) vce(cluster Stkcd)

reghdfe 资产收益率A sd_ESG Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year) vce(cluster Stkcd)

reghdfe 托宾Q值D sd_ESG_in Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year) vce(cluster Stkcd)
reghdfe 每股收益 sd_ESG_in Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year) vce(cluster Stkcd)

reghdfe 资产收益率A sd_ESG_in Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year Indcd1) vce(cluster Stkcd)

reghdfe 资产收益率A c.sd_ESG_in##c.InsInvestorProp机构投资者持股比例相对总股本 Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year Indcd1) vce(cluster Stkcd)

reghdfe 资产收益率A c.sd_ESG_in##c.Big41代表是 Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year Indcd1) vce(cluster Stkcd)

reghdfe 资产收益率A c.sd_ESG_in##c.ESG_potential Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE , absorb(Stkcd Year Indcd1) vce(cluster Stkcd)

ivreghdfe 资产收益率A ( sd_ESG_in = SSIV) Size 流动比率 Age ESG评级机构个数 Cash Lev Growth PPE, absorb( Stkcd Year ) vce(cluster Stkcd) first

