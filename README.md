# 中国科学技术大学学位论文中期报告 LaTeX 模板

- `main.tex`：唯一需要编辑的文件，填写报告内容并组织六个页面。
- `format.tex`：版式、字体、表格、容量检查和自动跨页实现，请勿修改。
- `main.pdf`：使用空白字段编译得到的模板预览（编译验证后生成）。

## 编译

必须使用 XeLaTeX。下面命令假定 PowerShell 当前位于本项目根目录；如果已经位于
`thesis_midterm_ustc` 目录，则直接运行第二行即可：

```powershell
Set-Location .\thesis_midterm_ustc
xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
```

如已安装 `latexmk`，也可运行：

```powershell
latexmk -xelatex -halt-on-error main.tex
```

模板依赖 Windows 常见字体：Times New Roman、等线、黑体、宋体、仿宋、楷体、微软雅黑、华文行楷和华文楷体。

## 填写方法

只修改 `main.tex` 中的 `\USTCMidtermSet...` 命令参数，并以 UTF-8 保存文件。多段正文可在花括号内用空行或 `\par` 分段。例如：

```tex
\USTCMidtermSetOverallProgress{%
第一段正文，当前完成度为 95\%。

第二段正文。
}
```

LaTeX 特殊字符需转义，例如 `95\%`、`A\&B`、`C\#`、`x\_1`、`\{x\}`。未经转义的 `%` 会注释其后的整行，常导致 `Runaway argument`。

`ThesisTitle` 用于封面，`TitleCN` 用于简况页和评审表；两者通常填写相同的中文论文题目，但保留为独立字段以兼容原模板。

可填写的 setter 如下（名称中的大小写请保持不变）：

| 内容 | setter | 使用页面 |
| --- | --- | --- |
| 封面论文题目 | `\USTCMidtermSetThesisTitle` | 1 |
| 姓名、学号、性别 | `\USTCMidtermSetStudentName`、`\USTCMidtermSetStudentID`、`\USTCMidtermSetGender` | 1、3、6 |
| 导师、第二导师 | `\USTCMidtermSetAdvisor`、`\USTCMidtermSetSecondAdvisor` | 1、6 |
| 院系、专业、研究方向、日期 | `\USTCMidtermSetDepartment`、`\USTCMidtermSetMajor`、`\USTCMidtermSetResearchArea`、`\USTCMidtermSetFormDate` | 1、6 |
| 简况页题目/关键词 | `\USTCMidtermSetTitleCN`、`\USTCMidtermSetTitleEN`、`\USTCMidtermSetKeywordsCN`、`\USTCMidtermSetKeywordsEN` | 3 |
| 摘要 | `\USTCMidtermSetAbstract` | 3 |
| 工作进展与重难点 | `\USTCMidtermSetOverallProgress`、`\USTCMidtermSetDifficultyAnalysis` | 4 |
| 研究成果与下一步安排 | `\USTCMidtermSetResearchOutputs`、`\USTCMidtermSetNextPlan` | 5 |
| 科研项目、导师意见、评审小组意见 | `\USTCMidtermSetResearchProjects`、`\USTCMidtermSetAdvisorOpinion`、`\USTCMidtermSetReviewOpinion` | 6 |

学生类别、培养方式以及评审结论区域保留为原表的纸面复选框，打印后手工勾选；本模板不把它们伪装成可交互的 PDF 表单。

## 分页与容量

- 第 4 页“论文工作进展”和第 5 页“成果与后续安排”采用自适应流式布局；内容超过原固定框后会自动切换到可分页边框，并把后续页面顺延。
- 第 3 页摘要和第 6 页两处意见区必须保持原表固定容量；超出时编译会明确报错，避免文字越框。
- 单行字段（封面信息、姓名、学号等）过长时也会报错或预警。
- 会被预排测量的长字段应只放普通文本、段落、列表和常规公式；不要放浮动体、脚注、计数器修改、写文件命令等带副作用的内容。
