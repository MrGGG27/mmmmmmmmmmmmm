<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Макет сайта</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: var(--bg);
        color: var(--text);
        transition: 0.3s ease;
    }

    /* ===== ТЕМЫ ===== */
    :root {
        --bg: #ffffff;
        --text: #111;
        --card: #e0e0e0;
        --header: #262c75;
        --post: #f5f5f5;
        --border: #999;
    }

    body.dark {
        --bg: #121212;
        --text: #eaeaea;
        --card: #1e1e1e;
        --header: #1a1f4f;
        --post: #1b1b1b;
        --border: #444;
    }

    body.eye {
        --bg: #f3ecd7;
        --text: #2a2a2a;
        --card: #e7dcc3;
        --header: #4b4a3f;
        --post: #efe3c8;
        --border: #b8a98a;
    }

    /* ===== HEADER ===== */
    .header {
        background: var(--header);
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 10px 20px;

        height: 60px;
        transition: height 0.3s ease, background 0.3s ease;
        overflow: visible;
        position: relative;
        z-index: 1000;
    }

    .header:hover {
        height: 100px;
    }

    .left {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    /* ЛОГО С КАРТИНКОЙ */
    .logo img {
        width: 50px;
        height: 50px;
        border-radius: 6px;
        object-fit: cover;
        transition: 0.3s ease;
    }

    .header:hover .logo img {
        width: 70px;
        height: 70px;
    }

    .title {
        font-size: 18px;
        font-weight: bold;
    }

    /* ===== ПОИСК ===== */
    .search-box {
        margin-left: 15px;
    }

    .search-input {
        padding: 6px 10px;
        border-radius: 6px;
        border: none;
        outline: none;
        width: 180px;
    }

    /* ===== RIGHT AREA ===== */
    .right {
        display: flex;
        align-items: center;
        gap: 10px;
        transition: 0.3s ease;
    }

    .menu-wrapper:hover ~ .right {
        transform: translateX(8px);
    }

    /* ===== ICON BUTTONS ===== */
    .icon-btn {
        width: 38px;
        height: 38px;
        border: 2px solid white;
        background: transparent;
        border-radius: 8px;
        cursor: pointer;
        position: relative;
        transition: 0.25s ease;
    }

    .icon-btn:hover {
        transform: scale(1.15);
    }

    .icon-btn:active {
        transform: scale(0.9);
    }

    /* 🌙 */
    .moon {
        width: 16px;
        height: 16px;
        background: white;
        border-radius: 50%;
        position: absolute;
        top: 10px;
        left: 10px;
    }

    .moon::after {
        content: "";
        position: absolute;
        width: 16px;
        height: 16px;
        background: var(--header);
        border-radius: 50%;
        left: 6px;
        transition: 0.3s;
    }

    .icon-btn.active .moon::after {
        left: 2px;
    }

    /* 👁 ГЛАЗ С ВЕКОМ */
    .eye-container {
        position: absolute;
        top: 10px;
        left: 8px;
        width: 20px;
        height: 14px;
    }

    .eye-shape {
        width: 100%;
        height: 100%;
        border: 2px solid white;
        border-radius: 50px;
        overflow: hidden;
        position: relative;
    }

    .pupil {
        width: 6px;
        height: 6px;
        background: white;
        border-radius: 50%;
        position: absolute;
        top: 3px;
        left: 6px;
    }

    .eyelid {
        position: absolute;
        width: 100%;
        height: 100%;
        background: var(--header);
        top: -100%;
        transition: 0.3s ease;
    }

    .icon-btn.closed .eyelid {
        top: 0;
    }

    /* ===== BUTTON ===== */
    .button {
        background: transparent;
        border: 2px solid white;
        color: white;
        padding: 7px 14px;
        cursor: pointer;
        border-radius: 6px;
        font-weight: bold;
        transition: 0.2s ease;
    }

    .button:hover {
        background: white;
        color: var(--header);
    }

    .button:active {
        transform: scale(0.92);
    }

    /* ===== MENU ===== */
    .menu-wrapper {
        position: relative;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .menu-text {
        opacity: 0;
        transform: translateX(-10px);
        transition: 0.25s ease;
        font-weight: bold;
    }

    .menu-wrapper:hover .menu-text {
        opacity: 1;
        transform: translateX(0);
    }

    /* ===== HAMBURGER ===== */
    .hamburger {
        width: 34px;
        height: 26px;
        cursor: pointer;
        position: relative;
        transition: 0.3s ease;
    }

    .bar {
        position: absolute;
        width: 100%;
        height: 3px;
        background: white;
        border-radius: 2px;
        transition: 0.3s ease;
    }

    .bar1 { top: 0; }
    .bar2 { top: 11px; }
    .bar3 { top: 22px; }

    .hamburger.active .bar1 {
        transform: rotate(45deg);
        top: 11px;
    }

    .hamburger.active .bar2 {
        opacity: 0;
    }

    .hamburger.active .bar3 {
        transform: rotate(-45deg);
        top: 11px;
    }

    /* ===== DROPDOWN ===== */
    .dropdown {
        position: absolute;
        top: 60px;
        left: 0;
        background: #1f2460;
        border: 2px solid white;
        border-radius: 8px;

        width: 180px;
        display: flex;
        flex-direction: column;

        opacity: 0;
        transform: translateY(-12px);
        pointer-events: none;

        transition: 0.25s ease;
        z-index: 9999;
    }

    .dropdown.show {
        opacity: 1;
        transform: translateY(0);
        pointer-events: auto;
    }

    .dropdown a {
        color: white;
        padding: 10px;
        text-decoration: none;
        border-bottom: 1px solid rgba(255,255,255,0.15);
        transition: 0.2s;
    }

    .dropdown a:hover {
        background: white;
        color: #1f2460;
    }

    /* ===== MAIN ===== */
    .main {
        display: flex;
        padding: 20px;
        gap: 20px;
    }

    .left-column, .right-column {
        width: 20%;
        background: var(--card);
        padding: 15px;
        border-radius: 8px;
        transition: 0.3s ease;
    }

    .center-column {
        width: 60%;
        padding: 15px;
    }

    /* ===== NEWS SCROLL ===== */
    .news-feed {
        max-height: 600px;
        overflow-y: auto;
        padding-right: 5px;
    }

    .news-feed::-webkit-scrollbar {
        width: 8px;
    }

    .news-feed::-webkit-scrollbar-track {
        background: #cfcfcf;
    }

    .news-feed::-webkit-scrollbar-thumb {
        background: #666;
        border-radius: 10px;
    }

    .post {
        border: 1px solid var(--border);
        margin-bottom: 15px;
        border-radius: 8px;
        overflow: hidden;
        background: var(--post);
        transition: 0.3s ease;
    }

    .banner {
        height: 140px;
        background: #999;
    }

    .post-content {
        padding: 10px;
    }

    .date {
        font-size: 12px;
        opacity: 0.7;
    }

    /* ===== FOOTER ===== */
    .footer {
        background: #222;
        color: #ccc;
        padding: 40px 20px;
        margin-top: 200px;
    }
.icon-grid{
    display:grid;
    grid-template-columns: repeat(4, 1fr);
    gap:15px;
    margin-top:20px;
}

.icon-card{
    background: var(--card);
    border:1px solid var(--border);
    border-radius:10px;
    padding:15px;
    cursor:pointer;
    transition:0.2s ease;
    text-align:center;
}

.icon-card:hover{
    transform: translateY(-3px);
}

.icon-circle{
    width:50px;
    height:50px;
    margin:0 auto 10px;
    border-radius:50%;
    background: var(--header);
    color:white;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:22px;
}

/* страницы */
.page{
    display:none;
    margin-top:20px;
    padding:15px;
    background: var(--card);
    border-radius:10px;
}

.page a{
    display:block;
    color: var(--text);
    text-decoration:none;
    margin:5px 0;
}

.page a:hover{
    text-decoration:underline;
}
.page a{
    display:block;
    padding:6px 0;
    color: var(--text);
    text-decoration:none;
    transition:0.2s;
}

.page a:hover{
    padding-left:5px;
    opacity:0.8;
}
.add-news-btn{
    width:100%;
    padding:10px;
    margin-bottom:10px;
    border:2px dashed var(--border);
    background: transparent;
    color: var(--text);
    cursor:pointer;
    border-radius:8px;
    transition:0.2s;
}

.add-news-btn:hover{
    background: var(--card);
}

/* ===== MODAL ===== */
.modal{
    position:fixed;
    top:0; left:0;
    width:100%;
    height:100%;
    background: rgba(0,0,0,0.6);
    display:none;
    align-items:center;
    justify-content:center;
    z-index:99999;
}

.modal-content{
    background: var(--bg);
    padding:20px;
    border-radius:10px;
    width:320px;
    display:flex;
    flex-direction:column;
    gap:10px;
}

.modal-content input,
.modal-content textarea{
    padding:8px;
    border:1px solid var(--border);
    border-radius:6px;
    background: var(--card);
    color: var(--text);
}

.modal-content button{
    padding:8px;
    cursor:pointer;
    border:none;
    border-radius:6px;
    background: var(--header);
    color:white;
}
</style>
</head>

<body>

<div class="header">

    <div class="left">
        <div class="logo">
            <img src="imagepop.png">
        </div>
        <div class="title">Экосистема инициатив РГПУ им. А. И. Герцена</div>

        <!-- ПОИСК -->
        <div class="search-box">
            <input class="search-input" type="text" placeholder="введите запрос">
        </div>
    </div>

    <div class="right">

        <button class="icon-btn" onclick="toggleDark(this)">
            <div class="moon"></div>
        </button>

        <button class="icon-btn" onclick="toggleEye(this)">
            <div class="eye-container">
                <div class="eye-shape">
                    <div class="pupil"></div>
                    <div class="eyelid"></div>
                </div>
            </div>
        </button>

        <div class="menu-wrapper">

            <div class="menu-text">Разделы</div>

            <div class="hamburger" id="hamburger" onclick="toggleMenu(event)">
                <div class="bar bar1"></div>
                <div class="bar bar2"></div>
                <div class="bar bar3"></div>
            </div>

            <div class="dropdown" id="menu">
                <a href="#">Новости</a>
                <a href="#">События</a>
                <a href="#">Контакты</a>
            </div>

        </div>

        <button class="button">Личный кабинет</button>

    </div>
</div>

<div class="main">

    <div class="left-column">
        <h2>Лента событий</h2>
<button class="add-news-btn" onclick="openNewsModal()">
    + Добавить новость
</button>
        <div class="news-feed">

            <div class="post">
                <div class="banner"></div>
                <div class="post-content">
                    <div class="date">30.04.2026</div>
                    <h3>Новость 1</h3>
                    <p>Текст новости...</p>
                </div>
            </div>

            <div class="post">
                <div class="banner"></div>
                <div class="post-content">
                    <div class="date">29.04.2026</div>
                    <h3>Новость 2</h3>
                    <p>Текст новости...</p>
                </div>
            </div>

            <div class="post">
                <div class="banner"></div>
                <div class="post-content">
                    <div class="date">28.04.2026</div>
                    <h3>Новость 3</h3>
                    <p>Текст новости...</p>
                </div>
            </div>

        </div>
    </div>

    <div class="center-column">

    <h1>Студенческие объединения</h1>
    <p style="opacity:0.7;">Выберите направление</p>

    <!-- ===== ИКОНКИ РАЗДЕЛОВ ===== -->
    <div class="icon-grid">

        <div class="icon-card" onclick="openPage('culture')">
            <div class="icon-circle">🎭</div>
            <div>Культура и творчество</div>
        </div>

        <div class="icon-card" onclick="openPage('media')">
            <div class="icon-circle">📺</div>
            <div>Молодёжные медиа</div>
        </div>

        <div class="icon-card" onclick="openPage('sport')">
            <div class="icon-circle">🏃</div>
            <div>Спорт и ЗОЖ</div>
        </div>

        <div class="icon-card" onclick="openPage('pedagog')">
            <div class="icon-circle">🎓</div>
            <div>Педагогика</div>
        </div>

        <div class="icon-card" onclick="openPage('volunteer')">
            <div class="icon-circle">🤝</div>
            <div>Волонтёрство</div>
        </div>

        <div class="icon-card" onclick="openPage('science')">
            <div class="icon-circle">🔬</div>
            <div>Студенческая наука</div>
        </div>

        <div class="icon-card" onclick="openPage('teams')">
            <div class="icon-circle">🧱</div>
            <div>Студотряды</div>
        </div>

        <div class="icon-card" onclick="openPage('patriot')">
            <div class="icon-circle">🇷🇺</div>
            <div>Патриотика</div>
        </div>

    </div>

    <!-- ===== СТРАНИЦЫ ===== -->

    <div id="culture" class="page">
        <h2>Культура и творчество</h2>
        <a href="https://vk.com/herzengame" target="_blank">Герценовский Игровой Клуб</a><br>
        <a href="https://vk.com/herzenfest">#ЛучшийПедагогическийТвой</a><br>
        <a href="https://vk.com/tvorchestvo_ok">Ок</a><br>
        <a href="https://vk.com/kultura_prazdnika">Бал РГПУ</a><br>
        <a href="https://vk.com/obogrevalka">Обогреватели</a><br>
        <a href="https://vk.com/cinemahistoryfisnrgpu">Киноклуб</a><br>
        <a href="https://vk.com/herzenpelican">Герценовский Пеликан</a><br>
        <a href="https://vk.com/miraculumid">Miraculum</a><br>
        <a href="https://vk.com/sputnik_herzen">SPUTNIK</a><br>
        <a href="https://vk.com/herzenceramic">Керамисты</a><br>
    </div>

    <div id="media" class="page">
        <h2>Молодёжные медиа</h2>
        <a href="https://vk.com/your.fisner">FISNER</a><br>
        <a href="https://vk.com/zhizn_zoviot">Жизнь зовёт</a><br>
        <a href="https://vk.com/korpus20">Двадцатый корпус</a><br>
        <a href="https://vk.com/symposion">ΣΥΜΠΟΣΙΟΝ</a><br>
        <a href="https://vk.com/polymerinfo">Полимеризация Информации</a><br>
    </div>

    <div id="sport" class="page">
        <h2>Спорт, ЗОЖ и туризм</h2>
        <a href="https://vk.com/goldenpelicans">Золотые Пеликаны</a><br>
        <a href="https://vk.com/zenitrgpu">Зенит фан-клуб</a><br>
        <a href="https://vk.com/herzen_rowing">Rowing Team</a><br>
    </div>

    <div id="volunteer" class="page">
        <h2>Волонтёрство</h2>
        <a href="https://vk.com/pobeda_rgpu">Волонтёры Победы</a><br>
        <a href="https://vk.com/dobrocentrrgpu">Доброцентр</a><br>
    </div>
<div id="pedagog" class="page">
    <h2>Педагогическое волонтёрство и кураторство</h2>

    <a href="https://vk.com/club199282729" target="_blank">СОК ИФКиС</a>
    <a href="https://vk.com/volontersherzen">Волонтёры ИИТТО</a>
    <a href="https://vk.com/kforkurator">Кураторский отряд "Дино"</a>
    <a href="https://vk.com/tolerantya">Страна Толерантия</a>
</div>
<div id="science" class="page">
    <h2>Студенческая наука</h2>

    <a href="https://vk.com/itc_glossar">Glossar</a>
    <a href="https://vk.com/snometodika">СНО методики</a>
    <a href="https://vk.com/sno_kvi">СНО всеобщей истории</a>
    <a href="https://vk.com/club172173299">Уголовное право</a>
    <a href="https://vk.com/sno_kraeved">Краеведение</a>
    <a href="https://vk.com/club401693">СНО религиоведения</a>
    <a href="https://vk.com/sno_biology">Биология</a>
    <a href="https://vk.com/choixo">Искусство</a>
    <a href="https://vk.com/kafedravpps">Психология</a>
    <a href="https://vk.com/sno_id">Институт детства</a>
    <a href="https://vk.com/club199082332">Научный клуб</a>
    <a href="https://vk.com/polis_ss">Полис</a>
</div>
<div id="teams" class="page">
    <h2>Студенческие отряды</h2>

    <a href="https://vk.com/herzenso">Штаб студотрядов РГПУ</a>
</div>
<div id="patriot" class="page">
    <h2>Патриотическое воспитание молодежи</h2>

    <a href="https://vk.com/herzenpatriot">Герценовский патриотический клуб</a>

    <p style="margin-top:10px; opacity:0.7;">
        По вопросам можно обратиться к и.о. главы комитета Совета обучающихся РГПУ —
        Константину Петрову.
    </p>
</div>

</div>

    <div class="right-column">
        <h2>Блок</h2>
    </div>

</div>

<div class="footer">
    <h3>Контакты</h3>
    <p>Телефон: +7 (000) 000-00-00</p>
    <p>Email: example@mail.ru</p>
    <p>© 2026 РГПУ им. А. И. Герцена</p>
</div>
<div class="modal" id="newsModal">
    <div class="modal-content">

        <h3>Создать новость</h3>

        <input id="newsTitle" placeholder="Заголовок">
        <textarea id="newsText" placeholder="Описание"></textarea>
        <input id="newsDate" type="date">

        <input type="file" id="newsImage">
        <input type="file" id="newsFile">

        <button onclick="addNews()">Добавить</button>
        <button onclick="closeNewsModal()" style="background:#555;">Закрыть</button>

    </div>
</div>
<script>
function openNewsModal(){
    document.getElementById('newsModal').style.display='flex';
}

function closeNewsModal(){
    document.getElementById('newsModal').style.display='none';
}

function addNews(){
    const title = document.getElementById('newsTitle').value;
    const text = document.getElementById('newsText').value;
    const date = document.getElementById('newsDate').value;

    if(!title || !date) return;

    const news = {
        title,
        text,
        date
    };

    let newsList = JSON.parse(localStorage.getItem('newsList')) || [];
    newsList.push(news);

    localStorage.setItem('newsList', JSON.stringify(newsList));

    renderNews();
    closeNewsModal();
}

function renderNews(){
    const container = document.querySelector('.news-feed');
    container.innerHTML = '';

    let newsList = JSON.parse(localStorage.getItem('newsList')) || [];

    // сортировка: новые сверху
    newsList.sort((a,b)=>{
        return new Date(b.date) - new Date(a.date);
    });

    newsList.forEach(news => {
        const post = document.createElement('div');
        post.className = 'post';

        post.innerHTML = `
            <div class="banner"></div>
            <div class="post-content">
                <div class="date">${news.date}</div>
                <h3>${news.title}</h3>
                <p>${news.text}</p>
            </div>
        `;

        container.appendChild(post);
    });
}
function sortNews(){
    const container = document.querySelector('.news-feed');
    const posts = Array.from(container.querySelectorAll('.post'));

    posts.sort((a,b)=>{
        return new Date(b.dataset.date) - new Date(a.dataset.date);
    });

    posts.forEach(p => container.appendChild(p));
}
function toggleMenu(e){
    e.stopPropagation();
    document.getElementById("menu").classList.toggle("show");
    document.getElementById("hamburger").classList.toggle("active");
}

document.addEventListener("click", function(e){
    const menu = document.getElementById("menu");
    const burger = document.getElementById("hamburger");

    if(!burger.contains(e.target) && !menu.contains(e.target)){
        menu.classList.remove("show");
        burger.classList.remove("active");
    }
});

function toggleDark(btn){
    document.body.classList.toggle("dark");
    document.body.classList.remove("eye");
    btn.classList.toggle("active");
}

function toggleEye(btn){
    document.body.classList.toggle("eye");
    document.body.classList.remove("dark");
    btn.classList.toggle("closed");
}
function openPage(id){
    document.querySelectorAll('.page').forEach(p => p.style.display='none');
    document.getElementById(id).style.display='block';
}
document.addEventListener("DOMContentLoaded", function(){
    renderNews();
});
</script>

</body>
</html>
