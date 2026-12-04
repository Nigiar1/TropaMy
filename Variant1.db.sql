BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Categories" (
	"CategoryID"	INTEGER,
	"Category"	TEXT,
	PRIMARY KEY("CategoryID")
);
CREATE TABLE IF NOT EXISTS "OrderItems" (
	"OrderItemID"	INTEGER,
	"OrderID"	INTEGER NOT NULL,
	"StockItemID"	INTEGER NOT NULL,
	"Quantity"	INTEGER NOT NULL,
	"PriceForQuantity"	TEXT NOT NULL,
	PRIMARY KEY("OrderItemID"),
	FOREIGN KEY("OrderID") REFERENCES "Orders"("OrderID"),
	FOREIGN KEY("StockItemID") REFERENCES "StockItems"("StockItemID"),
	CHECK(typeof("Quantity") = 'integer' AND "Quantity" > 0)
);
CREATE TABLE IF NOT EXISTS "Orders" (
	"OrderID"	INTEGER,
	"OrderNumber"	INTEGER,
	"OrderDate"	TEXT,
	"UserID"	INTEGER NOT NULL,
	PRIMARY KEY("OrderID"),
	FOREIGN KEY("UserID") REFERENCES "Users"("UserID")
);
CREATE TABLE IF NOT EXISTS "Productions" (
	"ProductionID"	INTEGER,
	"Production"	TEXT,
	PRIMARY KEY("ProductionID")
);
CREATE TABLE IF NOT EXISTS "Products" (
	"ProductID"	INTEGER,
	"Article"	TEXT NOT NULL UNIQUE,
	"SubctegoryID"	INTEGER NOT NULL,
	"Image"	TEXT,
	"ProductName"	TEXT,
	"ProductionID"	INTEGER NOT NULL,
	"Description"	TEXT,
	"Composition"	TEXT,
	"Price"	TEXT,
	PRIMARY KEY("ProductID"),
	FOREIGN KEY("ProductionID") REFERENCES "Productions"("ProductionID"),
	FOREIGN KEY("SubctegoryID") REFERENCES "Subcategories"("SubctegoryID")
);
CREATE TABLE IF NOT EXISTS "Roles" (
	"RoleID"	INTEGER,
	"Role"	TEXT,
	PRIMARY KEY("RoleID")
);
CREATE TABLE IF NOT EXISTS "StockItems" (
	"StockItemID"	INTEGER,
	"ProductNameID"	INTEGER NOT NULL,
	"VariantID"	INTEGER NOT NULL,
	"QuantityForOrder"	INTEGER NOT NULL,
	PRIMARY KEY("StockItemID"),
	FOREIGN KEY("ProductNameID") REFERENCES "Products"("ProductID"),
	FOREIGN KEY("VariantID") REFERENCES "Variants"("VariantID"),
	CHECK(typeof("QuantityForOrder") = 'integer' AND "QuantityForOrder" >= 0)
);
CREATE TABLE IF NOT EXISTS "Subcategories" (
	"SubctegoryID"	INTEGER,
	"CategoryID"	INTEGER NOT NULL,
	"Subcategory"	TEXT,
	PRIMARY KEY("SubctegoryID"),
	FOREIGN KEY("CategoryID") REFERENCES "Categories"("CategoryID")
);
CREATE TABLE IF NOT EXISTS "Users" (
	"UserID"	INTEGER,
	"LastName"	TEXT,
	"Name"	TEXT,
	"Surname"	TEXT,
	"Login"	TEXT NOT NULL UNIQUE,
	"RoleID"	INTEGER NOT NULL,
	PRIMARY KEY("UserID"),
	FOREIGN KEY("RoleID") REFERENCES "Roles"("RoleID")
);
CREATE TABLE IF NOT EXISTS "Variants" (
	"VariantID"	INTEGER,
	"Variants"	TEXT,
	PRIMARY KEY("VariantID")
);
INSERT INTO "Categories" ("CategoryID","Category") VALUES (1,'Рюкзаки');
INSERT INTO "Categories" ("CategoryID","Category") VALUES (2,'Укрытия');
INSERT INTO "Categories" ("CategoryID","Category") VALUES (3,'Спальное снаряжение');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (1,1,1,1,'3 490,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (2,1,32,2,'11 200,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (3,1,81,1,'1 890,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (4,2,8,2,'3 860,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (5,2,54,1,'5 680,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (6,2,70,1,'5 930,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (7,3,6,1,'4 280,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (8,3,16,1,'8 880,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (9,3,38,2,'22 490,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (10,4,10,1,'5 120,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (11,4,29,2,'14 850,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (12,4,69,1,'8 950,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (13,5,32,2,'11 200,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (14,5,42,1,'13 560,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (15,5,49,1,'4 200,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (16,6,21,1,'12 490,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (17,6,43,1,'26 900,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (18,6,65,2,'7 680,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (19,7,25,1,'13 760,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (20,7,56,2,'6 480,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (21,7,84,1,'4 970,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (22,8,17,2,'8 880,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (23,8,63,1,'9 820,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (24,8,73,1,'9 280,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (25,9,15,1,'3 562,50');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (26,9,34,1,'11 880,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (27,9,89,2,'990,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (28,10,22,1,'8 235,00');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (29,10,59,2,'3 877,50');
INSERT INTO "OrderItems" ("OrderItemID","OrderID","StockItemID","Quantity","PriceForQuantity") VALUES (30,10,78,1,'4 680,00');
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (1,7001,'12.04.2027',12);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (2,7002,'30.04.2027',13);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (3,7003,'01.05.2027',14);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (4,7004,'04.05.2027',15);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (5,7005,'10.05.2027',16);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (6,7006,'16.05.2027',17);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (7,7007,'24.05.2027',18);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (8,7008,'31.05.2027',19);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (9,7009,'01.06.2027',20);
INSERT INTO "Orders" ("OrderID","OrderNumber","OrderDate","UserID") VALUES (10,7010,'01.06.2027',12);
INSERT INTO "Productions" ("ProductionID","Production") VALUES (1,'Лесная артель');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (2,'Речной берег');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (3,'Земляника');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (4,'Скальный двор');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (5,'Белый склон');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (6,'Вольный ветер');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (7,'Северная нить');
INSERT INTO "Productions" ("ProductionID","Production") VALUES (8,'Тихий лагерь');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (1,'TR-001',1,'TR-001.png','Рюкзак «Мох»',1,'Компактный рюкзак с округлой молнией и мягкими лямками для коротких выходов.','Полиэстер 420D, сетчатая подкладка','3 490,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (2,'TR-002',1,'TR-002.png','Рюкзак «Быстрина»',2,'Передняя эластичная шнуровка удерживает ветровку на переходе.','Нейлон 210D рипстоп, эластичный шнур','4 280,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (3,'TR-003',1,'TR-003.png','Рюкзак «Листопад»',3,'Боковые карманы для фляг и передний карман с изогнутой молнией.','Полиэстер 450D, сетка','3 860,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (4,'TR-004',1,'TR-004.png','Рюкзак «Черника»',1,'Вход в основное отделение сворачивается и фиксируется ремнём.','Полиэстер с полиуретановой пропиткой','5 120,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (5,'TR-005',1,'TR-005.png','Рюкзак «Зарница»',2,'Основное отделение открывается по периметру для удобной укладки вещей.','Нейлон 330D, полиэстер','4 750,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (6,'TR-006',2,'TR-006.png','Рюкзак «Перевал»',4,'Верхний клапан и фронтальный сетчатый карман для вещей в дороге.','Нейлон 420D, сетка','8 880,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (7,'TR-007',2,'TR-007.png','Рюкзак «Горизонт»',5,'Два объёмных боковых кармана и регулируемая спинка.','Полиэстер 600D, алюминиевые латы','12 490,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (8,'TR-008',2,'TR-008.png','Рюкзак «Лесник»',1,'Сворачиваемая горловина защищает содержимое от брызг.','Нейлон рипстоп 420D','10 980,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (9,'TR-009',2,'TR-009.png','Рюкзак «Рассвет»',3,'Клапан регулируется по высоте, на поясном ремне предусмотрены карманы.','Нейлон 500D, вспененный полиэтилен','13 760,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (10,'TR-010',2,'TR-010.png','Рюкзак «Камень»',4,'Боковые стяжки фиксируют груз, широкий пояс распределяет нагрузку.','Полиэстер 600D, алюминиевые латы','14 850,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (11,'TR-011',3,'TR-011.png','Палатка «Роща»',5,'Самонесущая полусфера с перекрёстными дугами и тамбуром.','Полиэстер 68D, дуги из алюминия','11 200,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (12,'TR-012',3,'TR-012.png','Палатка «Песчаник»',6,'Туннельная конструкция на трёх дугах с торцевым входом.','Полиэстер 75D, дуги из дюралюминия','15 840,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (13,'TR-013',3,'TR-013.png','Палатка «Седловина»',4,'Низкий купол с перекрёстными дугами и тамбуром для снаряжения.','Силиконизированный нейлон, алюминий','22 490,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (14,'TR-014',3,'TR-014.png','Палатка «Уголёк»',7,'Двухслойная полусфера с боковым тамбуром.','Полиэстер 75D, алюминий','13 560,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (15,'TR-015',3,'TR-015.png','Палатка «Слобода»',8,'Высокая кемпинговая палатка с почти вертикальными стенками.','Полиэстер 190T, стальной каркас','26 900,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (16,'TR-016',3,'TR-016.png','Палатка «Ельник»',5,'Туннельная палатка с удлинённым передним тамбуром для рюкзаков.','Нейлон 70D с пропиткой, алюминий','18 700,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (17,'TR-017',4,'TR-017.png','Тент «Жнивьё»',6,'Прямоугольное полотнище для двускатной установки между опорами.','Полиэстер рипстоп, полиуретановое покрытие','4 200,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (18,'TR-018',4,'TR-018.png','Тент «Поляна»',8,'Шестиугольный тент с усиленными точками крепления растяжек.','Нейлон 70D, стропа','5 680,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (19,'TR-019',4,'TR-019.png','Тент «Терракота»',3,'Квадратный тент с центральной петлёй можно установить домиком.','Полиэстер 210T с пропиткой','6 480,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (20,'TR-020',4,'TR-020.png','Тент «Стриж»',2,'Ромбовидное укрытие с двумя основными точками подвеса.','Силиконизированный нейлон 40D','5 170,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (21,'TR-021',4,'TR-021.png','Тент «Дюна»',8,'Широкий групповой навес на четырёх опорах.','Полиэстер 300D, стальные стойки','9 820,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (22,'TR-022',5,'TR-022.png','Спальник «Озеро»',7,'Кокон с капюшоном и поперечными секциями утеплителя.','Нейлон 40D, полиэфирное волокно','7 680,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (23,'TR-023',5,'TR-023.png','Спальник «Костёр»',5,'Тёплый кокон с диагональной стёжкой и планкой вдоль молнии.','Полиэстер рипстоп, синтетический пух','8 950,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (24,'TR-024',5,'TR-024.png','Спальник «Опушка»',1,'Прямоугольный мешок расстёгивается в одеяло.','Полиэстер 190T, полая синтетическая нить','5 930,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (25,'TR-025',5,'TR-025.png','Спальник «Сумерки»',7,'Зауженный кокон с регулируемым капюшоном и мягкой подкладкой.','Нейлон 30D, микроволокно','9 280,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (26,'TR-026',5,'TR-026.png','Спальник «Морошка»',3,'Мешок-одеяло с боковой молнией и карманом для мелочей.','Полиэстер 210T, холлофайбер','6 240,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (27,'TR-027',6,'TR-027.png','Коврик «Лишайник»',1,'Ячеистый складной коврик собирается гармошкой.','Вспененный полиэтилен','1 890,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (28,'TR-028',6,'TR-028.png','Коврик «Волна»',2,'Надувной прямоугольный коврик с поперечными камерами и клапаном.','Нейлон 40D, термополиуретан','4 970,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (29,'TR-029',6,'TR-029.png','Коврик «Глина»',8,'Самонадувающийся коврик с округлыми углами и поворотным клапаном.','Полиэстер 75D, открытоячеистая пена','5 460,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (30,'TR-030',6,'TR-030.png','Коврик «Олива»',6,'Гладкий пенополиэтиленовый коврик сворачивается в рулон.','Двухслойный вспененный полиэтилен','1 320,00');
INSERT INTO "Products" ("ProductID","Article","SubctegoryID","Image","ProductName","ProductionID","Description","Composition","Price") VALUES (31,'TR-031',6,NULL,'Коврик «Слива»',7,'Зауженный надувной коврик с продольными камерами.','Нейлон 30D, термополиуретан','6 480,00');
INSERT INTO "Roles" ("RoleID","Role") VALUES (1,'Администратор');
INSERT INTO "Roles" ("RoleID","Role") VALUES (2,'Менеджер');
INSERT INTO "Roles" ("RoleID","Role") VALUES (3,'Авторизованный пользователь');
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (1,1,1,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (2,1,2,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (3,1,3,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (4,2,2,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (5,2,3,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (6,2,4,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (7,3,5,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (8,3,6,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (9,3,7,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (10,4,3,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (11,4,4,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (12,4,8,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (13,5,6,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (14,5,7,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (15,5,8,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (16,6,9,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (17,6,10,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (18,6,11,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (19,7,12,5);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (20,7,13,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (21,7,14,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (22,8,10,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (23,8,12,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (24,8,13,8);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (25,9,13,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (26,9,14,9);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (27,9,15,5);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (28,10,14,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (29,10,15,7);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (30,10,16,8);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (31,11,17,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (32,11,18,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (33,11,19,6);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (34,12,18,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (35,12,19,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (36,12,20,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (37,13,17,8);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (38,13,18,6);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (39,13,19,5);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (40,14,18,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (41,14,19,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (42,14,20,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (43,15,20,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (44,15,21,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (45,15,22,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (46,16,18,12);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (47,16,19,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (48,16,20,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (49,17,18,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (50,17,20,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (51,17,22,7);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (52,18,20,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (53,18,22,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (54,18,23,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (55,19,20,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (56,19,22,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (57,19,23,7);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (58,20,17,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (59,20,18,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (60,20,19,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (61,21,22,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (62,21,23,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (63,21,24,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (64,22,25,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (65,22,26,5);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (66,22,27,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (67,23,28,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (68,23,29,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (69,23,30,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (70,24,31,10);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (71,24,32,6);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (72,24,33,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (73,25,26,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (74,25,34,7);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (75,25,35,5);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (76,26,33,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (77,26,30,1);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (78,26,35,0);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (79,27,25,4);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (80,27,33,6);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (81,27,30,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (82,28,32,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (83,28,29,6);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (84,28,30,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (85,29,28,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (86,29,27,8);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (87,29,35,7);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (88,30,31,2);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (89,30,26,9);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (90,30,34,5);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (91,31,33,3);
INSERT INTO "StockItems" ("StockItemID","ProductNameID","VariantID","QuantityForOrder") VALUES (92,31,30,7);
INSERT INTO "Subcategories" ("SubctegoryID","CategoryID","Subcategory") VALUES (1,1,'Однодневные рюкзаки');
INSERT INTO "Subcategories" ("SubctegoryID","CategoryID","Subcategory") VALUES (2,1,'Треккинговые рюкзаки');
INSERT INTO "Subcategories" ("SubctegoryID","CategoryID","Subcategory") VALUES (3,2,'Палатки');
INSERT INTO "Subcategories" ("SubctegoryID","CategoryID","Subcategory") VALUES (4,2,'Тенты');
INSERT INTO "Subcategories" ("SubctegoryID","CategoryID","Subcategory") VALUES (5,3,'Спальные мешки');
INSERT INTO "Subcategories" ("SubctegoryID","CategoryID","Subcategory") VALUES (6,3,'Коврики');
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (1,'Белов','Максим','Андреевич','m.belov',1);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (2,'Смирнова','Алёна','Игоревна','a.smirnova',1);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (3,'Ушаков','Роман','Олегович','r.ushakov',1);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (4,'Громова','Тамара','Ильинична','t.gromova',1);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (5,'Носова','Ольга','Павловна','o.nosova',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (6,'Ефимов','Глеб','Петрович','g.efimov',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (7,'Кирсанов','Вадим','Ильич','v.kirsanov',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (8,'Миронова','Вера','Юрьевна','v.mironova',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (9,'Мазур','Лев','Антонович','l.mazur',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (10,'Синицына','Марина','Даниловна','m.sinitsyna',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (11,'Чернов','Андрей','Борисович','a.chernov',2);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (12,'Дроздова','Лидия','Викторовна','l.drozdova',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (13,'Сафонов','Павел','Григорьевич','p.safonov',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (14,'Тихонова','Анна','Дмитриевна','a.tikhonova',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (15,'Зимин','Олег','Романович','o.zimin',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (16,'Корнева','Инга','Олеговна','i.korneva',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (17,'Власов','Иван','Денисович','i.vlasov',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (18,'Горина','Ирина','Владимировна','i.gorina',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (19,'Давыдов','Артур','Витальевич','a.davydov',3);
INSERT INTO "Users" ("UserID","LastName","Name","Surname","Login","RoleID") VALUES (20,'Борисова','Нина','Сергеевна','n.borisova',3);
INSERT INTO "Variants" ("VariantID","Variants") VALUES (1,'12 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (2,'15 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (3,'20 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (4,'25 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (5,'18 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (6,'22 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (7,'28 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (8,'30 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (9,'35 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (10,'40 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (11,'45 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (12,'50 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (13,'60 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (14,'70 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (15,'80 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (16,'95 л');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (17,'1 место');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (18,'2 места');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (19,'3 места');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (20,'4 места');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (21,'5 мест');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (22,'6 мест');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (23,'8 мест');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (24,'10 мест');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (25,'160 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (26,'175 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (27,'190 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (28,'170 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (29,'185 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (30,'200 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (31,'150 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (32,'165 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (33,'180 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (34,'195 см');
INSERT INTO "Variants" ("VariantID","Variants") VALUES (35,'210 см');
CREATE UNIQUE INDEX IF NOT EXISTS "ux_stockitems_product_variant" ON "StockItems" (
	"ProductNameID",
	"VariantID"
);
COMMIT;
