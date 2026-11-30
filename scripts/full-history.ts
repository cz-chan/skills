// El historial de versiones sale de `git log`. Vercel clona con profundidad
// limitada y el commit más antiguo parecería crear todas las skills: se
// completa el historial antes del build y, si no se puede, el build falla.
import { spawnSync } from "node:child_process";

const git = (...args: string[]) =>
	spawnSync("git", args, {
		encoding: "utf8",
		stdio: ["ignore", "pipe", "inherit"],
	}).stdout?.trim() ?? "";

const isShallow = () => git("rev-parse", "--is-shallow-repository");

if (isShallow() === "true") {
	console.log("Partial clone: completing the Git history…");
	git("fetch", "--unshallow", "--quiet");
}

const state = isShallow();
if (state !== "false") {
	console.error(
		state === "true"
			? "The Git history is still incomplete: a fake version history is not published."
			: "There is no Git repository: without it, there is no version history.",
	);
	process.exit(1);
}
