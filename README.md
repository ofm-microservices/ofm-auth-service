# OFM Auth Service

Owns credentials, password hashes and email verification; user profiles and registration workflow are separate contexts.

## Ownership and flow

NATS registration commands/results; PostgreSQL/outbox; Kafka CDC/recovery; gRPC API.

## Technologies and libraries

Go, pgx/sqlx, NATS, kafka-go, gRPC, JWT, Fx, zap/Prometheus/OTel.

| Library | Role |
|---|---|
| `pgx/v5` and `sqlx` | PostgreSQL driver and SQL convenience layer for the service-owned write model. |
| `google.golang.org/grpc` + protobuf | Typed internal RPC APIs and generated wire contracts. |
| `segmentio/kafka-go` | Kafka consumer/producer integration for event, CDC, or recovery flows. |
| `nats.go` | NATS connection and JetStream command/event transport. |
| `go.uber.org/zap` / `ofm-common/pkg/logging` | Structured JSON application logs. |
| `prometheus/client_golang` / shared metrics | Counters, histograms and `/metrics` exposition. |
| OpenTelemetry SDK + OTLP | Distributed trace creation/export; HTTP/gRPC instrumentation where the service has those boundaries. |
| `go.uber.org/fx` | Explicit dependency composition and lifecycle wiring. |

## Environment variables

| Variable | Required / default | Purpose |
|---|---|---|
| `APP_ENV` | Optional; default is configured in code | Selects the runtime environment. |
| `APP_OBSERVABILITY_MODE` | Optional; default is configured in code | Selects production or development transport log detail. |
| `AUTH_FIXED_VERIFICATION_CODE` | Optional; unset unless needed | Service-specific setting; see the owning config package for behavior. |
| `DB_CONN_MAX_LIFETIME` | Optional; default is configured in code | Maximum lifetime for pooled database connections. |
| `DB_HOST` | Required | PostgreSQL hostname. |
| `DB_MAX_IDLE_CONNS` | Optional; default is configured in code | Maximum idle database connections. |
| `DB_MAX_OPEN_CONNS` | Optional; default is configured in code | Maximum database connection pool size. |
| `DB_NAME` | Required | Database name. |
| `DB_PASSWORD` | Required | Secret or credential. Supply through a local secret or deployment secret; do not commit real values. |
| `DB_PORT` | Required | PostgreSQL port. |
| `DB_SSLMODE` | Optional; default is configured in code | PostgreSQL TLS mode. |
| `DB_USER` | Required | Database username. |
| `GRPC_HOST` | Optional; default is configured in code | Internal gRPC listener address. |
| `GRPC_PORT` | Optional; default is configured in code | Internal gRPC listener address. |
| `JWT_ACCESS_SECRET` | Optional; default is configured in code | Secret or credential. Supply through a local secret or deployment secret; do not commit real values. |
| `JWT_ACCESS_TOKEN_TTL` | Optional; default is configured in code | JWT validation and token policy configuration. |
| `JWT_ISSUER` | Optional; default is configured in code | JWT validation and token policy configuration. |
| `JWT_REFRESH_SECRET` | Optional; default is configured in code | Secret or credential. Supply through a local secret or deployment secret; do not commit real values. |
| `JWT_REFRESH_TOKEN_BYTES` | Optional; default is configured in code | JWT validation and token policy configuration. |
| `JWT_REFRESH_TOKEN_TTL` | Optional; default is configured in code | JWT validation and token policy configuration. |
| `KAFKA_AUTH_CREATE_RESULT_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_CREATE_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_DELETE_RESULT_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_DELETE_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_DLQ_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_GROUP_ID` | Optional; default is configured in code | Kafka consumer group or durable identity. |
| `KAFKA_AUTH_MAIL_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_RECOVERY_COMPLETED_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `KAFKA_AUTH_RECOVERY_GROUP` | Optional; default is configured in code | Kafka consumer group or durable identity. |
| `KAFKA_AUTH_RECOVERY_TOPIC` | Optional; default is configured in code | Kafka topic used for this event or command boundary. |
| `LOG_LEVEL` | Optional; default is configured in code | Sets the minimum application log level. |
| `METRICS_ENABLED` | Optional; default is configured in code | Enables or disables the Prometheus endpoint. |
| `METRICS_HOST` | Optional; default is configured in code | Prometheus listener host. |
| `METRICS_PATH` | Optional; default is configured in code | Prometheus scrape path. |
| `METRICS_PORT` | Optional; default is configured in code | Prometheus listener port. |
| `MIGRATIONS_PATH` | Optional; default is configured in code | Database migration path or schema tracking configuration. |
| `MIGRATIONS_TABLE` | Optional; default is configured in code | Database migration path or schema tracking configuration. |
| `NATS_DURABLE_SAGA_CREATE_AUTH` | Optional; default is configured in code | Durable consumer name. |
| `NATS_DURABLE_SAGA_DELETE_AUTH` | Optional; default is configured in code | Durable consumer name. |
| `NATS_PASSWORD` | Optional; unset unless needed | Secret or credential. Supply through a local secret or deployment secret; do not commit real values. |
| `NATS_SAGA_ACK_WAIT` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_CHECK_INTERVAL` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_ENABLED` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_HIGH_BATCH_SIZE` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_HIGH_MAX_WAIT` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_HIGH_PENDING` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_LOW_BATCH_SIZE` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_LOW_MAX_WAIT` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_MEDIUM_BATCH_SIZE` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_MEDIUM_MAX_WAIT` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_ADAPTIVE_MEDIUM_PENDING` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_BATCH_SIZE` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_MAX_DELIVER` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_MAX_WAIT` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_QUEUE_SIZE` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_SAGA_WORKERS` | Optional; default is configured in code | NATS consumer batching, delivery, or adaptive throughput setting. |
| `NATS_STREAM_AUTH_EVENTS` | Optional; default is configured in code | JetStream stream name. |
| `NATS_STREAM_MAIL_COMMANDS` | Optional; default is configured in code | JetStream stream name. |
| `NATS_STREAM_SAGA_COMMANDS` | Optional; default is configured in code | JetStream stream name. |
| `NATS_SUBJECT_AUTH_CREATED` | Optional; default is configured in code | NATS subject or routed command/event name. |
| `NATS_SUBJECT_MAIL_SEND` | Optional; default is configured in code | NATS subject or routed command/event name. |
| `NATS_SUBJECT_SAGA_CREATE_PENDING_AUTH` | Optional; default is configured in code | NATS subject or routed command/event name. |
| `NATS_SUBJECT_SAGA_CREATE_PENDING_AUTH_RESULT` | Optional; default is configured in code | NATS subject or routed command/event name. |
| `NATS_SUBJECT_SAGA_DELETE_AUTH` | Optional; default is configured in code | NATS subject or routed command/event name. |
| `NATS_SUBJECT_SAGA_DELETE_AUTH_RESULT` | Optional; default is configured in code | NATS subject or routed command/event name. |
| `NATS_URL` | Optional; unset unless needed | NATS server URL. |
| `NATS_USER` | Optional; unset unless needed | NATS authentication credentials. |
| `OTEL_EXPORTER_OTLP_ENDPOINT` | Optional; default is configured in code | OpenTelemetry exporter endpoint or protocol. |
| `OTEL_EXPORTER_OTLP_PROTOCOL` | Optional; default is configured in code | OpenTelemetry exporter endpoint or protocol. |
| `SERVICE_VERSION` | Optional; default is configured in code | Version attached to telemetry resource attributes. |
| `TRACING_ENABLED` | Optional; default is configured in code | Enables OpenTelemetry trace export. |
| `TRACING_SAMPLE_RATIO` | Optional; default is configured in code | Fraction of traces sampled. |

The table follows the runtime configuration in `config/` (or `internal/config/`). See [`.env.example`](.env.example) for a local template. Never commit real credentials.

## Observability

Services use Uber `zap` structured JSON logs, Prometheus metrics and OpenTelemetry traces. Logs flow through Vector to ClickHouse/Grafana; Prometheus scrapes metrics; OTLP traces flow through the Collector to Tempo/Grafana. See observability configuration in [ofm-infra](https://github.com/ofm-microservices/ofm-infra).

## Tests

`go test ./...` runs application/domain unit tests and container-backed integration suites. Ginkgo/Gomega organize specs, GoMock isolates service boundaries, Testcontainers starts owned infrastructure, and Testify is used for assertions.

## Local development

```sh
cp .env.example .env
just run
go test ./...
```

To start the complete local stack, open [ofm-infra](https://github.com/ofm-microservices/ofm-infra) and run `just up`. The service Dockerfile and Helm values are deployment sources.

## Related references

- Shared contracts: [ofm-common](https://github.com/ofm-microservices/ofm-common)
- Local infrastructure: [ofm-infra](https://github.com/ofm-microservices/ofm-infra)
