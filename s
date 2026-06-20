<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Will You Go On A Date? 💖</title>

<style>
body{
    margin:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg,#ffdde1,#ee9ca7);
    overflow-x:hidden;
    color:#333;
}

/* Floating hearts */
.heart {
    position: fixed;
    bottom: -10px;
    color: rgba(255,255,255,0.7);
    font-size: 20px;
    animation: floatUp 6s linear infinite;
}
@keyframes floatUp {
    from { transform: translateY(0); opacity:1; }
    to { transform: translateY(-100vh); opacity:0; }
}

.container{
    text-align:center;
    padding:30px;
}

/* Cards */
.card{
    background:white;
    margin:20px auto;
    padding:20px;
    border-radius:20px;
    max-width:500px;
    box-shadow:0 10px 30px rgba(0,0,0,0.1);
    transition:0.3s;
}

button{
    padding:12px 20px;
    border:none;
    border-radius:12px;
    font-size:18px;
    cursor:pointer;
    margin:10px;
    transition:0.3s;
}

#yes{
    background:#ff4d6d;
    color:white;
}

#no{
    background:#ccc;
    position:relative;
}

/* Choices */
.choice{
    display:inline-block;
    padding:15px;
    margin:10px;
    border-radius:15px;
    background:#fff0f3;
    cursor:pointer;
    transition:0.3s;
}
.choice:hover{
    transform:scale(1.1);
    background:#ffd6dc;
}

/* Pages */
.page{display:none;}
.active{display:block;}

h1,h2{color:#ff2e63;}
</style>
</head>

<body>

<!-- PAGE 1 -->
<div class="container page active" id="page1">
    <h1>Hey 💖</h1>
    <p>I have a question for you...</p>
    <h2>Will you go on a date with me? 🥺</h2>

    <button id="yes">YES 💖</button>
    <button id="no">NO 😢</button>
</div>

<!-- PAGE 2 -->
<div class="container page" id="page2">
    <h1>YAYYY!! 💕</h1>
    <p>Let’s plan our perfect date ✨</p>

    <h2>What should we eat? 🍔</h2>
    <div>
        <div class="choice" onclick="nextPage(3)">🍕 Pizza</div>
        <div class="choice" onclick="nextPage(3)">🍔 Burgers</div>
        <div class="choice" onclick="nextPage(3)">🍜 Ramen</div>
        <div class="choice" onclick="nextPage(3)">🍰 me</div>
        <div class="choice" onclick="nextPage(3)">🍣 Sushi</div>
        <div class="choice" onclick="nextPage(3)">🌮 Tacos</div>
    </div>
</div>

<!-- PAGE 3 -->
<div class="container page" id="page3">
    <h1>Nice choice 😍</h1>
    <h2>What should we do? 🎬</h2>

    <div>
        <div class="choice" onclick="nextPage(4)">🎬 Movie Night</div>
        <div class="choice" onclick="nextPage(4)">🌙 Walk & Talk</div>
        <div class="choice" onclick="nextPage(4)">🎡 Amusement Park</div>
        <div class="choice" onclick="nextPage(4)">⭐ Stargazing</div>
    </div>
</div>

<!-- PAGE 4 -->
<div class="container page" id="page4">
    <h1>Almost done 💌</h1>
    <h2>When are you free? 📅</h2>

    <div>
        <div class="choice" onclick="nextPage(5)">This Weekend</div>
        <div class="choice" onclick="nextPage(5)">Next Week</div>
        <div class="choice" onclick="nextPage(5)">Friday Evening</div>
        <div class="choice" onclick="nextPage(5)">Anytime 💖</div>
    </div>
</div>

<!-- FINAL PAGE -->
<div class="container page" id="page5">
    <h1>YAYYYYY!!! 🎉💖</h1>
    <p>I can’t wait for our date 🥰</p>
    <h2>It’s going to be amazing ✨</h2>
</div>

<script>

// Floating hearts generator
function createHeart(){
    const heart = document.createElement("div");
    heart.classList.add("heart");
    heart.innerHTML = "💖";
    heart.style.left = Math.random()*100 + "vw";
    heart.style.fontSize = Math.random()*20 + 10 + "px";
    document.body.appendChild(heart);

    setTimeout(()=>{ heart.remove(); },6000);
}
setInterval(createHeart,400);

// Pages control
function nextPage(n){
    document.querySelectorAll(".page").forEach(p=>p.classList.remove("active"));
    document.getElementById("page"+n).classList.add("active");
}

// YES button
document.getElementById("yes").onclick = ()=>{
    nextPage(2);
};

// NO button runs away
const noBtn = document.getElementById("no");
noBtn.addEventListener("mouseover", ()=>{
    noBtn.style.position="absolute";
    noBtn.style.left=Math.random()*80 + "vw";
    noBtn.style.top=Math.random()*80 + "vh";
});

</script>

</body>
</html>
