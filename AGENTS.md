# Agent 指南：Vim 配置

## 项目概况
- 本仓库是用户级 Vim 配置目录（通常为 `~/.vim`），不是应用程序项目。
- 主入口是根目录 `vimrc`；其余配置按 Vim runtime 目录结构加载。
- 配置及注释以中文为主，保留插件名、命令名和选项名原文。

## 目录说明
- `vimrc`：全局选项、vim-plug 插件声明、leader 键及通用快捷键。
- `plugin/*.vim`：插件配置，包括 LSP、Airline、字体和 Startify。
- `ftplugin/*.vim`：文件类型专属配置；目前包含汇编设置。
- `after/ftplugin/*.vim`：在 Vim 默认文件类型设置后追加的配置，目前包含汇编和 YAML。
- `dict/*.dict`：汇编及 YAML 字典补全词条。
- `colors/`：颜色方案文件；当前 `vimrc` 使用 `habamax`。
- `plugged/`：vim-plug 安装的第三方插件，不要直接修改。
- `.backup/`、`.swap/`、`.undo/`、`.view/`：运行时数据目录，避免读取、清理或提交。

## 当前主要行为
- `<Space>` 是全局和 local leader，普通模式下空格原有行为被禁用。
- 开启绝对/相对行号和当前行高亮，并尝试恢复上次光标位置。
- 备份、交换文件、持久撤销和窗口视图存放在配置目录下的专用目录。
- `<leader>e` 用于切换 NERDTree。
- LSP 映射在服务附加到 buffer 后设置：`gd` 定义、`K` 悬浮文档、`[d`/`]d` 诊断导航。
- 其他 LSP 映射：`<leader>rn` 重命名、`<leader>ca` 代码操作、`<leader>f` 格式化。
- 另有 `gy`、`gi`、`gdc` 用于类型、实现和声明跳转。
- 汇编使用 4 空格缩进并禁用换行；YAML 使用 2 列 tabstop、缩进折叠和字典补全。
- LSP 服务按可执行文件是否存在动态注册；Java 还依赖 `$JDTLS_HOME` 和 launcher jar。

## 修改约定
- 修改前先阅读相关配置文件，沿用现有 Vimscript 风格并尽量缩小改动范围。
- 文件类型选项优先用 `setlocal`；新增设置时考虑通过 `b:undo_ftplugin` 清理。
- 新增自动命令应放入专属 `augroup`，并先执行 `au!`，避免重复注册。
- 新插件在 `vimrc` 的 `plug#begin()` 与 `plug#end()` 之间声明。
- 未经要求，不要安装或更新插件，也不要进行网络操作。
- LSP 配置应核实命令、参数、filetype 和执行条件；避免误称本机服务必然可用。
- LSP buffer 映射保持 buffer 局部，除非需求明确要求全局映射。
- 不要改动 `plugged/` 中的第三方代码，或处理与任务无关的运行时数据。
- `.backup/` 可能包含敏感文件备份，除非用户明确要求，不要查看其内容。

## 验证
- 可用 Vim 无 UI 模式检查配置加载：`vim -Nu ./vimrc -n -es +'qa!'`。
- 检查变更时运行 `git diff --check` 并审阅 `git diff`。
- 若 Vim、插件或外部 LSP 不可用，说明验证限制；不要混淆环境缺失与配置语法错误。
