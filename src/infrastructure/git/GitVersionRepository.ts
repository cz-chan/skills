import type { FileDiff } from "@domain/entities/Diff";
import type { Commit, Version } from "@domain/entities/Version";
import type { VersionRepository } from "@domain/repositories/VersionRepository";
import { bodyOf } from "@domain/services/skillMarkdown";
import type { GitClient } from "./GitClient";
import { FIELD, LOG_FORMAT, parseDiff, parseVersion, RECORD, splitRecords } from "./parsers";

export class GitVersionRepository implements VersionRepository {
  private readonly histories = new Map<string, Promise<Version[]>>();

  constructor(
    private readonly git: GitClient,
    private readonly skillsDir: string,
    /** Cachear solo en build: en dev el historial cambia entre peticiones. */
    private readonly cache = false,
  ) {}

  private pathOf(skillId: string): string {
    return `${this.skillsDir}/${skillId}`;
  }

  historyOf(skillId: string): Promise<Version[]> {
    const cached = this.histories.get(skillId);
    if (cached) return cached;
    const history = this.logWithFiles([this.pathOf(skillId)]).then((commits) =>
      Promise.all(
        commits.map(async ({ files, ...version }) => ({
          ...version,
          metadataOnly: await this.isMetadataOnly(skillId, version.hash, files),
        })),
      ),
    );
    if (this.cache) this.histories.set(skillId, history);
    return history;
  }

  /** El commit solo tocó SKILL.md y su cuerpo quedó igual: el cambio está en el frontmatter. */
  private async isMetadataOnly(skillId: string, hash: string, files: string[]): Promise<boolean> {
    if (files.length !== 1 || files[0] !== `${skillId}/SKILL.md`) return false;
    const [before, after] = await Promise.all([this.snapshotOf(skillId, `${hash}^`), this.snapshotOf(skillId, hash)]);
    // Sin versión anterior es la creación de la skill, no un cambio de metadatos.
    return before !== "" && bodyOf(before) === bodyOf(after);
  }

  recentCommits(limit: number): Promise<Commit[]> {
    return this.logWithFiles([this.skillsDir], [`-n${limit}`]);
  }

  /** `git log` con los ficheros de cada commit, relativos a la carpeta de skills. */
  private async logWithFiles(paths: string[], options: string[] = []): Promise<Commit[]> {
    const raw = await this.git.run(["log", ...options, `--format=${RECORD}${LOG_FORMAT}`, "--name-only", "--", ...paths]);
    // Cada commit produce dos registros: metadatos y lista de ficheros.
    return splitRecords(raw).reduce<Commit[]>((commits, chunk) => {
      if (chunk.includes(FIELD)) {
        commits.push({ ...parseVersion(chunk), files: [] });
      } else if (commits.length) {
        commits[commits.length - 1].files = chunk
          .split("\n")
          .filter(Boolean)
          .map((path) => path.replace(`${this.skillsDir}/`, ""));
      }
      return commits;
    }, []);
  }

  async diffOf(skillId: string, hash: string): Promise<FileDiff[]> {
    const raw = await this.git.run(["show", "--format=", "--no-color", hash, "--", this.pathOf(skillId)]);
    return parseDiff(raw, `${this.pathOf(skillId)}/`);
  }

  snapshotOf(skillId: string, hash: string): Promise<string> {
    return this.git.run(["show", `${hash}:${this.pathOf(skillId)}/SKILL.md`]);
  }

  async pendingChangesOf(skillId: string): Promise<string[]> {
    const raw = await this.git.run(["status", "--porcelain", "-uall", "--", this.pathOf(skillId)]);
    return raw
      .split("\n")
      .filter(Boolean)
      .map((l) => l.slice(3).replace(`${this.pathOf(skillId)}/`, ""));
  }
}
