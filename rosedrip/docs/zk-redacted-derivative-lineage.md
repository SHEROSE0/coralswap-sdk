# Redacted Derivative Lineage Proof Specification

## Overview
This specification details the zero-knowledge proof circuit and verification flow allowing a prover to demonstrate that a redacted derivative video/chunk originates from a registered source evidence item under an authorized transformation policy, without exposing private crops, removed regions, or private witness secrets.

## Private Witness & Public Inputs
- **Private Witness**: 
  - `source_video_hash`: 32-byte field element of the original evidence.
  - `redaction_mask_secret`: Private secret binding the spatial/temporal crop and blur masks.
  - `transformation_policy_secret`: Authorized policy salt.
- **Public Inputs**:
  - `derivative_video_hash`: 32-byte commitment of the modified/redacted output.
  - `parent_proof_id`: Binding reference to the parent registration event.
  - `allowed_transformation_id`: Identifier for the permitted transformation (e.g., crop, blur, black-bar masking).

## Security & Privacy Guarantees
1. **Zero Knowledge**: No raw frames, unmasked pixel regions, or private secrets leak into public inputs, verifier logs, or contract state.
2. **Replay Protection**: Bound via unique nullifier and parent proof binding.
3. **Deterministic Verification**: Fully compatible with the existing `hpx-vi/1` codec and UltraHonk backend.
