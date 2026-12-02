# latexmk settings, read by Overleaf (and by latexmk on any computer).
# You should not need to edit this file.

# 1. The class and style files live in tex/.
ensure_path('TEXINPUTS', './tex//');

# 2. solutions.tex reads main.aux and main.sol, which come from compiling
#    main.tex. When solutions.tex is the main document, this rule compiles
#    main.tex first if those files are missing or out of date. (Overleaf's
#    recipe for the xr package: overleaf.com/learn, "Cross referencing with the
#    xr package in Overleaf".) It does nothing when main.tex is compiled.
add_cus_dep('tex', 'aux', 0, 'compile_notes_first');
sub compile_notes_first {
    my ($base) = @_;
    return 0 unless $base =~ m{(^|/)main$};   # only the notes, not chapter .aux files
    return 0 if $root_filename eq 'main';     # already compiling the notes
    return system("latexmk -cd -pdf \"$base\"");
}
