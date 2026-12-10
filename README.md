# CPSC 362 Flashcards Project

## Project Purpose & Motivation
The **CPSC 362 Flashcards Project** was created as part of software engineering coursework to design, develop, and deliver a practical, full-stack web application. 

The primary goals of this project are:
- **Effective Studying**: Providing students and learners with an intuitive, responsive tool to create, study, and share flashcard decks for mastering course concepts.
- **Modern Full-Stack Architecture**: Demonstrating clean integration between a component-driven front end (React/Vite) and a robust server-side backend (Node.js/Express) backed by JSON data persistence.
- **Secure Access Control Without Accounts**: Implementing a lightweight token-based ownership model (`ownerTokenHash`) where deck creators gain full edit/delete privileges via secure, unshared secrets stored in browser local storage and URL fragments, bypassing the friction of full user authentication systems.
- **Engineering Best Practices**: Incorporating robust backend input validation, IP-based rate limiting, atomic file writing with operational queues, accessibility considerations, and structured documentation (including UML diagrams and architecture mapping).

---

## Technical Stack & Architecture
- **Frontend**: React, Vite, JSX, modern CSS (`study-mode.css`, `index.css`).
- **Backend**: Node.js, Express, CORS, secure cryptographic hashing (`node:crypto`).
- **Storage**: Lightweight atomic JSON file persistence (`data/decks.json`).

---

## Requirements

- Node.js 20.19+ or 22.12+

## Run Locally

1. Install dependencies:

   ```powershell
   npm install
   ```

2. Start the API backend in one terminal:

   ```powershell
   npm run dev:api
   ```

   *(The API automatically creates `data/decks.json` on startup if it doesn't already exist).*

3. Start the Vite frontend development server in another terminal:

   ```powershell
   npm run dev
   ```

4. Open the URL printed by Vite (typically `http://localhost:5173`). Vite proxies `/api` requests to the Express API at `http://localhost:3001`.

---

## Configuration & Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `API_PORT` | `3001` | Port used by the Express API server |
| `CLIENT_ORIGIN` | `http://localhost:5173` | Browser origin allowed by CORS policy |
| `DECKS_FILE` | `data/decks.json` in the project root | Path to the local JSON data store |

---

## API Endpoints

- `GET /api/health` — Check health status of data store
- `GET /api/decks` — Retrieve up to 100 newest public decks (summaries with card counts)
- `POST /api/decks` — Create a new deck and its cards; returns deck metadata and one-time `ownerToken`
- `GET /api/decks/:slug` — Retrieve full details and cards for a specific public deck
- `PUT /api/decks/:slug` — Replace/update an existing deck and its cards (requires `X-Owner-Token` header)
- `DELETE /api/decks/:slug` — Delete an existing deck (requires `X-Owner-Token` header)

---

## Security & Rate Limiting

- **Owner Authorization**: When a deck is created, a secure cryptographically random token is generated and returned once to the creator. Its SHA-256 hash (`ownerTokenHash`) is stored in the database. The plain token is passed securely via URL hash fragments (`#`) so it is never exposed in server access logs.
- **Rate Limiting**: To prevent abuse, deck creation and modification requests are subject to an in-memory IP-based rate limit of 3 requests per 5 seconds. Exceeded limits return a `429 Too Many Requests` status with a `Retry-After` header.

---

## Validation & Testing

Run code quality checks and production builds using:

```powershell
npm run lint
npm run build
```

---

## Running with Docker

You can run both the React frontend and the JSON database server in a single container using Docker Compose.

### Prerequisites
* [Docker](https://docs.docker.com/get-docker/) and Docker Compose installed on your machine.

### Quick Start

1. **Clone the repository**:
   ```bash
   git clone -b feature/docker [https://github.com/dyaseer/cpsc362-flashcards-project.git](https://github.com/dyaseer/cpsc362-flashcards-project.git)
   cd cpsc362-flashcards-project
