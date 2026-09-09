import {
  ChevronLeft,
  ChevronRight
} from "lucide-react";

export default function Pagination({
  currentPage,
  totalPages,
  onPrevious,
  onNext
}) {
  return (
    <div className="pagination">

      <button
        type="button"
        onClick={onPrevious}
        disabled={currentPage <= 1}
      >
        <ChevronLeft size={17} />
        Previous
      </button>

      <span>
        Page {currentPage} of {totalPages}
      </span>

      <button
        type="button"
        onClick={onNext}
        disabled={currentPage >= totalPages}
      >
        Next
        <ChevronRight size={17} />
      </button>

    </div>
  );
}
