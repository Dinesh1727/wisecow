
#!/usr/bin/env bash

SRVPORT=4499

prerequisites() {
    command -v cowsay >/dev/null 2>&1 &&
    command -v fortune >/dev/null 2>&1 &&
    command -v nc >/dev/null 2>&1 || {
        echo "Install prerequisites."
        exit 1
    }
}

main() {
    prerequisites

    echo "Wisdom served on port=$SRVPORT..."

    while true; do
        mod=$(fortune)
        body="<pre>$(cowsay "$mod")</pre>"
        length=$(printf '%s' "$body" | wc -c)

        {
            printf 'HTTP/1.1 200 OK\r\n'
            printf 'Content-Type: text/html; charset=utf-8\r\n'
            printf 'Content-Length: %s\r\n' "$length"
            printf 'Connection: close\r\n'
            printf '\r\n'
            printf '%s' "$body"
        } | nc -lN "$SRVPORT" >/dev/null

        sleep 0.01
    done
}

main
