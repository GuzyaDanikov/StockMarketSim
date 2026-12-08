extends Panel

var main_game = null # Сюда мы запишем ссылку на твой основной control.gd

# Ссылки на окно сделки
# Код сам автоматически обыщет всю Panel_Order и найдёт нужные узлы по именам
var win_order: Panel = null
var order_page_title: Label = null
var order_company_name: Label = null
var order_current_price: Label = null
var order_available_cash: Label = null
var order_qty_title: Label = null
var order_qty_input: LineEdit = null
var order_execute_button: Button = null

# Внутренние переменные режима сделки
var current_order_type: String = "buy" # Режим окна: "buy" (покупка) или "sell" (продажа)
var current_order_qty: int = 0         # Сколько лотов выбрал игрок прямо сейчас

func open_order_window():
	# 1. Находим саму главную панель ордера
	main_game.is_paused = true
	
	win_order = self
	
	if win_order:
		win_order.visible = true
		
		# 2. Ищем элементы внутри нового OrderLayout по их точным именам с твоего скриншота
		var layout = win_order.get_node("OrderLayout")
		if layout:
			order_page_title = layout.find_child("Label_PageTitle", true, false) as Label
			order_company_name = layout.find_child("Label_CompanyName", true, false) as Label
			order_current_price = layout.find_child("Label_CurrentPrice", true, false) as Label
			order_available_cash = layout.find_child("Label_AvailableCash", true, false) as Label
			order_qty_title = layout.find_child("Label_QtyTitle", true, false) as Label
			order_qty_input = layout.find_child("LineEdit_QtyInput", true, false) as LineEdit
			order_execute_button = layout.find_child("Button_ExecuteOrder", true, false) as Button

	# Скрываем карточку деталей акции на фоне
	if main_game.win_stock_detail: main_game.win_stock_detail.visible = false
	
	var price = main_game.stocks[main_game.selected_stock]
	
	# Заполняем данные названия, цены и баланса
	if order_company_name:
		order_company_name.text = main_game.selected_stock + "\n" + main_game.selected_stock.left(4).to_upper()
	if order_current_price:
		order_current_price.text = str(snapped(price, 0.01)) + " ₽\nПоследняя сделка"
	if order_available_cash:
		order_available_cash.text = str(snapped(main_game.cash, 0.01)) + " ₽"
	
	if current_order_type == "buy":
		if order_page_title: order_page_title.text = "Покупка"
		if order_execute_button: order_execute_button.text = "Купить"
		
		var max_qty = int(main_game.cash / (price * (1.0 + main_game.BROKER_FEE_RATE)))
		if order_qty_title:
			order_qty_title.text = "Количество лотов\nДоступно " + str(max_qty) + " лотов"
	else:
		if order_page_title: order_page_title.text = "Продажа"
		if order_execute_button: order_execute_button.text = "Продать"
		
		var max_qty = main_game.my_portfolio[main_game.selected_stock]
		if order_qty_title:
			order_qty_title.text = "Количество лотов\nДоступно " + str(max_qty) + " лотов"
		
	update_order_ui()



# Функция обновления текста лотов и стоимости на главной кнопке
func update_order_ui():
	if order_qty_input:
		order_qty_input.text = str(current_order_qty)
		
	if not win_order or main_game.selected_stock == "" or not order_execute_button: return
	
	var price = main_game.stocks[main_game.selected_stock]
	
	if current_order_type == "buy":
		var total_cost = current_order_qty * price * (1.0 + main_game.BROKER_FEE_RATE)
		order_execute_button.text = "Купить за " + str(snapped(total_cost, 0.01)) + " ₽"
	else:
		# При продаже считаем налог 13% с прибыли, если она есть
		var avg_buy = main_game.average_buy_prices[main_game.selected_stock]
		var profit_per_share = price - avg_buy
		var tax_per_share = (profit_per_share * main_game.TAX_RATE) if profit_per_share > 0.0 else 0.0
		var total_payout = current_order_qty * (price - tax_per_share)
		order_execute_button.text = "Продать на " + str(snapped(total_payout, 0.01)) + " ₽"

# Функция срабатывает, когда текст в поле меняется (руками или кнопками)
# Функция срабатывает, когда текст в поле меняется (руками или кнопками)
func _on_line_edit_qty_input_text_changed(new_text: String):
	if not order_qty_input:
		order_qty_input = $MarginContainer/Panel_Order.find_child("LineEdit_QtyInput", true, false) as LineEdit
		
	if main_game.selected_stock == "" or not order_qty_input: return
	
	# 1. Очищаем текст от любых символов, кроме цифр
	var regex = RegEx.new()
	regex.compile("[^0-9]")
	var clean_text = regex.sub(new_text, "", true)
	
	# Если пользователь полностью всё стёр, ставим 0
	if clean_text == "":
		clean_text = "0"
		
	var entered_qty = int(clean_text)
	var price = main_game.stocks[main_game.selected_stock]
	
	# 2. Проверяем максимальный доступный лимит
	var max_qty = 0
	if current_order_type == "buy":
		max_qty = int(main_game.cash / (price * (1.0 + main_game.BROKER_FEE_RATE)))
	else:
		max_qty = main_game.my_portfolio[main_game.selected_stock]
		
	# Если ввели больше лимита — срезаем до максимума
	if entered_qty > max_qty:
		entered_qty = max_qty
		clean_text = str(max_qty)
		
	# Сохраняем итоговое проверенное значение
	current_order_qty = entered_qty
	
	# 3. Важно: Обновляем текст в LineEdit только если он отличается от введенного.
	# Это предотвращает бесконечную рекурсию и не ломает ввод.
	if order_qty_input.text != clean_text:
		# Временно отключаем сигнал, чтобы изменение текста не вызвало эту функцию повторно
		order_qty_input.set_block_signals(true)
		order_qty_input.text = clean_text
		order_qty_input.set_block_signals(false)
		
		# Возвращаем курсор в конец строки
		order_qty_input.caret_column = order_qty_input.text.length()
		
	# Пересчитываем стоимость на большой нижней кнопке
	update_order_ui_buttons_only()





# Кнопка ПЛЮС
func _on_button_plus_pressed():
	if not main_game or main_game.selected_stock == "": return
	_on_line_edit_qty_input_text_changed(str(current_order_qty + 1))
	update_order_ui()

# Кнопка МИНУС
func _on_button_minus_pressed():
	if not main_game or main_game.selected_stock == "": return
	if current_order_qty > 0:
		_on_line_edit_qty_input_text_changed(str(current_order_qty - 1))
	update_order_ui()

# Кнопка НАЗАД (Стрелочка в шапке)
func _on_button_back_to_stock_detail_pressed():
	if not main_game: return
	
	if win_order: win_order.visible = false
	if main_game.win_stock_detail: main_game.win_stock_detail.visible = true
	
	main_game.is_paused = false
	main_game.update_ui()

# ГЛАВНАЯ КНОПКА СДЕЛКИ (Выполнить заявку)
func _on_button_execute_order_pressed():
	if current_order_qty <= 0: return
	
	var price = main_game.stocks[main_game.selected_stock]
	
	if current_order_type == "buy":
		var cost = current_order_qty * price
		var fee = cost * main_game.BROKER_FEE_RATE
		var total_cost = cost + fee
		
		if main_game.cash >= total_cost:
			main_game.cash -= total_cost
			
			# Пересчитываем среднюю цену покупки для портфеля
			var current_count = main_game.my_portfolio[main_game.selected_stock]
			var old_average = main_game.average_buy_prices[main_game.selected_stock]
			var new_average = ((old_average * current_count) + total_cost) / (current_count + current_order_qty)
			main_game.average_buy_prices[main_game.selected_stock] = new_average
			
			main_game.my_portfolio[main_game.selected_stock] += current_order_qty
	else:
		var avg_buy = main_game.average_buy_prices[main_game.selected_stock]
		var profit_per_share = price - avg_buy
		var tax_per_share = (profit_per_share * main_game.TAX_RATE) if profit_per_share > 0.0 else 0.0
		var total_payout = current_order_qty * (price - tax_per_share)
		
		if main_game.my_portfolio[main_game.selected_stock] >= current_order_qty:
			main_game.cash += total_payout
			main_game.my_portfolio[main_game.selected_stock] -= current_order_qty
			if main_game.my_portfolio[main_game.selected_stock] == 0:
				main_game.average_buy_prices[main_game.selected_stock] = 0.0
				
	# Возвращаемся на экран деталей акции после успешной сделки
	_on_button_back_to_stock_detail_pressed()
	
# Вспомогательная микро-функция, чтобы не перезаписывать текст LineEdit во время ввода
func update_order_ui_buttons_only():
	if main_game.selected_stock == "" or not order_execute_button: return
	var price = main_game.stocks[main_game.selected_stock]
	
	if order_qty_input and order_qty_input.text == "" and current_order_qty == 0:
		order_qty_input.text = "0"
	
	if current_order_type == "buy":
		var total_cost = current_order_qty * price * (1.0 + main_game.BROKER_FEE_RATE)
		order_execute_button.text = "Купить за " + str(snapped(total_cost, 0.01)) + " ₽"
	else:
		var avg_buy = main_game.average_buy_prices[main_game.selected_stock]
		var profit_per_share = price - avg_buy
		var tax_per_share = (profit_per_share * main_game.TAX_RATE) if profit_per_share > 0.0 else 0.0
		var total_payout = current_order_qty * (price - tax_per_share)
		order_execute_button.text = "Продать на " + str(snapped(total_payout, 0.01)) + " ₽"
