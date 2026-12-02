clear
set more off
** 在 EconometricsCode/code_in_notes 目录下运行本文件
** 各章节代码已按 Main.lyx 的实际章号分类到 Chap.n 子文件夹
local root = c(pwd)

** Chap.1 OLS_fitting
cd "`root'/Chap.1"
graph drop _all
do reg_one_variate.do
graph drop _all
do predict_log.do
graph drop _all
do partioned_regression.do
graph drop _all
do reg_with_dummies.do
graph drop _all
do reg_with_dummy.do

** Chap.2 OLS_model_selec
cd "`root'/Chap.2"
graph drop _all
do cross_validation_reg.do
graph drop _all
do model_selection.do

** Chap.3 Fitting_other_method
cd "`root'/Chap.3"
graph drop _all
do local_poly_cv.do
graph drop _all
do local_constant.do
graph drop _all
do local_linear.do
graph drop _all
do local_polynomial.do

** Chap.4 GLM
cd "`root'/Chap.4"
graph drop _all
do qreg_simulate.do
graph drop _all
do logit_and_roc.do
graph drop _all
do nls_mpc.do
graph drop _all
do qreg_outlier.do
graph drop _all
do log_of_gravity.do
graph drop _all
do qreg_consump.do
graph drop _all
do qreg_with_dummy.do

** Chap.5 MachineLearning
cd "`root'/Chap.5"
graph drop _all
do lasso_and_ridge_shrinkage.do

** Chap.7 OLS_estimation
cd "`root'/Chap.7"
graph drop _all
do heteroscedasticity.do

** Chap.8 OLS_control
cd "`root'/Chap.8"
graph drop _all
do quadratic.do
graph drop _all
do aging_transformation.do
graph drop _all
do demean.do
graph drop _all
do jia2024.do
graph drop _all
do ols_fe_ntv.do
graph drop _all
do simpson_paradox.do
graph drop _all
do simulate_fe.do

** Chap.9 OLS_testing
cd "`root'/Chap.9"
graph drop _all
do chow_test.do
graph drop _all
do multi_collinearity.do
graph drop _all
do ohie_qje_test_one.do
graph drop _all
do oneway_anova.do
graph drop _all
do test_jointly_ntv.do
graph drop _all
do white_hetero.do
graph drop _all
do bootstrap_student.do

** Chap.10 DML_selection
cd "`root'/Chap.10"
graph drop _all
do ntv_ddml.do
graph drop _all
do ntv_double_selec.do

** Chap.11 Rubin_experiment
cd "`root'/Chap.11"
graph drop _all
do fisher_exact_p.do
graph drop _all
do experiment_reg_hetero.do

** Chap.12 Matching
cd "`root'/Chap.12"
graph drop _all
do ddml_nsw.do
graph drop _all
do covatiates_balancing.do
graph drop _all
do ipw_doubly_robust.do
graph drop _all
do matching.do
graph drop _all
do matching_nonexp.do
graph drop _all
do matching_psm.do
graph drop _all
do propensity_score.do

** Chap.13 System
cd "`root'/Chap.13"
graph drop _all
do fixed_effects_ntv.do
graph drop _all
do ohie_qje_joint_test.do

** Chap.14 Linear_panel
cd "`root'/Chap.14"
graph drop _all
do linear_panel_fd.do
graph drop _all
do linear_panel_fe.do
graph drop _all
do linear_panel.do
graph drop _all
do linear_panel_fd_np.do
graph drop _all
do linear_panel_fe_ntv.do

** Chap.15 DID
cd "`root'/Chap.15"
graph drop _all
do hcw_lasso.do
graph drop _all
do DID_disease.do
graph drop _all
do DID_divorce_event_study.do
graph drop _all
do did_newspaper.do
graph drop _all
do HCW.do

** Chap.17 IV
cd "`root'/Chap.17"
graph drop _all
do CivilConflict.do
graph drop _all
do lasso_iv.do

** Chap.18 Panel_System_IV
cd "`root'/Chap.18"
graph drop _all
do panel_dynamic.do

** Chap.19 LATE
cd "`root'/Chap.19"
graph drop _all
do ohie_qje.do
graph drop _all
do ohie_science.do

** Chap.20 RD
cd "`root'/Chap.20"
graph drop _all
do RD_r_and_d.do
graph drop _all
do rd_fuzzy_pmgsy.do

** Chap.25 Test_method
cd "`root'/Chap.25"
graph drop _all
do wald_ols.do

** Chap.26 TimeSeries
cd "`root'/Chap.26"
graph drop _all
do quarterly_gdp.do
graph drop _all
do daily_stock_price.do
graph drop _all
do gdp_growth.do
graph drop _all
do stock_return.do
graph drop _all
do stochastic_path.do
graph drop _all
do auto_corr_gdp.do
graph drop _all
do auto_corr_stock.do

** Chap.27 ARMA
cd "`root'/Chap.27"
graph drop _all
do simulate_ma.do
graph drop _all
do simulate_ar.do
graph drop _all
do simulate_arma.do
graph drop _all
do simulate_causal.do
graph drop _all
do invertibility_ma.do
graph drop _all
do predicting_arma.do

** Chap.28 ARMA_Est
cd "`root'/Chap.28"
graph drop _all
do arma_model_selection.do
graph drop _all
do ts_mean.do
graph drop _all
do ts_ols_and_nl_of_pre_autocorr.do
graph drop _all
do ts_regress.do
graph drop _all
do ts_regress_lag_y.do
graph drop _all
do ljung-box_test.do

** Chap.29 ARCH
cd "`root'/Chap.29"
graph drop _all
do simulate_arch.do
graph drop _all
do stock_return_facts.do
graph drop _all
do arch_est.do

** Chap.30 Unit_Root
cd "`root'/Chap.30"
graph drop _all
do ts_detrend.do
graph drop _all
do simulate_unit_root.do
graph drop _all
do simulate_rw_coef.do
graph drop _all
do ts_detrend_diff.do
graph drop _all
do simulate_sprious.do

** Chap.32 Discrete_response
cd "`root'/Chap.32"
graph drop _all
do mlogit_employ.do

** Chap.34 Nonliner_panel
cd "`root'/Chap.34"
graph drop _all
do panel_binary.do

** Chap.35 Discrete_choice
cd "`root'/Chap.35"
graph drop _all
do binary_logit_eut.do
graph drop _all
do binary_logit_eut_fechner.do
graph drop _all
do binary_logit_eut_fechner_hetero.do
graph drop _all
do binary_logit_lottery.do
graph drop _all
do binary_logit_mle.do
graph drop _all
do conditional_logit_simu.do
graph drop _all
** 批量冒烟测试用50次抽样并执行ml check；单独运行默认500次并完整估计
do mix_logit_eut_fechner.do 50 1

cd "`root'"
