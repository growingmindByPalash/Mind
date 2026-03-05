import { seedDatabase } from "./seed-data";

seedDatabase().then(() => {
  console.log("✅ Seed completed");
  process.exit(0);
});