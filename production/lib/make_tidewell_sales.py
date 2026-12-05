# Tidewell Global sales, 2025 — generated with Faker (seed 300) for PL-300 Lesson 3
import csv, random, datetime, sys
from faker import Faker
fk=Faker('en_US'); Faker.seed(300); random.seed(300)
cats={'Tents':[('Trailhead 2P Tent',189),('Summit 4P Tent',329),('Basecamp 6P Tent',459)],
      'Backpacks':[('Ridge 35L Pack',119),('Canyon 55L Pack',179)],
      'Footwear':[('Trail Runner',129),('Alpine Hiking Boot',189)],
      'Clothing':[('Storm Shell Jacket',159),('Thermal Fleece',79),('Quick-Dry Shirt',39)],
      'Accessories':[('Headlamp 400',35),('Water Filter',49),('Trekking Poles',69)]}
regions={'North':1.1,'South':0.9,'East':1.2,'West':1.0,'Central':0.7}
customers=[fk.company() for _ in range(120)]
rows=[];oid=10001;start=datetime.date(2025,1,1)
for d in range(365):
    day=start+datetime.timedelta(d)
    season=1+0.45*(day.month in (5,6,7,8))-0.2*(day.month in (1,2))
    for _ in range(random.randint(3,8)):
        r=random.choices(list(regions),weights=regions.values())[0]
        c=random.choices(list(cats),weights=[3,2,2,3,2])[0]
        p,price=random.choice(cats[c])
        u=max(1,int(random.gauss(4,2)*season))
        rows.append([oid,day.isoformat(),r,c,p,random.choice(customers),u,price,round(u*price,2)]);oid+=1
with open(sys.argv[1],'w',newline='') as f:
    w=csv.writer(f);w.writerow(['OrderID','OrderDate','Region','Category','Product','Customer','Units','UnitPrice','Revenue']);w.writerows(rows)
print(len(rows),'rows', round(sum(r[8] for r in rows)))
