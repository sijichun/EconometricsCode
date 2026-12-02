# 计量经济学代码

这是上海对外经贸大学司继春老师研究生课程《高级计量经济学》的配套代码仓库。

## 仓库结构

```
EconometricsCode/
├── code_in_notes/      # 讲义中的 Stata 代码（按章节整理）
│   ├── Chap.1/         # 第 1 章（一元线性回归：拟合与预测）
│   ├── Chap.2/         # 第 2 章（拟合优度与模型选择）
│   ├── ...             # 其他章节
│   ├── Chap.35/        # 第 35 章（离散选择）
│   ├── datasets/       # 数据集（.dta / .csv）
│   └── Run_ALL.do      # 一键运行全部图片生成脚本
└── notebooks/          # 与 code_in_notes 镜像的 PyStata 教学 notebook
    ├── Chap.n/         # 与 code_in_notes/Chap.n 一一对应
    └── PyStata.md      # PyStata 配置与使用说明
```

## 讲义中的 Stata 代码（code_in_notes/）

讲义中展示的 Stata 代码按章节整理在 `Chap.n/` 子目录（n 为 `Main.lyx` 中的实际章号，如 `Chap.1`、`Chap.4`、`Chap.35`；没有代码的章节不建目录，编号无需连续）：

- 每个章节子文件夹中为讲义中使用的 `.do` 文件及其生成的 `.pdf` 图形；
- 数据集统一放在 `code_in_notes/datasets/`；
- 章节目录下的 `.do` 文件通过 `../datasets/<name>.dta` 引用数据；
- [Run_ALL.do](code_in_notes/Run_ALL.do) 只依次运行实际包含 `graph export` 的图片生成脚本；
  仅计算或仅绘图但不导出的脚本不纳入。主脚本使用 `local root = c(pwd)` 逐章切换目录，
  通过独立 Stata/SE 子进程运行图片脚本，并在每个脚本前执行 `graph drop _all`，
  避免长进程图形状态导致批量绘图崩溃。
  本机 Stata/MP 连续绘图仍会出现段错误，
  完整批量验证使用 `xvfb-run -a /opt/Stata/stata-se -b do Run_ALL.do`
  （Stata/SE + Xvfb）；其他机器按安装路径调整。
  `mix_logit_eut_fechner.do` 默认使用 500 次数值积分抽样并执行 `ml maximize`；
  需要快速模型检查时可手动运行 `do mix_logit_eut_fechner.do 50 1`（仅执行 `ml check`）。
  程序内部使用共同随机数，保证重复求值的似然一致。

### 首次运行前的准备

部分示例使用了 Stata 用户命令（如 `reghdfe`、`regife`、`xtabond2`、`outreg2`、`esttab`、`ddml`、`pystacked`、`poivregress`、`lasso` 等），首次运行前可用 `ssc install` 安装：

```stata
ssc install reghdfe
ssc install regife
ssc install xtabond2
ssc install outreg2
ssc install estout
ssc install ddml
ssc install pystacked
ssc install poivregress
ssc install lassopack
```

`Chap.19/ohie_science.do` 还使用 Stata Journal 的 `margte` 命令（`st0331` 包）：

```stata
net install st0331, from("https://www.stata-journal.com/software/sj14-1") replace
```

使用 `pystacked` / `ddml`（基于 Python 的机器学习方法）前，需要把 Stata 的 Python 指向带 `scikit-learn` 的解释器（如 Anaconda）：

```stata
python set exec /opt/Anaconda/bin/python3
```

涉及该环境的 `.do` 文件（如 `Chap.10/ntv_ddml.do`、`Chap.12/ddml_nsw.do`）已在文件头部加入此设置。

## Stata 教学 Notebook（notebooks/）

`notebooks/` 目录提供了与 `code_in_notes/Chap.n` 一一对应的 Jupyter Notebook，通过 **PyStata** 在 Jupyter 中直接运行讲义中的 Stata 代码：

- 每个 notebook 与同名 `.do` 文件一一对应；
- 每个代码单元配有详细中文讲解（命令含义、参数说明、计量原理）；
- 图形由 PyStata 内联显示，省略了 `.do` 中的 `graph export` 命令；
- 环境配置与使用说明见 [notebooks/PyStata.md](notebooks/PyStata.md)。

## 数据说明

- 数据集统一存放于 `code_in_notes/datasets/`，主要包括：
  - `chfs2017_*.dta`：中国家庭金融调查（CHFS）2017 年家庭与个人层面数据子集；
  - `cfps_*.dta`：中国家庭追踪调查（CFPS）数据子集；
  - `quarterlyGDP.dta`、`monthly_PMI.dta`、`stock_price.dta`：宏观与金融时间序列；
  - `Lalonde_nsw/`、`OHIE_QJE.dta`、`NTV_Aggregate_Data_reshaped.dta` 等：经典计量经济学实验/准实验数据；
  - 其他论文复现所用数据。
- `2017中国家庭金融调查问卷.pdf` 是 CHFS 2017 的调查问卷，供查阅变量含义。
