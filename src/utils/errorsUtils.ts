export interface CodedResponse {
  code?: unknown
  [key: string]: unknown
}

export const checkError = (response: CodedResponse | null | undefined): boolean =>
  Boolean(
    response &&
    response.code !== undefined &&
    typeof response.code === 'number',
  )
