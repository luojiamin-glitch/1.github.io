<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>批阅试卷 - 在线考试系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #2196F3;
            color: white;
            padding: 15px;
            text-align: center;
        }
        .nav {
            background-color: #333;
            overflow: hidden;
        }
        .nav a {
            float: left;
            display: block;
            color: white;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
        }
        .nav a:hover {
            background-color: #ddd;
            color: black;
        }
        .nav a.right {
            float: right;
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
        .btn {
            background-color: #2196F3;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-right: 10px;
        }
        .btn:hover {
            background-color: #0b7dda;
        }
        .btn-success {
            background-color: #4CAF50;
        }
        .btn-success:hover {
            background-color: #45a049;
        }
        .exam-info {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .exam-info p {
            margin: 5px 0;
        }
        .question {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .question h3 {
            margin-top: 0;
            color: #333;
        }
        .question p {
            margin: 10px 0;
        }
        .student-answer {
            background-color: #e3f2fd;
            padding: 10px;
            border-radius: 4px;
            margin: 10px 0;
        }
        .correct-answer {
            background-color: #e8f5e8;
            padding: 10px;
            border-radius: 4px;
            margin: 10px 0;
        }
        .score-input {
            width: 60px;
            padding: 5px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .submit-section {
            text-align: center;
            margin-top: 30px;
        }
        .feedback {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            resize: vertical;
            min-height: 80px;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>在线考试系统 - 教师端</h1>
    </div>
    <div class="nav">
        <a href="${pageContext.request.contextPath}/teacher/dashboard">首页</a>
        <a href="${pageContext.request.contextPath}/teacher/questions">题库管理</a>
        <a href="${pageContext.request.contextPath}/teacher/exams">考试管理</a>
        <a href="${pageContext.request.contextPath}/teacher/grades">成绩管理</a>
        <a href="${pageContext.request.contextPath}/teacher/profile" class="right">个人资料</a>
        <a href="${pageContext.request.contextPath}/user/logout" class="right">退出登录</a>
    </div>
    <div class="content">
        <div class="card">
            <h2>批阅试卷</h2>
            <a href="${pageContext.request.contextPath}/teacher/grades" class="btn">返回成绩管理</a>
        </div>
        <div class="card">
            <div class="exam-info">
                <h3>Python入门测试</h3>
                <p><strong>学生姓名：</strong>孙小明</p>
                <p><strong>提交时间：</strong>2026-04-22 15:30</p>
                <p><strong>总分：</strong>100分</p>
                <p><strong>当前得分：</strong><span id="currentScore">0</span>分</p>
            </div>
            <form action="${pageContext.request.contextPath}/teacher/grades/review" method="post">
                <!-- 题目1 -->
                <div class="question">
                    <h3>1. Python中，以下哪个是正确的注释方式？</h3>
                    <p><strong>选项：</strong>A. // 注释 B. /* 注释 */ C. # 注释 D. -- 注释</p>
                    <p><strong>正确答案：</strong>C</p>
                    <div class="student-answer">
                        <p><strong>学生答案：</strong>C</p>
                    </div>
                    <p><strong>分值：</strong><input type="number" class="score-input" name="score1" value="15" min="0" max="15"></p>
                    <p><strong>评语：</strong></p>
                    <textarea class="feedback" name="feedback1"></textarea>
                </div>
                <!-- 题目2 -->
                <div class="question">
                    <h3>2. Python中，以下哪个是列表的正确定义方式？</h3>
                    <p><strong>选项：</strong>A. [1, 2, 3] B. (1, 2, 3) C. {1, 2, 3} D. {"a": 1, "b": 2}</p>
                    <p><strong>正确答案：</strong>A</p>
                    <div class="student-answer">
                        <p><strong>学生答案：</strong>A</p>
                    </div>
                    <p><strong>分值：</strong><input type="number" class="score-input" name="score2" value="15" min="0" max="15"></p>
                    <p><strong>评语：</strong></p>
                    <textarea class="feedback" name="feedback2"></textarea>
                </div>
                <!-- 题目3 -->
                <div class="question">
                    <h3>3. Python中，以下哪个是字典的正确定义方式？</h3>
                    <p><strong>选项：</strong>A. [1, 2, 3] B. (1, 2, 3) C. {1, 2, 3} D. {"a": 1, "b": 2}</p>
                    <p><strong>正确答案：</strong>D</p>
                    <div class="student-answer">
                        <p><strong>学生答案：</strong>C</p>
                    </div>
                    <p><strong>分值：</strong><input type="number" class="score-input" name="score3" value="0" min="0" max="15"></p>
                    <p><strong>评语：</strong></p>
                    <textarea class="feedback" name="feedback3">请注意字典的定义方式，应该使用键值对形式。</textarea>
                </div>
                <!-- 题目4 -->
                <div class="question">
                    <h3>4. 请简述Python中的列表和元组的区别。</h3>
                    <p><strong>正确答案：</strong>列表是可变的，可以修改其中的元素；元组是不可变的，不能修改其中的元素。</p>
                    <div class="student-answer">
                        <p><strong>学生答案：</strong>列表可以修改，元组不能修改。</p>
                    </div>
                    <p><strong>分值：</strong><input type="number" class="score-input" name="score4" value="10" min="0" max="20"></p>
                    <p><strong>评语：</strong></p>
                    <textarea class="feedback" name="feedback4">回答基本正确，但可以更详细一些，比如提到列表使用[]，元组使用()。</textarea>
                </div>
                <!-- 题目5 -->
                <div class="question">
                    <h3>5. 请编写一个Python函数，计算斐波那契数列的第n项。</h3>
                    <div class="correct-answer">
                        <p><strong>参考答案：</strong></p>
                        <pre>def fibonacci(n):
    if n <= 1:
        return n
    else:
        return fibonacci(n-1) + fibonacci(n-2)</pre>
                    </div>
                    <div class="student-answer">
                        <p><strong>学生答案：</strong></p>
                        <pre>def fib(n):
    a, b = 0, 1
    for i in range(n):
        a, b = b, a + b
    return a</pre>
                    </div>
                    <p><strong>分值：</strong><input type="number" class="score-input" name="score5" value="20" min="0" max="35"></p>
                    <p><strong>评语：</strong></p>
                    <textarea class="feedback" name="feedback5">回答正确，使用了迭代的方法，效率比递归更高。</textarea>
                </div>
                <div class="submit-section">
                    <button type="submit" class="btn btn-success">提交批阅</button>
                </div>
            </form>
        </div>
    </div>
    <script>
        // 实时计算总分
        function calculateTotal() {
            var scoreInputs = document.querySelectorAll('.score-input');
            var total = 0;
            scoreInputs.forEach(input => {
                total += parseInt(input.value) || 0;
            });
            document.getElementById('currentScore').textContent = total;
        }
        
        // 监听分数输入变化
        document.querySelectorAll('.score-input').forEach(input => {
            input.addEventListener('input', calculateTotal);
        });
        
        // 初始化计算总分
        calculateTotal();
    </script>
</body>
</html>