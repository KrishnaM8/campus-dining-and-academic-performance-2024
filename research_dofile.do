* The code given below was for one of my research projects titled, "The Role of Campus Dining Factors on Shaping Student Academic Performace at Shiv Nadar Universtiy", exploring the relationship of campus dining quality, frequency, and environment on academic performance using ordered logit regression in STATA, with a sample of 500 students. 
* I developed an Academic Performance Index (API) by normalizing survey data, revealing significant positive correlations between dining hall factors, student GPA and attendance.





* Import the source data excel file
import excel "/Users/a91733/Downloads/SD/eco483_sourcedata.xlsx", firstrow clear 

* Install necessary packages to export tables
ssc install asdoc 
ssc install estout 

*Label variables 

label variable PID "Person ID"
label variable Year_st "Year of Study"
label variable income "Income level"
label variable health_consc "Level of Health consciousness"
label variable meal_freq "Frequency of meals per day"
label variable dh_pref "Preference of Dining Hall"
label variable meal_qual "Quality of meals perception"
label variable a_la_carte"A la carte services used often"
label variable Dh_env "Environemt of Dining Hall perception"
label variable non_dh "Frequency of Non-DH sources per week"
label variable perc_attend "Perception of attendance criteria"
label variable act_attend"Actual attendance scenario"
label variable perc_material "Perception of course material engagibility"
label variable act_material "Actual material engagibiity"
label variable perc_grade "Perception of Grade scoring"
label variable act_grade "Actual Grade scenario"

* Data cleaning Process
* Transforming meal_freq into an ordinal variable with numeric codes
replace meal_freq = "4" if meal_freq == "More than 3"
destring meal_freq, replace

* Transforming Year_st into an ordinal variable with numeric codes 
replace Year_st = "1" if Year_st == "Year 2"
replace Year_st = "2" if Year_st == "Year 3"
replace Year_st = "3" if Year_st == "Year 4"
destring Year_st, replace

* Transforming income into an ordinal variable with numeric codes 
replace income = "1" if income == "Less than 5,000 rupees"
replace income = "2" if income == "5,001 - 8,000 rupees"
replace income = "3" if income == "8,001 - 10,000 rupees"
replace income = "4" if income == "10,000 rupees +"
destring income, replace

* Transforming dh_pref into an ordinal variable with numeric codes
replace dh_pref = "1" if dh_pref == "DH1"
replace dh_pref = "2" if dh_pref == "DH2"
replace dh_pref = "3" if dh_pref == "DH3"
destring dh_pref, replace

* Transforming a_la_carte into an ordinal variable with numeric codes 
replace a_la_carte = "1" if a_la_carte == "1"
replace a_la_carte = "1" if a_la_carte == "Yes"
replace a_la_carte = "2" if a_la_carte == "No"
destring a_la_carte, replace

* Transforming non_dh into an ordinal variable with numeric codes
replace non_dh = "1" if non_dh == "0-1 times per week"
replace non_dh = "2" if non_dh == "2-3 times per week"
replace non_dh = "3" if non_dh == "4-5 times per week"
replace non_dh = "4" if non_dh == "More than 5 times per week"
destring non_dh, replace

* Correcting the ordering of numerical codes
replace perc_attend = 6 - perc_attend

* Generating normalised values for perc_attend variable's observations
gen norm_perc_attend = (perc_attend - 1) / (5 - 1)

* Transforming act_attend into an ordinal variable with numeric codes
replace act_attend = "1" if act_attend == "None"
replace act_attend = "2" if act_attend == "1-2 courses"
replace act_attend = "3" if act_attend == "3-4 courses"
replace act_attend = "4" if act_attend == "All courses"
destring act_attend, replace

* Generating normalised values for act_attend variables's observations
gen norm_act_attend = (act_attend - 1) / (4 - 1)

* Taking the mean avaergae of the indicators to get the normalised values for the Attendance dimension 
gen norm_attend = (norm_perc_attend + norm_act_attend) / 2

* Generating normalised values for per_attend variables's observations
gen norm_perc_material = (perc_material - 1) / (5 - 1)
gen norm_act_material = (act_material - 1) / (5 - 1)
gen norm_material = ( norm_perc_material + norm_act_material) / 2
gen norm_perc_grade = (perc_grade - 1) / (5 - 1)
replace act_grade = "1" if act_grade == "Less than 6"
replace act_grade = "2" if act_grade == "6 to 7"
replace act_grade = "4" if act_grade == "Above 8"
replace act_grade = "3" if trim(act_grade) == "7 to 8"
destring act_grade, replace
gen norm_act_grade = (act_grade - 1) / (4 - 1)
gen norm_grade = ( norm_perc_grade + norm_act_grade) / 2
gen API = ( norm_attend+ norm_material+ norm_grade)/3

histogram API 
graph save Graph "/Users/a91733/Downloads/SD/API _Graph.gph", replace 
estpost summarize API, detail
esttab using percentiles_API.tex, cells(mean p25 p50 p75) replace tex 
gen api_category = .
replace api_category = 1 if API < 0.4375
replace api_category = 2 if API >= 0.4375 & API <= 0.7291
replace api_category = 3 if API > 0.7291

* Testing logit model 
ologit api_category meal_qual meal_freq Dh_env income Year_st non_dh 
predict x1, outcome(1)
predict x2, outcome(2) 
predict x3, outcome(3)

gen resid_logit =. 
replace resid_logit = api_category - x1 if api_category ==1 
replace resid_logit = api_category - x2 if api_category ==2 
replace resid_logit = api_category - x3 if api_category ==3
qnorm resid_logit
graph save Graph "/Users/a91733/Downloads/SD/Graph_qnorm_logit .gph", replace
asdoc sktest resid_logit, save(resid_logit.tex) 


*Testing probit model 
oprobit api_category meal_qual meal_freq Dh_env income Year_st non_dh 
predict y1, outcome(1)
predict y2, outcome(2) 
predict y3, outcome(3)

gen resid_probit =. 
replace resid_probit = api_category - y1 if api_category ==1 
replace resid_probit = api_category - y2 if api_category ==2 
replace resid_probit = api_category - y3 if api_category ==3
qnorm resid_probit
graph save Graph "/Users/a91733/Downloads/SD/Graph_qnorm_probit.gph", replace 
asdoc sktest resid_probit, save(resid_probit.tex)


*Regression with controls 
oprobit api_category meal_qual meal_freq Dh_env income Year_st non_dh 
eststo main_reg 
esttab main_reg using "Probit_regression.tex", se replace 
asdoc margins, dydx(*) save(margins_reg.tex) replace 

*Sensitivity Analysis 
* 1) Regression without controls
oprobit api_category meal_qual meal_freq Dh_env 
eststo nocont
esttab nocont using "reg_nocont.tex", se replace 

* 2) Individual tests 
oprobit api_category meal_qual 
eststo model1 
oprobit api_category meal_freq 
eststo model2
oprobit api_category Dh_env 
eststo model3
esttab model1 model2 model3 using "Sensitivity.tex", se replace 

*Correlation analysis between Dining Hall preferences and variables of interest
gen dh_pref_DH1 =. 
replace dh_pref_DH1 = 1 if dh_pref  == 1 
gen dh_pref_DH2 =. 
replace dh_pref_DH2 = 1 if dh_pref == 2 
gen dh_pref_DH3 =. 
replace dh_pref_DH3 = 1 if dh_pref == 3
replace dh_pref_DH1 = 0 if missing(dh_pref_DH1)
replace dh_pref_DH2 = 0 if missing(dh_pref_DH2)
replace dh_pref_DH3 = 0 if missing(dh_pref_DH3)
asdoc corr meal_freq meal_qual Dh_env dh_pref_DH1 dh_pref_DH2 dh_pref_DH3, save(corr_analysis.tex) replace 

* Correlation matrix 
asdoc corr Year_st income health_consc meal_freq dh_pref meal_qual a_la_carte Dh_env non_dh API, save(corr_matrix.tex) 




