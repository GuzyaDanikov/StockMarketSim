extends Control

# Теги секторов для каждой компании в игре
var stock_tags = {
	"BananaCorp": ["USA", "IT"],
	"SpaceB-Lite": ["USA", "Tech"],
	"OilGiga": ["USA", "Energy"],
	"Adriatica": ["Russia", "Retail"],
	"Nash Metal": ["Russia", "Metal"],
	"NeftProm": ["Russia", "Energy"],
	"RusNeft": ["Russia", "Energy"],
	"Vosmerka Group": ["Russia", "Retail"],
	"HunterHead": ["Russia", "IT"],
	"Talashnikov Group": ["Russia", "Military"],
	"OnArktika": ["Russia", "Food"],
	"Yondex": ["Russia", "IT"],
	"Golge": ["USA", "IT"],
	"NeVKontakte": ["Russia", "IT"],
	"Bank BTB": ["Russia", "Bank"],
	"Prosto-Bank": ["Russia", "Bank"],
	"StroiDom": ["Russia", "Build"],
	"Vozdukhoflot": ["Russia", "Transport"],
	"SperBank": ["Russia", "Bank"]
}

# Текущие цены акций
var stocks = {
	"BananaCorp": 13000.0,
	"SpaceB-Lite": 26000.0,
	"OilGiga": 4500.0,
	"Adriatica": 60.0,
	"Nash Metal": 1050.0,
	"NeftProm": 340.0,
	"RusNeft": 600.0,
	"Vosmerka Group": 2100.0,
	"HunterHead": 1250.0,
	"Talashnikov Group": 450.0,
	"OnArktika": 1100.0,
	"Yondex": 4500.0,
	"Golge": 215000.0,
	"NeVKontakte": 320.0,
	"Bank BTB": 50.0,
	"Prosto-Bank": 500.0,
	"StroiDom": 1100.0,
	"Vozdukhoflot": 60.0,
	"SperBank": 300.0
}

# Хранилище старых цен
var old_stocks = {
	"BananaCorp": 13000.0,
	"SpaceB-Lite": 26000.0,
	"OilGiga": 4500.0,
	"Adriatica": 60.0,
	"Nash Metal": 1050.0,
	"NeftProm": 340.0,
	"RusNeft": 600.0,
	"Vosmerka Group": 2100.0,
	"HunterHead": 1250.0,
	"Talashnikov Group": 450.0,
	"OnArktika": 1100.0,
	"Yondex": 4500.0,
	"Golge": 215000.0,
	"NeVKontakte": 320.0,
	"Bank BTB": 50.0,
	"Prosto-Bank": 500.0,
	"StroiDom": 1100.0,
	"Vozdukhoflot": 60.0,
	"SperBank": 300.0
}

# Хранилище средних цен покупки акций игроком
var average_buy_prices = {
	"BananaCorp": 0.0,
	"SpaceB-Lite": 0.0,
	"OilGiga": 0.0,
	"Adriatica": 0.0,
	"Nash Metal": 0.0,
	"NeftProm": 0.0,
	"RusNeft": 0.0,
	"Vosmerka Group": 0.0,
	"HunterHead": 0.0,
	"Talashnikov Group": 0.0,
	"OnArktika": 0.0,
	"Yondex": 0.0,
	"Golge": 0.0,
	"NeVKontakte": 0.0,
	"Bank BTB": 0.0,
	"Prosto-Bank": 0.0,
	"StroiDom": 0.0,
	"Vozdukhoflot": 0.0,
	"SperBank": 0.0
}

# Массивы для хранения истории цен (для графика)
var stock_history = {}

var sanctioned_companies = {}

# Счетчик прибыльных дней для дивидендов
var profitable_days = {
	"BananaCorp": 0,
	"SpaceB-Lite": 0,
	"OilGiga": 0,
	"Adriatica": 0,
	"Nash Metal": 0,
	"NeftProm": 0,
	"RusNeft": 0,
	"Vosmerka Group": 0,
	"HunterHead": 0,
	"Talashnikov Group": 0,
	"OnArktika": 0,
	"Yondex": 0,
	"Golge": 0,
	"NeVKontakte": 0,
	"Bank BTB": 0,
	"Prosto-Bank": 0,
	"StroiDom": 0,
	"Vozdukhoflot": 0,
	"SperBank": 0
}

# Статус банкротства компаний
var bankrupt_companies = {
	"BananaCorp": false,
	"SpaceB-Lite": false,
	"OilGiga": false,
	"Adriatica": false,
	"Nash Metal": false,
	"NeftProm": false,
	"RusNeft": false,
	"Vosmerka Group": false,
	"HunterHead": false,
	"Talashnikov Group": false,
	"OnArktika": false,
	"Yondex": false,
	"Golge": false,
	"NeVKontakte": false,
	"Bank BTB": false,
	"Prosto-Bank": false,
	"StroiDom": false,
	"Vozdukhoflot": false,
	"SperBank": false
}

# Сколько акций сейчас у игрока
var my_portfolio = {
	"BananaCorp": 0,
	"SpaceB-Lite": 0,
	"OilGiga": 0,
	"Adriatica": 0,
	"Nash Metal": 0,
	"NeftProm": 0,
	"RusNeft": 0,
	"Vosmerka Group": 0,
	"HunterHead": 0,
	"Talashnikov Group": 0,
	"OnArktika": 0,
	"Yondex": 0,
	"Golge": 0,
	"NeVKontakte": 0,
	"Bank BTB": 0,
	"Prosto-Bank": 0,
	"StroiDom": 0,
	"Vozdukhoflot": 0,
	"SperBank": 0
}

# Деньги игрока на старте
var cash: float = 100000.0

#Комиссия и налог
const BROKER_FEE_RATE: float = 0.003 # 0.3% комиссия за покупку акций
const TAX_RATE: float = 0.13          # 13% налог на чистую прибыль при продаже

# Переменная выбранной акции
var selected_stock: String = ""

# База новостей
var news_pool = [
	{"text": "🔥 ЗАВОД СГОРЕЛ! У BananaCorp уничтожен склад.", "target": "BananaCorp", "impact": 0.5},
	{"text": "🚀 ПРОРЫВ! Космическая станция SpaceB вышла на орбиту.", "target": "SpaceB-Lite", "impact": 1.4},
	{"text": "📊 ОТЧЕТ: Прибыль OilGiga выросла на 10%.", "target": "OilGiga", "impact": 1.15},
	{"text": "📉 СКАНДАЛ: Директора BananaCorp поймали на взятке.", "target": "BananaCorp", "impact": 0.8},
	{"text": "😴 ШТИЛЬ: На рынке OilGiga ничего не происходит.", "target": "OilGiga", "impact": 1.0},
	
	{"text": "💥 КАТАСТРОФА! Ракета SpaceB-Lite взорвалась на старте, груз потерян.", "target": "SpaceB-Lite", "impact": 0.6},
	{"text": "🤬 СКАНДАЛ! Владелец SpaceB Игорь Таск устроил дебош в прямом эфире, инвесторы в панике.", "target": "SpaceB-Lite", "impact": 0.75},
	{"text": "📉 КРАХ ПРОЕКТА! Один из амбициозных дочерних проектов SpaceB обанкротился.", "target": "SpaceB-Lite", "impact": 0.65},
	
	{"text": "Adriatica запускает новую линейку безалкогольных напитков на лето.", "target": "Adriatica", "impact": 1.1},
	{"text": "На заводах NashMetal обновили доменные печи, производство выросло.", "target": "Nash Metal", "impact": 1.18},
	{"text": "Акции NeftProm под давлением из-за снижения мировых цен на энергоносители.", "target": "NeftProm", "impact": 0.85},
	{"text": "RusNeft открыла крупное месторождение на шельфе.", "target": "RusNeft", "impact": 1.25},
	{"text": "VosmerkaGroup зафиксировала рекордные продажи в сегменте гипермаркетов.", "target": "Vosmerka Group", "impact": 1.12},
	{"text": "HunterHead сообщает о жестком дефиците кадров на рынке, услуги сервиса дорожают.", "target": "HunterHead", "impact": 1.15},
	{"text": "TalashnikovGroup подписала масштабный госконтракт на экспорт оборудования.", "target": "Talashnikov Group", "impact": 1.3},
	{"text": "OnArktika увеличила объемы поставок красной рыбы в торговые сети.", "target": "OnArktika", "impact": 1.1},
	{"text": "Yondex презентовала продвинутую нейросеть, инвесторы скупают активы.", "target": "Yondex", "impact": 1.35},
	{"text": "Чистая прибыль IT-гиганта Golge превзошла все ожидания аналитиков.", "target": "Golge", "impact": 1.22},
	{"text": "В соцсети NeVKontakte произошел масштабный сбой, пользователи уходят к конкурентам.", "target": "NeVKontakte", "impact": 0.7},
	{"text": "BankBTB объявил о рекордных дивидендах по итогам прошедшего квартала.", "target": "Bank BTB", "impact": 1.2},
	{"text": "ProstoBank подвергся мощной хакерской атаке, приложение временно недоступно.", "target": "Prosto-Bank", "impact": 0.75},
	{"text": "StroiDom заморозил строительство нескольких ЖК из-за удорожания кирпича.", "target": "StroiDom", "impact": 0.8},
	{"text": "Vozdukhoflot отменил часть рейсов из-за задержки поставок запчастей.", "target": "Vozdukhoflot", "impact": 0.7},
	{"text": "SperBank внедрил оплату по биометрии во всех магазинах страны.", "target": "SperBank", "impact": 1.15}
]

# Настройки времени
var day_duration: float = 2.0  
var time_passed: float = 0.0   
var is_paused: bool = false    
var current_day: int = 0 

# Ссылки на ОКНА интерфейса
@onready var win_main_menu = $MarginContainer/VBoxContainer
@onready var win_market = $MarginContainer/VBoxContainer_Market
@onready var win_stock_detail = $MarginContainer/VBoxContainer_StockDetail
@onready var win_portfolio = $MarginContainer/Panel_Portfolio

# Ссылки на элементы внутри окон
@onready var balance_label = $MarginContainer/VBoxContainer/BalanceLabel
@onready var news_label = $MarginContainer/VBoxContainer_Market/NewsLabel
@onready var banana_button = $MarginContainer/VBoxContainer_Market/BananaPrice
@onready var spaceb_button = $MarginContainer/VBoxContainer_Market/SpaceBPrice
@onready var oil_button = $MarginContainer/VBoxContainer_Market/OilPrice
@onready var stock_detail_title = $MarginContainer/VBoxContainer_StockDetail/HBoxContainer_Header/StockDetailTitleLabel
@onready var stock_detail_price_title = $MarginContainer/VBoxContainer_StockDetail/StockDetailPriceTitleLabel
@onready var stock_detail = $MarginContainer/VBoxContainer_StockDetail/StockDetailLabel
@onready var stock_chart = $MarginContainer/VBoxContainer_StockDetail/StockChart
@onready var portfolio_label = $MarginContainer/Panel_Portfolio/VBoxContainer/ScrollContainer/PortfolioLabel

# Ссылки на кнопки паузы во всех окнах
@onready var pause_btn_menu = $MarginContainer/VBoxContainer/PauseButtonMenu
@onready var pause_btn_market = $MarginContainer/VBoxContainer_Market/PauseButton
@onready var pause_btn_detail = $MarginContainer/VBoxContainer_StockDetail/PauseButtonDetail
@onready var pause_btn_portfolio = $MarginContainer/Panel_Portfolio/VBoxContainer/PauseButtonPortfolio

# Ссылки на окно сделки
# Код сам автоматически обыщет всю Panel_Order и найдёт нужные узлы по именам
var win_order: Panel = null
@onready var order_window = $MarginContainer/Panel_Order





@onready var market_buttons = {
	"BananaCorp": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/BananaPrice,
	"SpaceB-Lite": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/SpaceBPrice,
	"OilGiga": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/OilPrice,
	"Adriatica": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/AdriaticaPrice,
	"Nash Metal": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/NashMetalPrice,
	"NeftProm": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/NeftPromPrice,
	"RusNeft": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/RusNeftPrice,
	"Vosmerka Group": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/VosmerkaGroupPrice,
	"HunterHead": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/HunterHeadPrice,
	"Talashnikov Group": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/TalashnikovGroupPrice,
	"OnArktika": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/OnArktikaPrice,
	"Yondex": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/YondexPrice,
	"Golge": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/GolgePrice,
	"NeVKontakte": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/NeVKontaktePrice,
	"Bank BTB": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/BankBTBPrice,
	"Prosto-Bank": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/ProstoBankPrice,
	"StroiDom": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/StroiDomPrice,
	"Vozdukhoflot": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/VozdukhoflotPrice,
	"SperBank": $MarginContainer/VBoxContainer_Market/ScrollContainer/VBoxContainer/SperBankPrice
}

#ENDGAME
var is_game_over: bool = false # Блокирует время при завершении игры
@onready var win_event = $MarginContainer/Panel_Event # Окно сделки 21-го дня
@onready var win_endgame = $MarginContainer/Panel_EndGame # Окно финала (Победа/Поражение)
@onready var event_text_label = $MarginContainer/Panel_Event/VBoxContainer/EventTextLabel
@onready var endgame_title_label = $MarginContainer/Panel_EndGame/VBoxContainer/EndGameTitleLabel
@onready var endgame_details_label = $MarginContainer/Panel_EndGame/VBoxContainer/EndGameDetailsLabel


func _ready():
	# Автоматически создаем историю и счетчики для всех акций из списка stocks
	for name in stocks.keys():
		stock_history[name] = [stocks[name], stocks[name]]
		profitable_days[name] = 0
		
	if stock_chart:
		stock_chart.draw.connect(_on_chart_draw)
		
	if win_event: win_event.visible = false
	if win_endgame: win_endgame.visible = false
	if win_order: win_order.visible = false

	# При старте показываем ТОЛЬКО главное меню, остальные окна скрываем
	show_window("main_menu")
	update_ui()

func _process(delta):
	if is_paused or is_game_over: return 
		
	time_passed += delta 
	if time_passed >= day_duration:
		time_passed = 0.0 
		next_day()

func next_day():
	current_day += 1
	for name in stocks.keys():
		old_stocks[name] = stocks[name]
		
	var global_event: String = "normal"
	var global_impact: float = 1.0
	
	if current_day % 15 == 0 and randf() < 0.4: 
		if randf() < 0.5:
			global_event = "crisis"
			global_impact = randf_range(0.6, 0.8) 
			news_label.text = "💥 КРИЗИС! Рынки летят на дно! День: " + str(current_day)
		else:
			global_event = "boom"
			global_impact = randf_range(1.2, 1.5) 
			news_label.text = "📈 БУМ! Все акции взлетают! День: " + str(current_day)
		
	else:
		if current_day == 100:
			news_label.text = "День " + str(current_day) + " | " + "⚡ СРОЧНО! Президент подписал указ о начале Специальной Военной Операции!"
			for name in stocks.keys():
				if "Russia" in stock_tags.get(name, []) and not bankrupt_companies[name]:
					stocks[name] *= randf_range(0.65, 0.7) 
			return 
		if current_day == 110:
			news_label.text = "День " + str(current_day) + " | " + "⚡ Страны запада вводят санкции! Рынки летят на дно!"
			for name in stocks.keys():
				if "Russia" in stock_tags.get(name, []) and not bankrupt_companies[name]:
					stocks[name] *= randf_range(0.65, 0.75) 
			return 
		if current_day == 121:
			news_label.text = "День " + str(current_day) + " | " + "⚡ Активы заморожены! Теперь торговля иностранными активами невозможна!"
			for name in stocks.keys():
				if "USA" in stock_tags.get(name, []) and not bankrupt_companies[name]:
					sanctioned_companies[name] = true # Активируем заморозку для этой компании
			return 

		if current_day == 215:
			news_label.text = "День " + str(current_day) + " | " + "⚡ Вышел указ Президента о частичной мобилизации!"
			for name in stocks.keys():
				if "Russia" in stock_tags.get(name, []) and not bankrupt_companies[name]:
					stocks[name] *= randf_range(0.65, 0.75) 
			return 
				
		if current_day == 230:
			news_label.text = "День " + str(current_day) + " | " + "⚡ Зумеры массово покидают страну в связи с новыми указами!"
			for name in stocks.keys():
				if "Russia" in stock_tags.get(name, []) and not bankrupt_companies[name]:
					stocks[name] *= randf_range(1.1, 1.4) 
			return 
		
		# --- НОВАЯ СИСТЕМА СЛУЧАЙНЫХ НОВОСТЕЙ
		# Бросаем кубик на появление новости (шанс 35%)
	
		else:
			
			var is_news_day = randf() < 0.35
			
			if is_news_day:
				# Выпала новость: берем случайную из пула
				var current_news = news_pool[randi() % news_pool.size()]
				news_label.text = "День " + str(current_day) + " | " + current_news["text"]
				
				# Применяем эффект новости к компании
				var target = current_news["target"]
				if not bankrupt_companies[target]:
					stocks[target] *= current_news["impact"]
			else:
				# Новости нет: на рынке затишье
				news_label.text = "День " + str(current_day) + " | На рынках затишье, серьезных новостей нет."

	
	for name in stocks.keys():
		if bankrupt_companies[name]:
			stocks[name] = 0.0
			continue
			
		var market_noise = randf_range(0.98, 1.02)
		stocks[name] *= market_noise
		if global_event != "normal":
			stocks[name] *= global_impact
			
		if stocks[name] > old_stocks[name]:
			profitable_days[name] += 1
			
		stock_history[name].append(stocks[name])
		if stock_history[name].size() > 15:
			stock_history[name].remove_at(0)
			
		if stocks[name] <= 1.0:
			stocks[name] = 0.0
			bankrupt_companies[name] = true
			news_label.text = "🚨 КРАХ! Компания " + name + " ОБАНKРОТИЛАСЬ!"
			if selected_stock == name:
				_on_back_to_market_pressed()
	
	if current_day % 30 == 0:
		var div_report = "💰 ДИВИДЕНДЫ (День " + str(current_day) + "): "
		var paid_any = false
		for name in stocks.keys():
			if bankrupt_companies[name] or my_portfolio[name] == 0:
				profitable_days[name] = 0
				continue
			if profitable_days[name] >= 5:
				var div_percent = randf_range(0.02, 0.05)
				var total_div = (stocks[name] * div_percent) * my_portfolio[name]
				cash += total_div
				div_report += name + " выплатила " + str(snapped(total_div, 0.01)) + "₽. "
				paid_any = true
			profitable_days[name] = 0
		if paid_any: news_label.text = div_report
		# Подсчет общего капитала (наличные + стоимость всех акций на руках)
	var total_wealth = cash
	for name in my_portfolio.keys():
		total_wealth += my_portfolio[name] * stocks[name]
	
	# 1. Условие победы (10 миллионов рублей)
	if total_wealth >= 10000000.0:
		trigger_end_game(true, "Накопив 10 000 000 ₽, вы зафиксировали прибыль, положили деньги на счёт и стали жить на проценты!")
		return
		
	# 2. Условие технического поражения (Капитал меньше 500 рублей)
	if total_wealth < 500.0:
		trigger_end_game(false, "Ваш капитал упал ниже 500 ₽. Чтобы не умереть с голоду вы пошли работать в Yondex,\nгде каждый день были окружены снобами релокантами, попивающими тыквенный раф.\nВаша жизнь превратилась в полный кошмар...")
		return

	# 3. Всплывающий выбор каждые 21 день
	if current_day % 21 == 0:
		is_paused = true # Ставим игру на паузу для выбора
		if win_event:
			win_event.visible = true
			event_text_label.text = "📅 ДЕНЬ " + str(current_day) + "\nМама заставляет пойти искать работу!\n\nВы можете бросить весь свой прогресс и выйти из игры сейчас, подписав соглашение, или продолжить рисковать на бирже ради 10 миллионов."

	update_ui()

func show_window(window_name: String):
	win_main_menu.visible = (window_name == "main_menu")
	win_market.visible = (window_name == "market")
	win_stock_detail.visible = (window_name == "stock_detail")
	win_portfolio.visible = (window_name == "portfolio")

func update_ui():
	var portfolio_value: float = 0.0
	for name in my_portfolio.keys():
		portfolio_value += my_portfolio[name] * stocks[name]
	var total_wealth = cash + portfolio_value
	
	if balance_label:
		balance_label.text = "💰 Наличные: " + str(snapped(cash, 0.01)) + " ₽\n📊 Общий капитал портфеля: " + str(snapped(total_wealth, 0.01)) + " ₽"
	
		# Автоматически обновляем и красим кнопки абсолютно всех акций в игре (без эмодзи)
	for name in market_buttons.keys():
		var btn = market_buttons[name]
		if btn:
			# Генерируем чистый текст названия компании с ценой и процентами
			btn.text = ("➡️ [ ВЫБРАНО ] " if selected_stock == name else "") + get_stock_text(name, "market")
			
			# Красим в зеленый при росте, в красный при падении
			if stocks[name] > old_stocks[name]:
				btn.add_theme_color_override("font_color", Color(0.2, 1, 0.2))
			elif stocks[name] < old_stocks[name]:
				btn.add_theme_color_override("font_color", Color(1, 0.3, 0.3))
	
	if win_stock_detail.visible and selected_stock != "":
		stock_detail_title.text = selected_stock + "\n" + selected_stock.left(4).to_upper()
		stock_detail_price_title.text = str(snapped(stocks[selected_stock], 0.01)) + " ₽" + "\n" + get_stock_text(selected_stock, "detail") + "  за сутки"
		stock_detail.text = "Ваш баланс: " + str(snapped(cash, 0.01)) + " ₽\nУ вас в наличии: " + str(my_portfolio[selected_stock]) + " шт."
		if stock_chart: stock_chart.queue_redraw()

		# 4. Обновляем четвертый экран (Портфолио)
	if portfolio_label:
		var portfolio_text = "--- ВАШ ПОРТФЕЛЬ ---\n\n"
		var has_any_stocks = false
		
		# Проверяем каждую акцию в цикле, чтобы не дублировать код
		#var company_emojis = {"BananaCorp": "🍌", "SpaceB-Lite": "🚀", "OilGiga": "🛢️"}
		
		for name in my_portfolio.keys():
			if my_portfolio[name] > 0:
				var count = my_portfolio[name]
				var current_price = stocks[name]
				var avg_price = average_buy_prices[name]
				
				# Текущая рыночная стоимость этого пакета акций
				var total_value = count * current_price
				# Сколько чистой прибыли или убытка принес этот пакет
				var profit_or_loss = (current_price - avg_price) * count
				
				# Формируем красивую строку
				portfolio_text += name + ": " + str(count) + " шт.\n" #company_emojis[name] + " " + 
				portfolio_text += "   └ Ср. цена покупки: " + str(snapped(avg_price, 0.01)) + " ₽\n"
				portfolio_text += "   └ Текущая стоимость пакета: " + str(snapped(total_value, 0.01)) + " ₽\n"
				
				# Дописываем доходность (плюс или минус)
				if profit_or_loss >= 0:
					portfolio_text += "   └ Доходность: +" + str(snapped(profit_or_loss, 0.01)) + " ₽ 🟢\n\n"
				else:
					portfolio_text += "   └ Доходность: " + str(snapped(profit_or_loss, 0.01)) + " ₽ 🔴\n\n"
					
				has_any_stocks = true
		
		if not has_any_stocks:
			portfolio_text += "📭 У вас пока нет купленных акций.\n"
			
		portfolio_text += "\n💰 Свободные наличные деньги: " + str(snapped(cash, 0.01)) + " ₽"
		portfolio_label.text = portfolio_text



	# Синхронизируем текст на ВСЕХ кнопках паузы
	var pause_text = "ПРОДОЛЖИТЬ ▶️" if is_paused else "ПАУЗА ⏸️"
	if pause_btn_menu: pause_btn_menu.text = pause_text
	if pause_btn_market: pause_btn_market.text = pause_text
	if pause_btn_detail: pause_btn_detail.text = pause_text
	if pause_btn_portfolio: pause_btn_portfolio.text = pause_text

func get_stock_text(name: String, tag: String) -> String: #, emoji: String
	if bankrupt_companies[name]: return name + ": [ БАНKРОТ ]" #emoji + " " + 
	var pct = 0.0
	if old_stocks[name] > 0: pct = ((stocks[name] - old_stocks[name]) / old_stocks[name]) * 100.0
	var price_str = str(snapped(stocks[name], 0.01)) + " ₽"
	if tag == "market" : return name + ": " + price_str + ("  ▲ +" if pct > 0.05 else "  ▼ ") + str(snapped(pct, 0.1)) + "%" #emoji + " " + 
	else: return ("▲ +" if pct > 0.05 else "▼ ") + str(snapped(pct, 0.1)) + "%"

# --- НАВИГАЦИЯ ПО ОКНАМ ---
func _on_menu_market_button_pressed(): show_window("market")
func _on_menu_portfolio_button_pressed(): show_window("portfolio")
func _on_back_to_menu_pressed(): show_window("main_menu")
func _on_back_to_market_pressed(): selected_stock = ""; show_window("market")

# --- КЛИК ПО АКЦИЯМ ---
func open_stock_detail(stock_name: String):
	if not bankrupt_companies[stock_name]:
		selected_stock = stock_name
		show_window("stock_detail")
		update_ui()

func _on_banana_price_pressed(): open_stock_detail("BananaCorp")
func _on_space_b_price_pressed(): open_stock_detail("SpaceB-Lite")
func _on_oil_price_pressed(): open_stock_detail("OilGiga")

func _on_adriatica_price_pressed(): open_stock_detail("Adriatica")
func _on_nash_metal_price_pressed(): open_stock_detail("Nash Metal")
func _on_neft_prom_price_pressed(): open_stock_detail("NeftProm")
func _on_rus_neft_price_pressed(): open_stock_detail("RusNeft")
func _on_vosmerka_group_price_pressed(): open_stock_detail("Vosmerka Group")
func _on_hunter_head_price_pressed(): open_stock_detail("HunterHead")
func _on_talashnikov_group_price_pressed(): open_stock_detail("Talashnikov Group")
func _on_on_arktika_price_pressed(): open_stock_detail("OnArktika")
func _on_yondex_price_pressed(): open_stock_detail("Yondex")
func _on_golge_price_pressed(): open_stock_detail("Golge")
func _on_ne_v_kontakte_price_pressed(): open_stock_detail("NeVKontakte")
func _on_bank_btb_price_pressed(): open_stock_detail("Bank BTB")
func _on_prosto_bank_price_pressed(): open_stock_detail("Prosto-Bank")
func _on_stroi_dom_price_pressed(): open_stock_detail("StroiDom")
func _on_vozdukhoflot_price_pressed(): open_stock_detail("Vozdukhoflot")
func _on_sper_bank_price_pressed(): open_stock_detail("SperBank")


# --- ДЕЙСТВИЯ КУПЛИ/ПРОДАЖИ ---
func _on_buy_button_pressed():
	if selected_stock == "": return
	if sanctioned_companies.get(selected_stock, false):
		stock_detail_title.text = "🚫 ОПЕРАЦИЯ ЗАБЛОКИРОВАНА!\nТорги иностранными акциями заморожены из-за санкций."
		return
		
	order_window.main_game = self
	order_window.current_order_type = "buy"
	order_window.current_order_qty = 0
	
	# Запускаем функцию открытия, которую ты написал!
	order_window.open_order_window()

func _on_sell_button_pressed():
	if selected_stock == "" or bankrupt_companies[selected_stock]: return
	if sanctioned_companies.get(selected_stock, false):
		stock_detail_title.text = "🚫 ОПЕРАЦИЯ ЗАБЛОКИРОВАНА!\nВы не можете продать замороженные активы."
		return
	if my_portfolio[selected_stock] <= 0:
		stock_detail_title.text = "У вас нет акций " + selected_stock + " для продажи!"
		return
		
	order_window.main_game = self
	order_window.current_order_type = "sell"
	order_window.current_order_qty = 0
	
	# Запускаем функцию открытия, которую ты написал!
	order_window.open_order_window()




# --- ЕДИНАЯ ФУНКЦИЯ ДЛЯ НАЖАТИЯ ЛЮБОЙ КНОПКИ ПАУЗЫ ---
func _on_pause_button_pressed():
	is_paused = !is_paused
	update_ui()

# --- ОТРИСОВКА ГРАФИКА ---
func _on_chart_draw():
	if selected_stock == "" or not stock_chart: 
		return
		
	var history = stock_history[selected_stock]
	if history.size() < 2: 
		return
		
	var chart_size = stock_chart.size
	
	# 1. Рисуем фон и рамку графика
	stock_chart.draw_rect(Rect2(Vector2.ZERO, chart_size), Color(0.12, 0.12, 0.15), true)
	stock_chart.draw_rect(Rect2(Vector2.ZERO, chart_size), Color(0.3, 0.3, 0.3), false, 1.0)
	
	# 2. Ищем минимальную и максимальную цену
	var max_val = history[0]
	var min_val = history[0]
	for val in history:
		if val > max_val: max_val = val
		if val < min_val: min_val = val
		
	if max_val == min_val: 
		max_val += 1.0
		min_val -= 1.0
		
	var val_range = max_val - min_val
	
	# 3. Рассчитываем координаты точек
	var step_x = chart_size.x / 14.0
	var visual_points = []
	
	for i in range(history.size()):
		var x = i * step_x
		var norm_y = (history[i] - min_val) / val_range
		var y = chart_size.y - (norm_y * (chart_size.y - 20.0) + 10.0)
		visual_points.append(Vector2(x, y))
		
	# 4. Определяем цвет тренда (зеленый/красный)
	var line_color = Color(0.2, 0.9, 0.2) if history[-1] >= history[0] else Color(1, 0.3, 0.3)
	
	# 5. Рисуем линии графика и точку текущей цены
	for i in range(visual_points.size() - 1):
		stock_chart.draw_line(visual_points[i], visual_points[i+1], line_color, 2.5, true)
		
	stock_chart.draw_circle(visual_points[-1], 4.0, line_color)

# Активация финала игры (Победа или Поражение)
func trigger_end_game(is_victory: bool, reason: String):
	is_game_over = true
	
	if win_main_menu: win_main_menu.visible = false
	if win_market: win_market.visible = false
	if win_stock_detail: win_stock_detail.visible = false
	if win_portfolio: win_portfolio.visible = false
	if win_event: win_event.visible = false
	
	if win_endgame:
		win_endgame.visible = true
		endgame_title_label.text = "🏆 ПОБЕДА! 🎉\n\nВы ни одного дня в своей жизни не проработали в офисе и обрели счастье!" if is_victory else "💀 ПОРАЖЕНИЕ 📉\n\nВам пришлось стать программистом в офисе..."
		endgame_title_label.add_theme_color_override("font_color", Color(0.2, 1, 0.2) if is_victory else Color(1, 0.3, 0.3))
		
		# Считаем финальный капитал для вывода
		var total_wealth = cash
		for name in my_portfolio.keys(): total_wealth += my_portfolio[name] * stocks[name]
		endgame_details_label.text = reason + "\n\nИтоговый капитал: " + str(snapped(total_wealth, 0.01)) + " ₽\nВаш путь завершился на " + str(current_day) + " день."
	
	
	
# Кнопка Вариант 1: Остаться и играть дальше (Окно 21-го дня)
func _on_event_stay_button_pressed():
	is_paused = false
	if win_event: win_event.visible = false
	update_ui()

# Кнопка Вариант 2: Согласиться и получить поражение (Окно 21-го дня)
func _on_event_leave_button_pressed():
	if win_event: win_event.visible = false
	trigger_end_game(false, "Вы согласились с мамой, ушли с биржи и устроились на работу.\nПосле устройства на работу разработчиком в СперБанке вы заработали много денег, нашли девушку, помылись,\nно так никогда и не стали счастливым...")

# Кнопка «Начать заново» на экране финала
func _on_restart_game_button_pressed():
	get_tree().reload_current_scene() # Перезапускает игру с нуля
