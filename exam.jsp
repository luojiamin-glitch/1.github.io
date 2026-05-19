<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>在线答题 - 在线考试系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #4CAF50;
            color: white;
            padding: 15px;
            text-align: center;
            position: relative;
        }
        .timer {
            position: absolute;
            top: 15px;
            right: 20px;
            font-size: 18px;
            font-weight: bold;
            background-color: rgba(255,255,255,0.2);
            padding: 5px 10px;
            border-radius: 4px;
        }
        .content {
            padding: 20px;
        }
        .card {
            background-color: white;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            color: #333;
        }
        .question {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }
        .question h3 {
            color: #555;
            margin-bottom: 15px;
        }
        .options {
            margin-left: 20px;
        }
        .option {
            margin-bottom: 10px;
        }
        .option input[type="radio"], .option input[type="checkbox"] {
            margin-right: 10px;
        }
        .essay-answer {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
            min-height: 100px;
            resize: vertical;
        }
        .btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            margin-right: 10px;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .btn-danger {
            background-color: #f44336;
        }
        .btn-danger:hover {
            background-color: #d32f2f;
        }
        .status-bar {
            background-color: #f9f9f9;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        .question-nav {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 20px;
        }
        .question-btn {
            width: 40px;
            height: 40px;
            border: 1px solid #ddd;
            border-radius: 4px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-size: 14px;
        }
        .question-btn:hover {
            background-color: #f0f0f0;
        }
        .question-btn.active {
            background-color: #4CAF50;
            color: white;
            border-color: #4CAF50;
        }
        .question-btn.answered {
            background-color: #e3f2fd;
            border-color: #2196F3;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>在线考试系统 - 在线答题</h1>
        <div class="timer" id="timer">01:30:00</div>
    </div>
    <div class="content">
        <div class="card">
            <h2>计算机网络基础</h2>
            <p>考试说明：本考试包含6道题目，总分100分，考试时长90分钟。</p>
            <div class="status-bar">
                <span>已保存：<span id="saveStatus">是</span></span>
            </div>
        </div>
        <div class="card">
            <!-- 题目1 -->
            <div class="question" id="question1">
                <h3>1. OSI模型共有多少层?</h3>
                <div class="options">
                    <div class="option">
                        <input type="radio" name="q1" value="A"> A: 5层
                    </div>
                    <div class="option">
                        <input type="radio" name="q1" value="B"> B: 6层
                    </div>
                    <div class="option">
                        <input type="radio" name="q1" value="C"> C: 7层
                    </div>
                    <div class="option">
                        <input type="radio" name="q1" value="D"> D: 8层
                    </div>
                </div>
            </div>
            <!-- 题目2 -->
            <div class="question" id="question2">
                <h3>2. HTTP默认端口号是?</h3>
                <div class="options">
                    <div class="option">
                        <input type="radio" name="q2" value="A"> A: 21
                    </div>
                    <div class="option">
                        <input type="radio" name="q2" value="B"> B: 22
                    </div>
                    <div class="option">
                        <input type="radio" name="q2" value="C"> C: 80
                    </div>
                    <div class="option">
                        <input type="radio" name="q2" value="D"> D: 443
                    </div>
                </div>
            </div>
            <!-- 题目3 -->
            <div class="question" id="question3">
                <h3>3. 以下哪些属于TCP/IP协议族?</h3>
                <div class="options">
                    <div class="option">
                        <input type="checkbox" name="q3" value="A"> A: HTTP
                    </div>
                    <div class="option">
                        <input type="checkbox" name="q3" value="B"> B: FTP
                    </div>
                    <div class="option">
                        <input type="checkbox" name="q3" value="C"> C: SMTP
                    </div>
                    <div class="option">
                        <input type="checkbox" name="q3" value="D"> D: UDP
                    </div>
                </div>
            </div>
            <!-- 题目4 -->
            <div class="question" id="question4">
                <h3>4. 以下哪些是常见的网络拓扑结构?</h3>
                <div class="options">
                    <div class="option">
                        <input type="checkbox" name="q4" value="A"> A: 星型
                    </div>
                    <div class="option">
                        <input type="checkbox" name="q4" value="B"> B: 总线型
                    </div>
                    <div class="option">
                        <input type="checkbox" name="q4" value="C"> C: 环型
                    </div>
                    <div class="option">
                        <input type="checkbox" name="q4" value="D"> D: 树型
                    </div>
                </div>
            </div>
            <!-- 题目5 -->
            <div class="question" id="question5">
                <h3>5. IP地址分为A、B、C、D、E五类。</h3>
                <div class="options">
                    <div class="option">
                        <input type="radio" name="q5" value="true"> 正确
                    </div>
                    <div class="option">
                        <input type="radio" name="q5" value="false"> 错误
                    </div>
                </div>
            </div>
            <!-- 题目6 -->
            <div class="question" id="question6">
                <h3>6. 请简述TCP和UDP的主要区别。</h3>
                <textarea class="essay-answer" name="q6"></textarea>
            </div>
            <!-- 题目导航 -->
            <div class="question-nav">
                <div class="question-btn active">1</div>
                <div class="question-btn">2</div>
                <div class="question-btn">3</div>
                <div class="question-btn">4</div>
                <div class="question-btn">5</div>
                <div class="question-btn">6</div>
            </div>
            <div style="margin-top: 30px; text-align: center;">
                <button class="btn" onclick="autoSave()">保存答案</button>
                <button class="btn btn-danger" onclick="submitExam()">提交试卷</button>
            </div>
        </div>
    </div>
    <script>
        // 倒计时功能
        function startTimer(duration, display) {
            var timer = duration, minutes, seconds;
            setInterval(function () {
                minutes = parseInt(timer / 60, 10);
                seconds = parseInt(timer % 60, 10);

                minutes = minutes < 10 ? "0" + minutes : minutes;
                seconds = seconds < 10 ? "0" + seconds : seconds;

                display.textContent = minutes + ":" + seconds;

                if (--timer < 0) {
                    // 时间到，自动提交
                    submitExam();
                }
            }, 1000);
        }

        // 初始化倒计时（90分钟）
        window.onload = function () {
            var ninetyMinutes = 90 * 60;
            var display = document.querySelector('#timer');
            startTimer(ninetyMinutes, display);

            // 每30秒自动保存
            setInterval(autoSave, 30000);
        };

        // 自动保存功能
        function autoSave() {
            // 收集所有答案
            var answers = {};
            // 单选题
            answers.q1 = document.querySelector('input[name="q1"]:checked')?.value;
            answers.q2 = document.querySelector('input[name="q2"]:checked')?.value;
            answers.q5 = document.querySelector('input[name="q5"]:checked')?.value;
            // 多选题
            var q3Checkboxes = document.querySelectorAll('input[name="q3"]:checked');
            answers.q3 = Array.from(q3Checkboxes).map(cb => cb.value).join(',');
            var q4Checkboxes = document.querySelectorAll('input[name="q4"]:checked');
            answers.q4 = Array.from(q4Checkboxes).map(cb => cb.value).join(',');
            // 简答题
            answers.q6 = document.querySelector('textarea[name="q6"]').value;

            // 模拟保存到服务器
            console.log('Auto saving answers:', answers);
            document.getElementById('saveStatus').textContent = '是';
            
            // 标记已回答的题目
            updateQuestionNav();
        }

        // 更新题目导航状态
        function updateQuestionNav() {
            var questionBtns = document.querySelectorAll('.question-btn');
            questionBtns.forEach((btn, index) => {
                var questionNum = index + 1;
                var answer = getAnswerForQuestion(questionNum);
                if (answer) {
                    btn.classList.add('answered');
                } else {
                    btn.classList.remove('answered');
                }
            });
        }

        // 获取题目答案
        function getAnswerForQuestion(questionNum) {
            switch(questionNum) {
                case 1:
                    return document.querySelector('input[name="q1"]:checked')?.value;
                case 2:
                    return document.querySelector('input[name="q2"]:checked')?.value;
                case 3:
                    var checkboxes = document.querySelectorAll('input[name="q3"]:checked');
                    return Array.from(checkboxes).length > 0;
                case 4:
                    var checkboxes = document.querySelectorAll('input[name="q4"]:checked');
                    return Array.from(checkboxes).length > 0;
                case 5:
                    return document.querySelector('input[name="q5"]:checked')?.value;
                case 6:
                    return document.querySelector('textarea[name="q6"]').value.trim() !== '';
                default:
                    return false;
            }
        }

        // 提交试卷
        function submitExam() {
            if (confirm('确定要提交试卷吗？提交后无法修改。')) {
                // 保存最后一次答案
                autoSave();
                // 模拟提交到服务器
                console.log('Submitting exam...');
                // 跳转到成绩页面
                window.location.href = '${pageContext.request.contextPath}/student/grades';
            }
        }

        // 题目导航点击事件
        document.querySelectorAll('.question-btn').forEach((btn, index) => {
            btn.addEventListener('click', function() {
                // 移除所有active类
                document.querySelectorAll('.question-btn').forEach(b => b.classList.remove('active'));
                // 添加active类到当前按钮
                this.classList.add('active');
                // 滚动到对应题目
                var questionId = 'question' + (index + 1);
                document.getElementById(questionId).scrollIntoView({ behavior: 'smooth' });
            });
        });
    </script>
</body>
</html>
