// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Art Gallery Contract
/// A shared object for managing artgallery.
/// Rules:
/// - anyone can create and share a artgallery
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module artgallery::contract {
  /// A shared artgallery object.
  public struct Artgallery has key {
    id: UID,
    owner: address,
    art_count: u64
  }

  /// Create and share a Artgallery object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Artgallery {
      id: object::new(ctx),
      owner: ctx.sender(),
      art_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_art(manager: &mut Artgallery, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.art_count = manager.art_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_art(manager: &mut Artgallery, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.art_count > 0, 1);
    manager.art_count = manager.art_count - 1;
  }

  /// Get count
  public fun get_art_count(manager: &Artgallery): u64 {
    manager.art_count
  }
}
