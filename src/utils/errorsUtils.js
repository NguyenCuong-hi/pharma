export const checkError = (response) => {
  return Boolean(
    response &&
    response.code !== undefined &&
    typeof response.code === 'number'
  )
}