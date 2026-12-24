clear
set more off
** 在 EconometricsCode/code_in_notes 目录下运行本文件
** 仅运行实际包含 graph export 的图片生成脚本；仅计算或仅绘图但不导出的脚本不纳入
** 各章节代码已按 Main.lyx 的实际章号分类到 Chap.n 子文件夹
local root = c(pwd)

** Chap.1 OLS_fitting
cd "`root'/Chap.1"

do reg_one_variate.do

do predict_log.do

** Chap.3 Fitting_other_method
cd "`root'/Chap.3"

do local_poly_cv.do

** Chap.4 GLM
cd "`root'/Chap.4"

do qreg_simulate.do

do logit_and_roc.do

do nls_mpc.do

do qreg_outlier.do

do qreg_consump.do

** Chap.5 MachineLearning
cd "`root'/Chap.5"

do lasso_and_ridge_shrinkage.do

** Chap.8 OLS_control
cd "`root'/Chap.8"

do quadratic.do

** Chap.11 Rubin_experiment
cd "`root'/Chap.11"

do fisher_exact_p.do

** Chap.15 DID
cd "`root'/Chap.15"

do hcw_lasso.do

do did_newspaper.do

** Chap.26 TimeSeries
cd "`root'/Chap.26"

do quarterly_gdp.do

do daily_stock_price.do

do gdp_growth.do

do stock_return.do

do stochastic_path.do

do auto_corr_gdp.do

do auto_corr_stock.do

** Chap.27 ARMA
cd "`root'/Chap.27"

do simulate_ma.do

do simulate_ar.do

do simulate_arma.do

do simulate_causal.do

do predicting_arma.do

** Chap.28 ARMA_Est
cd "`root'/Chap.28"

do arma_model_selection.do

** Chap.29 ARCH
cd "`root'/Chap.29"

do simulate_arch.do

do stock_return_facts.do

do arch_est.do

** Chap.30 Unit_Root
cd "`root'/Chap.30"

do ts_detrend.do

do simulate_unit_root.do

do simulate_rw_coef.do

cd "`root'"
