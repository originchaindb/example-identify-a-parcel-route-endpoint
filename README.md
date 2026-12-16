# Identify a parcel route endpoint

**Postal networks** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3406) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#identify-a-parcel-route-endpoint)

**Which depot hands over the final parcel?** A delivery team wants the last handoff in the route. The final destination and the place that sends to it are two different points.

Follow a line of arrows until a card has no outgoing arrow. Then step back exactly once.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-identify-a-parcel-route-endpoint.git
cd example-identify-a-parcel-route-endpoint
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | parent |
| --- | --- |
| Port | City |
| City | Local |
| Local | Door |
| Door | NULL |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.depots` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id
FROM unishop.depots
WHERE parent IS NULL;
```

Find the empty next stop in the route table. Door is where our chain ends.

### 2. Answer the question

```sql
SELECT id
FROM unishop.depots
WHERE parent = 'Door';
```

Reverse the question. Which card names Door as its next stop? Local handles that last handoff.

```json
[
  {
    "id": "Local"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Define a node for every card in [graph.toml](graph.toml). A `sends_to` edge goes from the card to its `parent`. The SDK registers `unishop.depots_graph` once, writes the nodes and reads native graph neighbours from OriginChainDB. The walk keeps a visited path so a loop cannot run forever. Compare the output to the SQL result. The graph is a separate snapshot of sample.json. Use a new database if you change that file.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Add a second local desk serving Door. A reverse search can return more than one answer.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
