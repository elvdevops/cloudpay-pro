const transactions = [
  {
    id: "CP-10291",
    customer: "John Doe",
    amount: "$2,450.00",
    status: "Completed",
    date: "Aug 24, 2026"
  },
  {
    id: "CP-10290",
    customer: "Sarah Wilson",
    amount: "$840.00",
    status: "Completed",
    date: "Aug 24, 2026"
  },
  {
    id: "CP-10289",
    customer: "Michael Brown",
    amount: "$1,200.00",
    status: "Pending",
    date: "Aug 23, 2026"
  },
  {
    id: "CP-10288",
    customer: "Grace Johnson",
    amount: "$530.00",
    status: "Failed",
    date: "Aug 23, 2026"
  }
];


export default function TransactionTable() {
  return (
    <div className="table-container card">

      <div className="table-header">
        <div>
          <h3>
            Recent Transactions
          </h3>

          <p>
            Latest payment activity
          </p>
        </div>
      </div>


      <div className="table-wrapper">

        <table>

          <thead>
            <tr>
              <th>ID</th>
              <th>Customer</th>
              <th>Amount</th>
              <th>Status</th>
              <th>Date</th>
            </tr>
          </thead>


          <tbody>

            {transactions.map(
              transaction => (
                <tr
                  key={transaction.id}
                >
                  <td>
                    {transaction.id}
                  </td>

                  <td>
                    {transaction.customer}
                  </td>

                  <td>
                    {transaction.amount}
                  </td>

                  <td>
                    <span
                      className={
                        `status status-${transaction.status.toLowerCase()}`
                      }
                    >
                      {transaction.status}
                    </span>
                  </td>

                  <td>
                    {transaction.date}
                  </td>
                </tr>
              )
            )}

          </tbody>

        </table>

      </div>

    </div>
  );
}
