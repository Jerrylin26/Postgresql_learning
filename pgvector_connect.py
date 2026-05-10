import psycopg2
from dotenv import load_dotenv
import os

load_dotenv()


# 1. 建立连接
try:
    conn = psycopg2.connect(
        database=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT")
    )
    # 创建游标
    cur = conn.cursor()
    print("数据库连接成功")

    # ---------------------------
    # SQL 语法操作示例
    # ---------------------------

    # 1. 建表 (CREATE)
    create_table_sql = """
    CREATE TABLE pgvector (
        id serial primary key,
        content text,
        embedding vector(768)
    );
    """
    # cur.execute(create_table_sql)
    print("表创建成功")

    # 2. 插入数据 (INSERT)
    insert_sql = "INSERT INTO pgvector (name, age) VALUES (%s, %s);"
    # cur.execute(insert_sql, ("Alice", 25))
    # cur.execute(insert_sql, ("Bob", 30))
    
    # 3. 提交事务 (重要！修改数据需执行)
    # conn.commit() 
    print("数据插入成功")

    # 4. 查询数据 (SELECT)
    select_sql = "SELECT * FROM pgvector;"
    cur.execute(select_sql)
    rows = cur.fetchall() # 获取所有结果
    print("查询结果:")
    for row in rows:
        print(row)

    # 5. 更新数据 (UPDATE)
    update_sql = "UPDATE pgvector SET age = %s WHERE name = %s;"
    # cur.execute(update_sql, (26, "Alice"))
    # conn.commit()
    print("数据更新成功")

    # 6. 删除数据 (DELETE)
    delete_sql = "DELETE FROM pgvector WHERE name = %s;"
    # cur.execute(delete_sql, ("Bob",))
    # conn.commit()
    print("数据删除成功")

except Exception as e:
    print(f"发生错误: {e}")
    if conn:
        conn.rollback() # 出现错误回滚
finally:
    # 4. 关闭游标和连接
    if cur:
        cur.close()
    if conn:
        conn.close()
    print("数据库连接已关闭")