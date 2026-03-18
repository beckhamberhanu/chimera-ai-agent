# Technical Specification – Project Chimera

## 1. API Contracts

### 1.1 Trend Fetch API

Request:
```json
{
  "source": "twitter",
  "limit": 10
}

Response:
{
  "trends": [
    {
      "title": "AI influencers",
      "score": 0.92
    }
  ]
}

```
### 1.2 Content Generation API

Request:

```json

{
  "trend": "AI influencers",
  "tone": "engaging",
  "platform": "tiktok"
}

```
Response:

```json
{
  "content": {
    "text": "AI influencers are taking over...",
    "media_url": "generated_video.mp4"
  }
}

```
### 1.3 Evaluation API

Request:

```json
{
  "content_id": "123",
  "text": "AI influencers are taking over..."
}

```
Response:
```json

{
  "approved": true,
  "confidence": 0.91,
  "issues": []
}

```
---
## 2. Database Schema

### Table: content

```mermaid
erDiagram
    content {
        UUID id PK "Primary key"
        TEXT text "Generated content"
        TEXT media_url "Media file"
        VARCHAR status "approved/rejected"
        TIMESTAMP created_at "Creation time"
    }

    trends {
        UUID id PK
        TEXT title
        FLOAT score
    }

    logs {
        UUID id PK
        TEXT action
        TIMESTAMP timestamp
    }

    transactions {
        UUID id PK
        FLOAT amount
        VARCHAR status
    }
```
---
## 3. Java 21 Data Implementation
To ensure thread-safety and immutability during swarm execution, all API responses will be mapped to Java Records:

```java
public record TrendResponse(List<Trend> trends) {}
public record Trend(String title, double score) {}

public record EvaluationResponse(
    boolean approved, 
    double confidence, 
    List<String> issues
) {}