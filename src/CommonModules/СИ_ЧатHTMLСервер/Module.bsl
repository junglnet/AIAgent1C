#Область ПрограммныйИнтерфейс

// Полный HTML-заголовок документа истории: открывает <html><head> со стилями
// и открывает <body>. Вызывающий код обязан закрыть документ
// "</body></html>".
//
// Документ собирается БЕЗ <!DOCTYPE html> - движок поля работает в
// quirks-режиме. Standards-режим в движке поля прокрутку ломает: переполнение
// контента не отдаётся ни через body, ни через html, записи scrollTop не
// двигают вид (подробности - в комментарии внутри функции). Скрипты в
// документе выполняются: см. ПолучитьСкриптДокументаHTML.
//
// Контейнер прокрутки - ТОЛЬКО body: html{overflow:hidden} не даёт вьюпорту
// прокручиваться (на нём же держится фон), а body{overflow-y:auto;height:100%}
// скроллится сам. Это сохраняет работу прокрутки через
// Документ.body.scrollTop со стороны 1С.
// scroll-behavior:smooth включает нативную плавную прокрутку: отдельные
// обработчики ожидания для интерполяции scrollTop больше не нужны. Если движок
// scroll-behavior не поддержит, прокрутка останется мгновенной - работоспособная
// деградация.
//
// Параметры:
//  ТемнаяТема - Булево - Истина: тёмная палитра чата, Ложь - светлая
//   (см. ПолучитьСтилиТемыCSS / ПолучитьПалитруТемы).
//
// Возвращаемое значение:
//  Строка - HTML-строка заголовка документа.
Функция ПолучитьЗаголовокHTML(Знач ТемнаяТема = Ложь) Экспорт

	Возврат "<html><head><meta http-equiv=""X-UA-Compatible"" content=""IE=edge"">"
		+ "<meta charset=""UTF-8"">"
		+ "<style>"
		+ "html,body{height:100%;margin:0;}"
		+ "html{overflow:hidden;background-repeat:repeat;background-position:0 0;}"
		+ "body{overflow-y:auto;box-sizing:border-box;padding:10px;font-size:14px;-webkit-font-smoothing:antialiased;text-rendering:optimizeLegibility;}"
		+ "html,body{scroll-behavior:smooth;}"
		+ "body,div,span,p,td,th,li{font-family:'Roboto','Segoe UI','Segoe UI Emoji','Segoe UI Symbol',Arial,sans-serif !important;}"
		+ "a.chatbtn{display:inline-block;vertical-align:middle;text-decoration:none;cursor:pointer;"
		+ "border-radius:8px;padding:10px 16px 10px 16px;"
		+ "font-size:13px;font-weight:700;text-transform:uppercase;letter-spacing:0.5px;line-height:1.4;text-align:left;"
		+ "font-family:'Roboto','Segoe UI','Segoe UI Emoji','Segoe UI Symbol',Arial,sans-serif;}"
		+ "a.chatbtn span{background:transparent;color:inherit;display:inline;padding:0;}"
		+ "a.si-link-totable{display:inline-block;vertical-align:middle;text-decoration:none;cursor:pointer;"
		+ "font-size:13px;font-weight:600;line-height:1.4;}"
		+ "a.si-link-totable:hover{text-decoration:underline;}"
		+ "a.chatbtnopt{display:block;text-decoration:none;cursor:pointer;"
		+ "border-radius:8px;padding:7px 14px;"
		+ "font-size:14px;font-weight:600;line-height:1.4;white-space:normal;word-wrap:break-word;overflow-wrap:break-word;text-align:left;"
		+ "font-family:'Roboto','Segoe UI','Segoe UI Emoji','Segoe UI Symbol',Arial,sans-serif;}"
		+ ".si-start-tips a.chatbtnopt{display:inline-block;vertical-align:top;margin:0 8px 8px 0;letter-spacing:0.3px;}"
		+ ".si-msg{display:flex;margin-bottom:10px;}"
		+ ".si-msg-user{justify-content:flex-end;}"
		+ ".si-msg-bot{justify-content:flex-start;}"
		+ ".si-card{border-radius:18px 18px 6px 18px;border-style:solid;border-width:1px;padding:10px 16px;max-width:80%;word-wrap:break-word;}"
		+ ".si-card-err{border-radius:16px 16px 6px 16px;}"
		+ ".si-card-live{max-width:90%;}"
		+ ".si-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:4px;}"
		+ ".si-role{white-space:nowrap;font-size:12px;font-weight:600;}"
		+ ".si-body{font-size:14px;line-height:1.45;}"
		+ ".si-body-sm{font-size:13px;line-height:1.45;}"
		+ ".si-meta{font-size:11px;opacity:0.65;margin-bottom:4px;}"
		+ ".si-copy{text-decoration:none;cursor:pointer;margin-left:8px;display:inline-flex;vertical-align:middle;}"
		+ ".si-reason{margin-bottom:8px;border-style:solid;border-width:1px;border-radius:10px;padding:6px 10px;font-size:12px;line-height:1.4;}"
		+ ".si-reason>summary{cursor:pointer;font-weight:600;font-size:12px;}"
		+ ".si-tools{margin-top:6px;font-size:12px;}"
		+ ".si-dot{width:8px;height:8px;border-radius:50%;display:inline-block;vertical-align:middle;}"
		+ ".si-dot1{margin-left:10px;}"
		+ ".si-dot2,.si-dot3{margin-left:6px;}"
		+ "@keyframes siPulse{0%,100%{opacity:0.35}50%{opacity:1}}"
		+ ".siDot1{animation:siPulse 1.2s ease-in-out infinite}"
		+ ".siDot2{animation:siPulse 1.2s ease-in-out infinite 0.2s}"
		+ ".siDot3{animation:siPulse 1.2s ease-in-out infinite 0.4s}"
		+ ".si-panel{margin-top:10px;padding:11px 14px;border-style:solid;border-width:1px;border-radius:14px;text-align:left;}"
		+ ".si-panel-title{font-size:13px;font-weight:600;margin-bottom:8px;}"
		+ ".si-q{font-size:13px;font-weight:600;margin-bottom:8px;line-height:1.4;word-wrap:break-word;}"
		+ ".si-call{margin:0 0 6px 0;font-size:13px;word-wrap:break-word;}"
		+ ".si-args{font-size:12px;}"
		+ ".si-perm-hint{font-size:12px;margin:0 0 8px 0;}"
		+ ".si-summary{border-style:solid;border-width:1px;border-radius:12px;padding:9px 14px;margin:0 0 14px 0;font-size:12px;}"
		+ ".si-md-pre{border-style:solid;border-width:1px;border-radius:12px;padding:10px 12px;margin:6px 0;overflow-x:auto;line-height:1.45;}"
		+ ".si-md-pre code{font-family:Consolas,'Courier New',monospace;font-size:13px;white-space:pre;}"
		+ ".si-md-code{font-family:Consolas,'Courier New',monospace;font-size:13px;border-radius:6px;padding:1px 5px;}"
		+ ".si-md-hr{border:none;border-top-style:solid;border-top-width:1px;margin:8px 0;}"
		+ ".si-md-h{margin:8px 0 4px 0;}"
		+ ".si-md-quote{margin:6px 0;padding:7px 12px;border-left-style:solid;border-left-width:3px;border-radius:0 10px 10px 0;}"
		+ ".si-md-list{margin:6px 0;padding-left:24px;}"
		+ ".si-md-li{margin:2px 0;}"
		+ ".si-md-table{border-collapse:collapse;font-size:13px;width:100%;}"
		+ ".si-md-th{border-style:solid;border-width:1px;padding:5px 10px;text-align:left;}"
		+ ".si-md-td{border-style:solid;border-width:1px;padding:5px 10px;}"
		+ ".si-md-a{text-decoration:underline;}"
		+ ".si-scroll-x{overflow-x:auto;margin:8px 0;}"
		+ ".si-shot{border-style:solid;border-width:1px;border-radius:8px;padding:6px;margin:4px 0;overflow:auto;}"
		+ ".si-thumb{border-radius:8px;display:block;margin:4px 0;cursor:pointer;max-width:240px;max-height:180px;}"
		+ ".si-chip{display:inline-block;vertical-align:middle;text-decoration:none;cursor:pointer;margin:2px 0;border-radius:999px;padding:3px 12px;font-size:12px;font-weight:600;border-style:solid;border-width:1px;}"
		+ ".si-btn-totable{margin-top:8px;text-align:right;}"
		+ ".si-btn-opt{margin:0 0 6px 0;}"
		+ ".si-btn-perm{margin:0 6px 6px 0;display:inline-block;}"
		+ ".si-start{padding:10px 2px 4px 2px;}"
		+ ".si-start-title{font-size:20px;font-weight:700;margin:0 0 6px 0;}"
		+ ".si-start-text{font-size:13px;line-height:1.5;margin:0 0 14px 0;}"
		+ ".si-start-tips{margin:0 0 16px 0;}"
		+ ".si-start-roles{display:block;margin:0 0 16px 0;}"
		+ ".si-role-tile{display:inline-block;vertical-align:top;width:200px;margin:0 8px 8px 0;"
		+ "border-style:solid;border-width:1px;border-radius:12px;padding:10px 12px;text-decoration:none;}"
		+ ".si-role-title{font-size:14px;font-weight:700;margin:0 0 4px 0;}"
		+ ".si-role-text{font-size:12px;line-height:1.4;}"
		+ ".si-chart-card{border-style:solid;border-width:1px;border-radius:12px;padding:10px 12px;margin:0 0 14px 0;}"
		+ ".si-chart-title{font-size:14px;font-weight:700;margin:0 0 6px 0;}"
		+ ".si-chart-body{margin:0 0 6px 0;overflow-x:auto;}"
		+ ".si-chart-body svg{display:block;max-width:100%;height:auto;}"
		+ ".si-chart-caption{font-size:12px;margin:0 0 8px 0;}"
		+ ".si-chart-actions{margin:0;}"
		+ "</style>"
		+ ПолучитьСтилиТемыHTML(ТемнаяТема)
		+ "</head><body>"
		+ ПолучитьСкриптДокументаHTML();

КонецФункции

// CSS-текст палитры чата - содержимое узла <style id="siTheme">.
//
// Единственный источник цветов оформления чата. Генераторы разметки
// (ПолучитьBubbleUserHTML, ПолучитьBubbleAssistantHTML, ...) и разбор markdown
// (СИ_МаркдаунHTML) навешивают только классы .si-*, а цвета живут здесь, поэтому
// тему можно переключить, заменив текст этого блока, БЕЗ пересоздания документа
// (см. siSetTheme). Цвета в inline-стилях разметки не остаются: CSS-класс
// не переопределил бы inline-стиль, и тема не переключилась бы.
//
// ВАЖНО: CSS custom properties (var(--x)), prefers-color-scheme и
// background-clip:text НЕ используются - палитра генерируется плоским текстом
// на стороне сервера, чтобы оформление не зависело от поддержки этих
// возможностей движком поля (тонкий клиент на старом движке их не имеет).
//
// Параметры:
//  ТемнаяТема - Булево - Истина: тёмная палитра; Ложь - светлая.
//
// Возвращаемое значение:
//  Строка - CSS без обрамляющего тега <style>.
//
Функция ПолучитьСтилиТемыCSS(Знач ТемнаяТема = Ложь) Экспорт

	Палитра = ПолучитьПалитруТемы(ТемнаяТема);

	Части = Новый Массив;
	Части.Добавить("html{background-color:" + Палитра.ФонСтраницы + ";}");
	Части.Добавить("body{color:" + Палитра.ЦветТекста + ";}");
	Части.Добавить(".si-card-bot{color:" + Палитра.ТекстКарточки
		+ ";background:" + Палитра.ФонКарточки
		+ ";border-color:" + Палитра.РамкаКарточки
		+ ";box-shadow:" + Палитра.ТеньКарточки + ",inset 4px 0 0 " + Палитра.АкцентРоли + ";}");
	Части.Добавить(".si-card-user{color:" + Палитра.ТекстПользователя
		+ ";background:" + Палитра.ФонПользователя
		+ ";border-color:" + Палитра.РамкаПользователя
		+ ";box-shadow:" + Палитра.ТеньПользователя + ";}");
	Части.Добавить(".si-card-err{color:" + Палитра.ТекстОшибки
		+ ";background:" + Палитра.ФонОшибки
		+ ";border-color:" + Палитра.РамкаОшибки
		+ ";box-shadow:" + Палитра.ТеньОшибки + ";}");
	Части.Добавить(".si-role-user{color:" + Палитра.ЦветЗаголовкаПользователя + ";}");
	Части.Добавить(".si-reason{background:" + Палитра.ФонРассуждений
		+ ";border-color:" + Палитра.РамкаРассуждений
		+ ";color:" + Палитра.ЦветРассуждений + ";}");
	Части.Добавить(".si-reason>summary{color:" + Палитра.ЦветЗаголовкаРассуждений + ";}");
	Части.Добавить(".si-tools{color:" + Палитра.ЦветИнструментов + ";}");
	Части.Добавить(".si-fail{color:" + Палитра.ЦветОшибкиВызова + ";}");
	Части.Добавить(".si-dot{background:linear-gradient(135deg," + Палитра.ЦветТочки1 + "," + Палитра.ЦветТочки2
		+ ");box-shadow:" + Палитра.СвечениеТочки + ";}");
	Части.Добавить(".si-panel{background:" + Палитра.ФонПанели + ";border-color:" + Палитра.РамкаПанели + ";}");
	Части.Добавить(".si-panel-title{color:" + Палитра.ЦветЗаголовкаПанели + ";}");
	Части.Добавить(".si-q{color:" + Палитра.ЦветВопроса + ";}");
	Части.Добавить(".si-call{color:" + Палитра.ЦветВызова + ";}");
	Части.Добавить(".si-args{color:" + Палитра.ЦветАргументов + ";}");
	Части.Добавить(".si-perm-hint{color:" + Палитра.ЦветАргументов + ";}");
	Части.Добавить(".si-summary{background:" + Палитра.ФонСводки
		+ ";border-color:" + Палитра.РамкаСводки
		+ ";color:" + Палитра.ТекстСводки
		+ ";box-shadow:" + Палитра.ТеньСводки + ";}");
	Части.Добавить(".si-md-pre{background:" + Палитра.ФонКода + ";border-color:" + Палитра.РамкаКода + ";}");
	Части.Добавить(".si-md-code{background:" + Палитра.ФонИнлайнКода + ";}");
	Части.Добавить(".si-md-hr{border-top-color:" + Палитра.ЦветРазделителя + ";}");
	Части.Добавить(".si-md-h{color:" + Палитра.ЦветЗаголовкаMarkdown + ";}");
	Части.Добавить(".si-md-quote{border-left-color:" + Палитра.ЦветРамкиЦитаты
		+ ";color:" + Палитра.ЦветЦитаты
		+ ";background:" + Палитра.ФонЦитаты + ";}");
	Части.Добавить(".si-md-th{border-color:" + Палитра.РамкаТаблицы + ";background:" + Палитра.ФонШапкиТаблицы + ";}");
	Части.Добавить(".si-md-td{border-color:" + Палитра.РамкаТаблицы + ";background:" + Палитра.ФонСтрокиТаблицы + ";}");
	Части.Добавить(".si-md-tr-alt>td{background:" + Палитра.ФонПолосыТаблицы + ";}");
	Части.Добавить(".si-md-a{color:" + Палитра.ЦветСсылки + ";}");
	Части.Добавить(".si-shot{border-color:" + Палитра.РамкаКартинки
		+ ";background:" + Палитра.ФонКартинки
		+ ";box-shadow:" + Палитра.ТеньКартинки + ";}");
	Части.Добавить(".si-thumb{box-shadow:" + Палитра.ТеньМиниатюры + ";}");
	Части.Добавить(".si-chip{background:" + Палитра.ФонЧипаВложения
		+ ";border-color:" + Палитра.РамкаЧипаВложения
		+ ";color:" + Палитра.ТекстЧипаВложения + ";}");
	Части.Добавить(".si-ico-back{stroke:" + Палитра.ЦветИконкиКопииЗадней + ";}");
	Части.Добавить(".si-ico-front{stroke:" + Палитра.ЦветИконкиКопииПередней + ";}");
	Части.Добавить("a.chatbtn{background:" + Палитра.ФонКнопки
		+ ";color:" + Палитра.ТекстКнопки
		+ ";box-shadow:" + Палитра.ТеньКнопки + ";}");
	Части.Добавить("a.chatbtn:hover{background:" + Палитра.ФонКнопкиНаведение + ";}");
	Части.Добавить("a.chatbtn:active{background:" + Палитра.ФонКнопкиНажатие + ";}");
	Части.Добавить("a.chatbtnopt{background:" + Палитра.ФонКнопкиВарианта
		+ ";color:" + Палитра.ТекстКнопкиВарианта + ";}");
	Части.Добавить("a.chatbtnopt:hover{background:" + Палитра.ФонВариантаНаведение + ";}");
	Части.Добавить("a.chatbtnopt:active{background:" + Палитра.ФонВариантаНажатие + ";}");
	СтопыГрадиентаЗаголовка = СтрРазделить(Палитра.СтопыГрадиентаЗаголовка, ",", Ложь);
	Части.Добавить("a.si-link-totable{color:#" + СтопыГрадиентаЗаголовка[0] + ";}");
	Если ПустаяСтрока(Палитра.ФонПодсказки2) Тогда
		ФонПодсказок = Палитра.ФонПодсказки1;
	Иначе
		ФонПодсказок = "linear-gradient(90deg," + Палитра.ФонПодсказки1
			+ "," + Палитра.ФонПодсказки2 + ")";
	КонецЕсли;
	Части.Добавить(".si-start-tips a.chatbtnopt{background:" + ФонПодсказок
		+ ";color:" + Палитра.ЦветТекстаПодсказки + ";}");
	Части.Добавить(".si-start-tips a.chatbtnopt:hover{background:" + Палитра.ФонПодсказкиНаведение + ";}");
	Части.Добавить(".si-start-tips a.chatbtnopt:active{background:" + Палитра.ФонПодсказкиНажатие + ";}");
	Части.Добавить(".si-start-tips a.chatbtnopt:focus{outline:2px solid "
		+ Палитра.ЦветТекстаПодсказки + ";outline-offset:2px;}");
	Части.Добавить(".si-start-title{color:" + Палитра.ЦветЗаголовкаСтарта + ";}");
	Части.Добавить(".si-start-text{color:" + Палитра.ЦветТекстаСтарта + ";}");

	Части.Добавить(".si-role-tile{background:" + Палитра.ФонПлитки
		+ ";border-color:" + Палитра.РамкаПлитки + ";}");
	Части.Добавить(".si-role-title{color:" + Палитра.ЦветЗаголовкаПлитки + ";}");
	Части.Добавить(".si-role-text{color:" + Палитра.ЦветТекстаПлитки + ";}");

	Части.Добавить(".si-chart-card{background:" + Палитра.ФонДиаграммы
		+ ";border-color:" + Палитра.РамкаДиаграммы + ";}");
	Части.Добавить(".si-chart-title{color:" + Палитра.ЦветЗаголовкаДиаграммы + ";}");
	Части.Добавить(".si-chart-caption{color:" + Палитра.ЦветПодписейДиаграммы + ";}");
	Части.Добавить(".si-chart-bar{fill:" + Палитра.ЦветДиаграммы1 + ";}");
	Части.Добавить(".si-chart-line{stroke:" + Палитра.ЦветДиаграммы2 + ";}");
	Части.Добавить(".si-chart-point{fill:" + Палитра.ЦветДиаграммы2 + ";}");
	Части.Добавить(".si-chart-seg0{fill:" + Палитра.ЦветДиаграммы1 + ";}");
	Части.Добавить(".si-chart-seg1{fill:" + Палитра.ЦветДиаграммы2 + ";}");
	Части.Добавить(".si-chart-seg2{fill:" + Палитра.ЦветДиаграммы3 + ";}");
	Части.Добавить(".si-chart-seg3{fill:" + Палитра.ЦветДиаграммы4 + ";}");
	Части.Добавить(".si-chart-seg4{fill:" + Палитра.ЦветДиаграммы5 + ";}");
	Части.Добавить(".si-chart-seg{fill:" + Палитра.ЦветДиаграммы1 + ";}");
	Части.Добавить(".si-chart-axis{stroke:" + Палитра.ЦветОсиДиаграммы + ";}");
	Части.Добавить(".si-chart-grid{stroke:" + Палитра.ЦветСеткиДиаграммы + ";}");
	Части.Добавить(".si-chart-label,.si-chart-value,.si-chart-legend{fill:"
		+ Палитра.ЦветПодписейДиаграммы + ";}");
	Части.Добавить(".si-chart-svg-title{fill:" + Палитра.ЦветЗаголовкаДиаграммы + ";}");
	Части.Добавить(".si-comp{background:" + Палитра.ФонКомпозера
		+ ";border-color:" + Палитра.РамкаКомпозера
		+ ";color:" + Палитра.ТекстКомпозера + ";}");
	Части.Добавить(".si-comp-input{color:" + Палитра.ТекстКомпозера + ";}");
	Части.Добавить(".si-comp-input::-webkit-input-placeholder{color:" + Палитра.ЦветПодсказкиКомпозера + ";}");
	Части.Добавить(".si-comp-input::placeholder{color:" + Палитра.ЦветПодсказкиКомпозера + ";}");
	Части.Добавить(".si-comp-iconbtn{color:" + Палитра.ЦветКнопкиКомпозера + ";}");
	Части.Добавить(".si-comp-iconbtn:hover{background:" + Палитра.ФонКнопкиКомпозера + ";}");
	Части.Добавить(".si-comp-mode{background:" + Палитра.ФонКнопкиКомпозера
		+ ";color:" + Палитра.ЦветКнопкиКомпозера + ";}");
	Части.Добавить(".si-comp-mode:hover{background:" + Палитра.ФонКнопкиКомпозераНаведение + ";}");
	Части.Добавить(".si-comp-menu{background:" + Палитра.ФонКомпозера
		+ ";border-color:" + Палитра.РамкаКомпозера
		+ ";box-shadow:" + Палитра.ТеньКарточки + ";}");
	Части.Добавить(".si-comp-menu-item{color:" + Палитра.ТекстКомпозера + ";}");
	Части.Добавить(".si-comp-menu-item:hover{background:" + Палитра.ФонКнопкиКомпозераНаведение + ";}");
	Части.Добавить(".si-comp-menu-item-current{color:" + Палитра.ЦветКнопкиКомпозера + ";}");
	Части.Добавить(".si-comp-model{color:" + Палитра.ТекстКомпозера + ";}");
	Части.Добавить(".si-comp-tokens{color:" + Палитра.ЦветПодсказкиКомпозера + ";}");
	Части.Добавить(".si-comp-send{background:" + Палитра.ФонКнопки
		+ ";color:" + Палитра.ТекстКнопки + ";}");
	Части.Добавить(".si-comp-send:hover{background:" + Палитра.ФонКнопкиНаведение + ";}");
	Части.Добавить(".si-comp-send:active{background:" + Палитра.ФонКнопкиНажатие + ";}");
	Части.Добавить(".si-comp-chip{background:" + Палитра.ФонЧипаКомпозера
		+ ";border-color:" + Палитра.РамкаЧипаКомпозера
		+ ";color:" + Палитра.ТекстЧипаКомпозера + ";}");
	Части.Добавить(".si-comp-chip-x{color:" + Палитра.ЦветКрестикаЧипа + ";}");
	Части.Добавить(".si-comp-queue{background:" + Палитра.ФонКнопкиКомпозера
		+ ";border-color:" + Палитра.РамкаЧипаКомпозера + ";}");
	Части.Добавить(".si-comp-queue-text{color:" + Палитра.ТекстКомпозера + ";}");
	Части.Добавить(".si-comp-queue-att{color:" + Палитра.ЦветПодсказкиКомпозера + ";}");
	Части.Добавить(".si-comp-queue-btn{color:" + Палитра.ЦветКнопкиКомпозера + ";}");
	Части.Добавить(".si-comp-queue-btn:hover{background:" + Палитра.РамкаЧипаКомпозера + ";}");
	Части.Добавить(".si-comp-queue-btn-del{color:" + Палитра.ЦветКрестикаЧипа + ";}");
	Части.Добавить(".si-comp-ctx{background:" + Палитра.ФонКомпозера
		+ ";border-color:" + Палитра.РамкаКомпозера
		+ ";color:" + Палитра.ТекстКомпозера
		+ ";box-shadow:" + Палитра.ТеньКарточки + ";}");
	Части.Добавить(".si-comp-ctx-item:hover{background:" + Палитра.ФонКнопкиКомпозераНаведение + ";}");
	Части.Добавить(".si-comp-ctx-item-disabled:hover{background:transparent;}");
	Части.Добавить(".si-comp-ctx-key{color:" + Палитра.ЦветПодсказкиКомпозера + ";}");
	Части.Добавить(".si-comp-ctx-sep{background:" + Палитра.РамкаКомпозера + ";}");

	Возврат СтрСоединить(Части, "");

КонецФункции

// HTML-блок палитры темы для головы документа чата.
//
// Параметры:
//  ТемнаяТема - Булево - см. ПолучитьСтилиТемыCSS.
//
// Возвращаемое значение:
//  Строка - HTML вида "<style id=""siTheme"">...</style>".
//
Функция ПолучитьСтилиТемыHTML(Знач ТемнаяТема = Ложь) Экспорт

	Возврат "<style id=""siTheme"">" + ПолучитьСтилиТемыCSS(ТемнаяТема) + "</style>";

КонецФункции

// Стопы градиента заголовка роли в виде "RRGGBB,RRGGBB,RRGGBB" - для скрипта
// страницы (siSetTheme), который перекрашивает уже отрисованные заголовки при
// смене темы. Цвета заголовка задаются посимвольно в inline-стилях, поэтому
// правилами CSS они не переопределяются - нужна перекраска скриптом.
//
// Параметры:
//  ТемнаяТема - Булево - Истина: стопы тёмной темы; Ложь - светлой.
//
// Возвращаемое значение:
//  Строка - стопы через запятую.
//
Функция ПолучитьСтопыГрадиентаЗаголовка(Знач ТемнаяТема = Ложь) Экспорт

	Возврат ПолучитьПалитруТемы(ТемнаяТема).СтопыГрадиентаЗаголовка;

КонецФункции

// Скрипты страницы, встроенные в документ истории чата.
//
// Назначение: инкрементальное дописывание сообщений. Форма обращается к этим
// функциям через JS-мост (Документ.defaultView / parentWindow) - документ при
// этом НЕ пересоздаётся, поэтому ранее отрисованные сообщения, картинки и
// позиция прокрутки сохраняются. Реквизит ТекстИстории на живом тике и при
// финализации захода не переприсваивается: полная перерисовка делается только
// на смене чата, сжатии, дозагрузке вверх и в аварийных ветках.
//
// Ограничения контракта:
//  - скрипт выполняется в движке документа (WebKit), внешние ресурсы не нужны;
//  - готовый HTML-фрагмент разбирает сам движок через innerHTML временного
//    узла: у 1С-обёртки ЭлементHTML свойства InnerHTML нет, строку в узлы
//    она не превращает;
//  - через мост передаются только строки - объекты 1С не маршалятся;
//  - индикатор печати рисуется формой последним элементом («<div id=siPrinting>»)
//    и обязан оставаться последним видимым блоком, поэтому новое вставляется
//    перед ним, а при его отсутствии - перед якорем chatBottom;
//  - прокрутку выполняет НАТИВНАЯ поверхность поля, а не DOM документа:
//    записи scrollTop из скрипта страницы вид не двигают (движок не отдаёт
//    переполнение контента ни через body, ни через html). Единственный
//    рабочий механизм - запись Документ.body.scrollTop со стороны 1С
//    (ПрокрутитьВнизНепосредственно формы), поэтому
//    скрипт прокруткой не занимается: из него форме нужны только дописывание
//    и чтение положения «внизу или нет» (siAppend/siChatAtBottom);
//  - смена темы (siSetTheme) заменяет ТОЛЬКО узел палитры <style id="siTheme">
//    и перекрашивает посимвольно окрашенные элементы скриптом (siPaintRoles) -
//    заголовки роли и текст ссылки «В таблицу»: цвет символов задан
//    inline-стилем и правилом CSS не переопределяется. Функции siStops,
//    siHex, siEscChar, siPaintRoles - вспомогательные для siSetTheme.
//
// Возвращаемое значение:
//  Строка - HTML-блок <script> с функциями страницы.
Функция ПолучитьСкриптДокументаHTML() Экспорт

	Возврат
	"<script>"
	+ "function siChatTail(){"
		+ "var p=document.getElementById('siPrinting');if(p){return p;}"
		+ "var a=document.getElementById('chatBottom');"
		+ "if(!a){var c=document.getElementsByName('chatBottom');a=c.length?c[0]:null;}"
		+ "return a;}"
	+ "function siChatInsert(html,node){"
		+ "var h=document.createElement('div');h.innerHTML=html;"
		+ "while(h.firstChild){node.parentNode.insertBefore(h.firstChild,node);}}"
	+ "function siScroller(){"
		+ "var b=document.body,h=document.documentElement;"
		+ "if(b&&b.scrollHeight>b.clientHeight+1){return b;}"
		+ "if(h&&h.scrollHeight>h.clientHeight+1){return h;}"
		+ "return b||h||null;}"
	+ "function siChatAtBottom(){"
		+ "var s=siScroller();if(!s){return true;}"
		+ "return (s.scrollTop+s.clientHeight)>=(s.scrollHeight-60);}"
	+ "function siScrollNodes(){"
		+ "var a=[],b=document.body,h=document.documentElement,s=siScroller();"
		+ "if(s){a.push(s);}"
		+ "if(b&&b!==s){a.push(b);}"
		+ "if(h&&h!==s&&h!==b){a.push(h);}"
		+ "return a;}"
	+ "function siScrollBottomInstant(){"
		+ "var a=siScrollNodes();if(!a.length){return 'noset';}"
		+ "for(var i=0;i<a.length;i++){"
		+ "var s=a[i],st=s.style? s.style.scrollBehavior : null;"
		+ "if(s.style){s.style.scrollBehavior='auto';}"
		+ "s.scrollTop=1000000000000000000;"
		+ "if(s.style){s.style.scrollBehavior=st||'';}}"
		+ "return 'ok';}"
	+ "function siAppend(html){"
		+ "if(!html){return 'empty';}"
		+ "var n=siChatTail();if(!n){return 'noanchor';}"
		+ "var f=siChatAtBottom();"
		+ "siChatInsert(html,n);"
		+ "if(f){siScrollBottomInstant();}"
		+ "return f?'bottom':'stay';}"
	+ "function siReplaceBubble(id,html){"
		+ "if(!id||!html){return 'notfound';}"
		+ "var sel='[data-si-bubble=\''+id+'\']';"
		+ "var old=document.querySelector(sel);"
		+ "if(!old){return 'notfound';}"
		+ "var parent=old.parentNode;"
		+ "siChatInsert(html,old);"
		+ "parent.removeChild(old);"
		+ "return 'ok';}"
	+ "function siSetLive(html){"
		+ "if(!html){return 'notfound';}"
		+ "var p=document.getElementById('siPrinting');"
		+ "if(!p){return 'notfound';}"
		+ "p.innerHTML=html;return 'ok';}"
	+ "function siSetPrintingOff(){"
		+ "var p=document.getElementById('siPrinting');"
		+ "if(!p){return 'off';}"
		+ "p.parentNode.removeChild(p);return 'off';}"
	+ "function siRemovePermCard(){"
		+ "var c=document.querySelector('[data-si-perm]');"
		+ "if(!c){return 'off';}"
		+ "c.parentNode.removeChild(c);return 'ok';}"
	+ "function siReplacePermCard(html){"
		+ "var c=document.querySelector('[data-si-perm]');"
		+ "if(!c){return 'off';}"
		+ "if(!html){c.parentNode.removeChild(c);return 'ok';}"
		+ "var t=document.createElement('div');t.innerHTML=html;"
		+ "var n=null,i;"
		+ "for(i=0;i<t.childNodes.length;i++){"
		+ "if(t.childNodes[i].nodeType===1){n=t.childNodes[i];break;}}"
		+ "if(!n){c.parentNode.removeChild(c);return 'ok';}"
		+ "c.parentNode.replaceChild(n,c);return 'ok';}"
	+ "function siStops(s){"
		+ "var p=s.split(','),a=[],i;"
		+ "for(i=0;i<p.length;i++){"
		+ "a.push([i/(p.length-1),parseInt(p[i].substr(0,2),16),parseInt(p[i].substr(2,2),16),parseInt(p[i].substr(4,2),16)]);"
		+ "}"
		+ "return a;}"
	+ "function siHex(v){"
		+ "var n=Math.round(v);if(n<0){n=0;}if(n>255){n=255;}"
		+ "var h=n.toString(16);return h.length<2?'0'+h:h;}"
	+ "function siEscChar(c){"
		+ "return c==='<'?'&lt;':(c==='>'?'&gt;':(c==='&'?'&amp;':c));}"
	+ "function siPaintRoles(root,stops){"
		+ "var g=siStops(stops),nodes=root.querySelectorAll('[data-si-role]');"
		+ "for(var n=0;n<nodes.length;n++){"
			+ "var el=nodes[n],t=el.textContent||'',out='';"
			+ "for(var i=0;i<t.length;i++){"
				+ "var ch=t.charAt(i);"
				+ "if(ch===' '){out+=' ';continue;}"
				+ "var d=t.length>1?i/(t.length-1):0,seg=0,k;"
				+ "for(k=1;k<g.length;k++){seg=k-1;if(d<=g[k][0]){break;}}"
				+ "var A=g[seg],B=g[seg+1];"
				+ "var l=(B[0]!==A[0])?(d-A[0])/(B[0]-A[0]):0;"
				+ "out+='<span style=""color:#'+siHex(A[1]+(B[1]-A[1])*l)+siHex(A[2]+(B[2]-A[2])*l)+siHex(A[3]+(B[3]-A[3])*l)+'"">'+siEscChar(ch)+'</span>';"
			+ "}"
			+ "el.innerHTML=out;"
		+ "}}"
	+ "function siSetTheme(css,stops){"
		+ "if(!css){return 'nocss';}"
		+ "var s=document.getElementById('siTheme');"
		+ "if(!s){return 'nostyle';}"
		+ "var n=document.createElement('style');"
		+ "n.id='siTheme';"
		+ "n.appendChild(document.createTextNode(css));"
		+ "s.parentNode.replaceChild(n,s);"
		+ "if(stops){siPaintRoles(document,stops);}"
		+ "return 'ok';}"
	+ "</script>";

КонецФункции

// HTML-документ панели ввода (композера) чата: многострочное поле ввода,
// нижняя панель управления (вложение, выбор режима, модель, счётчик токенов,
// отправка/остановка) и область чипсов вложений.
//
// Контейнер композера - отдельное поле HTML-документа формы (ПолеВводаHTML),
// документ истории чата при этом не затрагивается. Цвета - только палитрой темы
// (классы si-* в ПолучитьСтилиТемыCSS), скрипт документа истории
// (ПолучитьСкриптДокументаHTML) подключается для общей функции siSetTheme.
//
// Чипс вложения (.si-comp-chip) - inline-flex контейнер: имя (.si-comp-chip-name)
// сжимается и усекается многоточием, а крестик удаления (.si-comp-chip-x) не сжимается
// и остаётся видимым при любом имени. В inline-block длинное имя выталкивало крестик
// за границу max-width, и он обрезался вместе с overflow:hidden.
//
// Параметры:
//  ТемнаяТема - Булево - Истина: тёмная палитра; Ложь - светлая.
//  ИмяРежима - Строка - представление текущего режима работы для панели.
//  ИмяМодели - Строка - имя текущей модели для панели.
//  ТекстТокенов - Строка - статистика токенов для панели; пустая строка - скрыть.
//  МенюРежимовHTML - Строка - HTML-разметка пунктов выпадающего меню режимов.
//
// Возвращаемое значение:
//  Строка - HTML-документ панели ввода.
Функция ПолучитьHTMLПанелиВвода(Знач ТемнаяТема,
	Знач ИмяРежима,
	Знач ИмяМодели,
	Знач ТекстТокенов,
	Знач МенюРежимовHTML) Экспорт

	ИконкаСкрепки =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""18"" height=""18"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2"" stroke-linecap=""round"" stroke-linejoin=""round"">"
		+ "<path d=""M21.44 11.05l-9.19 9.19a6 6 0 0 1-8.49-8.49l9.19-9.19a4 4 0 0 1 5.66 5.66l-9.2 9.19a2 2 0 0 1-2.83-2.83l8.49-8.48""></path>"
		+ "</svg>";
	ИконкаОтправить =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""18"" height=""18"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2.4"" stroke-linecap=""round"" stroke-linejoin=""round"">"
		+ "<path d=""M12 19V5""></path><path d=""M5 12l7-7 7 7""></path></svg>";
	ИконкаОстановить =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""16"" height=""16"" viewBox=""0 0 24 24"""
		+ " fill=""currentColor""><rect x=""6"" y=""6"" width=""12"" height=""12"" rx=""2""></rect></svg>";
	ИконкаСтрелкиВниз =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""10"" height=""10"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""3"" stroke-linecap=""round"" stroke-linejoin=""round"">"
		+ "<path d=""M6 9l6 6 6-6""></path></svg>";

	Если ПустаяСтрока(ИмяРежима) Тогда
		ТекстРежима = "Режим не выбран";
	Иначе
		ТекстРежима = ИмяРежима;
	КонецЕсли;
	Если ПустаяСтрока(ИмяМодели) Тогда
		ТекстМодели = "Модель не выбрана";
	Иначе
		ТекстМодели = ИмяМодели;
	КонецЕсли;

	ТекстРежимаHTML = СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстРежима);
	ТекстМоделиHTML = СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстМодели);
	ТекстМоделиАтрибут = СИ_МаркдаунHTML.ЭкранироватьАтрибут(ТекстМодели);

	Если ПустаяСтрока(ТекстТокенов) Тогда
		БлокТокенов = "<span id=""siComposerTokens"" class=""si-comp-info si-comp-tokens"" style=""display:none""></span>";
	Иначе
		БлокТокенов = "<span id=""siComposerTokens"" class=""si-comp-info si-comp-tokens"""
			+ " style=""display:inline-block"" title=""" + СИ_МаркдаунHTML.ЭкранироватьАтрибут(ТекстТокенов) + """>"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстТокенов) + "</span>";
	КонецЕсли;

	СтилиРазметки =
		"html,body{height:100%;margin:0;padding:0;}"
		+ "body{overflow:hidden;font-family:'Roboto','Segoe UI','Segoe UI Emoji','Segoe UI Symbol',Arial,sans-serif;font-size:14px;padding:0 6px 4px 0;box-sizing:border-box;-webkit-font-smoothing:antialiased;text-rendering:optimizeLegibility;}"
		+ "a{text-decoration:none;}"
		+ ".si-comp{box-sizing:border-box;display:flex;flex-direction:column;width:100%;height:100%;border-style:solid;border-width:1px;border-radius:16px;padding:14px 10px 14px 14px;}"
		+ ".si-comp-disabled .si-comp-att,.si-comp-disabled .si-comp-queue,.si-comp-disabled .si-comp-inputwrap,.si-comp-disabled .si-comp-bar{opacity:0.55;}"
		+ ".si-comp-disabled .si-comp-stop{opacity:1;}"
		+ ".si-comp-queue{display:none;flex:0 0 auto;margin:0 0 4px 0;max-height:52px;overflow-y:auto;border-style:solid;border-width:1px;border-radius:10px;padding:1px 3px 1px 10px;box-sizing:border-box;}"
		+ ".si-comp-queue-item{display:flex;flex-direction:row;align-items:center;min-height:24px;}"
		+ ".si-comp-queue-text{flex:1 1 auto;min-width:0;font-size:12px;line-height:1.2;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}"
		+ ".si-comp-queue-att{flex:0 0 auto;font-size:11px;line-height:1.2;margin-left:6px;white-space:nowrap;}"
		+ ".si-comp-queue-actions{display:flex;flex:0 0 auto;margin-left:4px;}"
		+ ".si-comp-queue-btn{position:relative;display:block;width:22px;height:22px;border-radius:6px;cursor:pointer;flex:0 0 auto;}"
		+ ".si-comp-queue-btn svg{position:absolute;left:4px;top:4px;display:block;width:14px;height:14px;}"
		+ ".si-comp-has-queue .si-comp-input{height:34px;}"
		+ ".si-comp-att{display:none;flex:0 0 auto;margin:0 0 5px 0;max-height:44px;overflow-y:auto;}"
		+ ".si-comp-chip{display:inline-flex;align-items:center;vertical-align:middle;margin:0 4px 4px 0;border-radius:999px;padding:2px 8px 2px 10px;font-size:12px;border-style:solid;border-width:1px;max-width:220px;overflow:hidden;white-space:nowrap;}"
		+ ".si-comp-chip-name{flex:0 1 auto;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}"
		+ ".si-comp-chip-x{flex:0 0 auto;text-decoration:none;cursor:pointer;font-weight:700;margin-left:4px;}"
		+ ".si-comp-inputwrap{position:relative;flex:1 1 auto;min-height:34px;display:flex;flex-direction:column;}"
		+ ".si-comp-input{position:relative;z-index:1;display:block;flex:1 1 auto;width:100%;height:86px;min-height:34px;max-height:126px;margin:0;overflow-y:auto;outline:none;border:none;background:transparent;color:inherit;font-family:inherit;font-size:14px;line-height:1.45;padding:2px 2px 2px 0;box-sizing:border-box;resize:none;cursor:text;white-space:pre-wrap;word-wrap:break-word;overflow-wrap:break-word;}"
		+ ".si-comp-bar{display:flex;flex-direction:row;align-items:center;justify-content:space-between;min-height:40px;margin-top:4px;}"
		+ ".si-comp-left{display:flex;flex-direction:row;align-items:center;min-width:0;flex:0 1 auto;}"
		+ ".si-comp-right{display:flex;flex-direction:row;align-items:center;justify-content:flex-end;min-width:0;flex:1 1 auto;margin-left:8px;}"
		+ ".si-comp-iconbtn{position:relative;display:block;width:30px;height:30px;border-radius:8px;cursor:pointer;flex:0 0 auto;}"
		+ ".si-comp-iconbtn svg{position:absolute;left:6px;top:6px;display:block;width:18px;height:18px;}"
		+ ".si-comp-modebox{position:relative;display:inline-flex;align-items:center;flex:0 0 auto;margin-left:4px;}"
		+ ".si-comp-mode{display:inline-flex;align-items:center;max-width:100%;height:30px;padding:0 8px;border-radius:8px;cursor:pointer;font-size:14px;font-weight:600;white-space:nowrap;box-sizing:border-box;}"
		+ ".si-comp-mode-name{overflow:hidden;text-overflow:ellipsis;white-space:nowrap;max-width:180px;}"
		+ ".si-comp-caret{display:inline-flex;align-items:center;flex:0 0 auto;margin-left:5px;opacity:0.75;}"
		+ ".si-comp-menu{position:absolute;left:0;bottom:34px;display:none;min-width:150px;max-width:260px;max-height:56px;overflow-y:auto;border-style:solid;border-width:1px;border-radius:10px;padding:4px 0;z-index:10;box-sizing:border-box;}"
		+ ".si-comp-menu-item{display:block;padding:3px 10px;font-size:13px;font-weight:600;line-height:1.3;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;text-decoration:none;cursor:pointer;}"
		+ ".si-comp-info{font-size:12px;line-height:1.2;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0;}"
		+ ".si-comp-tokens{display:none;flex:0 1 auto;max-width:360px;margin-left:8px;}"
		+ ".si-comp-model{flex:0 1 auto;font-size:14px;font-weight:600;max-width:280px;margin-left:8px;}"
		+ ".si-comp-send{position:relative;display:block;width:34px;height:34px;border-radius:50%;cursor:pointer;flex:0 0 auto;margin-left:8px;}"
		+ ".si-comp-send svg{position:absolute;left:8px;top:8px;display:block;width:18px;height:18px;}"
		+ ".si-comp-stop{display:none;}"
		+ ".si-comp-sig{position:absolute;left:-9999px;top:-9999px;width:1px;height:1px;overflow:hidden;}"
		+ ".si-comp-ctx{position:fixed;display:none;min-width:196px;max-height:100%;overflow-y:auto;border-style:solid;border-width:1px;border-radius:10px;padding:4px 0;z-index:100;box-sizing:border-box;user-select:none;-webkit-user-select:none;}"
		+ ".si-comp-ctx-item{display:flex;flex-direction:row;align-items:center;justify-content:space-between;padding:4px 12px;font-size:13px;line-height:1.25;cursor:pointer;white-space:nowrap;}"
		+ ".si-comp-ctx-item-disabled{opacity:0.45;cursor:default;}"
		+ ".si-comp-ctx-key{font-size:11px;margin-left:18px;}"
		+ ".si-comp-ctx-sep{height:1px;margin:3px 8px;}";

	Разметка =
		"<div id=""siComposer"" class=""si-comp"" onmousedown=""siComposerMouseDown(event)"" onclick=""siComposerRootClick(event)"">"
		+ "<div id=""siComposerQueue"" class=""si-comp-queue"" style=""display:none""></div>"
		+ "<div id=""siComposerAttach"" class=""si-comp-att""></div>"
		+ "<div class=""si-comp-inputwrap"" contenteditable=""true"" draggable=""true"" onclick=""siComposerClick(event)"" ondrop=""siComposerDrop(event)"" oncontextmenu=""siComposerContextMenu(event)"">"
		+ "<textarea id=""siComposerInput"" class=""si-comp-input"" tabindex=""0"""
		+ " placeholder=""Введите сообщение... Enter — отправить, Alt+Enter — новая строка. Файлы можно перетащить сюда или вставить из буфера обмена."""
		+ " title=""Enter — отправить, Alt+Enter — новая строка. Файл можно перетащить сюда или вставить из буфера обмена."""
		+ " onkeydown=""siComposerKeyDown(event)"" onpaste=""siComposerPaste(event)"""
		+ " oncontextmenu=""siComposerContextMenu(event)""></textarea>"
		+ "</div>"
		+ "<div class=""si-comp-bar"">"
		+ "<div class=""si-comp-left"">"
		+ "<a class=""si-comp-iconbtn"" href=""htmlattach:"" title=""Прикрепить файл"" aria-label=""Прикрепить файл"">" + ИконкаСкрепки + "</a>"
		+ "<div class=""si-comp-modebox"">"
		+ "<a id=""siComposerMode"" class=""si-comp-mode"" href=""htmlnoop:"" onclick=""siToggleModeMenu(event);return false;"" title=""Выбрать режим работы"">"
		+ "<span id=""siComposerModeName"" class=""si-comp-mode-name"">" + ТекстРежимаHTML + "</span>"
		+ "<span class=""si-comp-caret"">" + ИконкаСтрелкиВниз + "</span>"
		+ "</a>"
		+ "<div id=""siComposerModeMenu"" class=""si-comp-menu"" style=""display:none"">" + МенюРежимовHTML + "</div>"
		+ "</div>"
		+ "<span id=""siComposerModel"" class=""si-comp-info si-comp-model"""
		+ " title=""" + ТекстМоделиАтрибут + """>" + ТекстМоделиHTML + "</span>"
		+ БлокТокенов
		+ "</div>"
		+ "<div class=""si-comp-right"">"
		+ "<a id=""siComposerStop"" class=""si-comp-send si-comp-stop"" href=""htmlstop:"" title=""Остановить диалог"">" + ИконкаОстановить + "</a>"
		+ "<a id=""siComposerSend"" class=""si-comp-send"" href=""htmlsend:"" title=""Отправить (Enter)"">" + ИконкаОтправить + "</a>"
		+ "</div>"
		+ "</div>"
		+ "<a id=""siComposerSignal"" class=""si-comp-sig"" href=""htmlnoop:"">.</a>"
		+ "</div>"
		+ "<div id=""siComposerCtxMenu"" class=""si-comp-ctx"" style=""display:none"""
		+ " onmousedown=""siCtxMenuMouseDown(event)"" onclick=""siCtxMenuClick(event)"">"
		+ "<div id=""siCtxCut"" class=""si-comp-ctx-item""><span>Вырезать</span><span class=""si-comp-ctx-key"">Ctrl+X</span></div>"
		+ "<div id=""siCtxCopy"" class=""si-comp-ctx-item""><span>Копировать</span><span class=""si-comp-ctx-key"">Ctrl+C</span></div>"
		+ "<div id=""siCtxPaste"" class=""si-comp-ctx-item""><span>Вставить</span><span class=""si-comp-ctx-key"">Ctrl+V</span></div>"
		+ "<div class=""si-comp-ctx-sep""></div>"
		+ "<div id=""siCtxAll"" class=""si-comp-ctx-item""><span>Выделить все</span><span class=""si-comp-ctx-key"">Ctrl+A</span></div>"
		+ "</div>";

	Возврат "<html><head><meta http-equiv=""X-UA-Compatible"" content=""IE=edge"">"
		+ "<meta charset=""UTF-8"">"
		+ "<style>" + СтилиРазметки + "</style>"
		+ ПолучитьСтилиТемыHTML(ТемнаяТема)
		+ "</head><body>"
		+ Разметка
		+ ПолучитьСкриптДокументаHTML()
		+ ПолучитьСкриптПанелиВводаHTML()
		+ "</body></html>";

КонецФункции

// HTML-разметка области очереди сообщений внутри композера чата.
//
// Параметры:
//  ЭлементыОчереди - Массив из Структура - элементы {Идентификатор, Текст, КоличествоВложений}.
//
// Возвращаемое значение:
//  Строка - HTML элементов очереди; пустая строка, если очередь пуста.
Функция ПолучитьHTMLОчередиСообщений(Знач ЭлементыОчереди) Экспорт

	Если ТипЗнч(ЭлементыОчереди) <> Тип("Массив") ИЛИ ЭлементыОчереди.Количество() = 0 Тогда
		Возврат "";
	КонецЕсли;

	ИконкаРедактировать =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""14"" height=""14"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2"" stroke-linecap=""round"" stroke-linejoin=""round"">"
		+ "<path d=""M12 20h9""></path>"
		+ "<path d=""M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z""></path>"
		+ "</svg>";
	ИконкаУдалить =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""14"" height=""14"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2"" stroke-linecap=""round"" stroke-linejoin=""round"">"
		+ "<path d=""M3 6h18""></path><path d=""M8 6V4h8v2""></path>"
		+ "<path d=""M19 6l-1 14H6L5 6""></path></svg>";
	ИконкаОтправитьСейчас =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""14"" height=""14"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2"" stroke-linecap=""round"" stroke-linejoin=""round"">"
		+ "<path d=""M13 2L3 14h7l-1 8 10-12h-7l1-8z""></path></svg>";

	Части = Новый Массив;
	Для Каждого ЭлементОчереди Из ЭлементыОчереди Цикл

		Идентификатор = Строка(ЭлементОчереди.Идентификатор);
		ТекстСообщения = Строка(ЭлементОчереди.Текст);
		ТекстАтрибут = СИ_МаркдаунHTML.ЭкранироватьАтрибут(ТекстСообщения);
		ТекстHTML = СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстСообщения);

		БлокВложений = "";
		КоличествоВложений = 0;
		Если ЭлементОчереди.Свойство("КоличествоВложений") Тогда
			КоличествоВложений = ЭлементОчереди.КоличествоВложений;
		КонецЕсли;
		Если КоличествоВложений > 0 Тогда
			ЗаголовокВложений = "Вложений: " + Строка(КоличествоВложений);
			БлокВложений = "<span class=""si-comp-queue-att"" title="""
				+ СИ_МаркдаунHTML.ЭкранироватьАтрибут(ЗаголовокВложений) + """>+"
				+ Строка(КоличествоВложений) + "</span>";
		КонецЕсли;

		Части.Добавить(
			"<div class=""si-comp-queue-item"">"
			+ "<span class=""si-comp-queue-text"" title=""" + ТекстАтрибут + """>" + ТекстHTML + "</span>"
			+ БлокВложений
			+ "<span class=""si-comp-queue-actions"">"
			+ "<a class=""si-comp-queue-btn"" href=""htmlqueueedit:" + Идентификатор
			+ """ title=""Редактировать сообщение"" aria-label=""Редактировать сообщение"">"
			+ ИконкаРедактировать + "</a>"
			+ "<a class=""si-comp-queue-btn si-comp-queue-btn-del"" href=""htmlqueuedelete:" + Идентификатор
			+ """ title=""Удалить из очереди"" aria-label=""Удалить из очереди"">"
			+ ИконкаУдалить + "</a>"
			+ "<a class=""si-comp-queue-btn"" href=""htmlqueuesend:" + Идентификатор
			+ """ title=""Прервать ответ и отправить сейчас"" aria-label=""Прервать ответ и отправить сейчас"">"
			+ ИконкаОтправитьСейчас + "</a>"
			+ "</span>"
			+ "</div>");
	КонецЦикла;

	Возврат СтрСоединить(Части, "");

КонецФункции

// Скрипт панели ввода: ввод текста, Enter (отправка), Alt+Enter (новая строка), чистая вставка текста,
// перетаскивание и вставка картинок из буфера (очередь файлов через FileReader),
// чипсы вложений и функции моста 1С <-> документ (только строковые аргументы).
//
// Фокус поля ввода: клик мышью по ссылке панели (скрепка, отправка, крестик чипа, пункт меню)
// не забирает его у textarea (mousedown по ссылке отменяется), а если фокус был не в поле -
// клик по ссылке возвращает его (siComposerRootClick -> siFocusComposer). Иначе после клика
// по ссылке печатать нельзя, пока не кликнешь в поле. Для диагностики потерь фокуса ведётся
// след событий focus/blur поля ввода (siFocusTrail*): записывается только уход фокуса из поля
// (окно документа при этом в фокусе и ввод включён), затем первый получатель фокуса и возврат
// в поле - не более трёх записей на эпизод, посторонние элементы буфер не вытесняют
// (siFocusStage: 0 - эпизода нет, 1 - поле потеряло фокус, 2 - получатель записан).
// Форма за один вызов моста (siFocusReport) получает состояние поля и накопленный след
// и пишет его в журнал регистрации, если поле фокус теряло.
//
// Возвращаемое значение:
//  Строка - HTML-блок <script> панели ввода.
Функция ПолучитьСкриптПанелиВводаHTML() Экспорт

	Возврат
	"<script>"
	+ "var siComposerEnabled=true;var siComposerProgrammaticFocus=false;"
	+ "var siFileQueue=[];"
	+ "var siFileSeq=0;"
	+ "function siComposerInputEl(){return document.getElementById('siComposerInput');}"
	+ "function siPlaceCaretAtEnd(el){"
		+ "try{if(el.setSelectionRange&&(el.tagName==='TEXTAREA'||el.tagName==='INPUT')){var n=String(el.value||'').length;el.setSelectionRange(n,n);return;}"
		+ "var r=document.createRange();r.selectNodeContents(el);r.collapse(false);"
		+ "var s=window.getSelection();if(s){s.removeAllRanges();s.addRange(r);}}catch(e){}"
	+ "}"
	+ "function siSetComposerText(text){"
		+ "var el=siComposerInputEl();if(!el){return 'noinput';}"
		+ "var t=(text===null||text===undefined)?'':String(text);"
		+ "el.value=t;"
		+ "try{siPlaceCaretAtEnd(el);}catch(e){}"
		+ "return 'ok';"
	+ "}"
	+ "function siClearComposer(){return siSetComposerText('');}"
	+ "function siTakeComposerText(){"
		+ "var el=siComposerInputEl();if(!el){return '';}"
		+ "var t=String(el.value||'');"
		+ "if(t===''){return '';}"
		+ "t=t.replace(/\u00a0/g,' ').replace(/\r\n/g,'\n').replace(/\r/g,'\n');"
		+ "t=t.replace(/\n+$/,'');"
		+ "return t;"
	+ "}"
	+ "function siFocusComposer(){"
		+ "if(!siComposerEnabled){return 'off';}"
		+ "var el=siComposerInputEl();if(!el){return 'noinput';}"
		+ "try{siComposerProgrammaticFocus=true;if(window.focus){window.focus();}el.focus();siPlaceCaretAtEnd(el);}catch(e){}"
		+ "siComposerProgrammaticFocus=false;"
		+ "return 'ok';"
	+ "}"
	+ "function siComposerClick(ev){"
		+ "siHideModeMenu();siHideContextMenu();"
		+ "var el=siComposerInputEl();if(!el){return;}"
		+ "if(siComposerEnabled&&document.activeElement!==el){try{if(window.focus){window.focus();}el.focus();}catch(e){}}}"
	+ "function siApplyComposerRootClass(){"
		+ "var root=document.getElementById('siComposer');if(!root){return;}"
		+ "var q=document.getElementById('siComposerQueue');"
		+ "var hasQueue=!!(q&&q.style.display==='block'&&q.innerHTML!=='');"
		+ "root.className='si-comp'+(siComposerEnabled?'':' si-comp-disabled')+(hasQueue?' si-comp-has-queue':'');"
	+ "}"
	+ "function siSetQueue(html){"
		+ "var q=document.getElementById('siComposerQueue');if(!q){return 'noel';}"
		+ "var h=(html===null||html===undefined)?'':String(html);"
		+ "if(h===''){q.innerHTML='';q.style.display='none';}"
		+ "else{q.innerHTML=h;q.style.display='block';}"
		+ "siApplyComposerRootClass();"
		+ "return 'ok';"
	+ "}"
	+ "function siSetComposerEnabled(enabled){"
		+ "var s=String(enabled);"
		+ "siComposerEnabled=(s==='1'||s==='true');"
		+ "siApplyComposerRootClass();"
		+ "var el=siComposerInputEl();"
		+ "if(el){if(!siComposerEnabled){try{el.blur();}catch(e){}}}"
		+ "if(!siComposerEnabled){for(var i=0;i<siFileQueue.length;i++){siFileQueue[i]=null;}siHideContextMenu();}"
		+ "return 'ok';"
	+ "}"
	+ "function siToggleModeMenu(ev){"
		+ "if(ev){try{if(ev.preventDefault){ev.preventDefault();}if(ev.stopPropagation){ev.stopPropagation();}}catch(e){}}"
		+ "siHideContextMenu();"
		+ "var m=document.getElementById('siComposerModeMenu');if(!m){return false;}"
		+ "m.style.display=(m.style.display==='block')?'none':'block';"
		+ "return false;}"
	+ "function siHideModeMenu(){"
		+ "var m=document.getElementById('siComposerModeMenu');if(m){m.style.display='none';}"
		+ "return 'ok';}"
	+ "function siComposerLinkOf(node){"
		+ "var n=node;while(n){if(n.nodeType===1&&String(n.tagName).toUpperCase()==='A'){return n;}n=n.parentNode;}"
		+ "return null;}"
	+ "function siComposerMouseDown(ev){"
		+ "var e=ev||window.event;"
		+ "if(siComposerLinkOf(e?e.target:null)){try{if(e.preventDefault){e.preventDefault();}}catch(x){}}"
		+ "return true;}"
	+ "function siComposerRootClick(ev){"
		+ "var e=ev||window.event;var t=e?e.target:null;"
		+ "if(siComposerEnabled&&siComposerLinkOf(t)){var el=siComposerInputEl();if(el&&document.activeElement!==el){siFocusComposer();}}"
		+ "var m=document.getElementById('siComposerModeMenu');if(!m||m.style.display!=='block'){return;}"
		+ "if(t&&(m===t||(m.contains&&m.contains(t)))){return;}"
		+ "siHideModeMenu();}"
	+ "function siSetComposerMode(name){"
		+ "var el=document.getElementById('siComposerModeName');if(!el){return 'noel';}"
		+ "var t=(name===null||name===undefined)?'':String(name);"
		+ "el.textContent=(t==='')?'Режим не выбран':t;"
		+ "el.title=el.textContent;"
		+ "var m=document.getElementById('siComposerModeMenu');"
		+ "if(m){m.style.display='none';var items=m.getElementsByTagName('a');for(var i=0;i<items.length;i++){"
		+ "items[i].className=(items[i].textContent===el.textContent)?'si-comp-menu-item si-comp-menu-item-current':'si-comp-menu-item';}}"
		+ "return 'ok';}"
	+ "function siSetComposerModel(name){"
		+ "var el=document.getElementById('siComposerModel');if(!el){return 'noel';}"
		+ "var t=(name===null||name===undefined)?'':String(name);"
		+ "if(t===''){t='Модель не выбрана';}"
		+ "el.textContent=t;el.title=t;"
		+ "return 'ok';}"
	+ "function siSetComposerTokens(text){"
		+ "var el=document.getElementById('siComposerTokens');if(!el){return 'noel';}"
		+ "var t=(text===null||text===undefined)?'':String(text);"
		+ "if(t===''){el.textContent='';el.title='';el.style.display='none';return 'ok';}"
		+ "el.textContent=t;el.title=t;el.style.display='inline-block';"
		+ "return 'ok';}"
	+ "function siSetStopVisible(visible){"
		+ "var s=String(visible);var show=(s==='1'||s==='true');"
		+ "var stop=document.getElementById('siComposerStop');var send=document.getElementById('siComposerSend');"
		+ "if(stop){stop.style.display=show?'block':'none';}"
		+ "if(send){send.style.display=show?'none':'block';}"
		+ "return 'ok';"
	+ "}"
	+ "function siComposerKeyDown(ev){"
		+ "var e=ev||window.event;"
		+ "var k=e.keyCode||e.which||0;"
		+ "if(k===27){siHideModeMenu();siHideContextMenu();return true;}"
		+ "siHideContextMenu();"
		+ "if(k===13){"
			+ "if(e.preventDefault){e.preventDefault();}if(e.stopPropagation){e.stopPropagation();}"
			+ "if(!siComposerEnabled){return false;}"
			+ "if(e.altKey){siInsertNewline();return false;}"
			+ "siSignal('htmlsend:');"
			+ "return false;"
		+ "}"
		+ "if(!siComposerEnabled){if(e.preventDefault){e.preventDefault();}return false;}"
		+ "return true;"
	+ "}"
	+ "function siInsertNewline(){"
		+ "try{"
			+ "var el=siComposerInputEl();if(!el){return;}"
			+ "var v=String(el.value||'');"
			+ "var s=el.selectionStart;var t=el.selectionEnd;"
			+ "if(typeof s!=='number'){s=v.length;}if(typeof t!=='number'){t=s;}"
			+ "el.value=v.substring(0,s)+'\n'+v.substring(t);"
			+ "try{el.setSelectionRange(s+1,s+1);}catch(x){}"
		+ "}catch(x){}"
	+ "}"
	+ "var siPasteHadFiles=false;var siPasteHadText=false;var siPasteHadPlatform=false;"
	+ "function siComposerPaste(ev){"
		+ "var e=ev||window.event;"
		+ "if(!siComposerEnabled){if(e.preventDefault){e.preventDefault();}return false;}"
		+ "siPasteHadText=false;"
		+ "var cd=e.clipboardData||window.clipboardData;"
		+ "if(!cd){return true;}"
		+ "var files=[];"
		+ "try{"
			+ "if(cd.items){for(var i=0;i<cd.items.length;i++){var it=cd.items[i];"
			+ "if(it.kind==='file'){var f=it.getAsFile?it.getAsFile():null;if(f){files.push(f);}}}}"
		+ "}catch(x){}"
		+ "if(!files.length){try{if(cd.files&&cd.files.length){for(var j=0;j<cd.files.length;j++){files.push(cd.files[j]);}}}catch(x){}}"
		+ "if(files.length){siPasteHadFiles=true;if(e.preventDefault){e.preventDefault();}siAddFiles(files);return false;}"
		+ "var hasImageType=false;var typesCount=-1;"
		+ "try{if(cd.types){typesCount=cd.types.length;for(var t=0;t<typesCount;t++){var tp=String(cd.types[t]||'').toLowerCase();"
		+ "if(tp.indexOf('image/')===0||tp==='files'){hasImageType=true;break;}}}}catch(x){}"
		+ "var td='';try{if(cd.getData){td=String(cd.getData('text/plain')||cd.getData('Text')||'');}}catch(x){}"
		+ "if(td!==''&&!hasImageType){siPasteHadText=true;return true;}"
		+ "if(e.preventDefault){e.preventDefault();}"
		+ "siPasteHadPlatform=true;"
		+ "siSignal('htmlpaste:');"
		+ "return false;"
	+ "}"
	+ "function siComposerDrop(ev){"
		+ "var e=ev||window.event;"
		+ "try{if(e.preventDefault){e.preventDefault();}if(e.stopPropagation){e.stopPropagation();}}catch(x){}"
		+ "if(!siComposerEnabled){return false;}"
		+ "var files=[];"
		+ "try{var dt=e.dataTransfer;if(dt&&dt.files){for(var i=0;i<dt.files.length;i++){files.push(dt.files[i]);}}}catch(x){}"
		+ "if(files.length){siAddFiles(files);}"
		+ "return false;"
	+ "}"
	+ "function siFileExt(type){"
		+ "var t=String(type||'').toLowerCase();"
		+ "if(t.indexOf('jpeg')>=0||t.indexOf('jpg')>=0){return 'jpg';}"
		+ "if(t.indexOf('gif')>=0){return 'gif';}"
		+ "if(t.indexOf('bmp')>=0){return 'bmp';}"
		+ "if(t.indexOf('webp')>=0){return 'webp';}"
		+ "if(t.indexOf('pdf')>=0){return 'pdf';}"
		+ "return 'png';"
	+ "}"
	+ "function siClipboardName(f){"
		+ "var n=(f&&f.name)?String(f.name):'';"
		+ "if(n){return n;}"
		+ "siFileSeq=siFileSeq+1;"
		+ "return 'clipboard_'+String((new Date()).getTime())+'_'+String(siFileSeq)+'.'+siFileExt(f?f.type:'');"
	+ "}"
	+ "function siFileExtFromName(name){"
		+ "var n=String(name||'').toLowerCase();var p=n.lastIndexOf('.');"
		+ "if(p>=0&&p<n.length-1){return n.substring(p+1);}"
		+ "return '';}"
	+ "function siFileIsMedia(name,type){"
		+ "var e=siFileExtFromName(name);"
		+ "if(e){return e==='jpg'||e==='jpeg'||e==='png'||e==='gif'||e==='bmp'||e==='webp'||e==='pdf';}"
		+ "var t=String(type||'').toLowerCase();"
		+ "if(!t){return true;}"
		+ "if(t.indexOf('text/')===0||t.indexOf('json')>=0||t.indexOf('xml')>=0){return false;}"
		+ "return true;}"
	+ "function siAddFiles(files){"
		+ "for(var i=0;i<files.length;i++){"
			+ "var f=files[i];"
			+ "var item={name:siClipboardName(f),size:(f&&f.size)?Number(f.size):0,b64:'',ready:false,error:'',taken:false};"
			+ "var isMedia=siFileIsMedia(item.name,f?f.type:'');"
			+ "var maxSize=isMedia?15000000:500000;"
			+ "if(item.size>maxSize){"
				+ "item.error=isMedia?('Файл слишком большой ('+(item.size/1048576).toFixed(1)+' МБ). Максимальный размер: 15 МБ.'):('Файл слишком большой ('+Math.round(item.size/1024)+' КБ). Максимальный размер: 500 КБ.');"
				+ "item.ready=true;siFileQueue.push(item);siSignal('htmlfiles:');continue;"
			+ "}"
			+ "siFileQueue.push(item);"
			+ "siReadFileItem(item,f);"
		+ "}"
	+ "}"
	+ "function siReadFileItem(item,f){"
		+ "try{"
			+ "var r=new FileReader();"
			+ "r.onload=function(e){"
				+ "try{var res=String((e.target&&e.target.result)?e.target.result:'');var p=res.indexOf(',');"
				+ "item.b64=(p>=0)?res.substring(p+1):res;item.ready=true;siSignal('htmlfiles:');}"
				+ "catch(x){item.error=String(x);item.ready=true;siSignal('htmlfiles:');}"
			+ "};"
			+ "r.onerror=function(){item.error='read';item.ready=true;siSignal('htmlfiles:');};"
			+ "r.readAsDataURL(f);"
		+ "}catch(x){item.error=String(x);item.ready=true;siSignal('htmlfiles:');}"
	+ "}"
	+ "function siSignal(code){"
		+ "try{var a=document.getElementById('siComposerSignal');"
		+ "if(!a){a=document.createElement('a');a.id='siComposerSignal';a.className='si-comp-sig';a.href='htmlnoop:';a.textContent='.';document.body.appendChild(a);}"
		+ "a.href=code;a.click();}"
		+ "catch(e){try{window.location.href=code;}catch(e2){}}"
	+ "}"
	+ "function siTakeNextReadyFile(){"
		+ "for(var i=0;i<siFileQueue.length;i++){var it=siFileQueue[i];"
		+ "if(it&&it.ready&&!it.taken){it.taken=true;return String(i);}}"
		+ "return '-1';"
	+ "}"
	+ "function siGetFileEntry(index){"
		+ "var i=parseInt(String(index).replace(/[^0-9]/g,''),10);if(isNaN(i)||i<0||i>=siFileQueue.length){return null;}"
		+ "return siFileQueue[i];"
	+ "}"
	+ "function siGetFileMetaName(index){var it=siGetFileEntry(index);return it?String(it.name||''):'';}"
	+ "function siGetFileMetaSize(index){var it=siGetFileEntry(index);return it?String(it.size||0):'0';}"
	+ "function siGetFileMetaB64Len(index){var it=siGetFileEntry(index);return it&&it.b64?String(it.b64.length):'0';}"
	+ "function siGetFileMetaError(index){var it=siGetFileEntry(index);return it?String(it.error||''):'';}"
	+ "function siGetFileChunk(index,offset,length){"
		+ "var it=siGetFileEntry(index);if(!it||!it.b64){return '';}"
		+ "var o=parseInt(String(offset).replace(/[^0-9]/g,''),10);var l=parseInt(String(length).replace(/[^0-9]/g,''),10);"
		+ "if(isNaN(o)||o<0){o=0;}if(isNaN(l)||l<=0){return '';}"
		+ "return it.b64.substring(o,o+l);"
	+ "}"
	+ "function siFinishFile(index){"
		+ "var i=Number(index);if(!isNaN(i)&&i>=0&&i<siFileQueue.length){siFileQueue[i]=null;}"
		+ "return 'ok';"
	+ "}"
	+ "function siSetAttachments(names){"
		+ "var box=document.getElementById('siComposerAttach');if(!box){return 'nobox';}"
		+ "box.innerHTML='';"
		+ "var s=(names===null||names===undefined)?'':String(names);"
		+ "if(s===''){box.style.display='none';return 'ok';}"
		+ "var arr=s.split('\n');var n=0;"
		+ "for(var i=0;i<arr.length;i++){"
			+ "var nm=arr[i];"
			+ "var chip=document.createElement('span');chip.className='si-comp-chip';chip.title=nm;"
			+ "var txt=document.createElement('span');txt.className='si-comp-chip-name';txt.textContent=(nm===''?'файл':nm);"
			+ "var x=document.createElement('a');x.className='si-comp-chip-x';x.href='htmlattachdel:'+String(i);x.textContent='×';x.title='Удалить вложение';"
			+ "chip.appendChild(txt);chip.appendChild(x);box.appendChild(chip);n=n+1;"
		+ "}"
		+ "box.style.display=(n>0)?'block':'none';"
		+ "return 'ok';"
	+ "}"
	+ "if(!window.siFocusTrail){window.siFocusTrail=[];}"
	+ "function siNow(){"
		+ "var d=new Date();var p=function(n){return (n<10?'0':'')+n;};"
		+ "return p(d.getHours())+':'+p(d.getMinutes())+':'+p(d.getSeconds())+'.'+('00'+d.getMilliseconds()).slice(-3);"
	+ "}"
	+ "function siHasWinFocus(){"
		+ "try{return document.hasFocus?document.hasFocus():true;}catch(x){return true;}"
	+ "}"
	+ "function siFocusState(){"
		+ "var el=siComposerInputEl();var a=document.activeElement;var d='none';"
		+ "if(a){"
			+ "if(el&&a===el){d='input';}"
			+ "else{d=String(a.tagName||'?').toUpperCase();"
				+ "if(a.id){d=d+'#'+a.id;}else{if(a.getAttribute){var h=String(a.getAttribute('href')||'').split(':')[0];if(h){d=d+':'+h;}}}}"
		+ "}"
		+ "return 'enabled='+(siComposerEnabled?'1':'0')+';active='+d+';win='+(siHasWinFocus()?'1':'0')+';h='+(el?String(el.offsetHeight):'-');"
	+ "}"
	+ "function siFocusTrailAdd(kind,target){"
		+ "try{"
			+ "var el=siComposerInputEl();if(!el){return;}"
			+ "var st=Number(window.siFocusStage)||0;"
			+ "if(kind==='blur'){"
				+ "if(!siComposerEnabled||(target!==el&&target!==el.parentNode)||!siHasWinFocus()){return;}"
				+ "st=1;"
			+ "}else if(target===el){"
				+ "if(st===0){return;}"
				+ "st=0;"
			+ "}else if(st===1){"
				+ "st=2;"
			+ "}else{return;}"
			+ "window.siFocusTrail.push(kind+'@'+siNow()+'->'+siFocusState());"
			+ "if(window.siFocusTrail.length>12){window.siFocusTrail.shift();}"
			+ "window.siFocusStage=st;"
		+ "}catch(x){}"
	+ "}"
	+ "function siFocusTrailInit(){"
		+ "if(window.siFocusTrailReady){return 'ok';}"
		+ "if(!document.addEventListener){return 'noel';}"
		+ "window.siFocusTrailReady=true;"
		+ "document.addEventListener('blur',function(ev){siFocusTrailAdd('blur',ev?ev.target:null);},true);"
		+ "document.addEventListener('focus',function(ev){siFocusTrailAdd('focus',ev?ev.target:null);},true);"
		+ "return 'ok';"
	+ "}"
	+ "function siFocusReport(){"
		+ "try{siFocusTrailInit();var s=siFocusState();var t=window.siFocusTrail.join(' | ');"
		+ "window.siFocusTrail=[];window.siFocusStage=0;return s+';;'+t;}"
		+ "catch(x){return ';;';}"
	+ "}"
	+ "var siCtxPendingCutRange=null;var siCtxPendingCutText=null;"
	+ "function siInsertComposerText(text){"
		+ "var el=siComposerInputEl();if(!el){return 'noinput';}"
		+ "if(!siComposerEnabled){return 'off';}"
		+ "var t=(text===null||text===undefined)?'':String(text);"
		+ "t=t.replace(/\r\n/g,'\n').replace(/\r/g,'\n');"
		+ "if(t===''){return 'empty';}"
		+ "var v=String(el.value||'');"
		+ "var s=el.selectionStart;var e=el.selectionEnd;"
		+ "if(typeof s!=='number'||typeof e!=='number'||s<0||e<0){s=v.length;e=v.length;}"
		+ "el.value=v.substring(0,s)+t+v.substring(e);"
		+ "var pos=s+t.length;"
		+ "try{if(window.focus){window.focus();}el.focus();el.setSelectionRange(pos,pos);if(pos>=el.value.length){el.scrollTop=el.scrollHeight;}}catch(x){}"
		+ "return 'ok';"
	+ "}"
	+ "function siGetSelectedText(){"
		+ "var el=siComposerInputEl();if(!el){return '';}"
		+ "var s=el.selectionStart;var t=el.selectionEnd;"
		+ "if(typeof s!=='number'||typeof t!=='number'||t<=s){return '';}"
		+ "return String(el.value||'').substring(s,t);"
	+ "}"
	+ "function siApplyPendingCut(){"
		+ "var r=siCtxPendingCutRange;var txt=siCtxPendingCutText;"
		+ "siCtxPendingCutRange=null;siCtxPendingCutText=null;"
		+ "var el=siComposerInputEl();if(!el||!siComposerEnabled||!r){return 'noop';}"
		+ "var v=String(el.value||'');var s=r[0];var t=r[1];"
		+ "if(typeof s!=='number'||typeof t!=='number'||s<0||t<=s||t>v.length){return 'noop';}"
		+ "if(txt!==null&&v.substring(s,t)!==txt){return 'changed';}"
		+ "el.value=v.substring(0,s)+v.substring(t);"
		+ "try{el.focus();el.setSelectionRange(s,s);}catch(x){}"
		+ "return 'ok';"
	+ "}"
	+ "function siHideContextMenu(){"
		+ "var m=document.getElementById('siComposerCtxMenu');if(m){m.style.display='none';}"
	+ "}"
	+ "function siCtxSetEnabled(id,on){"
		+ "var it=document.getElementById(id);if(!it){return;}"
		+ "it.className=on?'si-comp-ctx-item':'si-comp-ctx-item si-comp-ctx-item-disabled';"
	+ "}"
	+ "function siShowContextMenu(ev){"
		+ "var m=document.getElementById('siComposerCtxMenu');if(!m){return;}"
		+ "var el=siComposerInputEl();"
		+ "var v=el?String(el.value||''):'';"
		+ "var hasText=v.length>0;"
		+ "var hasSel=false;"
		+ "if(el&&typeof el.selectionStart==='number'&&typeof el.selectionEnd==='number'){hasSel=(el.selectionEnd>el.selectionStart);}"
		+ "if(el&&!hasSel&&siComposerEnabled&&document.activeElement!==el){try{if(window.focus){window.focus();}el.focus();siPlaceCaretAtEnd(el);}catch(x){}}"
		+ "siCtxSetEnabled('siCtxCut',siComposerEnabled&&hasSel);"
		+ "siCtxSetEnabled('siCtxCopy',hasSel);"
		+ "siCtxSetEnabled('siCtxPaste',siComposerEnabled);"
		+ "siCtxSetEnabled('siCtxAll',hasText);"
		+ "m.style.left='0px';m.style.top='0px';m.style.display='block';"
		+ "var x=(ev&&typeof ev.clientX==='number')?ev.clientX:8;"
		+ "var y=(ev&&typeof ev.clientY==='number')?ev.clientY:8;"
		+ "var mw=m.offsetWidth||200;var mh=m.offsetHeight||116;"
		+ "var vw=window.innerWidth||document.documentElement.clientWidth||300;"
		+ "var vh=window.innerHeight||document.documentElement.clientHeight||150;"
		+ "if(x+mw>vw-4){x=Math.max(4,vw-mw-4);}if(x<4){x=4;}"
		+ "if(y+mh>vh-4){y=(y-mh>=4)?(y-mh):(vh-mh-4);}if(y<4){y=4;}"
		+ "m.style.left=String(Math.round(x))+'px';"
		+ "m.style.top=String(Math.round(y))+'px';"
	+ "}"
	+ "function siComposerContextMenu(ev){"
		+ "var e=ev||window.event;"
		+ "try{if(e.preventDefault){e.preventDefault();}if(e.stopPropagation){e.stopPropagation();}}catch(x){}"
		+ "siHideModeMenu();"
		+ "siShowContextMenu(e);"
		+ "return false;"
	+ "}"
	+ "function siCtxMenuItemOf(node){"
		+ "var m=document.getElementById('siComposerCtxMenu');var n=node;"
		+ "while(n&&n!==m){if(n.nodeType===1&&(' '+String(n.className||'')+' ').indexOf(' si-comp-ctx-item ')>=0){return n;}n=n.parentNode;}"
		+ "return null;"
	+ "}"
	+ "function siCtxMenuMouseDown(ev){"
		+ "var e=ev||window.event;"
		+ "try{if(e.preventDefault){e.preventDefault();}if(e.stopPropagation){e.stopPropagation();}}catch(x){}"
		+ "return false;"
	+ "}"
	+ "function siCtxMenuClick(ev){"
		+ "var e=ev||window.event;"
		+ "try{if(e.preventDefault){e.preventDefault();}if(e.stopPropagation){e.stopPropagation();}}catch(x){}"
		+ "var it=siCtxMenuItemOf(e?e.target:null);"
		+ "if(!it){siHideContextMenu();return false;}"
		+ "var cls=' '+String(it.className||'')+' ';"
		+ "if(cls.indexOf(' si-comp-ctx-item-disabled ')>=0){return false;}"
		+ "siHideContextMenu();"
		+ "var el=siComposerInputEl();if(!el){return false;}"
		+ "var id=String(it.id||'');"
		+ "if(id==='siCtxPaste'){"
			+ "if(siComposerEnabled){siTryPasteLikeCtrlV();}"
			+ "return false;"
		+ "}"
		+ "if(id==='siCtxAll'){"
			+ "try{el.focus();el.select();}catch(x){try{var n=String(el.value||'').length;el.setSelectionRange(0,n);}catch(x2){}}"
			+ "return false;"
		+ "}"
		+ "if(id==='siCtxCopy'||id==='siCtxCut'){"
			+ "var s=el.selectionStart;var t=el.selectionEnd;"
			+ "if(typeof s!=='number'||typeof t!=='number'||t<=s){return false;}"
			+ "if(id==='siCtxCut'&&!siComposerEnabled){return false;}"
			+ "var ok=false;"
			+ "try{el.focus();el.setSelectionRange(s,t);ok=!!document.execCommand('copy');}catch(x){ok=false;}"
			+ "if(id==='siCtxCopy'){"
				+ "if(!ok){siSignal('htmlcopy:');}"
			+ "}else{"
				+ "if(ok){"
					+ "var v=String(el.value||'');"
					+ "el.value=v.substring(0,s)+v.substring(t);"
					+ "try{el.focus();el.setSelectionRange(s,s);}catch(x){}"
				+ "}else{"
					+ "siCtxPendingCutRange=[s,t];"
					+ "siCtxPendingCutText=String(el.value||'').substring(s,t);"
					+ "siSignal('htmlcut:');"
				+ "}"
			+ "}"
			+ "return false;"
		+ "}"
		+ "return false;"
	+ "}"
	+ "function siPasteViaClipboardAPI(){"
		+ "try{"
			+ "if(!navigator||!navigator.clipboard){return false;}"
			+ "if(navigator.clipboard.read){"
				+ "navigator.clipboard.read().then(function(items){"
					+ "var handled=false;"
					+ "for(var i=0;i<(items?items.length:0);i++){"
						+ "var it=items[i];var types=(it&&it.types)?it.types:[];var hasImage=false;"
						+ "for(var j=0;j<types.length;j++){"
							+ "var tp=String(types[j]||'').toLowerCase();"
							+ "if(tp.indexOf('image/')===0){"
								+ "hasImage=true;handled=true;"
								+ "(function(item,tp2){"
									+ "item.getType(tp2).then(function(blob){"
										+ "if(!blob){return;}"
										+ "var ext=siFileExt(blob.type||tp2);siFileSeq=siFileSeq+1;"
										+ "var nm='clipboard_'+String((new Date()).getTime())+'_'+String(siFileSeq)+'.'+ext;"
										+ "var f=null;try{f=new File([blob],nm,{type:blob.type||tp2});}catch(x){f=null;}"
										+ "if(f){siAddFiles([f]);return;}"
										+ "try{blob.name=nm;siAddFiles([blob]);}catch(x2){}"
									+ "}).catch(function(){});"
								+ "})(it,tp);"
								+ "break;"
							+ "}"
						+ "}"
						+ "if(!hasImage){"
							+ "for(var k=0;k<types.length;k++){"
								+ "if(String(types[k]||'').toLowerCase()==='text/plain'){"
									+ "handled=true;"
									+ "(function(item2){"
										+ "item2.getType('text/plain').then(function(blob){"
											+ "if(!blob){return;}"
											+ "if(blob.text){blob.text().then(function(txt){if(txt){siInsertComposerText(txt);}}).catch(function(){});}"
											+ "else if(window.FileReader){var r=new FileReader();r.onload=function(ev2){var res=String((ev2.target&&ev2.target.result)?ev2.target.result:'');if(res){siInsertComposerText(res);}};r.readAsText(blob);}"
										+ "}).catch(function(){});"
									+ "})(it);"
									+ "break;"
								+ "}"
							+ "}"
						+ "}"
					+ "}"
					+ "if(!handled){siSignal('htmlpaste:');}"
				+ "}).catch(function(){siSignal('htmlpaste:');});"
				+ "return true;"
			+ "}"
			+ "if(navigator.clipboard.readText){"
				+ "navigator.clipboard.readText().then(function(txt){if(txt){siInsertComposerText(txt);}else{siSignal('htmlpaste:');}}).catch(function(){siSignal('htmlpaste:');});"
				+ "return true;"
			+ "}"
		+ "}catch(x){}"
		+ "return false;"
	+ "}"
	+ "function siTryPasteLikeCtrlV(){"
		+ "var el=siComposerInputEl();if(!el||!siComposerEnabled){return false;}"
		+ "try{if(window.focus){window.focus();}el.focus();}catch(x){}"
		+ "var beforeVal=String(el.value||'');var beforeQ=siFileQueue.length;"
		+ "siPasteHadFiles=false;siPasteHadText=false;siPasteHadPlatform=false;"
		+ "var ok=false;try{ok=!!document.execCommand('paste');}catch(x){ok=false;}"
		+ "if(siPasteHadPlatform){return true;}"
		+ "if(siPasteHadFiles||siFileQueue.length>beforeQ||String(el.value||'')!==beforeVal){return true;}"
		+ "if(siPasteHadText&&ok){return true;}"
		+ "if(siPasteViaClipboardAPI()){return true;}"
		+ "siSignal('htmlpaste:');"
		+ "return true;"
	+ "}"
	+ "function siCtxInit(){"
		+ "if(window.siCtxReady){return;}"
		+ "if(!document.addEventListener){return;}"
		+ "window.siCtxReady=true;"
		+ "document.addEventListener('mousedown',function(ev){"
			+ "var e=ev||window.event;var t=e?e.target:null;"
			+ "var m=document.getElementById('siComposerCtxMenu');"
			+ "if(!m||m.style.display!=='block'){return;}"
			+ "if(t&&(m===t||(m.contains&&m.contains(t)))){return;}"
			+ "siHideContextMenu();"
		+ "},true);"
		+ "document.addEventListener('contextmenu',function(ev){"
			+ "var e=ev||window.event;var t=e?e.target:null;"
			+ "var m=document.getElementById('siComposerCtxMenu');"
			+ "if(!m||m.style.display!=='block'){return;}"
			+ "if(t&&(m===t||(m.contains&&m.contains(t)))){try{if(e.preventDefault){e.preventDefault();}}catch(x){}return;}"
			+ "siHideContextMenu();"
		+ "},false);"
		+ "document.addEventListener('keydown',function(ev){"
			+ "var e=ev||window.event;var k=e?(e.keyCode||e.which):0;"
			+ "if(k===27){siHideContextMenu();siHideModeMenu();}"
		+ "},true);"
		+ "if(window.addEventListener){"
			+ "window.addEventListener('blur',function(){siHideContextMenu();});"
			+ "window.addEventListener('resize',function(){siHideContextMenu();});"
		+ "}"
		+ "var el=siComposerInputEl();"
		+ "if(el&&el.addEventListener){el.addEventListener('scroll',function(){siHideContextMenu();});}"
	+ "}"
	+ "siFocusTrailInit();"
	+ "siCtxInit();"
	+ "</script>";

КонецФункции

// Формирует HTML-блок «Контекст сжат» со сводкой сжатого контекста диалога.
//
// Параметры:
//  ТекстСводки - Строка - текст сводки (markdown не разбирается, переводы строк
//   сохраняются); пустая строка - блока нет.
//
// Возвращаемое значение:
//  Строка - HTML блока сводки либо "" (сводка не передана).
//
Функция ПолучитьСводкуHTML(Знач ТекстСводки) Экспорт
	Если ПустаяСтрока(ТекстСводки) Тогда
		Возврат "";
	КонецЕсли;
	СводкаЭкран = СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстСводки);
	СводкаЭкран = СтрЗаменить(СводкаЭкран, Символы.ПС, "<br/>");
	СводкаЭкран = СИ_ЭмодзиHTMLКлиентСервер.ЗаменитьЭмодзиВТексте(СводкаЭкран);
	Возврат "<div class=""si-summary"">"
		+ "<b>Контекст сжат:</b> " + СводкаЭкран + "</div>";
КонецФункции

// Подсказки-кнопки стартового экрана пустого диалога.
//
// Тексты заданы списком, а кнопка несёт только НОМЕР с единицы (ссылка
// hint:<номер>, обработчик - в форме чата): порядок существующих подсказок
// менять нельзя, новые дописываются в конец, иначе старые кнопки в уже
// отрисованном документе отправят чужой вопрос. Хвост "0" в ссылке не
// используется: платформа теряет его при разборе адреса (см.
// ПолучитьСтартовыйЭкранHTML).
//
// Параметры:
//  Режим - СправочникСсылка.СИ_РежимиРаботы - режим работы, из которого
//   читаются подсказки из реквизита «Подсказки» (многострочный текст,
//   каждая строка - отдельная подсказка). Реквизит пуст или режим не
//   передан - настраиваемых подсказок нет, остаётся только «Что ты умеешь?».
//
// Возвращаемое значение:
//  Массив из Строка - тексты подсказок (они же отправляются как вопрос).
Функция ПодсказкиСтартовогоЭкрана(Знач Режим = Неопределено) Экспорт

	Подсказки = Новый Массив;

	Если Режим <> Неопределено И ЗначениеЗаполнено(Режим) Тогда
		ТекстПодсказок = Режим.Подсказки;
		Если НЕ ПустаяСтрока(ТекстПодсказок) Тогда
			СтрокиПодсказок = СтрРазделить(ТекстПодсказок, Символы.ПС, Ложь);
			Для Каждого Стр Из СтрокиПодсказок Цикл
				СтрОчистленная = СокрЛП(Стр);
				Если НЕ ПустаяСтрока(СтрОчистленная) Тогда
					Подсказки.Добавить(СтрОчистленная);
				КонецЕсли;
			КонецЦикла;
		КонецЕсли;
	КонецЕсли;

	Подсказки.Добавить("Что ты умеешь?");

	Возврат Подсказки;

КонецФункции

// Плитки ролей стартового экрана: «Руководитель», «Финансы», «Склад».
// Плитка показывается, только если в базе есть объекты соответствующей сводки
// (проверка по метаданным): в конфигурации без предметных регистров блок пуст,
// и стартовый экран остаётся прежним. Кроме того, плитка скрывается, если её
// инструмент сводки не попадёт в набор tools агента (отключён в реестре или
// не разрешён в текущем режиме) - иначе клик по плитке отправил бы вопрос,
// на который агент не смог бы ответить данными базы.
//
// Клик по плитке - ссылка role:<код>; обработчик в форме чата отправляет вопрос
// обзора и ограничивает набор инструментов первого шага одной сводкой.
//
// Параметры:
//  Режим - СправочникСсылка.СИ_РежимиРаботы,Неопределено - режим работы; при
//   проверке доступности инструментов сводок учитываются его разрешённые режимы.
//
// Возвращаемое значение:
//  Строка - HTML блока плиток; "" - если ни одна сводка неприменима.
Функция ПолучитьСтартовыеКарточкиHTML(Знач Режим = Неопределено) Экспорт

	Попытка
		Доступность = СИ_Инструменты1С.ДоступностьОбзоров();
	Исключение
		ЗаписьЖурналаРегистрации("ЧатHTML.ПлиткиРолей", УровеньЖурналаРегистрации.Предупреждение, , ,
			"Не удалось определить доступность сводок: " + ОписаниеОшибки());
		Возврат "";
	КонецПопытки;

	// Вне Попытки: сбой проверки инструментов не должен обнулять весь блок
	// плиток - ДоступныеИнструментыОбзоров сам гасит ошибку реестра и в этом
	// случае оставляет плитку видимой (решение откладывается до клика).
	ДоступныеИнструменты = ДоступныеИнструментыОбзоров(Режим);

	Плитки = Новый Массив;
	Для Каждого Роль Из СИ_Инструменты1С.РолиОбзоров() Цикл
		Если НЕ СводкаРолиПрименима(Доступность, Роль.Сводки) Тогда
			Продолжить;
		КонецЕсли;
		Если ДоступныеИнструменты.Получить(Роль.Ключ) = Истина Тогда
			Плитки.Добавить(СтартоваяКарточкаHTML(Роль.Код, Роль.Заголовок, Роль.Текст));
		КонецЕсли;
	КонецЦикла;

	Если Плитки.Количество() = 0 Тогда
		Возврат "";
	КонецЕсли;

	Части = Новый Массив;
	Части.Добавить("<div class=""si-start-roles"">");
	Для Каждого ПлиткаHTML Из Плитки Цикл
		Части.Добавить(ПлиткаHTML);
	КонецЦикла;
	Части.Добавить("</div>");

	Возврат СтрСоединить(Части, "");

КонецФункции

// Разметка одной плитки роли.
//
// Параметры:
//  Код - Строка - код роли (ссылка role:<код>).
//  Заголовок - Строка - название роли.
//  Текст - Строка - пояснение.
//
// Возвращаемое значение:
//  Строка - HTML плитки.
Функция СтартоваяКарточкаHTML(Код, Заголовок, Текст)

	Возврат "<a class=""si-role-tile"" href=""role:" + СИ_МаркдаунHTML.ЭкранироватьHTML(Код) + """>"
		+ "<div class=""si-role-title"">" + СИ_МаркдаунHTML.ЭкранироватьHTML(Заголовок) + "</div>"
		+ "<div class=""si-role-text"">" + СИ_МаркдаунHTML.ЭкранироватьHTML(Текст) + "</div>"
		+ "</a>";

КонецФункции

// Стартовый экран пустого диалога: приветствие и подсказки-кнопки. Показывается
// вместо пустого каркаса документа, когда в диалоге ещё нет ни одного сообщения
// (см. форму чата: ОбновитьТекстИстории).
//
// Параметры:
//  Режим - СправочникСсылка.СИ_РежимиРаботы - режим работы, из которого
//   читаются подсказки стартового экрана. Если не передан или пуст -
//   настраиваемых подсказок нет, остаётся только «Что ты умеешь?».
//
// Список диалогов на экран НЕ выводится: он постоянно виден в списке слева,
// дублировать его в области чата незачем.
//
// Возвращаемое значение:
//  Строка - HTML стартового экрана (без заголовка документа и закрывающих тегов).
Функция ПолучитьСтартовыйЭкранHTML(Знач Режим = Неопределено) Экспорт

	Части = Новый Массив;
	Части.Добавить("<div class=""si-start"">");
	Части.Добавить("<div class=""si-start-title"">Чем помочь?</div>");
	Части.Добавить("<div class=""si-start-text"">Задайте вопрос по данным базы: посмотрю структуру, "
		+ "выполню запрос и объясню результат. Можно прикрепить файл или скриншот - "
		+ "разберу содержимое.</div>");

	СтартовыеКарточки = ПолучитьСтартовыеКарточкиHTML(Режим);
	Если НЕ ПустаяСтрока(СтартовыеКарточки) Тогда
		Части.Добавить(СтартовыеКарточки);
	КонецЕсли;

	Подсказки = ПодсказкиСтартовогоЭкрана(Режим);
	Части.Добавить("<div class=""si-start-tips"">");
	Для Индекс = 0 По Подсказки.Количество() - 1 Цикл
		Части.Добавить("<a class=""chatbtnopt"" href=""hint:"
			+ Формат(Индекс + 1, "ЧДЦ=0; ЧГ=0") + """>"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(Строка(Подсказки[Индекс])) + "</a>");
	КонецЦикла;
	Части.Добавить("</div>");

	Части.Добавить("</div>");

	Возврат СтрСоединить(Части, "");

КонецФункции

// Проверяет SVG-разметку на безопасность для вывода в поле HTML-документа.
// Задел для инлайн-диаграмм: сейчас схемы приходят файлами-картинками, поэтому
// функция нигде не вызывается - она включается вместе с задачей вывода SVG
// прямо в чат.
//
// Разметка допускается, только если начинается с <svg (возможно, после
// XML-заголовка) и не содержит: скриптов, inline-обработчиков событий (on*=),
// javascript:, вставок чужой разметки (foreignObject, iframe, embed, object)
// и внешних адресов в href/xlink:href (внутренние ссылки вида "#id" разрешены -
// на них держатся градиенты и фильтры SVG). Иначе возвращается пустая строка.
//
// Параметры:
//  Текст - Строка - проверяемая разметка SVG.
//
// Возвращаемое значение:
//  Строка - безопасная разметка (без крайних пробелов) либо "" - разметка
//  отклонена целиком.
Функция БезопасныйSVG(Знач Текст) Экспорт

	Если ПустаяСтрока(Текст) Тогда
		Возврат "";
	КонецЕсли;

	Сокр = СокрЛП(Текст);
	НРегТекст = НРег(Сокр);

	Если НЕ (СтрНачинаетсяС(НРегТекст, "<svg") ИЛИ СтрНачинаетсяС(НРегТекст, "<?xml")) Тогда
		Возврат "";
	КонецЕсли;

	ЗапрещенныеФрагменты = Новый Массив;
	ЗапрещенныеФрагменты.Добавить("<script");
	ЗапрещенныеФрагменты.Добавить("javascript:");
	ЗапрещенныеФрагменты.Добавить("foreignobject");
	ЗапрещенныеФрагменты.Добавить("<iframe");
	ЗапрещенныеФрагменты.Добавить("<embed");
	ЗапрещенныеФрагменты.Добавить("<object");
	Для Каждого Фрагмент Из ЗапрещенныеФрагменты Цикл
		Если СтрНайти(НРегТекст, Фрагмент) > 0 Тогда
			Возврат "";
		КонецЕсли;
	КонецЦикла;

	Если ЕстьВнешняяСсылкаВSVG(НРегТекст) ИЛИ ЕстьInlineОбработчикСобытия(НРегТекст) Тогда
		Возврат "";
	КонецЕсли;

	Возврат Сокр;

КонецФункции

// Карточка диаграммы в ответе ассистента: заголовок, инлайн-SVG и ссылка
// «Скачать файл» на сохранённый SVG/SVG-файл диалога.
//
// SVG повторно проверяется БезопасныйSVG прямо здесь: карточка может быть
// отрисована из регистра (перечитка истории), и полагаться на проверку в момент
// построения нельзя - хранилище могло быть изменено.
//
// Параметры:
//  Заголовок - Строка - заголовок диаграммы.
//  SVG - Строка - разметка SVG (уже проверенная при сохранении, проверяется снова).
//  Подпись - Строка - подпись под диаграммой (число точек, колонки).
//  УИДФайла - Строка - UUID файла в диалоге; пусто - ссылки нет.
//  ИмяФайла - Строка - имя файла для подписи ссылки.
//
// Возвращаемое значение:
//  Строка - HTML карточки; "" - если SVG отклонён проверкой.
Функция ПолучитьКарточкуДиаграммыHTML(Заголовок, SVG, Подпись, УИДФайла, ИмяФайла) Экспорт

	SVG = СтрЗаменить(SVG, " 0  1 ", " 0 0 1 ");

	БезопаснаяРазметка = БезопасныйSVG(SVG);
	Если ПустаяСтрока(БезопаснаяРазметка) Тогда
		Возврат "";
	КонецЕсли;

	Части = Новый Массив;
	Части.Добавить("<div class=""si-chart-card"">");

	Если НЕ ПустаяСтрока(Заголовок) Тогда
		Части.Добавить("<div class=""si-chart-title"">"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(Заголовок) + "</div>");
	КонецЕсли;

	Части.Добавить("<div class=""si-chart-body"">" + БезопаснаяРазметка + "</div>");

	Если НЕ ПустаяСтрока(Подпись) Тогда
		Части.Добавить("<div class=""si-chart-caption"">"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(Подпись) + "</div>");
	КонецЕсли;

	Если НЕ ПустаяСтрока(УИДФайла) Тогда
		ТекстСсылки = "Скачать файл";
		Если НЕ ПустаяСтрока(ИмяФайла) Тогда
			ТекстСсылки = "Скачать " + ИмяФайла;
		КонецЕсли;
		Части.Добавить("<div class=""si-chart-actions""><a class=""chatbtn"" href=""file:"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(УИДФайла) + """>"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстСсылки) + "</a></div>");
	КонецЕсли;

	Части.Добавить("</div>");

	Возврат СтрСоединить(Части, "");

КонецФункции

// Разбирает «вопрос с вариантами ответа» в контенте сообщения ассистента.
// Модель (по инструкции системного промпта) может завершить ответ маркерным блоком:
// [Вопрос: ...] и строк [Вариант: ...]. Возвращает структуру:
//   Успех - Булево - маркерный блок найден и содержит вопрос + >= 2 вариантов
//   Вопрос - Строка - текст вопроса
//   Варианты - Массив - тексты вариантов
//   КонтентБезМаркеров - Строка - исходный контент с вырезанными строками-маркерами
Функция РазобратьВопросСВариантами(Знач Контент) Экспорт

	Результат = Новый Структура;
	Результат.Вставить("Успех", Ложь);
	Результат.Вставить("Вопрос", "");
	Результат.Вставить("Варианты", Новый Массив);
	Результат.Вставить("КонтентБезМаркеров", Контент);

	Если ПустаяСтрока(Контент) Тогда
		Возврат Результат;
	КонецЕсли;

	СтрокиКонтента = СтрРазделить(Контент, Символы.ПС, Ложь);

	МассивОставшихся = Новый Массив;
	ТекстВопроса = "";
	Варианты = Новый Массив;
	Для Каждого СтрокаКонтента Из СтрокиКонтента Цикл
		СтрокаОбработки = СокрЛП(СтрокаКонтента);

		СтрокаМаркеров = СокрЛП(УбратьHTMLТегиИзСтроки(СтрокаОбработки));

		Пока НЕ ПустаяСтрока(СтрокаМаркеров)
			И СтрНайти("-*+> ", Лев(СтрокаМаркеров, 1)) > 0 Цикл
			СтрокаМаркеров = СокрЛП(Сред(СтрокаМаркеров, 2));
		КонецЦикла;

		Если СтрНачинаетсяС(СтрокаМаркеров, "[Вопрос:") Тогда
			Если Прав(СтрокаМаркеров, 1) = "]" Тогда
				ТекстВопроса = СокрЛП(Сред(СтрокаМаркеров, 9, СтрДлина(СтрокаМаркеров) - 9));
			Иначе
				ТекстВопроса = СокрЛП(Сред(СтрокаМаркеров, 9));
			КонецЕсли;
			Продолжить;
		КонецЕсли;

		Если СтрНачинаетсяС(СтрокаМаркеров, "[Вариант:") Тогда
			ТекстВарианта = "";
			Если Прав(СтрокаМаркеров, 1) = "]" Тогда
				ТекстВарианта = СокрЛП(Сред(СтрокаМаркеров, 10, СтрДлина(СтрокаМаркеров) - 10));
			Иначе
				ТекстВарианта = СокрЛП(Сред(СтрокаМаркеров, 10));
			КонецЕсли;
			Если НЕ ПустаяСтрока(ТекстВарианта) Тогда
				Варианты.Добавить(ТекстВарианта);
			КонецЕсли;
			Продолжить;
		КонецЕсли;

		Если ПустаяСтрока(СтрокаМаркеров) И СтрНайти(СтрокаОбработки, "<") > 0 Тогда
			Продолжить;
		КонецЕсли;

		МассивОставшихся.Добавить(СтрокаКонтента);
	КонецЦикла;

	Если НЕ ПустаяСтрока(ТекстВопроса) И Варианты.Количество() >= 2 Тогда
		Результат.Успех = Истина;
		Результат.Вопрос = ТекстВопроса;
		Результат.Варианты = Варианты;

		Пока МассивОставшихся.Количество() > 0
			И ПустаяСтрока(СокрЛП(МассивОставшихся[МассивОставшихся.Количество() - 1])) Цикл
			МассивОставшихся.Удалить(МассивОставшихся.Количество() - 1);
		КонецЦикла;
		Результат.КонтентБезМаркеров = СтрСоединить(МассивОставшихся, Символы.ПС);
	КонецЕсли;

	Возврат Результат;
КонецФункции

// Формирует HTML-блок «вопрос с вариантами ответа»: подпись вопроса и кнопки-варианты
// в стиле кнопки-действия «Скачать файл» (плоский чип без рамки).
// Каждая кнопка - ссылка href="choose:<номер сообщения>:<индекс варианта>",
// клик обрабатывает ТекстИсторииНажатиеНаСсылке -> ВыбратьВариантОтвета.
//
// Параметры:
//  НомерСообщения - Число - номер сообщения ассистента с вопросом; <= 0 или
//   Неопределено - блока нет (кнопкам нечего адресовать);
//  Вопрос - Строка - текст вопроса над кнопками; пустая строка - только кнопки;
//  Варианты - Массив из Строка - тексты вариантов (нужно не меньше двух).
//
// Возвращаемое значение:
//  Строка - HTML карточки с кнопками-вариантами; "" - вариантов нет или номер
//  сообщения не передан.
//
Функция ПолучитьБлокВопросаHTML(НомерСообщения, Вопрос, Варианты) Экспорт

	Если НомерСообщения = Неопределено ИЛИ НомерСообщения <= 0 Тогда
		Возврат "";
	КонецЕсли;
	Если Варианты = Неопределено ИЛИ ТипЗнч(Варианты) <> Тип("Массив") ИЛИ Варианты.Количество() = 0 Тогда
		Возврат "";
	КонецЕсли;

	ВопросЭкран = "";
	Если НЕ ПустаяСтрока(Вопрос) Тогда
		ВопросЭкран = "<div class=""si-q"">"
			+ СИ_МаркдаунHTML.ЭкранироватьHTML(Вопрос) + "</div>";
	КонецЕсли;

	Кнопки = Новый Массив;
	Для ИндексВарианта = 0 По Варианты.Количество() - 1 Цикл
		ТекстВарианта = СИ_МаркдаунHTML.ЭкранироватьHTML(Варианты[ИндексВарианта]);
		ТекстВарианта = СИ_ЭмодзиHTMLКлиентСервер.ЗаменитьЭмодзиВТексте(ТекстВарианта);
		Кнопки.Добавить(
			"<a href=""choose:" + Формат(НомерСообщения, "ЧН=0; ЧДЦ=0; ЧГ=0") + ":"
				+ Формат(ИндексВарианта, "ЧН=0; ЧДЦ=0; ЧГ=0") + """"
			+ " title=""Выбрать этот вариант"""
			+ " class=""chatbtnopt si-btn-opt"">"
			+ ТекстВарианта + "</a>");
	КонецЦикла;

	Возврат
	"<div class=""si-panel"">"
		+ ВопросЭкран
		+ СтрСоединить(Кнопки, "")
	+ "</div>";

КонецФункции

// Формирует HTML-карточку «запрос разрешения» для отложенных вызовов инструментов
// (двухфазный запуск агента). Карточка показывает ОДИН вызов - первый, по которому
// решение ещё не принято, - и кнопки-решения для него: Разрешить /
// Разрешить всегда в этом диалоге / Отклонить.
//
// Последовательное подтверждение: решение пишется только по текущему вызову
// (СИ_Агент1С.ЗаписатьРешениеРазрешения), после чего карточка перерисовывается
// и показывает следующий нерешённый вызов. Фоновое задание запускается один раз,
// когда решения приняты по всему пакету.
//
// Параметры:
//  ВызовыJSON - Строка - JSON-массив отложенных вызовов из регистра
//    СИ_ОжидающиеРазрешения. У решённых вызовов заполнено поле Решение
//    ("allow"/"always"/"deny"); такие вызовы пропускаются.
//  ПоказыватьПродолжение - Булево - Истина: если решения уже приняты по всем
//    вызовам, показать карточку с кнопкой «Продолжить» (perm:resume:). Так
//    пользователь может перезапустить возобновление после сбоя запуска.
//
// Возвращаемое значение:
//  Строка - HTML-карточка; пустая строка, если вызовов нет или все решения уже
//   приняты, а ПоказыватьПродолжение = Ложь.
Функция ПолучитьБлокРазрешенияHTML(Знач ВызовыJSON, Знач ПоказыватьПродолжение = Ложь) Экспорт

	Если ПустаяСтрока(ВызовыJSON) Тогда
		Возврат "";
	КонецЕсли;

	Разобранное = СИ_РаботаСJSON.ПрочитатьСтрокуJSON(ВызовыJSON);
	Если Разобранное = Неопределено ИЛИ ТипЗнч(Разобранное) <> Тип("Массив") ИЛИ Разобранное.Количество() = 0 Тогда
		Возврат "";
	КонецЕсли;

	ТекущийИндекс = -1;
	ОсталосьНерешённых = 0;
	Для ИндексВызова = 0 По Разобранное.Количество() - 1 Цикл
		ЭлементВызова = Разобранное[ИндексВызова];
		РешениеВызова = СокрЛП(Строка(СИ_РаботаСJSON.БезопасноПолучить(ЭлементВызова, "Решение", "")));
		Если ПустаяСтрока(РешениеВызова)
			И НЕ ПустаяСтрока(Строка(СИ_РаботаСJSON.БезопасноПолучить(ЭлементВызова, "Ид", ""))) Тогда
			ОсталосьНерешённых = ОсталосьНерешённых + 1;
			Если ТекущийИндекс < 0 Тогда
				ТекущийИндекс = ИндексВызова;
			КонецЕсли;
		КонецЕсли;
	КонецЦикла;

	Если ТекущийИндекс < 0 Тогда
		Если НЕ ПоказыватьПродолжение Тогда
			Возврат "";
		КонецЕсли;
		Возврат ПолучитьКарточкуПродолженияHTML();
	КонецЕсли;

	Элемент = Разобранное[ТекущийИндекс];
	ИмяИнструмента = Строка(СИ_РаботаСJSON.БезопасноПолучить(Элемент, "Имя", ""));
	ИдТекущегоВызова = Строка(СИ_РаботаСJSON.БезопасноПолучить(Элемент, "Ид", ""));
	Если ПустаяСтрока(ИдТекущегоВызова) Тогда
		Если ПоказыватьПродолжение Тогда
			Возврат ПолучитьКарточкуПродолженияHTML();
		КонецЕсли;
		Возврат "";
	КонецЕсли;

	СтрокаВызова = "<div class=""si-call"">"
		+ "<b>" + СИ_МаркдаунHTML.ЭкранироватьHTML(ИмяИнструмента) + "</b>";
	АргументыИзВызова = СИ_РаботаСJSON.БезопасноПолучить(Элемент, "Аргументы", Неопределено);
	Если АргументыИзВызова <> Неопределено Тогда
		ТекстАргументов = "";
		Попытка
			ТекстАргументов = СИ_РаботаСJSON.ЗаписатьСтрокуJSON(АргументыИзВызова);
		Исключение
			ТекстАргументов = "";
		КонецПопытки;
		Если НЕ ПустаяСтрока(ТекстАргументов) Тогда
			ТекстАргументов = СтрЗаменить(ТекстАргументов, "\r", " ");
			ТекстАргументов = СтрЗаменить(ТекстАргументов, "\n", " ");
			ТекстАргументов = СтрЗаменить(ТекстАргументов, "\t", " ");
			СтрокаВызова = СтрокаВызова + "<span class=""si-args""> "
				+ СИ_МаркдаунHTML.ЭкранироватьHTML(Лев(ТекстАргументов, 200))
				+ ?(СтрДлина(ТекстАргументов) > 200, "…", "") + "</span>";
		КонецЕсли;
	КонецЕсли;
	СтрокаВызова = СтрокаВызова + "</div>";

	КнопкаСтиль = " class=""chatbtnopt si-btn-perm""";
	Кнопки =
		"<a href=""perm:allow:" + ИдТекущегоВызова + """ title=""Исполнить этот вызов"""
		+ КнопкаСтиль + ">Разрешить</a>"
		+ "<a href=""perm:always:" + ИдТекущегоВызова + """ title=""Исполнить и не спрашивать для этого инструмента в текущем диалоге"""
		+ КнопкаСтиль + ">Разрешить всегда в диалоге</a>"
		+ "<a href=""perm:deny:" + ИдТекущегоВызова + """ title=""Отклонить этот вызов"""
		+ КнопкаСтиль + ">Отклонить</a>";

	ИконкаЗамка =
		"<svg xmlns=""http://www.w3.org/2000/svg"" width=""14"" height=""14"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2.5"" stroke-linecap=""round"" stroke-linejoin=""round"""
		+ " style=""vertical-align:middle;margin-right:6px;"">"
		+ "<rect x=""4"" y=""11"" width=""16"" height=""9"" rx=""2""></rect>"
		+ "<path d=""M8 11V7a4 4 0 0 1 8 0v4""></path>"
		+ "</svg>";

	ВсегоВызовов = Разобранное.Количество();
	Если ВсегоВызовов = 1 Тогда
		Заголовок = ИконкаЗамка + "Требуется подтверждение: агент хочет исполнить инструмент";
	Иначе
		Заголовок = ИконкаЗамка + "Требуется подтверждение: вызов "
			+ Формат(ТекущийИндекс + 1, "ЧН=0; ЧДЦ=0; ЧГ=0") + " из "
			+ Формат(ВсегоВызовов, "ЧН=0; ЧДЦ=0; ЧГ=0");
	КонецЕсли;

	Если ВсегоВызовов = 1 Тогда
		Подпись = "";
	ИначеЕсли ОсталосьНерешённых > 1 Тогда
		Подпись = "<div class=""si-perm-hint"">После решения откроется следующий вызов.</div>";
	Иначе
		Подпись = "<div class=""si-perm-hint"">Это последний вызов - после решения агент продолжит работу.</div>";
	КонецЕсли;

	Возврат
	МаркерНачалаБлокаРазрешения() + " class=""si-panel"">"
		+ "<div class=""si-panel-title"">" + Заголовок + "</div>"
		+ СтрокаВызова
		+ Подпись
		+ Кнопки
	+ "</div>" + МаркерКонцаБлокаРазрешения();

КонецФункции

// Заменяет блок карточки запроса разрешения в готовом HTML документа чата.
// Нужна резервному пути формы (без JS-моста): документ перерисовывается
// платформой целиком, и строка ТекстИстории должна нести уже следующую карточку.
//
// Знание о разметке карточки (маркеры начала и конца) живёт здесь, а не в форме.
// Замена идёт от открывающего div карточки до её маркера конца, поэтому блоки
// после карточки сохраняются. Пустая HTMLКарточки удаляет блок.
//
// Параметры:
//  HTMLДокумента - Строка - текущая строка документа чата (реквизит ТекстИстории).
//  HTMLКарточки - Строка - новая карточка (см. ПолучитьБлокРазрешенияHTML);
//   пустая строка удаляет блок.
//
// Возвращаемое значение:
//  Строка - документ с заменённым блоком карточки.
Функция ЗаменитьБлокРазрешенияHTML(Знач HTMLДокумента, Знач HTMLКарточки) Экспорт

	НачалоБлока = СтрНайти(HTMLДокумента, МаркерНачалаБлокаРазрешения());
	Если НачалоБлока = 0 Тогда
		Возврат HTMLДокумента;
	КонецЕсли;

	МаркерКонца = МаркерКонцаБлокаРазрешения();
	ПозицияМаркера = СтрНайти(HTMLДокумента, МаркерКонца, НаправлениеПоиска.СНачала, НачалоБлока);
	Если ПозицияМаркера = 0 Тогда
		ПозицияЗакрытия = СтрНайти(HTMLДокумента, "</body></html>");
		Если ПозицияЗакрытия = 0 Тогда
			Возврат HTMLДокумента;
		КонецЕсли;
		КонецБлока = ПозицияЗакрытия;
	Иначе
		КонецБлока = ПозицияМаркера + СтрДлина(МаркерКонца);
	КонецЕсли;

	Возврат Лев(HTMLДокумента, НачалоБлока - 1) + HTMLКарточки
		+ Сред(HTMLДокумента, КонецБлока);

КонецФункции

// Пузырь пользователя - плотная синяя плашка (класс si-card-user): белый текст
// читается на ней лучше, чем на полупрозрачной «стеклянной», а от карточек
// ответа модели она отличается и цветом, и стороной выравнивания.
// Все цвета - в палитре темы (см. ПолучитьСтилиТемыCSS).
//
// Параметры:
//  Время - Строка - подпись времени в заголовке пузыря («Вы · время»);
//  Контент - Строка - готовый HTML контента сообщения.
//
// Возвращаемое значение:
//  Строка - HTML пузыря пользователя.
//
Функция ПолучитьBubbleUserHTML(Время, Контент) Экспорт
	ЗаголовокHTML = "<span class=""si-role si-role-user"">Вы · " + Время + "</span>";
	Возврат
	"<div class=""si-msg si-msg-user"">"
		+ "<div class=""si-card si-card-user"">"
			+ "<div class=""si-head"">" + ЗаголовокHTML + "</div>"
			+ "<div class=""si-body"">" + Контент + "</div>"
		+ "</div>"
	+ "</div>";
КонецФункции

// HTML-ссылка «В таблицу» под ответом ассистента. По клику таблицы из ТЕКСТА
// ответа выгружаются табличным документом (markdown-таблицы разбирает
// СИ_МаркдаунHTML.ИзвлечьТаблицыMarkdown). Привязки к инструментам нет:
// ссылка появляется, когда в ответе есть таблица, а номер сообщения нужен
// выгрузке, чтобы найти текст ответа.
// Оформление: не кнопка-чип, а текстовая ссылка в цвете надписи «Ассистент» -
// надпись и ссылка красятся одним и тем же посимвольным градиентом заголовка
// роли. Поэтому у текста ссылки стоит метка data-si-role: цвет символов задан
// inline-стилем, и при смене темы скрипт страницы (siPaintRoles) перекрашивает
// ссылку вместе с заголовками.
//
// Параметры:
//  НомерСообщения - Число, Неопределено - номер сообщения ассистента, для
//   которого выводится ссылка; 0 или Неопределено - ссылки нет;
//  ТемнаяТема - Булево - Истина: стопы градиента заголовка берутся из тёмной
//   палитры (как в ПолучитьBubbleAssistantHTML).
//
// Возвращаемое значение:
//  Строка - HTML ссылки либо "" (номер не передан или некорректен).
Функция КнопкаВТаблицуHTML(НомерСообщения, Знач ТемнаяТема = Ложь) Экспорт

	Если НомерСообщения = Неопределено Тогда
		Возврат "";
	КонецЕсли;

	НомерСообщенияЧисло = 0;
	Попытка
		НомерСообщенияЧисло = Число(НомерСообщения);
	Исключение
		НомерСообщенияЧисло = 0;
	КонецПопытки;
	Если НомерСообщенияЧисло <= 0 Тогда
		Возврат "";
	КонецЕсли;

	Возврат
	"<div class=""si-btn-totable"">"
		+ "<a href=""totable:" + Формат(НомерСообщенияЧисло, "ЧДЦ=0; ЧГ=0") + """"
		+ " title=""Выгрузить таблицу ответа табличным документом"""
		+ " class=""si-link-totable"">"
		+ "<svg xmlns=""http://www.w3.org/2000/svg"" width=""14"" height=""14"" viewBox=""0 0 24 24"""
		+ " fill=""none"" stroke=""currentColor"" stroke-width=""2"" stroke-linecap=""round"" stroke-linejoin=""round"""
		+ " style=""vertical-align:middle;margin-right:5px;"">"
			+ "<rect x=""3"" y=""4"" width=""18"" height=""16"" rx=""2""></rect>"
			+ "<line x1=""3"" y1=""10"" x2=""21"" y2=""10""></line>"
			+ "<line x1=""3"" y1=""16"" x2=""21"" y2=""16""></line>"
			+ "<line x1=""10"" y1=""10"" x2=""10"" y2=""20""></line>"
		+ "</svg>"
		+ "<span data-si-role=""1"">" + РаскраситьТекстГрадиентом("В таблицу", ТемнаяТема) + "</span>"
	+ "</a></div>";

КонецФункции

// Пузырь ответа ассистента: карточка с полосой роли слева (класс si-card-bot,
// цвета - в палитре темы), градиентным заголовком «Ассистент · время», блоком
// вопроса с вариантами (если задан) и ссылкой «В таблицу» (если в ответе есть
// таблица). Рассуждения модели в пузыре ответа не показываются: они живут
// в живом индикаторе «Думаю» (ПолучитьИндикаторПечатиHTML) и снимаются вместе
// с ним на финализации.
// ВНИМАНИЕ: функция внутренняя для чата (единственный вызов - ФормаЧата),
// при изменении сигнатуры совместимость с внешними вызовами не сохраняется:
// параметр Рассуждения удалён 04.10.2026 без сохранения совместимости.
//
// Параметры:
//  Время - Строка - подпись времени в заголовке пузыря («Ассистент · время»);
//  Контент - Строка - готовый HTML контента ответа;
//  НомерСообщения - Число - номер сообщения для метки пузыря и ссылки «Копировать»;
//  НомерСообщенияДляТаблицы - Число - номер сообщения ассистента, для которого
//   выводится ссылка «В таблицу»; 0 или Неопределено - ссылки нет;
//  БлокВопросаДляВывода - Строка - готовый HTML блока вопроса с вариантами;
//  ТемнаяТема - Булево - Истина: стопы градиента заголовка берутся из тёмной
//   палитры (цвета самой карточки приходят из css темы и от параметра не зависят).
//
// Возвращаемое значение:
//  Строка - HTML пузыря ответа ассистента.
Функция ПолучитьBubbleAssistantHTML(Время, Контент, НомерСообщения = 0, НомерСообщенияДляТаблицы = Неопределено, БлокВопросаДляВывода = "", Знач ТемнаяТема) Экспорт

	НомерДляСсылки = 0;
	Если НомерСообщения <> Неопределено И ТипЗнч(НомерСообщения) = Тип("Число") Тогда
		НомерДляСсылки = НомерСообщения;
	КонецЕсли;
	СсылкаКопирования = "";
	Если НомерДляСсылки > 0 Тогда
		СсылкаКопирования = "<a href=""copy:" + Формат(НомерДляСсылки, "ЧДЦ=0; ЧГ=0")
			+ """ title=""Копировать ответ"" class=""si-copy"">"
			+ "<svg xmlns=""http://www.w3.org/2000/svg"" width=""14"" height=""14"" viewBox=""0 0 24 24"" fill=""none"" stroke-width=""2"" stroke-linecap=""round"" stroke-linejoin=""round"">"
				+ "<rect class=""si-ico-back"" x=""9"" y=""9"" width=""13"" height=""13"" rx=""2"" ry=""2""></rect>"
				+ "<path class=""si-ico-front"" d=""M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1""></path>"
			+ "</svg>"
		+ "</a>";
	КонецЕсли;

	ЗаголовокСообщения = "Ассистент · " + Время;
	ЗаголовокHTML = "<span class=""si-role"" data-si-role=""1"">"
		+ РаскраситьТекстГрадиентом(ЗаголовокСообщения, ТемнаяТема) + "</span>";

	МеткаПузыря = "";
	Если НомерДляСсылки > 0 Тогда
		МеткаПузыря = "data-si-bubble=""" + Формат(НомерДляСсылки, "ЧДЦ=0; ЧГ=0") + """ ";
	КонецЕсли;

	Возврат
	"<div " + МеткаПузыря + "class=""si-msg si-msg-bot"">"
		+ "<div class=""si-card si-card-bot"">"
			+ "<div class=""si-head"">"
				+ ЗаголовокHTML
				+ СсылкаКопирования
			+ "</div>"
			+ "<div class=""si-body"">" + Контент + "</div>"
			+ БлокВопросаДляВывода
			+ КнопкаВТаблицуHTML(НомерСообщенияДляТаблицы, ТемнаяТема)
		+ "</div>"
	+ "</div>";
КонецФункции

// Раскрашивает текст градиентом: каждый символ окрашен сплошным цветом,
// интерполированным между стопами палитры темы. Светлая тема даёт прежнюю
// тройку #3b82f6 → #8b5cf6 → #a855f7, тёмная - осветлённые стопы (иначе первый
// символ заголовка на тёмной карточке читается хуже остальных).
// Работает в любом движке HTML, включая Trident (тонкий клиент).
// Стопы приходят строкой "RRGGBB,RRGGBB,..." из палитры
// (ПолучитьПалитруТемы.СтопыГрадиентаЗаголовка) и раскладываются по долям
// равномерно - как в прежней жёстко заданной тройке.
//
// Параметры:
//  Текст - Строка - текст заголовка («Ассистент · время»);
//  ТемнаяТема - Булево - Истина: стопы тёмной палитры, Ложь - светлой.
//
// Возвращаемое значение:
//  Строка - текст, в котором каждый непробельный символ обёрнут
//  в <span style="color:#RRGGBB">.
//
Функция РаскраситьТекстГрадиентом(Знач Текст, Знач ТемнаяТема = Ложь) Экспорт

	СтопыЦветов = СтрРазделить(ПолучитьПалитруТемы(ТемнаяТема).СтопыГрадиентаЗаголовка, ",", Ложь);
	ВсегоСтопов = СтопыЦветов.Количество();
	Если ВсегоСтопов < 2 Тогда
		Возврат Текст;
	КонецЕсли;

	Градиент = Новый Массив;
	Для ИндСтопа = 1 По ВсегоСтопов Цикл
		ЦветСтопа = СтопыЦветов[ИндСтопа - 1];
		Стоп = Новый Структура;
		Стоп.Вставить("Доля", (ИндСтопа - 1) / (ВсегоСтопов - 1));
		Стоп.Вставить("КК", Сред(ЦветСтопа, 1, 2));
		Стоп.Вставить("З",  Сред(ЦветСтопа, 3, 2));
		Стоп.Вставить("С",  Сред(ЦветСтопа, 5, 2));
		Градиент.Добавить(Стоп);
	КонецЦикла;

	Результат = "";
	ДлинаТекста = СтрДлина(Текст);
	Если ДлинаТекста <= 0 Тогда
		Возврат Результат;
	КонецЕсли;

	Для Инд = 1 По ДлинаТекста Цикл
		Символ = Сред(Текст, Инд, 1);
		Если Символ = " " Тогда
			Результат = Результат + " ";
			Продолжить;
		КонецЕсли;

		Доля = (Инд - 1) / (ДлинаТекста - 1);

		Сегмент = 0;
		Для К = 1 По Градиент.Количество() - 1 Цикл
			Если Доля <= Градиент[К].Доля Тогда
				Сегмент = К - 1;
				Прервать;
			КонецЕсли;
			Сегмент = К - 1;
		КонецЦикла;

		СтопА = Градиент[Сегмент];
		СтопБ = Градиент[Сегмент + 1];
		ЛокальнаяДоля = 0;
		Если СтопБ.Доля <> СтопА.Доля Тогда
			ЛокальнаяДоля = (Доля - СтопА.Доля) / (СтопБ.Доля - СтопА.Доля);
		КонецЕсли;

		КК = Цел(ЧислоИзHex(СтопА.КК) + (ЧислоИзHex(СтопБ.КК) - ЧислоИзHex(СтопА.КК)) * ЛокальнаяДоля);
		З  = Цел(ЧислоИзHex(СтопА.З)  + (ЧислоИзHex(СтопБ.З)  - ЧислоИзHex(СтопА.З))  * ЛокальнаяДоля);
		С  = Цел(ЧислоИзHex(СтопА.С)  + (ЧислоИзHex(СтопБ.С)  - ЧислоИзHex(СтопА.С))  * ЛокальнаяДоля);

		ЦифрыHex = "0123456789abcdef";
		Цвет = "#" + Сред(ЦифрыHex, Цел(КК / 16) + 1, 1) + Сред(ЦифрыHex, КК - Цел(КК / 16) * 16 + 1, 1)
			+ Сред(ЦифрыHex, Цел(З / 16) + 1, 1) + Сред(ЦифрыHex, З - Цел(З / 16) * 16 + 1, 1)
			+ Сред(ЦифрыHex, Цел(С / 16) + 1, 1) + Сред(ЦифрыHex, С - Цел(С / 16) * 16 + 1, 1);

		Результат = Результат + "<span style=""color:" + Цвет + """>" + Символ + "</span>";
	КонецЦикла;

	Возврат Результат;
КонецФункции

// Возвращает число 0..255 из двузначной hex-строки (например, "3b" → 59).
Функция ЧислоИзHex(Знач Шестнадцатеричное) Экспорт
	Цифры = "0123456789ABCDEF";
	Результат = 0;
	Для Поз = 1 По 2 Цикл
		Символ = ВРег(Сред(Шестнадцатеричное, Поз, 1));
		Результат = Результат * 16 + (СтрНайти(Цифры, Символ) - 1);
	КонецЦикла;
	Возврат Результат;
КонецФункции

// Пузырь ошибки: карточка ошибки (класс si-card-err) с заголовком
// «Ошибка · время». Цвета - в палитре темы.
//
// Параметры:
//  Время - Строка - подпись времени в заголовке («Ошибка · время»);
//  Контент - Строка - готовый HTML текста ошибки.
//
// Возвращаемое значение:
//  Строка - HTML пузыря ошибки.
//
Функция ПолучитьBubbleErrorHTML(Время, Контент) Экспорт
	Возврат
	"<div class=""si-msg si-msg-bot"">"
		+ "<div class=""si-card si-card-err"">"
			+ "<div class=""si-meta"">Ошибка · " + Время + "</div>"
			+ "<div class=""si-body-sm"">" + Контент + "</div>"
		+ "</div>"
	+ "</div>";
КонецФункции

// Индикатор живого режима агента: стеклянный пузырь в стиле пузыря ассистента.
// Один пузырь на весь заход, служит единственным блоком активности:
//  - заголовок «Ассистент · время» (градиентный, как у пузыря ответа);
//  - строка «Обдумываю…» с пульсирующими точками - всегда;
//  - строка «Инструменты: …» - ПОД ней, зарезервирована пустой (высота пузыря
//    не меняется), заполняется перечнем вызовов и перерисовывается на месте
//    (см. ОбновитьЖивойИндикатор формы чата); у упавшего вызова имя красное
//    с пометкой ⚠.
// Пузырь остаётся последним блоком документа (хвостом, перед которым
// дописываются сообщения), поэтому ответ модели всегда оказывается над ним,
// а на финализации пузырь снимается вместе с siPrinting.
// Иконка и текст - в разных узлах (см. ИконкаЧатАгентаHTML); CSS точек - в
// голове документа (ПолучитьЗаголовокHTML).
//
// Параметры:
//  ИменаИнструментов - Массив из Структура - вызовы инструментов текущего
//   захода в порядке появления; элемент содержит ключи Имя (Строка),
//   Действие (Строка - человекочитаемый статус шага; пусто - показывается имя)
//   и Успех (Булево); Неопределено или пустой массив - строка инструментов пустая.
//  Рассуждения - Строка - рассуждения модели последней итерации (сырой текст;
//   форма затирает их каждой новой итерацией); показываются развернутым блоком
//   «Рассуждения модели» между строкой
//   «Обдумываю…» и строкой инструментов. Как и вызовы инструментов, живут
//   только в живом индикаторе: на финализации хода индикатор снимается
//   вместе с рассуждениями.
//  ПромежуточныйТекст - Строка - последняя промежуточная реплика модели
//   (контент assistant-сообщения с вызовом инструментов, «Сейчас уточню
//   структуру…»); форма затирает её следующей репликой. Показывается строкой
//   над блоком рассуждений, на финализации снимается вместе с индикатором;
//  ТемнаяТема - Булево - Истина: стопы градиента заголовка берутся из тёмной
//   палитры (цвета карточки приходят из css темы и от параметра не зависят).
//
// Возвращаемое значение:
//  Строка - HTML-блок пузыря (внутреннее содержимое узла <div id="siPrinting">).
//
// ВНИМАНИЕ: функция внутренняя для чата (вызывается из ФормаЧата);
// 04.10.2026 сигнатура менялась без сохранения совместимости: параметр
// Тихо (Булево) удалён, вторым параметром стал Рассуждения (Строка).
Функция ПолучитьИндикаторПечатиHTML(Знач ИменаИнструментов = Неопределено, Знач Рассуждения = "", Знач ПромежуточныйТекст = "", Знач ТемнаяТема) Экспорт

	СтрокаИнструментовHTML = "&nbsp;";

	Если ИменаИнструментов <> Неопределено И ИменаИнструментов.Количество() > 0 Тогда
		ЧастиИмен = Новый Массив;
		Для Каждого Вызов Из ИменаИнструментов Цикл
			ИмяВызова = "";
			УспехВызова = Истина;
			Попытка
				ИмяВызова = Вызов.Имя;
				УспехВызова = Вызов.Успех;
				ДействиеВызова = "";
				Если Вызов.Свойство("Действие") Тогда
					ДействиеВызова = СокрЛП(Строка(Вызов.Действие));
				КонецЕсли;
			Исключение
				Продолжить;
			КонецПопытки;
			Если ПустаяСтрока(ИмяВызова) Тогда
				Продолжить;
			КонецЕсли;
			ТекстВызова = ?(ПустаяСтрока(ДействиеВызова), ИмяВызова, ДействиеВызова);
			ИмяЭкран = СИ_МаркдаунHTML.ЭкранироватьHTML(ТекстВызова);
			Если УспехВызова = Ложь Тогда
				ИмяЭкран = "<span class=""si-fail"">⚠ " + ИмяЭкран + "</span>";
			КонецЕсли;
			ЧастиИмен.Добавить(ИмяЭкран);
		КонецЦикла;
		Если ЧастиИмен.Количество() > 0 Тогда
			ТекстЧасть = СтрСоединить(ЧастиИмен, ", ");
			Если СтрДлина(ТекстЧасть) > 300 Тогда
				ТекстЧасть = Лев(ТекстЧасть, 300) + "…";
			КонецЕсли;
			СтрокаИнструментовHTML = ТекстЧасть;
		КонецЕсли;
	КонецЕсли;

	БлокРассужденийHTML = "";
	Если НЕ ПустаяСтрока(Рассуждения) Тогда
		ТекстРассуждений = СИ_МаркдаунHTML.ЭкранироватьHTML(Рассуждения);
		ТекстРассуждений = СтрЗаменить(ТекстРассуждений, Символы.ПС, "<br/>");
		ТекстРассуждений = СИ_ЭмодзиHTMLКлиентСервер.ЗаменитьЭмодзиВТексте(ТекстРассуждений);
		Если СтрДлина(ТекстРассуждений) > 600 Тогда
			ТекстРассуждений = "…" + ОбрезатьHTMLХвост(ТекстРассуждений, 600);
		КонецЕсли;
		БлокРассужденийHTML =
		"<details open class=""si-reason"">"
			+ "<summary>Рассуждения модели</summary>"
			+ "<div style=""margin-top:6px;white-space:normal;word-wrap:break-word;font-family:'Roboto','Segoe UI',Arial,sans-serif;"">" + ТекстРассуждений + "</div>"
		+ "</details>";
	КонецЕсли;

	БлокПромежуточныйHTML = "";
	Если НЕ ПустаяСтрока(ПромежуточныйТекст) Тогда
		ТекстПромежуточный = СИ_МаркдаунHTML.ЭкранироватьHTML(ПромежуточныйТекст);
		ТекстПромежуточный = СтрЗаменить(ТекстПромежуточный, Символы.ПС, "<br/>");
		ТекстПромежуточный = СИ_ЭмодзиHTMLКлиентСервер.ЗаменитьЭмодзиВТексте(ТекстПромежуточный);
		Если СтрДлина(ТекстПромежуточный) > 600 Тогда
			ТекстПромежуточный = "…" + ОбрезатьHTMLХвост(ТекстПромежуточный, 600);
		КонецЕсли;
		БлокПромежуточныйHTML =
		"<div class=""si-body-sm"" style=""margin-bottom:6px;"">"
			+ ТекстПромежуточный
		+ "</div>";
	КонецЕсли;

	ЗаголовокСообщения = "Ассистент · " + Формат(ТекущаяДатаСеанса(), "ДЛФ=DT");
	ЗаголовокHTML = "<span class=""si-role"" data-si-role=""1"">"
		+ РаскраситьТекстГрадиентом(ЗаголовокСообщения, ТемнаяТема) + "</span>";

	Возврат
	"<div class=""si-msg si-msg-bot"">"
		+ "<div class=""si-card si-card-bot si-card-live"">"
			+ "<div class=""si-head"">"
				+ ЗаголовокHTML
			+ "</div>"
			+ "<div>" + ИконкаЧатАгентаHTML()
			+ "&nbsp;<span>Обдумываю</span>"
			+ "<span class=""si-dot si-dot1 siDot1""></span>"
			+ "<span class=""si-dot si-dot2 siDot2""></span>"
			+ "<span class=""si-dot si-dot3 siDot3""></span>"
			+ "</div>"
			+ БлокПромежуточныйHTML
			+ БлокРассужденийHTML
			+ "<div class=""si-tools"">" + СтрокаИнструментовHTML + "</div>"
		+ "</div>"
	+ "</div>";
КонецФункции

// Иконка агента для живого индикатора: общая картинка СИ_РазделЧатАгента
// (БиблиотекаКартинок.СИ_РазделЧатАгента), встроенная в HTML как data-URI
// (base64). Запросов к сети и БД нет - двоичные данные берутся из метаданных
// конфигурации, уже загруженных в память сеанса; Base64 небольшого PNG (2-9 КБ)
// считается на лету, стоимость несопоставима с рендером HTML. Если картинка
// недоступна, возвращается "" - пузырь останется только с текстом и точками.
//
// Возвращаемое значение:
//  Строка - HTML <img> с data-URI либо "".
Функция ИконкаЧатАгентаHTML() Экспорт

	Результат = "";
	Попытка
		ДвоичныеДанные = БиблиотекаКартинок.СИ_РазделЧатАгента.ПолучитьДвоичныеДанные();
		Если ДвоичныеДанные <> Неопределено Тогда
			Результат = "<img src=""data:image/png;base64," + Base64Строка(ДвоичныеДанные) + """"
				+ " width=""16"" height=""16"""
				+ " style=""vertical-align:middle;display:inline-block;"" />";
		КонецЕсли;
	Исключение
		Результат = "";
	КонецПопытки;

	Возврат Результат;

КонецФункции

// Преобразует пользовательские маркеры вложений [Вложение: имя] + file:<UUID>
// в кликабельные ссылки «Скачать файл» (для изображений - с миниатюрой-превью,
// получаемой через СИ_ФайлыДиалога.HTMLПревьюФайла).
// Входной текст - user-сообщение ПОСЛЕ ЭкранироватьHTML и замены переводов строк.
//
// Параметры:
//  Текст - Строка - HTML user-сообщения после экранирования.
//  КэшПревью - Соответствие из Структура, Неопределено - кэш готовых превью формы чата
//   (см. СИ_ФайлыДиалога.ПревьюИзКэша); Неопределено - без кэша.
//
// Возвращаемое значение:
//  Строка - HTML сообщения, в котором маркеры вложений заменены чипами-ссылками
//  (у картинок перед чипом выводится миниатюра).
//
Функция ПреобразоватьВложенияПользователяВHTML(Знач Текст, КэшПревью = Неопределено) Экспорт

	Если ПустаяСтрока(Текст) Тогда
		Возврат "";
	КонецЕсли;

	Результат = "";
	Остаток = Текст;

	Пока Истина Цикл
		Поз = СтрНайти(Остаток, "file:");
		Если Поз = 0 Тогда
			Результат = Результат + Остаток;
			Прервать;
		КонецЕсли;

		Конец = Поз + 5;
		Пока Конец <= СтрДлина(Остаток) Цикл
			Символ = Сред(Остаток, Конец, 1);
			Если Символ = " " ИЛИ Символ = Символы.ПС ИЛИ Символ = "<" ИЛИ Символ = ">" Тогда
				Прервать;
			КонецЕсли;
			Конец = Конец + 1;
		КонецЦикла;
		УИДФайла = Сред(Остаток, Поз + 5, Конец - (Поз + 5));
		Если СтрНачинаетсяС(УИДФайла, "//") Тогда
			УИДФайла = Сред(УИДФайла, 3);
		КонецЕсли;

		Если СтрДлина(УИДФайла) < 8 Тогда
			Результат = Результат + Лев(Остаток, Поз + 4);
			Остаток = Сред(Остаток, Поз + 5);
			Продолжить;
		КонецЕсли;

		Префикс = Лев(Остаток, Поз - 1);
		ПозЗакрывающей = СтрНайти(Префикс, "]", НаправлениеПоиска.СКонца);

		Если ПозЗакрывающей = 0 Тогда
			Результат = Результат + Лев(Остаток, Поз + 4);
			Остаток = Сред(Остаток, Поз + 5);
			Продолжить;
		КонецЕсли;

		ПозОткрывающей = СтрНайти(Лев(Префикс, ПозЗакрывающей - 1), "[", НаправлениеПоиска.СКонца);

		Если ПозОткрывающей = 0 Тогда
			Результат = Результат + Лев(Остаток, Поз + 4);
			Остаток = Сред(Остаток, Поз + 5);
			Продолжить;
		КонецЕсли;

		ТекстВложения = Сред(Префикс, ПозОткрывающей + 1, ПозЗакрывающей - ПозОткрывающей - 1);

		Замена = "";
		ПревьюHTML = СИ_ФайлыДиалога.HTMLПревьюФайла(УИДФайла, КэшПревью);
		Если НЕ ПустаяСтрока(ПревьюHTML) Тогда
			Замена = Замена + ПревьюHTML + "<br/>";
		КонецЕсли;

		Замена = Замена
			+ "<a href=""file:" + СИ_МаркдаунHTML.ЭкранироватьАтрибут(УИДФайла) + """"
			+ " title=""Скачать файл"""
			+ " class=""si-chip"">"
			+ ТекстВложения + "</a>";

		Результат = Результат + Лев(Префикс, ПозОткрывающей - 1) + Замена;
		Остаток = Сред(Остаток, Конец);
	КонецЦикла;

	Возврат Результат;

КонецФункции
#КонецОбласти

#Область СлужебныеПроцедурыИФункции

// Внешние адреса в ссылках SVG-разметки (href/xlink:href): проверка для
// БезопасныйSVG. Внутренние ссылки на элементы самой схемы ("#id", на них
// держатся градиенты и фильтры) внешними не считаются, а любой другой адрес
// считается внешним и разметку отклоняет.
//
// "href" ищется именно как АТРИБУТ: имя должно начинаться с границы имени
// (пробел, "<" либо ":" у xlink:href) и продолжаться знаком "=" (возможно,
// через пробелы). Иначе слово href в тексте схемы или в середине чужого имени
// давало бы ложное срабатывание, а поиск "=" по всей строке - ложное
// срабатывание на следующем атрибуте тега.
//
// Параметры:
//  ТекстНРег - Строка - разметка в нижнем регистре.
//
// Возвращаемое значение:
//  Булево - Истина, если найдена ссылка на внешний адрес.
Функция ЕстьВнешняяСсылкаВSVG(Знач ТекстНРег)

	ДлинаТекста = СтрДлина(ТекстНРег);
	ПозицияПоиска = 1;
	Пока Истина Цикл
		Позиция = СтрНайти(ТекстНРег, "href", НаправлениеПоиска.СНачала, ПозицияПоиска);
		Если Позиция = 0 Тогда
			Прервать;
		КонецЕсли;
		ПозицияПоиска = Позиция + 4;

		Если Позиция > 1 Тогда
			СимволПеред = Сред(ТекстНРег, Позиция - 1, 1);
			Если НЕ (СимволПеред = " " ИЛИ СимволПеред = Символы.Таб ИЛИ СимволПеред = Символы.ПС
				ИЛИ СимволПеред = Символы.ВК ИЛИ СимволПеред = "<" ИЛИ СимволПеред = ":") Тогда
				Продолжить;
			КонецЕсли;
		КонецЕсли;

		ПозицияПроверки = Позиция + 4;
		СимволПослеИмени = "";
		Пока ПозицияПроверки <= ДлинаТекста Цикл
			СимволПослеИмени = Сред(ТекстНРег, ПозицияПроверки, 1);
			Если СимволПослеИмени <> " " И СимволПослеИмени <> Символы.Таб Тогда
				Прервать;
			КонецЕсли;
			ПозицияПроверки = ПозицияПроверки + 1;
		КонецЦикла;
		Если СимволПослеИмени <> "=" Тогда
			Продолжить;
		КонецЕсли;

		Значение = ЗначениеАтрибутаSVG(Сред(ТекстНРег, ПозицияПроверки + 1));
		Если НЕ ПустаяСтрока(Значение) И НЕ СтрНачинаетсяС(Значение, "#") Тогда
			Возврат Истина;
		КонецЕсли;
	КонецЦикла;

	Возврат Ложь;

КонецФункции

// Значение атрибута SVG, начинающегося с позиции после «=»: в кавычках или без
// них (до пробела или «>»).
//
// Параметры:
//  Хвост - Строка - часть разметки после знака «=».
//
// Возвращаемое значение:
//  Строка - значение атрибута.
Функция ЗначениеАтрибутаSVG(Знач Хвост)

	Хвост = СокрЛ(Хвост);
	ПервыйСимвол = Лев(Хвост, 1);
	Если ПервыйСимвол = """" ИЛИ ПервыйСимвол = "'" Тогда
		Остаток = Сред(Хвост, 2);
		ПозицияКавычки = СтрНайти(Остаток, ПервыйСимвол);
		Если ПозицияКавычки > 0 Тогда
			Возврат Лев(Остаток, ПозицияКавычки - 1);
		КонецЕсли;
		Возврат Остаток;
	КонецЕсли;

	Для Позиция = 1 По СтрДлина(Хвост) Цикл
		Символ = Сред(Хвост, Позиция, 1);
		Если Символ = " " ИЛИ Символ = ">" ИЛИ Символ = Символы.ПС ИЛИ Символ = Символы.Таб Тогда
			Возврат Лев(Хвост, Позиция - 1);
		КонецЕсли;
	КонецЦикла;

	Возврат Хвост;

КонецФункции

// Inline-обработчики событий (onclick=, onload= и подобные) в разметке:
// проверка для БезопасныйSVG. Ищется шаблон « on» + имя из латинских букв и
// цифр + «=», поэтому список конкретных событий перечислять не нужно.
//
// Параметры:
//  ТекстНРег - Строка - разметка в нижнем регистре.
//
// Возвращаемое значение:
//  Булево - Истина, если найден inline-обработчик события.
Функция ЕстьInlineОбработчикСобытия(Знач ТекстНРег)

	ДлинаТекста = СтрДлина(ТекстНРег);
	ПозицияПоиска = 1;
	Пока ПозицияПоиска <= ДлинаТекста Цикл
		Позиция = СтрНайти(ТекстНРег, " on", НаправлениеПоиска.СНачала, ПозицияПоиска);
		Если Позиция = 0 Тогда
			Прервать;
		КонецЕсли;
		ПозицияПоиска = Позиция + 3;

		ИмяОбработчика = "";
		ЭтоОбработчик = Ложь;
		Для Смещение = Позиция + 3 По Мин(ДлинаТекста, Позиция + 20) Цикл
			Символ = Сред(ТекстНРег, Смещение, 1);
			Если Символ = "=" Тогда
				ЭтоОбработчик = Истина;
				Прервать;
			ИначеЕсли Символ = " " ИЛИ Символ = ">" ИЛИ Символ = "/" ИЛИ Символ = Символы.ПС Тогда
				Прервать;
			Иначе
				ИмяОбработчика = ИмяОбработчика + Символ;
			КонецЕсли;
		КонецЦикла;

		Если ЭтоОбработчик И (ПустаяСтрока(ИмяОбработчика) ИЛИ ЭтоЛатинскиеБуквыИЦифры(ИмяОбработчика)) Тогда
			Возврат Истина;
		КонецЕсли;
	КонецЦикла;

	Возврат Ложь;

КонецФункции

// Состоит ли строка только из латинских букв и цифр (проверка имени
// inline-обработчика; вход уже в нижнем регистре).
//
// Параметры:
//  Строка - Строка - проверяемое имя.
//
// Возвращаемое значение:
//  Булево - Истина, если других символов в строке нет.
Функция ЭтоЛатинскиеБуквыИЦифры(Знач Строка)

	КодA = КодСимвола("a");
	КодZ = КодСимвола("z");
	КодНоль = КодСимвола("0");
	КодДевять = КодСимвола("9");

	Для Позиция = 1 По СтрДлина(Строка) Цикл
		Код = КодСимвола(Сред(Строка, Позиция, 1));
		Если НЕ ((Код >= КодA И Код <= КодZ) ИЛИ (Код >= КодНоль И Код <= КодДевять)) Тогда
			Возврат Ложь;
		КонецЕсли;
	КонецЦикла;

	Возврат Истина;

КонецФункции

// Убирает HTML-теги из строки: «<span style="display:none">[Вопрос: ...]</span>»
// превращается в «[Вопрос: ...]». Применяется при разборе маркерного блока вопроса:
// модель может обернуть служебные строки в HTML, и теги не должны ни ломать
// распознавание маркеров, ни попадать в текст ответа пользователю.
//
// Началом тега считается только «<», за которым идёт буква (имя тега), «/»
// (закрывающий тег) или «!» (комментарий): сравнения вида «5 < 10 шт.» тегом не
// считаются. Если закрывающего «>» в строке нет вовсе, строка возвращается как
// есть - обычный текст не теряется.
//
// Параметры:
//  Строка - Строка - исходная строка.
//
// Возвращаемое значение:
//  Строка - строка без фрагментов вида <...>.
Функция УбратьHTMLТегиИзСтроки(Знач Строка)

	Если СтрНайти(Строка, ">") = 0 Тогда
		Возврат Строка;
	КонецЕсли;

	Результат = "";
	ВнутриТега = Ложь;
	Для Индекс = 1 По СтрДлина(Строка) Цикл
		СимволСтроки = Сред(Строка, Индекс, 1);
		Если ВнутриТега Тогда
			Если СимволСтроки = ">" Тогда
				ВнутриТега = Ложь;
			КонецЕсли;
			Продолжить;
		КонецЕсли;
		Если СимволСтроки = "<" И ЭтоНачалоТегаHTML(Строка, Индекс) Тогда
			ВнутриТега = Истина;
			Продолжить;
		КонецЕсли;
		Результат = Результат + СимволСтроки;
	КонецЦикла;
	Возврат Результат;

КонецФункции

// Признак начала HTML-тега в позиции: сразу после «<» идёт буква, «/» или «!».
//
// Параметры:
//  Строка - Строка - проверяемая строка.
//  Позиция - Число - позиция символа «<».
//
// Возвращаемое значение:
//  Булево - Истина, если с этой позиции начинается тег.
Функция ЭтоНачалоТегаHTML(Строка, Позиция)

	СледующийСимвол = Сред(Строка, Позиция + 1, 1);
	Если ПустаяСтрока(СледующийСимвол) Тогда
		Возврат Ложь;
	КонецЕсли;
	Если СледующийСимвол = "/" ИЛИ СледующийСимвол = "!" Тогда
		Возврат Истина;
	КонецЕсли;
	КодСимволаСтроки = КодСимвола(СледующийСимвол);
	Возврат (КодСимволаСтроки >= 65 И КодСимволаСтроки <= 90)
		ИЛИ (КодСимволаСтроки >= 97 И КодСимволаСтроки <= 122)
		ИЛИ (КодСимволаСтроки >= 1040 И КодСимволаСтроки <= 1103);

КонецФункции

// Начало блока карточки запроса разрешения в документе чата. Единственное место,
// где эта разметка задана: её используют генератор карточки
// (ПолучитьБлокРазрешенияHTML) и замена блока в строке документа
// (ЗаменитьБлокРазрешенияHTML).
//
// Возвращаемое значение:
//  Строка - открывающий тег карточки с признаком data-si-perm.
Функция МаркерНачалаБлокаРазрешения()

	Возврат "<div data-si-perm=""1""";

КонецФункции

// Конец блока карточки запроса разрешения в документе чата: HTML-комментарий
// сразу после закрывающего div. По нему замена находит границу карточки и не
// задевает блоки, оказавшиеся после неё.
//
// Возвращаемое значение:
//  Строка - маркер конца карточки.
Функция МаркерКонцаБлокаРазрешения()

	Возврат "<!--/si-perm-->";

КонецФункции

// Карточка «Все вызовы подтверждены» с кнопкой «Продолжить» (perm:resume:).
// Показывается, когда решения приняты по всем вызовам, но возобновление не
// запущено (сбой запуска или переоткрытие формы).
//
// Возвращаемое значение:
//  Строка - HTML карточки продолжения.
Функция ПолучитьКарточкуПродолженияHTML()

	Возврат
	МаркерНачалаБлокаРазрешения() + " class=""si-panel"">"
		+ "<div class=""si-panel-title"">Все вызовы подтверждены</div>"
		+ "<div class=""si-perm-hint"">Агент готов продолжить работу.</div>"
		+ "<a href=""perm:resume:"" title=""Запустить продолжение захода"""
		+ " class=""chatbtnopt si-btn-perm"">Продолжить</a>"
	+ "</div>" + МаркерКонцаБлокаРазрешения();

КонецФункции

// Палитра оформления чата: все цвета обеих тем в одном месте.
//
// Значения подставляются в CSS функцией ПолучитьСтилиТемыCSS; состав ключей
// задаётся здесь и обязателен для ОБЕИХ тем - иначе сборка CSS упадёт на
// обращении к отсутствующему ключу.
//
// Состав подобран по поверхностям чата: карточки сообщений, живой индикатор,
// карточки вопроса и разрешения, сводка сжатия, разметка markdown, превью
// вложений, кнопки-ссылки.
//
// Параметры:
//  ТемнаяТема - Булево - Истина: тёмная палитра; Ложь - светлая.
//
// Возвращаемое значение:
//  Структура - цвета и тени палитры (см. ПолучитьСтилиТемыCSS).
//
Функция ПолучитьПалитруТемы(Знач ТемнаяТема = Ложь)

	Палитра = Новый Структура;

	Если ТемнаяТема Тогда

		Палитра.Вставить("ФонСтраницы", "#14161c");
		Палитра.Вставить("ЦветТекста", "#e5e7eb");

		Палитра.Вставить("ТекстКарточки", "#e5e7eb");
		Палитра.Вставить("ФонКарточки", "#1e2129");
		Палитра.Вставить("РамкаКарточки", "#2f3440");
		Палитра.Вставить("ТеньКарточки", "0 2px 10px rgba(0,0,0,0.45)");
		Палитра.Вставить("АкцентРоли", "#a78bfa");

		Палитра.Вставить("ТекстПользователя", "#f8fafc");
		Палитра.Вставить("ФонПользователя", "#2f4a7d");
		Палитра.Вставить("РамкаПользователя", "rgba(255,255,255,0.22)");
		Палитра.Вставить("ТеньПользователя", "0 3px 10px rgba(0,0,0,0.4)");
		Палитра.Вставить("ЦветЗаголовкаПользователя", "rgba(255,255,255,0.85)");

		Палитра.Вставить("ТекстОшибки", "#fca5a5");
		Палитра.Вставить("ФонОшибки", "#3b1d1d");
		Палитра.Вставить("РамкаОшибки", "#7f1d1d");
		Палитра.Вставить("ТеньОшибки", "0 2px 8px rgba(0,0,0,0.4)");

		Палитра.Вставить("ФонРассуждений", "#181b21");
		Палитра.Вставить("РамкаРассуждений", "#2b3040");
		Палитра.Вставить("ЦветРассуждений", "#b6bdca");
		Палитра.Вставить("ЦветЗаголовкаРассуждений", "#9aa3b2");
		Палитра.Вставить("ЦветИнструментов", "#94a3b8");
		Палитра.Вставить("ЦветОшибкиВызова", "#fca5a5");

		Палитра.Вставить("ЦветТочки1", "#60a5fa");
		Палитра.Вставить("ЦветТочки2", "#c084fc");
		Палитра.Вставить("СвечениеТочки", "0 0 6px rgba(167,139,250,0.7)");

		Палитра.Вставить("ФонПанели", "#16301f");
		Палитра.Вставить("РамкаПанели", "#2f6b3f");
		Палитра.Вставить("ЦветЗаголовкаПанели", "#86efac");
		Палитра.Вставить("ЦветВопроса", "#e5e7eb");
		Палитра.Вставить("ЦветВызова", "#d7dbe3");
		Палитра.Вставить("ЦветАргументов", "#9aa3b2");

		Палитра.Вставить("ФонСводки", "#3a3315");
		Палитра.Вставить("РамкаСводки", "#6b5a17");
		Палитра.Вставить("ТекстСводки", "#fde68a");
		Палитра.Вставить("ТеньСводки", "0 2px 8px rgba(0,0,0,0.35)");

		Палитра.Вставить("ФонКода", "#12141a");
		Палитра.Вставить("РамкаКода", "#2b3040");
		Палитра.Вставить("ФонИнлайнКода", "#2a2f3a");
		Палитра.Вставить("ЦветРазделителя", "#2b3040");
		Палитра.Вставить("ЦветЗаголовкаMarkdown", "#93c5fd");
		Палитра.Вставить("ЦветРамкиЦитаты", "#a78bfa");
		Палитра.Вставить("ЦветЦитаты", "#c7cbd6");
		Палитра.Вставить("ФонЦитаты", "#241f33");

		Палитра.Вставить("РамкаТаблицы", "#333a48");
		Палитра.Вставить("ФонШапкиТаблицы", "#242938");
		Палитра.Вставить("ФонСтрокиТаблицы", "#1e2129");
		Палитра.Вставить("ФонПолосыТаблицы", "#232733");
		Палитра.Вставить("ЦветСсылки", "#7ab8ff");

		Палитра.Вставить("РамкаКартинки", "#2b3040");
		Палитра.Вставить("ФонКартинки", "#101216");
		Палитра.Вставить("ТеньКартинки", "0 1px 4px rgba(0,0,0,0.5)");
		Палитра.Вставить("ТеньМиниатюры", "0 1px 4px rgba(0,0,0,0.6)");
		Палитра.Вставить("ФонЧипаВложения", "rgba(255,255,255,0.22)");
		Палитра.Вставить("РамкаЧипаВложения", "rgba(255,255,255,0.5)");
		Палитра.Вставить("ТекстЧипаВложения", "#ffffff");

		Палитра.Вставить("ФонКомпозера", "#1e2129");
		Палитра.Вставить("РамкаКомпозера", "#2f3440");
		Палитра.Вставить("ТекстКомпозера", "#e5e7eb");
		Палитра.Вставить("ЦветПодсказкиКомпозера", "#6b7280");
		Палитра.Вставить("ФонКнопкиКомпозера", "#2a2f3a");
		Палитра.Вставить("ФонКнопкиКомпозераНаведение", "#363d4d");
		Палитра.Вставить("ЦветКнопкиКомпозера", "#93c5fd");
		Палитра.Вставить("ФонЧипаКомпозера", "#2a2f3a");
		Палитра.Вставить("РамкаЧипаКомпозера", "#3a4252");
		Палитра.Вставить("ТекстЧипаКомпозера", "#e5e7eb");
		Палитра.Вставить("ЦветКрестикаЧипа", "#fca5a5");

		Палитра.Вставить("ЦветИконкиКопииЗадней", "#c084fc");
		Палитра.Вставить("ЦветИконкиКопииПередней", "#60a5fa");

		Палитра.Вставить("ФонКнопки", "#ff6f61");
		Палитра.Вставить("ТекстКнопки", "#ffffff");
		Палитра.Вставить("ТеньКнопки", "0 4px 10px rgba(255,111,97,0.4)");
		Палитра.Вставить("ФонКнопкиНаведение", "#ff5b4c");
		Палитра.Вставить("ФонКнопкиНажатие", "#ef4636");
		Палитра.Вставить("ФонКнопкиВарианта", "#1f3d26");
		Палитра.Вставить("ТекстКнопкиВарианта", "#a7f3c9");
		Палитра.Вставить("ФонВариантаНаведение", "#27512f");
		Палитра.Вставить("ФонПодсказки1", "#1e3a5f");
		Палитра.Вставить("ФонПодсказки2", "#332a63");
		Палитра.Вставить("ФонПодсказкиНаведение", "#2a4d77");
		Палитра.Вставить("ФонПодсказкиНажатие", "#24466e");
		Палитра.Вставить("ЦветТекстаПодсказки", "#93c5fd");
		Палитра.Вставить("ФонВариантаНажатие", "#2f6139");

		Палитра.Вставить("ЦветЗаголовкаСтарта", "#93c5fd");
		Палитра.Вставить("ЦветТекстаСтарта", "#b6bdca");

		Палитра.Вставить("ФонПлитки", "#1e2129");
		Палитра.Вставить("РамкаПлитки", "#2f3440");
		Палитра.Вставить("ЦветЗаголовкаПлитки", "#93c5fd");
		Палитра.Вставить("ЦветТекстаПлитки", "#9aa3b2");

		Палитра.Вставить("ФонДиаграммы", "#181b21");
		Палитра.Вставить("РамкаДиаграммы", "#2b3040");
		Палитра.Вставить("ЦветДиаграммы1", "#60a5fa");
		Палитра.Вставить("ЦветДиаграммы2", "#a78bfa");
		Палитра.Вставить("ЦветДиаграммы3", "#34d399");
		Палитра.Вставить("ЦветДиаграммы4", "#fbbf24");
		Палитра.Вставить("ЦветДиаграммы5", "#f87171");
		Палитра.Вставить("ЦветОсиДиаграммы", "#64748b");
		Палитра.Вставить("ЦветСеткиДиаграммы", "#2b3040");
		Палитра.Вставить("ЦветПодписейДиаграммы", "#9aa3b2");
		Палитра.Вставить("ЦветЗаголовкаДиаграммы", "#e5e7eb");

		Палитра.Вставить("СтопыГрадиентаЗаголовка", "60a5fa,a78bfa,c084fc");

	Иначе

		Палитра.Вставить("ФонСтраницы", "#ffffff");
		Палитра.Вставить("ЦветТекста", "#1f2937");

		Палитра.Вставить("ТекстКарточки", "#1f2937");
		Палитра.Вставить("ФонКарточки", "#ffffff");
		Палитра.Вставить("РамкаКарточки", "#d9d7ec");
		Палитра.Вставить("ТеньКарточки", "0 2px 8px rgba(15,23,42,0.08)");
		Палитра.Вставить("АкцентРоли", "#8b5cf6");

		Палитра.Вставить("ТекстПользователя", "#ffffff");
		Палитра.Вставить("ФонПользователя", "#334e7f");
		Палитра.Вставить("РамкаПользователя", "rgba(255,255,255,0.35)");
		Палитра.Вставить("ТеньПользователя", "0 3px 10px rgba(29,78,216,0.28)");
		Палитра.Вставить("ЦветЗаголовкаПользователя", "rgba(255,255,255,0.92)");

		Палитра.Вставить("ТекстОшибки", "#b91c1c");
		Палитра.Вставить("ФонОшибки", "#fef2f2");
		Палитра.Вставить("РамкаОшибки", "#fecaca");
		Палитра.Вставить("ТеньОшибки", "0 2px 8px rgba(220,38,38,0.10)");

		Палитра.Вставить("ФонРассуждений", "#f1f5f9");
		Палитра.Вставить("РамкаРассуждений", "#e2e8f0");
		Палитра.Вставить("ЦветРассуждений", "#475569");
		Палитра.Вставить("ЦветЗаголовкаРассуждений", "#6b7280");
		Палитра.Вставить("ЦветИнструментов", "#64748b");
		Палитра.Вставить("ЦветОшибкиВызова", "#dc2626");

		Палитра.Вставить("ЦветТочки1", "#3b82f6");
		Палитра.Вставить("ЦветТочки2", "#a855f7");
		Палитра.Вставить("СвечениеТочки", "0 0 6px rgba(139,92,246,0.6)");

		Палитра.Вставить("ФонПанели", "#f0fdf4");
		Палитра.Вставить("РамкаПанели", "#bbf7d0");
		Палитра.Вставить("ЦветЗаголовкаПанели", "#166534");
		Палитра.Вставить("ЦветВопроса", "#374151");
		Палитра.Вставить("ЦветВызова", "#374151");
		Палитра.Вставить("ЦветАргументов", "#6b7280");

		Палитра.Вставить("ФонСводки", "#fffbeb");
		Палитра.Вставить("РамкаСводки", "#fde68a");
		Палитра.Вставить("ТекстСводки", "#7a5a10");
		Палитра.Вставить("ТеньСводки", "0 2px 8px rgba(255,193,7,0.12)");

		Палитра.Вставить("ФонКода", "#f8fafc");
		Палитра.Вставить("РамкаКода", "#e2e8f0");
		Палитра.Вставить("ФонИнлайнКода", "#eef2f7");
		Палитра.Вставить("ЦветРазделителя", "#dbe1ea");
		Палитра.Вставить("ЦветЗаголовкаMarkdown", "#1a56db");
		Палитра.Вставить("ЦветРамкиЦитаты", "#8b5cf6");
		Палитра.Вставить("ЦветЦитаты", "#4b5563");
		Палитра.Вставить("ФонЦитаты", "#f6f4ff");

		Палитра.Вставить("РамкаТаблицы", "#d8dee9");
		Палитра.Вставить("ФонШапкиТаблицы", "#eef2ff");
		Палитра.Вставить("ФонСтрокиТаблицы", "#ffffff");
		Палитра.Вставить("ФонПолосыТаблицы", "#f6f8fc");
		Палитра.Вставить("ЦветСсылки", "#007aff");

		Палитра.Вставить("РамкаКартинки", "#e2e8f0");
		Палитра.Вставить("ФонКартинки", "#ffffff");
		Палитра.Вставить("ТеньКартинки", "0 1px 4px rgba(0,0,0,0.15)");
		Палитра.Вставить("ТеньМиниатюры", "0 1px 4px rgba(0,0,0,0.2)");
		Палитра.Вставить("ФонЧипаВложения", "rgba(255,255,255,0.22)");
		Палитра.Вставить("РамкаЧипаВложения", "rgba(255,255,255,0.5)");
		Палитра.Вставить("ТекстЧипаВложения", "#ffffff");

		Палитра.Вставить("ФонКомпозера", "#ffffff");
		Палитра.Вставить("РамкаКомпозера", "#d9d7ec");
		Палитра.Вставить("ТекстКомпозера", "#1f2937");
		Палитра.Вставить("ЦветПодсказкиКомпозера", "#94a3b8");
		Палитра.Вставить("ФонКнопкиКомпозера", "#eef2ff");
		Палитра.Вставить("ФонКнопкиКомпозераНаведение", "#dbe4ff");
		Палитра.Вставить("ЦветКнопкиКомпозера", "#1a56db");
		Палитра.Вставить("ФонЧипаКомпозера", "#eef2f7");
		Палитра.Вставить("РамкаЧипаКомпозера", "#d8dee9");
		Палитра.Вставить("ТекстЧипаКомпозера", "#374151");
		Палитра.Вставить("ЦветКрестикаЧипа", "#b91c1c");

		Палитра.Вставить("ЦветИконкиКопииЗадней", "#a855f7");
		Палитра.Вставить("ЦветИконкиКопииПередней", "#3b82f6");

		Палитра.Вставить("ФонКнопки", "#ff6f61");
		Палитра.Вставить("ТекстКнопки", "#ffffff");
		Палитра.Вставить("ТеньКнопки", "0 4px 10px rgba(255,111,97,0.4)");
		Палитра.Вставить("ФонКнопкиНаведение", "#ff5b4c");
		Палитра.Вставить("ФонКнопкиНажатие", "#ef4636");
		Палитра.Вставить("ФонКнопкиВарианта", "#c8e6c9");
		Палитра.Вставить("ТекстКнопкиВарианта", "#1b5e20");
		Палитра.Вставить("ФонВариантаНаведение", "#b5ddba");
		Палитра.Вставить("ФонПодсказки1", "#d6eaf8");
		Палитра.Вставить("ФонПодсказки2", "");
		Палитра.Вставить("ФонПодсказкиНаведение", "#87ceeb");
		Палитра.Вставить("ФонПодсказкиНажатие", "#6db6d4");
		Палитра.Вставить("ЦветТекстаПодсказки", "#154360");
		Палитра.Вставить("ФонВариантаНажатие", "#a8d4ae");

		Палитра.Вставить("ЦветЗаголовкаСтарта", "#1a56db");
		Палитра.Вставить("ЦветТекстаСтарта", "#4b5563");

		Палитра.Вставить("ФонПлитки", "#f8fafc");
		Палитра.Вставить("РамкаПлитки", "#d9d7ec");
		Палитра.Вставить("ЦветЗаголовкаПлитки", "#1a56db");
		Палитра.Вставить("ЦветТекстаПлитки", "#4b5563");

		Палитра.Вставить("ФонДиаграммы", "#f8fafc");
		Палитра.Вставить("РамкаДиаграммы", "#e2e8f0");
		Палитра.Вставить("ЦветДиаграммы1", "#3b82f6");
		Палитра.Вставить("ЦветДиаграммы2", "#8b5cf6");
		Палитра.Вставить("ЦветДиаграммы3", "#10b981");
		Палитра.Вставить("ЦветДиаграммы4", "#f59e0b");
		Палитра.Вставить("ЦветДиаграммы5", "#ef4444");
		Палитра.Вставить("ЦветОсиДиаграммы", "#94a3b8");
		Палитра.Вставить("ЦветСеткиДиаграммы", "#e5e7eb");
		Палитра.Вставить("ЦветПодписейДиаграммы", "#475569");
		Палитра.Вставить("ЦветЗаголовкаДиаграммы", "#1f2937");

		Палитра.Вставить("СтопыГрадиентаЗаголовка", "3b82f6,8b5cf6,a855f7");

	КонецЕсли;

	Возврат Палитра;

КонецФункции

// Обрезает ПОДГОТОВЛЕННЫЙ HTML (уже экранированный, с готовыми тегами) до
// Лимит символов, не оставляя в хвосте обрезанного тега или незавершённой
// HTML-сущности: неполная конструкция отбрасывается целиком (вплоть до
// начала inline-SVG эмодзи, если рез пришёлся внутрь него). Служебная
// функция (вне области программного интерфейса), используется при ужимании
// рассуждений в живом индикаторе.
//
// Параметры:
//  ПодготовленныйHTML - Строка - HTML после ЭкранироватьHTML/ЗаменитьЭмодзиВТексте;
//  Лимит              - Число  - максимальная длина результата.
//
// Возвращаемое значение:
//  Строка - HTML длиной не более Лимит, оканчивающийся полной конструкцией.
Функция ОбрезатьHTMLХвост(Знач ПодготовленныйHTML, Знач Лимит)

	Обрезка = Лев(ПодготовленныйHTML, Лимит);

	ПозицияОткрытия = СтрНайти(Обрезка, "<", НаправлениеПоиска.СКонца);
	ПозицияЗакрытия = СтрНайти(Обрезка, ">", НаправлениеПоиска.СКонца);
	Если ПозицияОткрытия > ПозицияЗакрытия Тогда
		Обрезка = Лев(Обрезка, ПозицияОткрытия - 1);
	КонецЕсли;

	ПозицияАмперсанда = СтрНайти(Обрезка, "&", НаправлениеПоиска.СКонца);
	ПозицияТочкиСЗапятой = СтрНайти(Обрезка, ";", НаправлениеПоиска.СКонца);
	Если ПозицияАмперсанда > ПозицияТочкиСЗапятой Тогда
		Обрезка = Лев(Обрезка, ПозицияАмперсанда - 1);
	КонецЕсли;

	Возврат Обрезка;

КонецФункции

// Доступность инструментов сводок для плиток ролей. Проверка выполняется тем же
// механизмом, которым собирается поле tools агента (СИ_УправлениеИнструментами1С.
// ДоступностьИнструментов: флажок «Разрешён», разрешённые режимы), поэтому плитка
// показывается, только если её сводка реально уйдёт модели в первой итерации.
//
// Параметры:
//  Режим - СправочникСсылка.СИ_РежимиРаботы,Неопределено - режим работы.
//
// Возвращаемое значение:
//  Соответствие - ключ плитки (РолиОбзоров) -> Булево - доступность её
//  инструмента. Сбой чтения реестра ошибку не маскирует под «сводки нет»:
//  плитка в этом случае считается доступной, решение откладывается до клика.
Функция ДоступныеИнструментыОбзоров(Знач Режим = Неопределено)

	Результат = Новый Соответствие;

	Роли = СИ_Инструменты1С.РолиОбзоров();

	// Один запрос реестра на весь блок плиток.
	Имена = Новый Массив;
	Для Каждого Роль Из Роли Цикл
		Если НЕ ПустаяСтрока(Роль.Инструмент) Тогда
			Имена.Добавить(Роль.Инструмент);
		КонецЕсли;
	КонецЦикла;

	Доступность = СИ_УправлениеИнструментами1С.ДоступностьИнструментов(Имена, Режим, "1С");
	Если Доступность.Ошибка Тогда
		// Реестр не прочитан - не считаем плитки недоступными: решение
		// откладывается до клика, ошибка чтения уже записана в журнал.
		Для Каждого Роль Из Роли Цикл
			Результат.Вставить(Роль.Ключ, Истина);
		КонецЦикла;
		Возврат Результат;
	КонецЕсли;

	Для Каждого Роль Из Роли Цикл
		Результат.Вставить(Роль.Ключ, Доступность.Доступные.Получить(Роль.Инструмент) = Истина);
	КонецЦикла;

	Возврат Результат;

КонецФункции

// Применимость сводки роли по метаданным (см. СИ_Инструменты1С.ДоступностьОбзоров):
// плитка применима, если доступна хотя бы одна из перечисленных у роли сводок
// (для «Финансы» - деньги или долги).
//
// Параметры:
//  Доступность - Структура - результат СИ_Инструменты1С.ДоступностьОбзоров.
//  Сводки - Массив из Строка - ключи доступности роли (РолиОбзоров).
//
// Возвращаемое значение:
//  Булево - хотя бы одна сводка роли применима.
Функция СводкаРолиПрименима(Доступность, Сводки)

	Для Каждого КлючСводки Из Сводки Цикл
		Если СИ_РаботаСJSON.БезопасноПолучить(Доступность, КлючСводки, Ложь) = Истина Тогда
			Возврат Истина;
		КонецЕсли;
	КонецЦикла;

	Возврат Ложь;

КонецФункции
#КонецОбласти
