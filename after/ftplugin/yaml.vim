" ============================================================
" YAML / Kubernetes 用户补充配置（after/ftplugin）
"
" 官方 $VIMRUNTIME/ftplugin/yaml.vim 已经设了：
"   comments=:#  commentstring=#\ %s  expandtab
"   formatoptions-=t formatoptions+=croql
"   shiftwidth=2 softtabstop=2
" 这里只补它没有的，不重复设置。
" ============================================================

" tabstop 与 shiftwidth 对齐（官方没设 ts，默认 8 会让 :retab 出错）
setlocal tabstop=2

" 行首 # 和冒号后不要自动缩进（否则 YAML 列表会被越推越深）
setlocal indentkeys-=0# indentkeys-=<:>

" 按缩进折叠，默认全展开
setlocal foldmethod=indent
setlocal foldlevel=99

" K8s / Docker 字典补全
" 用 expand() 展开 ~；file? 检查；index() 去重，保证重复加载不会堆积路径
let s:yaml_dict = expand('~/.vim/dict/yaml.dict')
if filereadable(s:yaml_dict)
      \ && index(split(&l:dictionary, ','), s:yaml_dict) < 0
  let &l:dictionary = empty(&l:dictionary)
        \ ? s:yaml_dict
        \ : &l:dictionary . ',' . s:yaml_dict
endif
if index(split(&l:complete, ','), 'k') < 0
  setlocal complete+=k
endif
unlet s:yaml_dict

" 让 app.kubernetes.io/name 这类 key 能整体补全/整体删除
" 副作用：w/b/dw 会把点号当单词字符，按需启用
" setlocal iskeyword+=.,-,/

" 撤销（:setfiletype 或切 filetype 时恢复）
let b:undo_ftplugin = get(b:, 'undo_ftplugin', '')
      \ . '|setlocal ts< indk< fdm< fdl< dict< cpt<'
