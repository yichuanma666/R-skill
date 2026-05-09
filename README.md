# R Research Skill

这是一个面向科研数据分析的 Codex skill，用于辅助完成 R 语言科研工作流，包括数据清洗、统计建模、可视化、可重复分析、Quarto/R Markdown 报告和论文级表格/图形输出。

## 目录结构

```text
F:\R-skill
  README.md
  r-research\
    SKILL.md
    agents\
      openai.yaml
    references\
      statistics.md
      tidyverse-ggplot.md
      reproducible-projects.md
      reporting.md
    scripts\
      init_research_project.R
```

## Skill 内容

- `SKILL.md`：主说明文件，定义 skill 的触发场景、R 科研分析流程、默认实现原则和质量检查。
- `references/statistics.md`：统计方法选择、模型诊断、效应量、不确定性和报告规范。
- `references/tidyverse-ggplot.md`：数据导入、整理、连接检查、缺失值处理和 ggplot2 出图建议。
- `references/reproducible-projects.md`：R 项目结构、`renv`、Quarto/R Markdown、路径管理和验证命令。
- `references/reporting.md`：论文级表格、图形、图注和统计结果表述。
- `scripts/init_research_project.R`：生成标准 R 科研项目骨架的脚本。

## 安装到 Codex

把 `r-research` 文件夹复制到 Codex skills 目录：

```powershell
Copy-Item -Recurse -Force F:\R-skill\r-research C:\Users\MYC\.codex\skills\r-research
```

安装后可以用下面的方式显式调用：

```text
Use $r-research to analyze an experimental dataset in R and produce reproducible statistical results.
```

## 使用项目初始化脚本

本机 Rscript 路径：

```powershell
C:\Program Files\R\R-4.6.0\bin\Rscript.exe
```

创建一个新的 R 科研项目：

```powershell
& 'C:\Program Files\R\R-4.6.0\bin\Rscript.exe' F:\R-skill\r-research\scripts\init_research_project.R --path F:\R-skill\my-study --quarto
```

如果已把 R 加入 PATH，也可以直接运行：

```powershell
Rscript F:\R-skill\r-research\scripts\init_research_project.R --path F:\R-skill\my-study --quarto
```

可选参数：

- `--path <dir>`：目标项目目录。
- `--quarto`：创建 `reports/analysis.qmd`。
- `--renv`：如果本机安装了 `renv`，初始化项目级 R 依赖环境。

## 验证

skill 结构校验命令：

```powershell
python C:\Users\MYC\.codex\skills\.system\skill-creator\scripts\quick_validate.py F:\R-skill\r-research
```

当前校验结果：

```text
Skill is valid!
```

脚本也已用 R 4.6.0 做过运行验证，可以成功生成测试项目骨架。
