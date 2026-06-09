{
  if (NF != 3) {
    m = "please make sure your input has three columns "
    m = m "of the form \"q|1..100 s_1 169\""
    print m
    exit 1
  }
  name = $1
  annotation = $2
  score = $3
  if (!annotations[name]) {
    annotations[name] = annotation
    scores[name] = score
  } else if (scores[name] == score) {
    annotations[name] = annotations[name] "," $2
  }
} END {
  for (name in annotations) {
    annotation = annotations[name]
    split(name, arr, /\|/)
    name = arr[1]
    n = length(arr)
    for (i=2; i<n; i++)
      name = name "|" arr[i]
    split(arr[n], arr, /\.\./)
    start = arr[1]
    end = arr[2]
    printf "%s\t%d\t%d\t%s\n",
      name, start-1, end, annotation | "sort -k 2 -n"
  }
}
