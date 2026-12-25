# Skill-Atlassian-Ecosystem 流程圖

依 [main 的 ab6e4d1e](https://github.com/SyuanTsai/Skill-Atlassian-Ecosystem/tree/ab6e4d1eea563ee3009a3a6baacf8f6ed318b307) 靜態整理主要操作與分支，未實際執行外部操作。圖中省略部分例外處理，完整條件請見各節來源。

## 重構觀察

三組 API 設定都包含離線盤點、權限核對與唯讀測試。可共用檢查流程，保留各服務的站台、端點與權限規則。文件同步與需求發布則各自處理版本及衝突。

## work-with-jira

[skills/work-with-jira/SKILL.md](../skills/work-with-jira/SKILL.md)

```mermaid
flowchart TD
  A["確認 Jira 網址或單號與 JQL"]
  B{"可唯一定位站台？"}
  X["補齊站台資訊"]
  C{"核對連接器或 REST 站台"}
  D{"操作類型"}
  E["查詢並整理結果"]
  F{"核對授權與欄位"}
  G["執行變更並核對單號與狀態"]
  X2["保留草稿"]
  H["轉交 configure-jira-api-access"]
  A --> B
  B -->|否| X
  B -->|是| C
  C --> D
  D -->|讀取| E
  D -->|寫入| F
  F -->|已授權| G
  F -->|缺授權| X2
  C -->|缺設定| H
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|定位|網址、單號或JQL|比對站台|目標站台|
|連線|web-capability-contract.json|核對可用方式|存取狀態|
|查詢|單號或JQL|讀取議題|查詢結果|
|異動|欄位、授權|寫入並核對|更新結果|

</details>

## configure-jira-api-access

[skills/configure-jira-api-access/SKILL.md](../skills/configure-jira-api-access/SKILL.md)

```mermaid
flowchart TD
  A["確認 Jira 操作與站台"]
  B{"選擇存取方式"}
  C["核對可用站台"]
  D{"離線檢查 Jira 設定並遮蔽敏感值"}
  E["確認最小權限並設定"]
  F{"取得唯讀連線授權"}
  G["驗證目標端點並回報限制"]
  X["僅回報離線結果"]
  A --> B
  B -->|連接器| C
  B -->|REST| D
  D -->|需修復| E
  E --> F
  D -->|設定齊全| F
  F -->|已授權| G
  F -->|未授權| X
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|定位|Jira操作、站台|選擇連線方式|存取路徑|
|盤點|configuration.md|Test-JiraApiAccess.ps1|遮罩清單|
|需修復|shared-workflow.md|依授權執行Configure-JiraApiAccess.ps1|設定結果|
|驗證|端點、授權|獲准後唯讀測試|可用範圍|

</details>

## review-bitbucket-pull-request

[skills/review-bitbucket-pull-request/SKILL.md](../skills/review-bitbucket-pull-request/SKILL.md)

```mermaid
flowchart TD
  A["確認 PR 與授權模式"]
  B["讀取討論與來源及目標版本"]
  C{"兩個 commit 均可驗證？"}
  X["停止並列出缺口"]
  D["檢查差異與直接相依契約"]
  E{"比對既有發現與目前程式"}
  F["依穩定編號列出證據與處理狀態"]
  G["處理有效回饋並測試"]
  A --> B
  B --> C
  C -->|否| X
  C -->|是| D
  D --> E
  E -->|審查| F
  E -->|已授權修復| G
  G --> B
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|定位|PR、討論串|核對雙方commit|審查基準|
|審查|差異、相依契約|比對歷次發現|問題編號與證據|
|授權修復|review-actions.md|修正、測試、複審|處理狀態|

</details>

## configure-bitbucket-api-access

[skills/configure-bitbucket-api-access/SKILL.md](../skills/configure-bitbucket-api-access/SKILL.md)

```mermaid
flowchart TD
  A["確認 Bitbucket 操作與 PR 權限需求"]
  B{"離線盤點 API 設定"}
  C["列出必要權限並依授權設定"]
  D{"核對 Bitbucket Cloud API 位址"}
  X["停止連線"]
  E{"已授權唯讀測試？"}
  F["回報尚未驗證"]
  G["測試讀取並分開報告寫入權限"]
  A --> B
  B -->|需修復| C
  C --> D
  B -->|已設定| D
  D -->|不符| X
  D -->|符合| E
  E -->|否| F
  E -->|是| G
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|定位|Bitbucket操作、站台|選擇連線方式|存取路徑|
|盤點|configuration.md|Test-BitbucketApiAccess.ps1|遮罩清單|
|需修復|shared-workflow.md|依授權執行Configure-BitbucketApiAccess.ps1|設定結果|
|驗證|端點、授權|獲准後唯讀測試|可用範圍|

</details>

## manage-confluence-docs-as-code

[skills/manage-confluence-docs-as-code/SKILL.md](../skills/manage-confluence-docs-as-code/SKILL.md)

```mermaid
flowchart TD
  A{"確認站台與頁面範圍"}
  B["審查來源並綁定版本及處置"]
  C["維護頁面與檔案對應"]
  D{"執行 Test-ConfluenceDocs"}
  E{"預演 Push 並檢視差異"}
  X["停在預演"]
  F["推送並核對遠端版本"]
  A -->|匯入| B
  B --> C
  A -->|既有文件| C
  C --> D
  D -->|失敗| C
  D -->|通過| E
  E -->|未核准| X
  E -->|核准本次差異| F
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|匯入|import-review.md|Pull-ConfluenceDocs.ps1|來源快照|
|對應|confluence-mapping.schema.json|綁定頁面與版本|對應檔|
|預演|文件、對應檔|Test後預演Push|差異清單|
|發布|核准差異|Push-ConfluenceDocs.ps1|遠端版本|

</details>

## configure-confluence-api-access

[skills/configure-confluence-api-access/SKILL.md](../skills/configure-confluence-api-access/SKILL.md)

```mermaid
flowchart TD
  A["確認 Confluence 站台與操作"]
  B{"離線檢查連線設定"}
  C["依查詢或發布需求核對最小權限"]
  D["依授權修復設定"]
  E{"是否獲准唯讀測試？"}
  F["檢查站台與目標資源可讀性"]
  X["保留未驗證狀態"]
  A --> B
  B -->|不完整| C
  C --> D
  D --> E
  B -->|完整| E
  E -->|是| F
  E -->|否| X
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|定位|Confluence操作、站台|選擇連線方式|存取路徑|
|盤點|configuration.md|Test-ConfluenceApiAccess.ps1|遮罩清單|
|需修復|shared-workflow.md|依授權執行Configure-ConfluenceApiAccess.ps1|設定結果|
|驗證|端點、授權|獲准後唯讀測試|可用範圍|

</details>

## publish-requirements-to-confluence

[skills/publish-requirements-to-confluence/SKILL.md](../skills/publish-requirements-to-confluence/SKILL.md)

```mermaid
flowchart TD
  A["區分需求、假設、決策與相依性"]
  B["產生可預覽內容"]
  C["核對站台、空間與父頁"]
  D{"搜尋同名頁面"}
  E["準備新增"]
  F["核對頁面與版本"]
  X["停止並釐清目標"]
  G{"核對寫入授權"}
  H["發布並讀回頁面"]
  I["保留預覽"]
  A --> B
  B --> C
  C --> D
  D -->|無符合| E
  D -->|明確既有頁| F
  D -->|衝突| X
  E --> G
  F --> G
  G -->|已授權| H
  G -->|未授權| I
```

<details>
<summary>階段速查｜讀取、執行、產出</summary>

|階段|讀取|執行|產出|
|---|---|---|---|
|整理|requirements-structure.md|分類需求與假設|內容預覽|
|定位|站台、空間、父頁|比對同名頁與版本|新增／更新／衝突|
|發布|confluence-cloud-api.md|核准後寫入並讀回|頁面連結與版本|

</details>
