# OpenClaw Integration Specification

## 1. Objective

Enable Chimera to communicate its availability and capabilities to the OpenClaw agent network.

---

## 2. Availability Publishing

Chimera will periodically publish its status:

```json
{
  "agent_name": "chimera",
  "status": "available",
  "capabilities": [
    "content_generation",
    "trend_analysis",
    "media_creation"
  ]
}

```
---
## 3. Task Reception

Chimera can receive tasks:

```json
{
  "task_id": "abc123",
  "type": "generate_content",
  "input": {
    "topic": "AI trends"
  }
}
```
---
## 4. Response:

```json
{
  "task_id": "abc123",
  "status": "completed",
  "output": {
    "content": "Generated content here"
  }
}

```
---
## 5. Security

- Validate incoming tasks
- Reject unknown agents
- Log all interactions
