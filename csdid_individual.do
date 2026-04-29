set more off

global ipumsdta "C:\Users\mogo1\OneDrive - Towson University\Academics\Courses_Spring2026\ECON643_ImpactEval\IPUMS Data"

use "$ipumsdta\IPUMSClean.dta", clear


***********************
* Full sample
***********************
preserve

collapse (mean) govt age sex race hhincome [iw=asecwt], by(city year black_mayor)

xtset city year

csdid govt age sex race hhincome, ivar(city) time(year) gvar(black_mayor) method(drimp)

csdid_plot, group(1974) title("Event Study: Atlanta & Detroit")
graph export "$ipumsdta\eventstudy_1974_cov.png", replace

csdid_plot, group(1987) title("Event Study: Baltimore")
graph export "$ipumsdta\eventstudy_1987_cov.png", replace

csdid_estat simple

restore


***********************
* Black workers only
***********************
preserve

keep if race == 200

collapse (mean) govt age sex hhincome [iw=asecwt], by(city year black_mayor)

xtset city year

csdid govt age sex hhincome, ivar(city) time(year) gvar(black_mayor) method(drimp)

csdid_plot, group(1974) title("Event Study: Black Workers in Atlanta & Detroit")
graph export "$ipumsdta\eventstudyblack_1974_cov.png", replace

csdid_plot, group(1987) title("Event Study: Black Workers in Baltimore")
graph export "$ipumsdta\eventstudyblack_1987_cov.png", replace

csdid_estat simple

restore
