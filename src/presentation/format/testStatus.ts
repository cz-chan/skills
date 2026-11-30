import type { TestStatus } from "@domain/entities/TestReport";

/** Aviso tras "tested": nada si se probó la versión actual. */
export const testNoteOf = (status: TestStatus): string | undefined =>
	({
		current: undefined,
		outdated: "an older version",
		unpinned: "version unknown",
	})[status];
