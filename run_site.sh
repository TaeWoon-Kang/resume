#!/usr/bin/env bash

set -euo pipefail

if [[ -x /opt/homebrew/opt/ruby@3.3/bin/ruby ]]; then
  RESUME_RUBY_BIN="/opt/homebrew/opt/ruby@3.3/bin"
elif [[ -x /usr/local/opt/ruby@3.3/bin/ruby ]]; then
  RESUME_RUBY_BIN="/usr/local/opt/ruby@3.3/bin"
else
  echo "Ruby 3.3 is required. Install it with: brew install ruby@3.3" >&2
  exit 1
fi

export PATH="${RESUME_RUBY_BIN}:${PATH}"
bundle check || bundle install

RESUME_PORT="$(ruby -rsocket -e '
  requested = ARGV.first
  port = Integer(requested.empty? ? "4000" : requested, 10, exception: false)
  abort "RESUME_PORT must be between 1 and 65535" unless (1..65535).cover?(port)
  begin
    TCPServer.open("127.0.0.1", port) { |server| puts server.local_address.ip_port }
  rescue Errno::EADDRINUSE
    abort "Port #{port} is busy. Unset RESUME_PORT to select a free port." unless requested.empty?
    abort "No free port available." if port.zero?
    warn "Port #{port} is busy. Trying another port."
    port = port < 4010 ? port + 1 : 0
    retry
  end
' "${RESUME_PORT:-}")"

echo "Starting resume site at http://127.0.0.1:${RESUME_PORT}/"
exec bundle exec jekyll serve --host 127.0.0.1 --port "${RESUME_PORT}"
