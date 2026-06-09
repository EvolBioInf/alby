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
  for (annotation in annotations) {
    cmd = sprintf(tmpl, annotation) bed
    while (cmd | getline)
      printf("%s\t%d\t%d\t%s\n", $1, $2+1, $3, $4)
    close(cmd)
  }
  system("rm " tmpFile)
}
