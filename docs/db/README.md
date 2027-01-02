# vibes

## Tables

| Name | Columns | Comment | Type |
| ---- | ------- | ------- | ---- |
| [public.migrations](public.migrations.md) | 4 |  | BASE TABLE |
| [public.rooms](public.rooms.md) | 10 |  | BASE TABLE |
| [public.room_settings](public.room_settings.md) | 11 |  | BASE TABLE |
| [public.playlist_items](public.playlist_items.md) | 17 |  | BASE TABLE |
| [public.playback_state](public.playback_state.md) | 6 |  | BASE TABLE |
| [public.room_users](public.room_users.md) | 12 |  | BASE TABLE |
| [public.skip_votes](public.skip_votes.md) | 4 |  | BASE TABLE |
| [public.playlist_item_votes](public.playlist_item_votes.md) | 4 |  | BASE TABLE |
| [public.auth_tokens](public.auth_tokens.md) | 7 |  | BASE TABLE |
| [public.access_tokens](public.access_tokens.md) | 9 |  | BASE TABLE |
| [public.pending_oauth_state](public.pending_oauth_state.md) | 4 |  | BASE TABLE |
| [public.room_generations](public.room_generations.md) | 11 |  | BASE TABLE |
| [public.room_name_words](public.room_name_words.md) | 2 |  | BASE TABLE |
| [public.room_name_pool](public.room_name_pool.md) | 4 |  | BASE TABLE |
| [public.room_name_reservations](public.room_name_reservations.md) | 5 |  | BASE TABLE |
| [public.search_usage](public.search_usage.md) | 6 |  | BASE TABLE |
| [public.listener_usage](public.listener_usage.md) | 2 |  | BASE TABLE |
| [public.admin_users](public.admin_users.md) | 6 |  | BASE TABLE |
| [public.remote_controls](public.remote_controls.md) | 15 |  | BASE TABLE |
| [public.sessions](public.sessions.md) | 8 |  | BASE TABLE |
| [public.playlist_imports](public.playlist_imports.md) | 7 |  | BASE TABLE |
| [public.playlist_import_items](public.playlist_import_items.md) | 12 |  | BASE TABLE |
| [public.chat_usage](public.chat_usage.md) | 3 |  | BASE TABLE |
| [public.room_search_usage](public.room_search_usage.md) | 5 |  | BASE TABLE |
| [public.room_listener_usage](public.room_listener_usage.md) | 3 |  | BASE TABLE |
| [public.room_reviews](public.room_reviews.md) | 2 |  | BASE TABLE |
| [public.admin_reviews](public.admin_reviews.md) | 2 |  | BASE TABLE |
| [public.playlist_authorizations](public.playlist_authorizations.md) | 4 |  | BASE TABLE |
| [public.room_playlist_item_counts](public.room_playlist_item_counts.md) | 3 |  | BASE TABLE |
| [public.room_restrictions](public.room_restrictions.md) | 6 |  | BASE TABLE |
| [public.room_moderation_log](public.room_moderation_log.md) | 6 |  | BASE TABLE |
| [public.changelog_reactions](public.changelog_reactions.md) | 6 |  | BASE TABLE |
| [public.measurements](public.measurements.md) | 16 |  | BASE TABLE |

## Stored procedures and functions

| Name | ReturnType | Arguments | Type |
| ---- | ------- | ------- | ---- |
| public.digest | bytea | text, text | FUNCTION |
| public.digest | bytea | bytea, text | FUNCTION |
| public.hmac | bytea | text, text, text | FUNCTION |
| public.hmac | bytea | bytea, bytea, text | FUNCTION |
| public.crypt | text | text, text | FUNCTION |
| public.gen_salt | text | text | FUNCTION |
| public.gen_salt | text | text, integer | FUNCTION |
| public.encrypt | bytea | bytea, bytea, text | FUNCTION |
| public.decrypt | bytea | bytea, bytea, text | FUNCTION |
| public.encrypt_iv | bytea | bytea, bytea, bytea, text | FUNCTION |
| public.decrypt_iv | bytea | bytea, bytea, bytea, text | FUNCTION |
| public.gen_random_bytes | bytea | integer | FUNCTION |
| public.gen_random_uuid | uuid |  | FUNCTION |
| public.pgp_sym_encrypt | bytea | text, text | FUNCTION |
| public.pgp_sym_encrypt_bytea | bytea | bytea, text | FUNCTION |
| public.pgp_sym_encrypt | bytea | text, text, text | FUNCTION |
| public.pgp_sym_encrypt_bytea | bytea | bytea, text, text | FUNCTION |
| public.pgp_sym_decrypt | text | bytea, text | FUNCTION |
| public.pgp_sym_decrypt_bytea | bytea | bytea, text | FUNCTION |
| public.pgp_sym_decrypt | text | bytea, text, text | FUNCTION |
| public.pgp_sym_decrypt_bytea | bytea | bytea, text, text | FUNCTION |
| public.pgp_pub_encrypt | bytea | text, bytea | FUNCTION |
| public.pgp_pub_encrypt_bytea | bytea | bytea, bytea | FUNCTION |
| public.pgp_pub_encrypt | bytea | text, bytea, text | FUNCTION |
| public.pgp_pub_encrypt_bytea | bytea | bytea, bytea, text | FUNCTION |
| public.pgp_pub_decrypt | text | bytea, bytea | FUNCTION |
| public.pgp_pub_decrypt_bytea | bytea | bytea, bytea | FUNCTION |
| public.pgp_pub_decrypt | text | bytea, bytea, text | FUNCTION |
| public.pgp_pub_decrypt_bytea | bytea | bytea, bytea, text | FUNCTION |
| public.pgp_pub_decrypt | text | bytea, bytea, text, text | FUNCTION |
| public.pgp_pub_decrypt_bytea | bytea | bytea, bytea, text, text | FUNCTION |
| public.pgp_key_id | text | bytea | FUNCTION |
| public.armor | text | bytea | FUNCTION |
| public.armor | text | bytea, text[], text[] | FUNCTION |
| public.dearmor | bytea | text | FUNCTION |
| public.pgp_armor_headers | record | text, OUT key text, OUT value text | FUNCTION |
| public.fips_mode | bool |  | FUNCTION |
| public.set_limit | float4 | real | FUNCTION |
| public.show_limit | float4 |  | FUNCTION |
| public.show_trgm | _text | text | FUNCTION |
| public.similarity | float4 | text, text | FUNCTION |
| public.similarity_op | bool | text, text | FUNCTION |
| public.word_similarity | float4 | text, text | FUNCTION |
| public.word_similarity_op | bool | text, text | FUNCTION |
| public.word_similarity_commutator_op | bool | text, text | FUNCTION |
| public.similarity_dist | float4 | text, text | FUNCTION |
| public.word_similarity_dist_op | float4 | text, text | FUNCTION |
| public.word_similarity_dist_commutator_op | float4 | text, text | FUNCTION |
| public.gtrgm_in | gtrgm | cstring | FUNCTION |
| public.gtrgm_out | cstring | gtrgm | FUNCTION |
| public.gtrgm_consistent | bool | internal, text, smallint, oid, internal | FUNCTION |
| public.gtrgm_distance | float8 | internal, text, smallint, oid, internal | FUNCTION |
| public.gtrgm_compress | internal | internal | FUNCTION |
| public.gtrgm_decompress | internal | internal | FUNCTION |
| public.gtrgm_penalty | internal | internal, internal, internal | FUNCTION |
| public.gtrgm_picksplit | internal | internal, internal | FUNCTION |
| public.gtrgm_union | gtrgm | internal, internal | FUNCTION |
| public.gtrgm_same | internal | gtrgm, gtrgm, internal | FUNCTION |
| public.gin_extract_value_trgm | internal | text, internal | FUNCTION |
| public.gin_extract_query_trgm | internal | text, internal, smallint, internal, internal, internal, internal | FUNCTION |
| public.gin_trgm_consistent | bool | internal, smallint, text, integer, internal, internal, internal, internal | FUNCTION |
| public.gin_trgm_triconsistent | char | internal, smallint, text, integer, internal, internal, internal | FUNCTION |
| public.strict_word_similarity | float4 | text, text | FUNCTION |
| public.strict_word_similarity_op | bool | text, text | FUNCTION |
| public.strict_word_similarity_commutator_op | bool | text, text | FUNCTION |
| public.strict_word_similarity_dist_op | float4 | text, text | FUNCTION |
| public.strict_word_similarity_dist_commutator_op | float4 | text, text | FUNCTION |
| public.gtrgm_options | void | internal | FUNCTION |
| public.set_playback_review_at | trigger |  | FUNCTION |
| public.invalidate_playback_review_duration | trigger |  | FUNCTION |
| public.invalidate_deleted_playback_reviews | trigger |  | FUNCTION |
| public.count_inserted_playlist_items | trigger |  | FUNCTION |
| public.count_deleted_playlist_items | trigger |  | FUNCTION |
| public.count_moved_playlist_item | trigger |  | FUNCTION |
| public.clear_playlist_item_counts | trigger |  | FUNCTION |
| public.room_can_participate | bool | target_room text, target_user text | FUNCTION |
| public.require_room_participation | bool | target_room text, target_user text | FUNCTION |
| public.enforce_room_host_eligibility | trigger |  | FUNCTION |

## Enums

| Name | Values |
| ---- | ------- |
| public.room_type | MUSIC, WATCH |

## Relations

![er](schema.svg)

---

> Generated by [tbls](https://github.com/k1LoW/tbls)
