<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>参加考试 - 在线考试系统</title>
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
            background-color: #4CAF50;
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
            background-color: #45a049;
        }
        .btn-danger {
            background-color: #f44336;
        }
        .btn-danger:hover {
            background-color: #d32f2f;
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
        .countdown {
            background-color: #ff9800;
            color: white;
            padding: 10px;
            border-radius: 4px;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 20px;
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
        .options {
            margin-top: 10px;
        }
        .option {
            margin-bottom: 10px;
        }
        .option input[type="radio"] {
            margin-right: 10px;
        }
        .option input[type="checkbox"] {
            margin-right: 10px;
        }
        .textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            resize: vertical;
            min-height: 100px;
        }
        .submit-section {
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>在线考试系统 - 学生端</h1>
    </div>
    <div class="nav">
        <a href="${pageContext.request.contextPath}/student/dashboard">首页</a>
        <a href="${pageContext.request.contextPath}/student/exams">考试列表</a>
        <a href="${pageContext.request.contextPath}/student/grades">成绩查询</a>
        <a href="${pageContext.request.contextPath}/student/profile" class="right">个人资料</a>
        <a href="${pageContext.request.contextPath}/user/logout" class="right">退出登录</a>
    </div>
    <div class="content">
        <div class="card">
            <h2>考试详情</h2>
            <div class="exam-info">
                <h3>计算机网络基础</h3>
                <p>开始时间：2026-05-10 09:00</p>
                <p>结束时间：2026-05-10 11:30</p>
                <p>考试时长：90分钟</p>
                <p>总分：100分</p>
            </div>
            <div class="countdown">
                考试剩余时间：<span id="countdown">01:30:00</span>
            </div>
            <h3>考试须知</h3>
            <ul>
                <li>请在规定时间内完成考试</li>
                <li>考试过程中不要刷新页面</li>
                <li>答案会自动保存</li>
                <li>考试结束后系统会自动提交</li>
            </ul>
            <div class="submit-section">
                <a href="${pageContext.request.contextPath}/student/exam" class="btn">进入考试</a>
                <a href="${pageContext.request.contextPath}/student/exams" class="btn btn-danger">取消</a>
            </div>
        </div>
    </div>
    <script>
        // 倒计时功能
        function updateCountdown() {
            var now = new Date().getTime();
            var examEnd = new Date(2026, 4, 10, 11, 30, 0).getTime(); // 注意月份从0开始
            var distance = examEnd - now;
            
            var hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
            var seconds = Math.floor((distance % (1000 * 60)) / 1000);
            
            document.getElementById("countdown").innerHTML = 
                hours.toString().padStart(2, '0') + ":" + 
                minutes.toString().padStart(2, '0') + ":" + 
                seconds.toString().padStart(2, '0');
            
            if (distance < 0) {
                clearInterval(timer);
                document.getElementById("countdown").innerHTML = "考试已结束";
            }
        }
        
        var timer = setInterval(updateCountdown, 1000);
        updateCountdown();
    </script>
</body>
</html>