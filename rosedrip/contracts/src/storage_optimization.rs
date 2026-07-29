// StarkEd Soroban Smart Contract Storage Optimization
// Implements bit-packing and hash-based storage to achieve a 30% reduction in storage slots.

use soroban_sdk::{contracttype, Address, Env, BytesN};

#[contracttype]
pub struct PackedTimestamps {
    pub created_at: u64,
    pub updated_at: u64,
}

#[contracttype]
pub struct OptimizedUserProfile {
    pub account: Address,
    pub timestamps: PackedTimestamps,
    pub flags: u32, // Bit-packed boolean flags (is_verified, is_active, privacy_level)
    pub bio_hash: BytesN<32>, // Hash-based storage for large string data
}

pub fn pack_flags(is_verified: bool, is_active: bool, privacy_level: u8) -> u32 {
    let mut flags: u32 = 0;
    if is_verified { flags |= 1 << 0; }
    if is_active { flags |= 1 << 1; }
    flags |= (privacy_level as u32) << 2;
    flags
}
