package main

import "github.com/Shougo/goda-cmp.vim/cmp"

// configure holds the settings, like the patchGlobal calls of a ddc.ts.
// The settings can also be changed from Vim script at any time, for example
// goda_cmp#patch_global({'ui': 'pum'}); see the README.
func configure(b *cmp.Builder) {
	b.PatchGlobal(cmp.Config{
		UI:      "native", // a UI added in main.go: "native" or "pum"
		Sources: []string{"around", "file"},
		SourceOptions: map[string]cmp.SourceOption{
			"_": {
				Matchers:   []string{"matcherhead"},
				Sorters:    []string{"sorterrank"},
				Converters: []string{"convertertruncateabbr"},
			},
			"around": {Mark: "A"},
			"file":   {Mark: "F"},
		},
		AutoCompleteDelay: new(10),
	})

	// Per filetype, laid over the global settings.
	b.PatchFiletype("markdown", cmp.Config{
		SourceOptions: map[string]cmp.SourceOption{
			"around": {MinAutoCompleteLength: new(3)},
		},
	})
	b.PatchFiletypes([]string{"gitcommit", "text"}, cmp.Config{
		AutoCompleteDelay: new(100),
	})
	b.PatchFiletypes([]string{"go", "gomod"}, cmp.Config{
		Sources: []string{"gopls", "around", "file"},
		SourceOptions: map[string]cmp.SourceOption{
			"gopls": {
				Mark:                   "LSP",
				Matchers:               []string{},
				Sorters:                []string{"sortertext"},
				ForceCompletionPattern: `\.`,
			},
		},
	})

	b.PatchFiletype("python", cmp.Config{
		Sources: []string{"pylsp", "around", "file"},
		SourceOptions: map[string]cmp.SourceOption{
			"pylsp": {
				Mark:                   "PYLSP",
				Matchers:               []string{},
				Sorters:                []string{"sortertext"},
				ForceCompletionPattern: `\.`,
			},
		},
	})
}
