# MedTrace

Blockchain-Based Medicine Verification and Supply Chain Traceability System.
Final Year Design Project, Department of Information Technology, University of the Punjab, Gujranwala Campus.

Patients scan a QR code (no login, free) and see one of four results: Genuine, Expired, Recalled or Suspicious.
Manufacturers, distributors, pharmacies and an Admin (regulator role) keep a record of every batch that cannot be changed quietly.

## Folders

| Folder | What goes here |
|---|---|
| `contracts/` | Solidity smart contract, Foundry tests and deploy scripts |
| `backend/` | Node.js and Express API, database access (Prisma), transaction worker, indexer |
| `frontend/` | React web app (Vite) |
| `packages/abi/` | Contract ABI and addresses, generated from `contracts/` |
| `packages/shared/` | Code used by both backend and frontend (serial, Merkle, metadata, code parsing, types) |
| `tools/` | Scripts: seed data, scan simulator, test fixtures |
| `docs/` | Decision log, OpenAPI file, test notes |

## Rules

- `main` is protected. Work on a branch (`feat/...` or `fix/...`) and open a pull request.
- Every pull request needs one review from a teammate and a green CI run.
- Never commit a `.env` file or any real key. Only `.env.example` is committed.
- Every important decision goes into `docs/decisions.md`.

## Status

Step 1: repository structure. Next: contracts project (Foundry).
