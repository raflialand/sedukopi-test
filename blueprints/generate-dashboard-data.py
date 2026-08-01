import csv
from collections import defaultdict, Counter
import os

DATASETS = r'D:\#MY DATA\AI & DATA\project-dummy\sedukopi-sales\data\01-raw'
OUTPUT = r'D:\#MY DATA\AI & DATA\project-dummy\sedukopi-sales\docs\05-dashboard'

def read_csv(filename):
    with open(os.path.join(DATASETS, filename), encoding='utf-8') as f:
        return list(csv.DictReader(f))

items = read_csv('menu_items.csv')
orders = read_csv('orders.csv')
details = read_csv('order_details.csv')

item_map = {i['item_id']: i for i in items}
order_map = {o['order_id']: o for o in orders}

os.makedirs(OUTPUT, exist_ok=True)

def write_csv(filename, headers, rows):
    path = os.path.join(OUTPUT, filename)
    with open(path, 'w', encoding='utf-8', newline='') as f:
        w = csv.writer(f)
        w.writerow(headers)
        w.writerows(rows)
    print(f'  Wrote {len(rows)} rows -> {filename}')

item_stats = defaultdict(lambda: {'orders': set(), 'qty': 0, 'subtotal': 0.0})
for d in details:
    iid = d['item_id']
    item_stats[iid]['orders'].add(d['order_id'])
    item_stats[iid]['qty'] += int(d['quantity'])
    item_stats[iid]['subtotal'] += float(d['subtotal'])

rows = []
for i in items:
    iid = i['item_id']
    s = item_stats[iid]
    price = float(i['price'])
    cost = float(i['cost_price'])
    margin_idr = price - cost
    margin_pct = round((margin_idr / price) * 100, 1) if price else 0
    order_count = len(s['orders'])
    units = s['qty']
    rev = round(s['subtotal'])
    rows.append([iid, i['name'], i['category'], price, cost, margin_idr, margin_pct,
                 order_count, units, rev, i['is_available'], i['calories']])

rows.sort(key=lambda r: r[9], reverse=True)
for rank, r in enumerate(rows, 1):
    r.append(rank)
rows_by_margin = sorted(rows, key=lambda r: r[5], reverse=True)
margin_rank_map = {r[0]: rank for rank, r in enumerate(rows_by_margin, 1)}
for r in rows:
    r.append(margin_rank_map[r[0]])

sorted_pop = sorted([r[7] for r in rows], reverse=True)
pop_cutoff = sorted_pop[len(rows)//2]
sorted_margin = sorted([r[5] for r in rows], reverse=True)
margin_cutoff = sorted_margin[len(rows)//2]

def bcg_quadrant(pop, margin):
    if pop >= pop_cutoff and margin >= margin_cutoff: return 'Star'
    if pop >= pop_cutoff and margin < margin_cutoff: return 'Plow Horse'
    if pop < pop_cutoff and margin >= margin_cutoff: return 'Puzzle'
    return 'Dog'

for r in rows:
    r.append(bcg_quadrant(r[7], r[5]))

write_csv('item-summary.csv',
    ['item_id','name','category','price','cost_price','margin_idr','margin_pct',
     'order_count','units_sold','revenue','is_available','calories',
     'popularity_rank','margin_rank','bcg_quadrant'], rows)

cat = defaultdict(lambda: {'items': set(), 'revenue': 0, 'cost': 0, 'units': 0})
for r in rows:
    c = r[2]
    cat[c]['items'].add(r[0])
    cat[c]['revenue'] += r[9]
    cat[c]['cost'] += r[4] * r[8]
    cat[c]['units'] += r[8]
cat_rows = []
for c, v in cat.items():
    profit = v['revenue'] - v['cost']
    margin_pct = round((profit / v['revenue']) * 100, 1) if v['revenue'] else 0
    cat_rows.append([c, len(v['items']), round(v['revenue']), round(v['cost']),
                     round(profit), margin_pct, v['units']])
cat_rows.sort(key=lambda r: r[4], reverse=True)
write_csv('category-summary.csv',
    ['category','item_count','revenue','total_cost','gross_profit','margin_pct','units_sold'], cat_rows)

monthly = defaultdict(lambda: defaultdict(lambda: {'revenue': 0, 'orders': set(), 'qty': 0}))
for d in details:
    o = order_map[d['order_id']]
    month = o['order_date'][:7]
    iid = d['item_id']
    monthly[month][iid]['revenue'] += float(d['subtotal'])
    monthly[month][iid]['orders'].add(d['order_id'])
    monthly[month][iid]['qty'] += int(d['quantity'])

mt_rows = []
for month in sorted(monthly.keys()):
    for iid, v in monthly[month].items():
        mt_rows.append([month, iid, item_map[iid]['name'], item_map[iid]['category'],
                        round(v['revenue']), len(v['orders']), v['qty']])
write_csv('monthly-item-trend.csv',
    ['month','item_id','item_name','category','revenue','order_count','units_sold'], mt_rows)

order_items = defaultdict(set)
for d in details:
    order_items[d['order_id']].add(d['item_id'])

pairs = Counter()
for oid, items_set in order_items.items():
    items_list = sorted(items_set)
    for i in range(len(items_list)):
        for j in range(i+1, len(items_list)):
            pairs[(items_list[i], items_list[j])] += 1

total_orders = len(orders)
pair_rows = []
for (a, b), count in pairs.most_common(50):
    pct = round(count / total_orders * 100, 2)
    pair_rows.append([a, item_map[a]['name'], b, item_map[b]['name'], count, pct])
write_csv('item-pairs.csv',
    ['item_a_id','item_a_name','item_b_id','item_b_name','times_bought_together','pct_of_orders'], pair_rows)

bcg_rows = [[r[0], r[1], r[2], r[3], r[7], r[5], r[12], r[13], r[9], r[14]] for r in rows]
write_csv('bcg-matrix.csv',
    ['item_id','name','category','price','order_count','margin_idr',
     'popularity_rank','margin_rank','revenue','bcg_quadrant'], bcg_rows)

total_items = len(items)
available = sum(1 for i in items if i['is_available'] == 'true')
avg_price = round(sum(float(i['price']) for i in items) / total_items)
avg_margin = round(sum(float(i['price']) - float(i['cost_price']) for i in items) / total_items)
total_rev = sum(r[9] for r in rows)
avg_margin_pct = round(sum(r[6] for r in rows) / len(rows), 1)
write_csv('menu-overview-kpi.csv',
    ['metric','value'],
    [['total_items', total_items],
     ['available_items', available],
     ['unavailable_items', total_items - available],
     ['avg_price', avg_price],
     ['avg_margin_idr', avg_margin],
     ['avg_margin_pct', avg_margin_pct],
     ['total_revenue', total_rev],
     ['total_orders', total_orders]])

# Top/bottom 10
top10 = sorted(rows, key=lambda r: r[7], reverse=True)[:10]
bot10 = sorted(rows, key=lambda r: r[7])[:10]
write_csv('top10-items.csv',
    ['item_id','name','category','price','order_count','units_sold','revenue','margin_pct'], 
    [[r[0],r[1],r[2],r[3],r[7],r[8],r[9],r[6]] for r in top10])
write_csv('bottom10-items.csv',
    ['item_id','name','category','price','order_count','units_sold','revenue','margin_pct'],
    [[r[0],r[1],r[2],r[3],r[7],r[8],r[9],r[6]] for r in bot10])

# Unavailable items
unavail_rows = [[i['item_id'], i['name'], i['category'], i['price'], i['cost_price'],
                 float(i['price'])-float(i['cost_price'])] for i in items if i['is_available'] == 'false']
write_csv('unavailable-items.csv',
    ['item_id','name','category','price','cost_price','margin_idr'], unavail_rows)

print(f'\nAll dashboard data files generated in: {OUTPUT}')
