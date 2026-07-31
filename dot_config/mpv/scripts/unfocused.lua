mp.observe_property("focused", "boolean", function(_, focused)
	if not focused then
		-- Вариант А: Полностью отключаем видеовывод (нагрузка на GPU = 0%),
		-- звук продолжает идти в реальном времени.
		mp.set_property("vid", "no")
	else
		-- Возвращаем первую видеодорожку при возврате на окно
		mp.set_property("vid", "1")
	end
end)
