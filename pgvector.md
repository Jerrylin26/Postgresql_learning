# 新概念
1. Hybrid Search
2. Importance of meta data
3. 

# create table
CREATE TABLE pgvector (
    id serial primary key,
    content text,
    embedding vector(768)
);


# 向量相似度
歐幾里德距離 <-> : 兩點之間直線距離 
餘弦距離 <=> cosine distance :  1 - cosine similarity =   * =1 夾角90°  =2 完全相反  =0 方向相同
曼哈頓距離 <+> Manhattan distance : 兩點之間圍成直角三角型距離
點積 dot product <#> : 在postgresql是 negative inner product

***  正規化後的數據，餘弦距離 近似 點積


# 設 Index 種類: 用來減少需要算 distance 的資料量
## IVFFlat (Inverted File Flat): 先把分cluster，再search最接近的幾個cluster，然後找vector
    較適用於有限的資源和需要快速建立索引的場景，但可能需要進一步優化以達到較高的查詢性能。

* lists: 分多少 cluster
CREATE INDEX ON pgvector
USING ivfflat (embedding vector_cosine_ops)
WITH (lists = 100);

* 搜尋幾個clusters
SET ivfflat.probes = 10;

-------------------------------------------------------------

## HNSW (Hierarchical Navigable Small World) : 上層負責快速縮小搜尋範圍，下層負責精確找 nearest neighbor
    在查詢性能方面較佳，但需要更多的時間和內存來建立索引，這可能在有充足資源和對高性能有嚴格要求的場景下是可以接受的。

* m: 每個 node 保留幾個連線  ef_construction: 建 graph 搜尋深度
CREATE INDEX ON pgvector
USING hnsw (embedding vector_cosine_ops)
WITH (
    m = 16,
    ef_construction = 64
);

* 查詢時保留多少 candidate nodes。
SET hnsw.ef_search = 100;

# select
SELECT * FROM pgvector ORDER BY embedding <-> '[1, 1, 0.1]' LIMIT 2;
SELECT embedding <-> '[1, 1, 0.1]' AS distance FROM pgvector;
SELECT 1 - (embedding <=> '[1, 1, 0.1]') AS cosine_similarity FROM pgvector;


# create index
CREATE INDEX ON pgvector USING hnsw (embedding vector_cosine_ops);


# table 分層架構
CREATE TABLE pgvector (
    id BIGSERIAL PRIMARY KEY,

    -- 外部文件 id (例如 s3 key / uuid)
    document_uuid UUID NOT NULL UNIQUE,

    title TEXT,
    file_name TEXT NOT NULL,

    source_type TEXT, 
    -- pdf / ppt / website

    file_path TEXT,
    uploaded_by TEXT,

    total_pages INT,
    total_chunks INT,

    metadata JSONB,

    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE pgvector_chunks (
    id BIGSERIAL PRIMARY KEY,

    document_id BIGINT NOT NULL REFERENCES pgvector(id),

    chunk_index INT NOT NULL,

    page_number INT,

    content TEXT NOT NULL,

    embedding VECTOR(768) NOT NULL,

    token_count INT,

    metadata JSONB,

    created_at TIMESTAMP DEFAULT NOW()
);