" ========================
" 字体设置
" ========================
" 默认使用 Maple Mono NF CN；未安装时保留 Vim 默认字体，不报错
function! s:FontInstalled(name) abort
	try
		if executable('fc-list')
			let l:families = tolower(system('fc-list : family'))
			return stridx(l:families, tolower(a:name)) >= 0
		endif
		let l:key = substitute(tolower(a:name), '[^a-z0-9]', '', 'g')
		if has('win32') || has('win64')
			let l:dirs = [$WINDIR . '\Fonts', expand('~/AppData/Local/Microsoft/Windows/Fonts')]
		else
			let l:dirs = ['~/Library/Fonts', '/Library/Fonts', '/System/Library/Fonts', '/usr/share/fonts', '/usr/local/share/fonts', '~/.local/share/fonts', '~/.fonts']
		endif
		for l:file in globpath(join(l:dirs, ','), '*.ttf,*.otf,*.ttc', 0, 1)
			let l:base = substitute(tolower(fnamemodify(l:file, ':t')), '[^a-z0-9]', '', 'g')
			if stridx(l:base, l:key) >= 0
				return 1
			endif
		endfor
		return 0
	catch
		return 0
	endtry
endfunction

if exists('+guifont') && s:FontInstalled('Maple Mono NF CN')
	let &guifont = 'Maple Mono NF CN'
endif
