# RamenThesis v1.0

> 欢迎大家提建议，一起维护该模板！

A non-official LaTeX template for Donghua University ("拉面大学") Undergraduate Thesis（东华大学本科毕业论文（设计）非官方 LaTeX 模板，文档类 `dhuthesis.cls`）。

依据《毕业论文（设计）通用模板（2025版）》（校方 Word 模板 XML 实测参数）编写，力求在版面结构、字体字号、章节样式与参考文献格式上与官方规范保持一致。

![RamenThesis v1.0 样式总览](static/style-preview.png)

## 免责声明

本模板为作者开源免费编写制作，由于个人精力与各学院细则差异，难免存在疏漏之处。**本人不对通过本模板撰写的毕业论文能否通过学院或学校的格式审查作任何明示或暗示的保证。** 编译后的文档是否符合毕业论文的格式要求，请使用者结合所在学院的最新规范自行核对判断。

## 文件结构

```text
RamenThesis/
├── dhuthesis.cls         % 文档类（全部版式实现）
├── main.tex              % 官方 2025 模板极简论文骨架
├── main.pdf              % 极简骨架编译成品（12 页）
├── demo.tex              % 综合功能展示示例（推荐先浏览）
├── demo.pdf              % 综合示例编译成品（14 页）
├── ref.bib               % 参考文献示例（GB/T 7714-2015）
└── static/
    ├── dhulogo-red.png   % 红色校徽横幅（封面与页眉默认使用）
    ├── logo/             % 东华大学校徽与部分学院标识资源
    ├── sign-student.png  % 学生手写签名示例图
    ├── sign-advisor.png  % 指导教师手写签名示例图
    └── style-preview.png % 样式总览图（由 demo.pdf 导出）
```

## 环境与字体说明

- **TeX 发行版与引擎**：建议使用 TeX Live 2023 及以上版本或最新 MiKTeX，**必须使用 `XeLaTeX` 编译**（依赖 `ctex`、`xeCJK` 与 `gbt7714` 等宏包）。
- **默认字体（Windows）**：正文中文字体优先使用系统自带宋体（`SimSun`）、黑体（`SimHei`）、楷体（`KaiTi`），西文使用 `Times New Roman`。
- **代码字体**：`listings` 代码抄录优先使用 `CodeNewRoman Nerd Font Mono`，若系统未安装则自动回退至 `Courier New`。
- **非 Windows / Overleaf 环境**：模板已通过 `\IfFontExistsTF` 做字体存在性回退；在 Linux / macOS / Overleaf 上建议显式传入字体集选项（如 `\documentclass[fontset=fandol]{dhuthesis}`），或将 Windows 字体文件上传至项目根目录。

## 快速开始与编译

### 1. 编译命令

推荐在仓库根目录使用命令行依次执行（完整解析目录、交叉引用与参考文献）：

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

使用 TeX Live 时也可一键运行 `latexmk -xelatex main.tex`。若要编译综合示例，将上述 `main` 替换为 `demo` 即可。

### 2. 配置论文元信息（`\dhuset`）

在导言区通过 `\dhuset{...}` 统一设置封面、页眉与声明页信息：

```latex
\dhuset{
  titlecn     = {论文中文题目},
  titleen     = {English Title of the Thesis},
  school      = {信息与智能科学学院},
  major       = {计算机科学与技术},
  name        = {张三},
  sid         = {27780609},
  advisor     = {李四\ 教授},
  submitdate  = {2778年6月9日},
  % 以下为可选配置（声明页、授权书签名与保密设置）
  % logo        = {static/dhulogo-red.png},
  % studentsign = {static/sign-student.png},
  % advisorsign = {static/sign-advisor.png},
  % confidential= {true},   % true 勾选“保密”，false 勾选“不保密”，省略则均不勾选
  % secretyear  = {1069},   % 保密论文解密年限
  % signyear    = {2778},
  % signmonth   = {6},
  % signday     = {9},
}
```

### 3. 文档骨架

```latex
\makecover                          % 封面（无页眉页脚）
\makestatement                      % 学术诚信声明
\makeauthorization                  % 版权使用授权书
\frontmatter                        % 前置部分：大写罗马页码 I 起

\begin{abstractcn}                  % 中文摘要
摘要正文……
\cnkeywords{关键词一，关键词二，关键词三，关键词四}
\end{abstractcn}

\begin{abstracten}                  % 英文摘要（英文题目自动全大写）
Write the abstract ...
\enkeywords{keyword one, keyword two, keyword three, keyword four}
\end{abstracten}

\tableofcontents                    % 目录

\mainmatter                         % 正文：阿拉伯页码从 1 起
\chapter{绪论}
正文……引用文献用中括号上标注\cite{lv1995}。

\bibliographystyle{gbt7714-numeric} % GB/T 7714-2015，\cite 自动上标
\bibliography{ref}

\chapterunnum{附录}                 % 无编号章：另起一页、进目录
附录内容……

\chapterunnum{致谢}
致谢格式同正文。

\begin{foreignoriginal}             % 外文原文及译文：有页眉、无页码、不进目录
（原文 1 万印刷符号以上……）
\end{foreignoriginal}
```

## 常见错误及解决方法

1. **中文显示乱码或无法识别汉字**：请确认所有 `.tex` 与 `.bib` 文件均保存为 `UTF-8` 编码，且编译器选择 `XeLaTeX`（不要使用 `pdfLaTeX`）。
2. **提示缺少字体**：Windows 下若缺少 `CodeNewRoman Nerd Font Mono`，代码环境会自动回退至 `Courier New`，可忽略；Linux / Overleaf 环境请改用 `\documentclass[fontset=fandol]{dhuthesis}` 或上传 `simsun.ttc`、`simhei.ttf`、`simkai.ttf`、`times.ttf` 等字体。
3. **参考文献显示 `[?]` 或末尾无参考文献列表**：说明未运行 `bibtex`，请按 `xelatex` -> `bibtex` -> `xelatex` -> `xelatex` 顺序执行。部分 Windows + MiKTeX 环境下 `latexmk -xelatex` 可能出现 `Can't spawn "bibtex ..."` 报错，此时请改用手动四步命令或 VS Code LaTeX Workshop 的 `xelatex -> bibtex -> xelatex*2` 编译链。

## 版式要点（与官方模板对比）

| 项 | 实现 |
|---|---|
| 页面 | A4，上下 2.54 cm，左右 3.17 cm |
| 正文 | 小四宋体 / Times New Roman，1.5 倍行距，首行缩进 2 字符 |
| 章标题 | 黑体三号居中；正文各章接排，不强制另起一页 |
| 节标题 | 黑体四号：二级顶格，三、四级首行缩进 2 字符 |
| 页眉 | 红色校徽（77.3 pt）+ 居中论文题目（黑体小五），自摘要起 |
| 页码 | 摘要起大写罗马 I；正文起阿拉伯 1；外文译文有页眉无页码 |
| 图表 | 表题在表上、图题在图下，编号紧排（如 `表2-1`、`图3-1`），按章编号 |
| 表格 | 三线表（`booktabs`），无竖线 |
| 公式 | 居中，编号圆括号行末右对齐，按章编号（如 `(2-1)`） |
| 引注与参考文献 | `gbt7714` 宏包，`\cite` 自动上标 `[1]` / `[2-3]`，GB/T 7714-2015 格式 |
| 目录 | 点线前导，逐级缩进，前置部分不编入目录 |

> 已知差异：Word 的行网格（15.6 pt）使部分页面比 LaTeX 版略紧凑，属正常排版差异；`main.tex` 中的插图为占位提示，实际使用时请替换为 `\includegraphics`。

## 致谢

- 感谢 MathICU 开源的 [lixinthesis](https://mathicu.github.io/lixinthesis/) 模板提供的优秀排版范式与工程参考；
- 感谢 [3000ye/dhuBachelor](https://github.com/3000ye/dhuBachelor) 东华大学学士毕业论文 LaTeX 模板提供的有益借鉴；
- 感谢 2023 级狐狸同学整理的东华大学本科毕业论文规范文档与示例资源。
