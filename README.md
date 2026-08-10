# ATM Assignment - Java 17

A clean in-memory CLI implementation of the ATM problem.

## Run

Prerequisites:
- Java 17+
- Gradle installed and available as `gradle`

Then:

```bash
chmod +x start.sh
./start.sh
```

The script runs tests first and then starts the CLI.

## Commands

```text
login [name]
deposit [amount]
withdraw [amount]
transfer [target] [amount]
logout
exit
```

## Business rules / decisions

1. Customer is created automatically by `login` if it does not exist.
2. All state is held in memory, so every application restart starts clean.
3. `BigDecimal` is used for money.
4. Zero and negative amounts are rejected.
5. A customer cannot login as another customer without logging out first.
6. A transfer to an unknown customer is rejected.
7. Self-transfer is rejected.
8. If a transfer exceeds the sender's cash balance, the available balance is transferred and the remainder becomes a debt from sender to target.
9. When a customer deposits money, outstanding debts owed by that customer are repaid first. Any remaining amount is added to the customer's balance.
10. When a creditor transfers money to a debtor, the transfer first offsets the debtor's outstanding debt to that creditor. Any remaining requested amount is transferred from cash balance.
11. No database is used because the assignment explicitly requires a clean state on each invocation.

## Example

```text
login Alice
deposit 100
logout
login Bob
deposit 80
transfer Alice 50
transfer Alice 100
deposit 30
logout
login Alice
transfer Bob 30
logout
login Bob
deposit 100
```

## Design

- CLI layer: command parsing and output
- Service layer: business rules
- Repository layer: in-memory state
- Model layer: Customer and DebtKey
- Exception layer: domain validation errors

## Tests

JUnit 5 tests cover deposits, withdrawals, insufficient transfer/debt creation,
debt repayment, debt offsetting, invalid target, and clean restart state.
