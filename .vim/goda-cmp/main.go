// Command config is a user's goda-cmp configuration: an ordinary Go program.
// Build it with :call goda_cmp#build() (or go build) and goda-cmp.vim runs the result.
//
// It is the counterpart of a ddc.ts: extensions are imported (and so type
// checked and completed by your editor), and configured with PatchGlobal and
// PatchFiletype.
package main

import (
	"github.com/Shougo/goda-cmp-ext/ext/filter/convertertruncateabbr"
	"github.com/Shougo/goda-cmp-ext/ext/filter/matcherhead"
	"github.com/Shougo/goda-cmp-ext/ext/filter/sorterrank"
	"github.com/Shougo/goda-cmp-ext/ext/filter/sortertext"
	"github.com/Shougo/goda-cmp-ext/ext/source/around"
	"github.com/Shougo/goda-cmp-ext/ext/source/file"
	"github.com/Shougo/goda-cmp-ext/ext/source/lsp"
	"github.com/Shougo/goda-cmp-ui-native.vim/ext/ui/native"
	"github.com/Shougo/goda-cmp-ui-pum.vim/ext/ui/pum"
	"github.com/Shougo/goda-cmp.vim/cmp"
)

func main() {
	b := cmp.New()

	// Extensions: anything implementing cmp.Source / cmp.Filter / cmp.UI,
	// from this repository or from your own modules. Nothing is built in:
	// even the popup is an extension, chosen with Config.UI.
	b.AddUI(native.New())
	b.AddUI(pum.New()) // needs pum.vim when it is chosen
	b.AddSource(around.New(around.Params{MinLength: 2}))
	b.AddSource(file.New(file.Params{}))
	b.AddFilter(matcherhead.New(matcherhead.Params{}))
	b.AddFilter(sorterrank.New())
	b.AddFilter(sortertext.New())
	b.AddFilter(convertertruncateabbr.New(convertertruncateabbr.Params{MaxWidth: 40}))

	b.AddSource(lsp.New(lsp.Params{
		Name: "gopls",
		Command: []string{
			"/home/con/.local/share/vim-lsp-settings/servers/gopls/gopls",
		},
		Filetypes:   []string{"go", "gomod"},
		RootMarkers: []string{"go.work", "go.mod", ".git"},
	}))

	b.AddSource(lsp.New(lsp.Params{
		Name: "pylsp",
		Command: []string{
			"/home/con/.local/share/vim-lsp-settings/servers/pylsp-all/venv/bin/pylsp",
		},
		Filetypes: []string{"python"},
		RootMarkers: []string{
			"pyproject.toml",
			"setup.py",
			"setup.cfg",
			"requirements.txt",
			".git",
		},
	}))

	configure(b)
	b.Main()
}
