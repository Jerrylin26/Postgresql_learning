
# 基本SQL 取JSONB 語法
->：取出某個欄位的 JSON 結構
->>：取出某個欄位的純文字值
?：判斷某個 key 是否存在
@>：判斷某個 JSON 結構是否包含另一個結構

# 範例
## 查詢興趣包含 “reading” 的使用者
SELECT * FROM users
WHERE profile->'hobbies' ? 'reading';

## 查詢年齡大於 25 的使用者
SELECT * FROM users
WHERE (profile->>'age')::int > 25;
* ::int 轉int

## 查詢存在某個 key 的資料
SELECT * FROM users
WHERE profile ? 'company';



# create index
CREATE INDEX idx_profile ON users USING GIN (profile);

## 只針對部分 index
CREATE INDEX idx_profile_name ON users ((profile->>'name'));

