export function sumBy(arr, key) {
  return arr.reduce((acc, item) => acc + (item[key] ?? 0), 0);
}
