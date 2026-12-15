// src/db/check-connection.ts
import { sql } from "drizzle-orm";
import { db, pool } from "./client.ts";

try {
  const result = await db.execute(sql`
    select current_user, current_database(), inet_server_addr(), inet_server_port()
  `);

  if (Array.isArray(result)) {
    throw new Error(`Expected one result, got ${result.length}`);
  }

  console.log("Connected:", result.rows[0]);
} finally {
  await pool.end();
}
