import { spawn } from "node:child_process";
import { fileURLToPath } from "node:url";

const cwd = fileURLToPath(new URL(".", import.meta.url));
const windows = process.platform === "win32";
const command = windows ? "cmd.exe" : "sh";
const args = windows ? ["/d", "/c", "mvnw.cmd test"] : ["./mvnw", "test"];
const child = spawn(command, args, { cwd, stdio: "inherit" });

child.on("error", (error) => {
  console.error("Could not start the Maven Wrapper:", error.message);
  process.exitCode = 1;
});
child.on("exit", (code) => {
  process.exitCode = code ?? 1;
});
