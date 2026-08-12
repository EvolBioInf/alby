BEGIN {
  tmpFile = ""
  "mktemp" | getline
  tmpFile = $1
  close(mktemp)
} {
  annotations[$4] = 1
  print >> tmpFile
} END {
  close(tmpFile)
  tmpl = "grep -P '\\t%s$' " tmpFile " | "
  tmpl = tmpl "bedtools merge -c 4 -o distinct"
  name = ""
  for (annotation in annotations) {
    cmd = sprintf(tmpl, annotation) bed
    while (cmd | getline) {
        if ($1 != name) {
              name = $1
              printf(">%s\n", name)
        }
        printf("%s\t%d\t%d\t%s\n", $2+1, $3, -1, $4)
    }
    close(cmd)
  }
  system("rm " tmpFile)
}
