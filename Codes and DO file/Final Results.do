import excel "D:\Lectures\8th sem\AME\Project\AI impact on Industry\data sets\final_dataset\final_specific_industry.xlsx", sheet("Sheet1") firstrow
encode(Industry), gen(Industry_id)
gen post_t = 0
replace post_t= 1 if Year>= 2014
xtset Industry_id Year


***Getting the overall effects using Industry, Year and Industry*Year fixed effects

**Employment
reghdfe Employment_Growth c.AI#c.post_t, absorb(Industry_id Year Industry_id#c.Year) vce(cluster Industry_id)
outreg2 using table1.doc, replace ctitle(EMPG_B)
reghdfe Employment_Growth  c.AI#c.post_t CS CC, absorb(Industry_id Year i.Industry_id#c.Year)vce(cluster Industry_id)
outreg2 using table1.doc, append ctitle(EMPG_B+C)

**Labour Produtivity
reghdfe LP c.AI#c.post_t, absorb(Industry_id Year Industry_id#c.Year) vce(cluster Industry_id)
outreg2 using table1.doc, append ctitle(LP_B)
reghdfe LP c.AI#c.post_t CS CC, absorb(Industry_id Year i.Industry_id#c.Year)vce(cluster Industry_id)
outreg2 using overall.doc, append ctitle(LP_B+C)

**Labour Quality
reghdfe LQ c.AI#c.post_t, absorb(Industry_id Year Industry_id#c.Year) vce(cluster Industry_id)
outreg2 using table1.doc, append ctitle(LQ_B)
reghdfe LQ c.AI#c.post_t CS CC, absorb(Industry_id Year i.Industry_id#c.Year)vce(cluster Industry_id)
outreg2 using table1.doc, append ctitle(LQ_B+C)


***Gettting the industry specific effects using the same fixed effects except the year similar to the above overall specifications

**Employment, LP and Growth rate
reghdfe Employment_Growth  c.AI#c.post_t#ibn.Industry_id CS CC, absorb(Industry_id i.Industry_id#c.Year) vce(cluster Industry_id)
outreg2 using industry1.doc, append ctitle(EMPG_B+C)
reghdfe LP c.AI#c.post_t#ibn.Industry_id CS CC, absorb(Industry_id i.Industry_id#c.Year) vce(cluster Industry_id)
outreg2 using industry1.doc, append ctitle(LP_B+C)
reghdfe LQ c.AI#c.post_t#ibn.Industry_id CS CC, absorb(Industry_id i.Industry_id#c.Year) vce(cluster Industry_id)
outreg2 using industry1.doc, append ctitle(LQ_B+C)




