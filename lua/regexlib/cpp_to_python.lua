M = {}

M.regexes = {
    -- /input<\([^>]*\)>(\([^)]*\))/\1(input(\2))
    "/input<\\([^>]*\\)>(\\([^)]*\\))/\\1(input(\\2))",
    -- \(\W*\)\([^ ]*\) \(.*\);/\1\const \2\& get_\3() const;
    "\\(\\W*\\)\\([^ ]*\\) \\(.*\\);/\\1\\const \\2\\& get_\\3() const;",
    -- \(.*\) \(.*\);/const \1\& ::get_\2() const { return this->\2; }
    "\\(.*\\) \\(.*\\);/const \\1\\& ::get_\\2() const { return this->\\2; }"
}

return M
