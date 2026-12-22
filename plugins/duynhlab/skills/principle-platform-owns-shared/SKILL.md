---
name: principle-platform-owns-shared
description: "Apply when adding database access, outbox support, message-broker integration, or shared infrastructure. Put roles and grants in the platform and reusable Go infrastructure in pkg from the start."
disable-model-invocation: true
---

# Platform owns shared infrastructure

Give the platform ownership of database access and put shared Go infrastructure in `pkg`.

**Why:** A design was paused because it made applications own their database roles. The owner directed outbox and message-broker plumbing into `pkg` from the start, before a second service could copy it.

## Output Requirements

- Define database roles and grants in the platform configuration in `homelab`.
- Keep role creation and grant management out of service startup code and service migrations.
- Have each service consume the database access provisioned for it.
- Implement reusable outbox and message-broker plumbing in `pkg` for the first service that needs it.
- Keep service-specific message handling and business rules in the service and call the shared implementation from there.

## Validation

- Database role and grant changes live in platform configuration, with no application code managing them.
- The service uses `pkg` for shared infrastructure and contains no local copy of that plumbing.
