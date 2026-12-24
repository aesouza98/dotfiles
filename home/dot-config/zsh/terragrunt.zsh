# terragrunt run --all with a resource summary
tgsum() {
  PATH="/opt/homebrew/bin:$PATH" terragrunt run --all "$@" 2>&1 | command tee /dev/stderr \
    | command sed -E $'s/\x1b\\[[0-9;]*m//g' \
    | command rg 'terraform: (Plan:|No changes|Apply complete)' \
    | command sed -E 's/^[0-9:.]+ +STDOUT +//; s/ terraform://; s/ Your infrastructure.*//' \
    | command sort \
    | command awk 'BEGIN{print "\n== summary"} {print}
        /Plan:/{a+=$(NF-8); c+=$(NF-5); d+=$(NF-2)}
        END{printf "TOTAL: %d to add, %d to change, %d to destroy\n", a, c, d}'

  # exit code of terragrunt
  return ${pipestatus[1]}
}
