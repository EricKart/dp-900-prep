"""A bank transfer, with and without a transaction. SQLite is built into Python, so there's nothing to install."""
import sqlite3


def new_bank():
    db = sqlite3.connect(":memory:", isolation_level=None)  # we write BEGIN / COMMIT ourselves
    db.execute("CREATE TABLE account (name TEXT PRIMARY KEY, balance INTEGER NOT NULL CHECK (balance >= 0))")
    db.execute("INSERT INTO account VALUES ('Asha', 500), ('Ravi', 100)")
    return db


def show(db, label):
    rows = dict(db.execute("SELECT name, balance FROM account"))
    print(f"{label:<34} Asha {rows['Asha']:>4}  Ravi {rows['Ravi']:>4}  total {sum(rows.values())}")


def crash():
    raise RuntimeError("the power went out")


db = new_bank()
show(db, "Start")
try:
    db.execute("UPDATE account SET balance = balance - 200 WHERE name = 'Asha'")
    crash()
    db.execute("UPDATE account SET balance = balance + 200 WHERE name = 'Ravi'")
except RuntimeError as e:
    print("   crash between the two steps:", e)
show(db, "Without a transaction")

db = new_bank()
try:
    db.execute("BEGIN")
    db.execute("UPDATE account SET balance = balance - 200 WHERE name = 'Asha'")
    crash()
    db.execute("UPDATE account SET balance = balance + 200 WHERE name = 'Ravi'")
    db.execute("COMMIT")
except RuntimeError as e:
    print("   crash between the two steps:", e)
    db.execute("ROLLBACK")
show(db, "With a transaction (atomicity)")

db = new_bank()
try:
    db.execute("BEGIN")
    db.execute("UPDATE account SET balance = balance + 900 WHERE name = 'Ravi'")
    db.execute("UPDATE account SET balance = balance - 900 WHERE name = 'Asha'")
    db.execute("COMMIT")
except sqlite3.IntegrityError as e:
    print("   the database refused:", e)
    db.execute("ROLLBACK")
show(db, "Spending too much (consistency)")
