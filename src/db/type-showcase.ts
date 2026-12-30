// src/db/type-showcase.ts
// Week 3, Day 1: how Week 2's Postgres types map to TypeScript in Drizzle.
// Types only: this table is never migrated.
import { bigint, boolean, date, numeric, pgTable, text, timestamp, uuid, varchar } from 'drizzle-orm/pg-core';

export const typeShowcase = pgTable('type_showcase', {
  id: bigint('id', { mode: 'number' }).primaryKey().generatedAlwaysAsIdentity(),
  publicId: uuid('public_id').notNull().unique().defaultRandom(),
  name: text('name').notNull(),
  code: varchar('code', { length: 5 }),
  price: numeric('price', { precision: 10, scale: 2 }).notNull(),
  isActive: boolean('is_active').notNull().default(true),
  happenedAt: timestamp('happened_at', { withTimezone: true }).notNull(),
  birthday: date('birthday'),
});

// Observed select types (drizzle-orm 1.0.0-rc.6, via a temporary type probe):
//   id: number (bigint, mode 'number') · publicId: string · name: string
//   code: string | null (nullable) · price: string (numeric stays exact)
//   isActive: boolean · happenedAt: Date (timestamptz = a moment)
//   birthday: string | null (date = a calendar day; a JS Date would invent a time and zone)
// Observed insert types ($inferInsert):
//   required: name, price, happenedAt
//   optional because of a default: publicId, isActive (omit them; null is not allowed)
//   optional because nullable: code, birthday (omit them or send null)
//   id is NOT in the insert type at all: GENERATED ALWAYS (428C9 at runtime) is caught at compile time
