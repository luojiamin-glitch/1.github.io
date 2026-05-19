<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>成绩详情 - 在线考试系统</title>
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
        .exam-info {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .exam-info p {
            margin: 5px 0;
        }
        .score-card {
            background-color: #e3f2fd;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
        }
        .score {
            font-size: 48px;
            font-weight: bold;
            color: #1976d2;
            margin: 10px 0;
        }
        .score-label {
            font-size: 18px;
            color: #666;
        }
        .question-list {
            margin-top: 20px;
        }
        .question-item {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 15px;
        }
        .question-item h4 {
            margin-top: 0;
            color: #333;
        }
        .question-item p {
            margin: 10px 0;
        }
        .correct {
            color: #4CAF50;
            font-weight: bold;
        }
        .incorrect {
            color: #f44336;
            font-weight: bold;
        }
        .feedback {
            background-color: #fff3e0;
            padding: 10px;
            border-radius: 4px;
            margin-top: 10px;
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
            <h2>成绩详情</h2>
            <a href="${pageContext.request.contextPath}/teacher/grades" class="btn">返回成绩管理</a>
        </div>
        <div class="card">
            <div class="exam-info">
                <h3>Python入门测试</h3>
                <p><strong>学生姓名：</strong>赵一航</p>
                <p><strong>考试时间：</strong>2026-04-22 14:00</p>
                <p><strong>提交时间：</strong>2026-04-22 15:30</p>
                <p><strong>考试时长：</strong>90分钟</p>
                <p><strong>总分：</strong>100分</p>
            </div>
            <div class="score-card">
                <div class="score-label">学生得分</div>
                <div class="score">85</div>
                <div class="score-label">等级：良好</div>
            </div>
            <h3>答题情况</h3>
            <div class="question-list">
                <div class="question-item">
                    <h4>1. Python中，以下哪个是正确的注释方式？</h4>
                    <p>选项：A. // 注释 B. /* 注释 */ C. # 注释 D. -- 注释</p>
                    <p>学生答案：C</p>
                    <p>正确答案：C</p>
                    <p class="correct">回答正确</p>
                    <p>得分：15/15</p>
                </div>
                <div class="question-item">
                    <h4>2. Python中，以下哪个是列表的正确定义方式？</h4>
                    <p>选项：A. [1, 2, 3] B. (1, 2, 3) C. {1, 2, 3} D. {"a": 1, "b": 2}</p>
                    <p>学生答案：A</p>
                    <p>正确答案：A</p>
                    <p class="correct">回答正确</p>
                    <p>得分：15/15</p>
                </div>
                <div class="question-item">
                    <h4>3. Python中，以下哪个是字典的正确定义方式？</h4>
                    <p>选项：A. [1, 2, 3] B. (1, 2, 3) C. {1, 2, 3} D. {"a": 1, "b": 2}</p>
                    <p>学生答案：C</p>
                    <p>正确答案：D</p>
                    <p class="incorrect">回答错误</p>
                    <p>得分：0/15</p>
                    <div class="feedback">
                        <strong>评语：</strong>请注意字典的定义方式，应该使用键值对形式。
                    </div>
                </div>
                <div class="question-item">
                    <h4>4. 请简述Python中的列表和元组的区别。</h4>
                    <p>学生答案：列表可以修改，元组不能修改。</p>
                    <p>正确答案：列表是可变的，可以修改其中的元素；元组是不可变的，不能修改其中的元素。</p>
                    <p class="correct">回答正确</p>
                    <p>得分：10/20</p>
                    <div class="feedback">
                        <strong>评语：</strong>回答基本正确，但可以更详细一些，比如提到列表使用[]，元组使用()。
                    </div>
                </div>
                <div class="question-item">
                    <h4>5. 请编写一个Python函数，计算斐波那契数列的第n项。</h4>
                    <p>学生答案：</p>
                    <pre>def fib(n):
    a, b = 0, 1
    for i in range(n):
        a, b = b, a + b
    return a</pre>
                    <p>正确答案：</p>
                    <pre>def fibonacci(n):
    if n <= 1:
        return n
    else:
        return fibonacci(n-1) + fibonacci(n-2)</pre>
                    <p class="correct">回答正确</p>
                    <p>得分：20/35</p>
                    <div class="feedback">
                        <strong>评语：</strong>回答正确，使用了迭代的方法，效率比递归更高。
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>