export const legalPages = ["privacy", "imprint", "legal"] as const;

export type LegalPage = (typeof legalPages)[number];
