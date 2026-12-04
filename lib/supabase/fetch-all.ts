type PageResult = {
  data: unknown;
  error: { message: string } | null;
};

const PAGE_SIZE = 1000;

export async function fetchAllRows<T>(
  query: (from: number, to: number) => PromiseLike<PageResult>
): Promise<T[]> {
  const rows: T[] = [];

  for (let from = 0; ; from += PAGE_SIZE) {
    const { data, error } = await query(from, from + PAGE_SIZE - 1);
    if (error) throw new Error(error.message);

    const page = (data as T[] | null) ?? [];
    rows.push(...page);

    if (page.length < PAGE_SIZE) break;
  }

  return rows;
}
