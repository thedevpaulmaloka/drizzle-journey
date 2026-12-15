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

  const row = result.rows[0];
  if (!row) {
    throw new Error("Connection check returned no rows");
  }
  if (row.inet_server_addr === null) {
    throw new Error(
      "Connected via Unix socket, not TCP; this check requires TCP",
    );
  }
  console.log("Connected over TCP:", row);
} finally {
  await pool.end();
}
