
. clear
. set obs 2000
. gen t = _n


// 参数设定
scalar R1 = 0.05
scalar R2 = 0.2
scalar s1 = 0.2
scalar s2 = 0.7
scalar i1 = 0.01
scalar i2 = 0.02
scalar c = 0.02
scalar a = 3
scalar b = 1.1
scalar L = 0.7
scalar h = 0.3
scalar k = 0.2
scalar x0 = 5
scalar rho = 1


// 初始化两套变量
// 第一套：使用R1
gen f1 = .
gen e1 = .
gen Π1 = .
gen g1 = .
gen eta1 = .
gen r1 = .

// 第二套：使用R2
gen f2 = .
gen e2 = .
gen Π2 = .
gen g2 = .
gen eta2 = .
gen r2 = .

// 初始值
replace f1 = 10 in 1
replace e1 = 100 in 1
replace f2 = 10 in 1
replace e2 = 100 in 1

// 递归计算
quietly {
    forvalues t = 1/1999 {
        local next = `t' + 1
        
        // 计算第一套变量（使用R1）
        local mu1 = a / ln(f1[`t']) + b
        replace eta1 = rho / (`mu1' - rho) in `t' 
        
        local epsilon1 = L / (1 + exp(-k * (ln(f1[`t']) - x0))) + h
        replace r1 = (1 - `epsilon1') * (i1 + c) + `epsilon1' * R1 in `t'
        
        replace Π1 = (r1[`t'] - c - i1) + i1 * f1[`t'] / (eta1[`t'] * e1[`t']) in `t'
        
        replace e1 = (s1*R1 + 1 + s1*eta1[`t']*(R1 - r1[`t'])) * e1[`t'] in `next'
        replace f1 = (1 + s1*i1)*f1[`t'] + s1*(r1[`t'] - i1 - c)*eta1[`t']*e1[`t'] in `next'
        replace g1 = (e1[`next'] + f1[`next'] - e1[`t'] - f1[`t']) / (e1[`t'] + f1[`t']) in `next'
        
        // 计算第二套变量（使用R2）
        local mu2 = a / ln(f2[`t']) + b
        replace eta2 = rho / (`mu2' - rho) in `t' 
        
        local epsilon2 = L / (1 + exp(-k * (ln(f2[`t']) - x0))) + h
        replace r2 = (1 - `epsilon2') * (i1 + c) + `epsilon2' * R1 in `t'
        
        replace Π2 = (r2[`t'] - c - i1) + i1 * f2[`t'] / (eta2[`t'] * e2[`t']) in `t'
        
        replace e2 = (s2*R1 + 1 + s2*eta2[`t']*(R1 - r2[`t'])) * e2[`t'] in `next'
        replace f2 = (1 + s2*i1)*f2[`t'] + s2*(r2[`t'] - i1 - c)*eta2[`t']*e2[`t'] in `next'
        replace g2 = (e2[`next'] + f2[`next'] - e2[`t'] - f2[`t']) / (e2[`t'] + f2[`t']) in `next'
    }
}

// 创建ln(f)变量
gen ln_f1 = ln(f1)
gen ln_f2 = ln(f2)


twoway (line g1 t if t>1, lcolor(blue) lwidth(medthick)) (line g2 t if t>1, lcolor(red) lwidth(medthick)), title("不同R值下的经济增长率(g)对比") xtitle("时间(t)") ytitle("经济增长率(g)") legend(order(1 "R=0.05" 2 "R=0.2")) note("蓝色: R1=0.05, 红色: R2=0.2")


twoway (line ln_f1 t if t>1, lcolor(blue) lwidth(medthick)) (line ln_f2 t if t>1, lcolor(red) lwidth(medthick)), title("不同R值下的ln(金融资产)对比")  xtitle("时间(t)") ytitle("ln(f)") legend(order(1 "R=0.05" 2 "R=0.2"))


twoway (line Π1 t if t>1, lcolor(blue) lwidth(medium)) (line Π2 t if t>1, lcolor(red) lwidth(medium)),  title("不同R值下的利润率(Π)对比") xtitle("时间(t)") ytitle("利润率(Π)") legend(order(1 "R=0.05" 2 "R=0.2"))


