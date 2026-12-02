clear
set more off
** 在 EconometricsCode/code_in_notes 目录下运行本文件
** 仅运行实际包含 graph export 的图片生成脚本；仅计算或仅绘图但不导出的脚本不纳入
** 各章节代码已按 Main.lyx 的实际章号分类到 Chap.n 子文件夹
local root = c(pwd)

** 每个图片脚本使用独立的 Stata/SE 子进程，避免长进程图形状态相互影响
cap program drop run_export_script
program define run_export_script
	args filename
	shell /opt/Stata/stata-se -b do "`filename'"
end

** Chap.1 OLS_fitting
cd "`root'/Chap.1"
graph drop _all
run_export_script reg_one_variate.do
graph drop _all
run_export_script predict_log.do

** Chap.3 Fitting_other_method
cd "`root'/Chap.3"
graph drop _all
run_export_script local_poly_cv.do

** Chap.4 GLM
cd "`root'/Chap.4"
graph drop _all
run_export_script qreg_simulate.do
graph drop _all
run_export_script logit_and_roc.do
graph drop _all
run_export_script nls_mpc.do
graph drop _all
run_export_script qreg_outlier.do
graph drop _all
run_export_script qreg_consump.do

** Chap.5 MachineLearning
cd "`root'/Chap.5"
graph drop _all
run_export_script lasso_and_ridge_shrinkage.do

** Chap.8 OLS_control
cd "`root'/Chap.8"
graph drop _all
run_export_script quadratic.do

** Chap.11 Rubin_experiment
cd "`root'/Chap.11"
graph drop _all
run_export_script fisher_exact_p.do

** Chap.15 DID
cd "`root'/Chap.15"
graph drop _all
run_export_script hcw_lasso.do
graph drop _all
run_export_script did_newspaper.do

** Chap.26 TimeSeries
cd "`root'/Chap.26"
graph drop _all
run_export_script quarterly_gdp.do
graph drop _all
run_export_script daily_stock_price.do
graph drop _all
run_export_script gdp_growth.do
graph drop _all
run_export_script stock_return.do
graph drop _all
run_export_script stochastic_path.do
graph drop _all
run_export_script auto_corr_gdp.do
graph drop _all
run_export_script auto_corr_stock.do

** Chap.27 ARMA
cd "`root'/Chap.27"
graph drop _all
run_export_script simulate_ma.do
graph drop _all
run_export_script simulate_ar.do
graph drop _all
run_export_script simulate_arma.do
graph drop _all
run_export_script simulate_causal.do
graph drop _all
run_export_script predicting_arma.do

** Chap.28 ARMA_Est
cd "`root'/Chap.28"
graph drop _all
run_export_script arma_model_selection.do

** Chap.29 ARCH
cd "`root'/Chap.29"
graph drop _all
run_export_script simulate_arch.do
graph drop _all
run_export_script stock_return_facts.do
graph drop _all
run_export_script arch_est.do

** Chap.30 Unit_Root
cd "`root'/Chap.30"
graph drop _all
run_export_script ts_detrend.do
graph drop _all
run_export_script simulate_unit_root.do
graph drop _all
run_export_script simulate_rw_coef.do

cd "`root'"
