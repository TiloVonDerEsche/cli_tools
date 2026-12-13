fetch_range() {
  local url_pattern="$1"  # e.g., "https://ex.com/smth/{val}.jpg"
  local expr="$2"         # e.g., "i * n"
  local upper_bound="$3"  # e.g., 5
  local n="${4:-1}"       # e.g., 11 (defaults to 1 if omitted)

  for (( i=1; i<=upper_bound; i++ )); do
    # Evaluate arithmetic expression dynamically
    local val=$(( expr ))
    
    # Replace placeholder {val} with computed value
    local target_url="${url_pattern/\{val\}/$val}"
    
    curl -O "$target_url"
  done
}
