run:
	bootdev run
sub:
	yes | bootdev run -s
go:
	go run .
test:
	go test ./...
up:
	@colima status >/dev/null 2>&1 || colima start
	docker compose up -d
stop:
	docker compose stop
	colima stop
status:
	@echo "--- Colima VM ---"
	@colima status >/dev/null 2>&1 && echo "🟢 Running (4 CPU, 6GB RAM)" || echo "🔴 Stopped"
	@echo "\n--- Containers ---"
	@docker compose ps -a --format "table {{.Service}}\t{{.State}}\t{{.Status}}\t{{.Ports}}" 2>/dev/null | sed -E 's/0\.0\.0\.0:/localhost:/g; s/, \[::\]:[0-9]+->[0-9]+\/tcp//g' || true
logs:
	docker compose logs --tail=50 --no-log-prefix $(s)
errors:
	@docker compose logs --tail=200 $(s) | grep -iE "error|err|warn|fatal|panic|exception|fail" || echo "No recent errors found."
