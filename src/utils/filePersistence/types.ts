export const DEFAULT_UPLOAD_CONCURRENCY = 5
export const FILE_COUNT_LIMIT = 1000
export const OUTPUTS_SUBDIR = 'outputs'

export type TurnStartTime = number

export interface FailedPersistence {
  filename: string
  error: string
}

export interface PersistedFile {
  filename: string
  size: number
  hash?: string
}

export interface FilePersistenceConfig {
  sessionId: string
  accessToken: string
  baseUrl: string
  outputsDir: string
}

export interface FilesPersistedEventData {
  persisted: PersistedFile[]
  failed: FailedPersistence[]
  totalFiles: number
  totalSize: number
  durationMs: number
}

export interface FilePathWithMetadata {
  path: string
  size: number
  mtime: number
}

export interface PersistedFileRecord {
  filename: string
  hash: string
  size: number
  uploadedAt: number
}
