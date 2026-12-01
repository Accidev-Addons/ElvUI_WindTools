local W = unpack((select(2, ...)))

W.Changelog[435] = {
	RELEASE_DATE = "2026/12/01",
	IMPORTANT = {
		["enUS"] = {
			"[Skins] The Parchment Remover toggle is removed because it did nothing. Use the ElvUI option instead: Skins > General > Parchment Remover. It now hides the background of the profession window and the recipe window. If the WindTools toggle was on, the ElvUI option is already on. Update ElvUI to 9.09.25.",
			"[Skins] Loss of Control: the Icon Shadow option is removed because the shadow was almost invisible on the dark backdrop of the frame. The icon always has its border now.",
			"[Fast Loot] The module is removed.",
		},
		["ruRU"] = {
			"[Скины] Убран переключатель «Удалить пергамент»: он ничего не делал. Вместо него есть такая же опция ElvUI: «Скины → Общие → Удалить пергамент». Теперь она прячет фон окна профессии и окна просмотра рецепта. Если переключатель WindTools был включён, опция ElvUI уже включена. Обновите ElvUI до 9.09.25.",
			"[Скины] Потеря контроля: убрана опция «Тень значка», потому что на тёмной подложке окна тень почти не была видна. Рамка вокруг значка теперь есть всегда.",
			"[Быстрая добыча] Модуль удалён.",
		},
	},
	IMPROVEMENT = {
		["enUS"] = {
			"[Chat Text] Class Icon is shown before the sender name in all chat messages, not only in the messages of the module.",
			"[Name Clip] The raid settings match the ElvUI groups: Raid and Raid 40. The old Raid 1-3 settings never applied to raid frames.",
			"[Extra Item Bar] The mover width follows the number of buttons: with fewer buttons than fit in a row, the mover is narrower.",
			"[Extra Item Bar] Disabled bars no longer show their movers in the mover mode.",
			"[Extra Item Bar] The New Item ID boxes in Custom Items and Blacklist explain how to add an item.",
			"[Rectangle Minimap] The visible part of the minimap reaches the screen edge. The minimap still cannot be dragged off screen.",
			"[Achievement Tracker] Meta-achievements list the names of the required achievements instead of empty rows.",
			"[Objective Tracker] Cosmetic Bar in the Gradient mode uses the chosen colors instead of black. The progress bar of the Achievement Tracker gets its gradient as well.",
			"[Skins] The cast bar shadow covers the bar and the attached icon also when the icon is on the right, and leaves the icon out when it is turned off.",
		},
		["ruRU"] = {
			"[Текст чата] «Значок класса» стоит перед именем отправителя во всех сообщениях чата, а не только в сообщениях модуля.",
			"[Обрезка имени] Настройки рейда совпадают с группами ElvUI: «Рейд» и «Рейд 40». Прежние «Рейд 1–3» на рейдовые рамки не действовали.",
			"[Панель предметов] Ширина фиксатора зависит от числа кнопок: если кнопок меньше, чем помещается в ряд, фиксатор уже.",
			"[Панель предметов] Выключенные панели больше не показывают свои фиксаторы.",
			"[Панель предметов] У полей «ID нового предмета» в «Свои предметы» и «Черный список» появилась подсказка, как добавить предмет.",
			"[Прямоугольная миникарта] Видимая часть миникарты встаёт вплотную к краю экрана. Утащить карту за экран по-прежнему нельзя.",
			"[Трекер достижений] У мета-достижений вместо пустых строк видны названия нужных достижений.",
			"[Трекер заданий] «Панель косметики» в режиме «Градиент» рисуется выбранными цветами, а не чёрной. Полоса прогресса в трекере достижений тоже рисуется с градиентом.",
			"[Скины] Тень полосы заклинаний охватывает полосу и прикреплённую иконку и тогда, когда иконка справа. Выключенную иконку тень не учитывает.",
		},
	},
}
