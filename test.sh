set -u

URL="${1:-http://web}"
EXPECTED="Infrastructure Validation Successful"

echo "Starting automated infrastructure validation..."
echo "Testing HTTP endpoint: $URL"

# Send an HTTP request from Alpine to Nginx.
if ! RESPONSE=$(docker exec test-client wget -q -T 5 -O - "$URL"); then
    echo "[FAIL] HTTP request failed."
    exit 1
fi

echo "[PASS] HTTP request successful."

# Verify that Nginx returns the expected custom webpage.
if ! printf '%s\n' "$RESPONSE" | grep -Fq "$EXPECTED"; then
    echo "[FAIL] Expected webpage content was not found."
    exit 1
fi

echo "[PASS] Expected webpage content found."
echo "[PASS] Infrastructure validation successful."

exit 0
