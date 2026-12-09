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

## Интерфейс (14 апта)

Талап нөмірлері бұрынғы README-дегі үш рөлдің сипаттамасына осы бөлімде берілді:
- Т1 — клиент өтінім береді және күйін қарайды.
- Т2 — шебер тапсырысты таңдап, диагностика мен қызметтерді тіркейді, күйді жаңартады.
- Т3 — әкімші жөндеу есебін алады.

[Навигация PNG](docs/ui/navigation.png) · [Draw.io](docs/ui/navigation.drawio)

| Экран | Талап | Кесте және бағандар |
|---|---|---|
| [Басты бет](docs/ui/screens/01-home.png) | Т1–Т3 | Рөлдер навигациясы |
| [Өтінімдер](docs/ui/screens/02-orders.png) | Т1, Т2 | repair_orders.id, device_id, technician_id, problem, status; customers.name; devices.model; technicians.name |
| [Жаңа өтінім](docs/ui/screens/03-request.png) | Т1 | repair_orders.id, device_id, technician_id, problem, status |
| [Диагностика](docs/ui/screens/04-diagnostics.png) | Т2 | repair_orders.id, device_id, technician_id, problem, status |
| [Қызметтер](docs/ui/screens/05-services.png) | Т2 | order_services.order_id, service_id, quantity; services.name, price |
| [Есеп](docs/ui/screens/06-report.png) | Т3 | repair_orders.id, status; order_services.quantity; services.price |
| [Қате күйі](docs/ui/screens/03-error.png) | Т1 | repair_orders.technician_id, problem |

### Түстер
| Status | Түс | HEX |
|---|---|---|
| New | Көк | #245BB5 |
| In progress | Сары | #E5B849 |
| Completed | Жасыл | #27845A |

Ақ #FFFFFF — фон, сұр #536273 — мәтін және шекара.

### Тексеру
Шебер таңдалмаса немесе ақау сипаттамасы бос/200 таңбадан ұзын болса, сақтау тоқтатылады. Қызмет саны оң бүтін сан болуы керек. Диагностика жеке баған емес, Diagnostics қызметі ретінде тіркеледі. 12-аптаның Sequence файлы репозиторийде табылмағандықтан, қате тармағы README сценарийі мен SQL шектеулері бойынша жобаланды; бастапқы Sequence-пен салыстыру қажет.

[Интерфейсті бағалау](docs/ui/evaluation.md)

## Интерфейсті бағалаудан кейінгі өзгерістер

Ұсыныс: «Сақтау» батырмасының атауын
«Өтінімді сақтау» деп өзгерту.

| Өзгеріске дейін (Before) | Өзгерістен кейін (After) |
|---|---|
| ![Before](docs/ui/before-after/before.png) | ![After](docs/ui/before-after/after.png) |

