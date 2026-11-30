export interface Version {
  hash: string;
  shortHash: string;
  date: Date;
  subject: string;
  body: string;
  /** Solo cambió el frontmatter de SKILL.md (enlaces, fechas…): no invalida las pruebas. Lo rellena historyOf. */
  metadataOnly?: boolean;
}

/** Commit del repo con los ficheros que tocó. */
export interface Commit extends Version {
  files: string[];
}

/** Commit visto desde el conjunto del repo: incluye qué skills tocó. */
export interface ActivityEntry extends Version {
  skillIds: string[];
}
