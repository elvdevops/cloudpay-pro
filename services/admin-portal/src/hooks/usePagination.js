import {
  useMemo,
  useState
} from "react";

export default function usePagination(
  items = [],
  itemsPerPage = 10
) {
  const [currentPage, setCurrentPage] =
    useState(1);

  const totalPages = Math.max(
    1,
    Math.ceil(items.length / itemsPerPage)
  );

  const paginatedItems = useMemo(() => {
    const start =
      (currentPage - 1) * itemsPerPage;

    return items.slice(
      start,
      start + itemsPerPage
    );
  }, [
    items,
    currentPage,
    itemsPerPage
  ]);

  const nextPage = () => {
    setCurrentPage((page) =>
      Math.min(page + 1, totalPages)
    );
  };

  const previousPage = () => {
    setCurrentPage((page) =>
      Math.max(page - 1, 1)
    );
  };

  const goToPage = (page) => {
    setCurrentPage(
      Math.max(
        1,
        Math.min(page, totalPages)
      )
    );
  };

  return {
    currentPage,
    totalPages,
    paginatedItems,
    nextPage,
    previousPage,
    goToPage
  };
}
