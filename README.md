# PCRepairCenter

**Орындаған:** Нұрмахамбет Әли

**Диплом тақырыбы:** Компьютер жөндеу орталығының ақпараттық жүйесін әзірлеу.

## Пайдаланушылар
- Клиент — өтінім береді және күйін қарайды.
- Шебер — тапсырманы алады, диагностика және қызметтерді тіркейді.
- Әкімші — жөндеу есебін алады.

## Сценарий
Жөндеуді орындау: тапсырманы таңдау → диагностиканы тіркеу → қызметтерді тіркеу → күйді жаңарту. Бұл жаңа репозиторийге арналған ұсынылған сценарий; 12-аптадағы Sequence-пен сәйкестік тексерілмеген.

## Деректер моделі
6 кесте. customers–devices және devices–repair_orders 1:N; repair_orders–services M:N байланысы order_services арқылы. Атрибуттар атомарлы, қызмет бағасы жеке кестеде, аралық кестеде тек байланыс пен саны сақталады.

## Құжаттама
- [dfd-context PNG](docs/analysis/dfd-context.png) · [Draw.io](docs/analysis/dfd-context.drawio)
- [dfd-level0 PNG](docs/analysis/dfd-level0.png) · [Draw.io](docs/analysis/dfd-level0.drawio)
- [dfd-level1 PNG](docs/analysis/dfd-level1.png) · [Draw.io](docs/analysis/dfd-level1.drawio)
- [erd PNG](docs/database/erd.png) · [Draw.io](docs/database/erd.drawio)
- [SQL скрипті](docs/database/schema.sql)
- SQL нәтижесінің скриншоты PostgreSQL-де орындағаннан кейін қосылады.
