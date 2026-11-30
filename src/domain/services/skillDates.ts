import type { Skill } from "@domain/entities/Skill";
import type { Version } from "@domain/entities/Version";

/**
 * Última actualización: la más reciente entre metadata.updatedAt (manual) y el último commit
 * de la skill. Así un updatedAt olvidado no congela la fecha. Sin ninguna, undefined.
 */
export function lastUpdateOf(
	skill: Skill,
	history: Version[],
): Date | undefined {
	const dates = [skill.updatedAt, history[0]?.date].filter(
		(d): d is Date => !!d,
	);
	if (!dates.length) return undefined;
	return new Date(Math.max(...dates.map((date) => date.getTime())));
}
