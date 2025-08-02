<!DOCTYPE html>
<html>
<head>
    <title>Welcome Shishir</title>
    <style>
        body {
            background: #e6f9ff;
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 50px;
        }
        h1 {
            color: #0066ff;
            font-size: 36px;
        }
        .logo {
            width: 180px;
            height: 180px;
            border-radius: 50%;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            object-fit: cover;
            transition: transform 0.3s;
        }
        .logo:hover {
            transform: scale(1.1);
        }
        .math-box {
            background: white;
            padding: 25px;
            border-radius: 15px;
            display: inline-block;
            margin-top: 30px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.1);
        }
        .math-box input {
            padding: 10px;
            font-size: 18px;
        }
        .math-box button {
            background: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 18px;
            margin-top: 10px;
            cursor: pointer;
            border-radius: 8px;
        }
        .result {
            margin-top: 15px;
            font-weight: bold;
        }
        .music-controls {
            margin-top: 40px;
        }
        .music-controls button {
            background: #00b894;
            color: white;
            border: none;
            padding: 10px 16px;
            font-size: 16px;
            margin: 5px;
            border-radius: 6px;
            cursor: pointer;
        }
        .music-controls button:hover {
            background: #019875;
        }
    </style>
</head>
<body>

    <img src="images/fancy_pic.png" alt="Fancy Pic" class="logo" />
    <h1>Hello, Welcome Shishir Kumar Mohanty !!!</h1>

    <div class="math-box">
        <h2 style="color: green;">Quick Math Challenge</h2>
        <p>What is 7 + 8 ?</p>
        <input type="text" id="answer" />
        <br>
        <button onclick="checkAnswer()">Check</button>
        <div class="result" id="result"></div>
    </div>

    <div class="music-controls">
        <h3>🎵 Background Music Controls</h3>
        <button onclick="playMusic()">Play</button>
        <button onclick="pauseMusic()">Pause</button>
        <button onclick="stopMusic()">Stop</button>
    </div>

    <audio id="bgMusic" loop>
        <source src="music/background.mp3" type="audio/mpeg">
        Your browser does not support the audio element.
    </audio>

    <script>
        function checkAnswer() {
            const userAnswer = document.getElementById("answer").value;
            const result = document.getElementById("result");
            if (parseInt(userAnswer) === 15) {
                result.innerHTML = "✅ Correct!";
                result.style.color = "green";
            } else {
                result.innerHTML = "❌ Try again!";
                result.style.color = "red";
            }
        }

        const bgMusic = document.getElementById("bgMusic");

        function playMusic() {
            bgMusic.play();
        }

        function pauseMusic() {
            bgMusic.pause();
        }

        function stopMusic() {
            bgMusic.pause();
            bgMusic.currentTime = 0;
        }
    </script>

</body>
</html>
