import "dotenv/config"
import { defineConfig } from "drizzle-kit"

export default defineConfig({
    schema: "./src/db/schema",
    out: "./drizzle",
    dialect: "postgresql",
    dbCredentials: {
        // biome-ignore lint: this is definitely a string
        url: process.env.DATABASE_URL!,
    },
});

