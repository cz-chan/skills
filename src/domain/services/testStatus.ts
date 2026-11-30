import type { TestReport, TestStatus } from "../entities/TestReport";
import type { Version } from "../entities/Version";

/**
 * Compara el commit probado con las versiones posteriores de la skill.
 * Las que solo cambian el frontmatter no cuentan: la skill que se probó sigue igual.
 * Con cambios sin commitear la versión actual ya no es la probada.
 */
export function testStatusOf(report: TestReport, history: Version[], hasPendingChanges: boolean): TestStatus {
  const tested = report.skillCommit;
  if (!tested || !history.length) return "unpinned";
  const index = history.findIndex((version) => version.hash.startsWith(tested));
  if (index === -1) return "outdated";
  const changedSince = history.slice(0, index).some((version) => !version.metadataOnly);
  return changedSince || hasPendingChanges ? "outdated" : "current";
}
