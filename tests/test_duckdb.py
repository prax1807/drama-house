import duckdb


def test_duckdb_connection():
    connection = duckdb.connect(":memory:")
    result = connection.execute("SELECT 1 AS result").fetchone()

    assert result[0] == 1

    connection.close()