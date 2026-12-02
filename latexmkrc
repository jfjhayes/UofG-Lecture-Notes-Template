# latexmk settings
ensure_path('TEXINPUTS', './tex//');

# creates solutions.tex from main.aux and main.sol: compiles main.tex first
# when either is missing or older than main.tex
add_cus_dep('tex', 'aux', 0, 'compile_notes_first');
add_cus_dep('tex', 'sol', 0, 'compile_notes_first');
sub compile_notes_first {
    my ($base) = @_;
    return 0 unless $base =~ m{(^|/)main$};   # only the notes, not chapter .aux files
    return 0 if $root_filename eq 'main';     # already compiling the notes
    return system("latexmk -cd -pdf \"$base\"");
}
