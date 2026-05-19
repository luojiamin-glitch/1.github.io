<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加题目 - 在线考试系统</title>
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
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"], textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .btn {
            background-color: #2196F3;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            margin-right: 10px;
        }
        .btn:hover {
            background-color: #0b7dda;
        }
        .btn-secondary {
            background-color: #9e9e9e;
        }
        .btn-secondary:hover {
            background-color: #757575;
        }
        .options-container {
            margin-top: 10px;
        }
        .option-item {
            margin-bottom: 10px;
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
            <h2>添加题目</h2>
            <form action="${pageContext.request.contextPath}/teacher/questions/add" method="post">
                <div class="form-group">
                    <label for="content">题目内容</label>
                    <textarea id="content" name="content" required></textarea>
                </div>
                <div class="form-group">
                    <label for="type">题型</label>
                    <select id="type" name="type" required>
                        <option value="single">单选题</option>
                        <option value="multiple">多选题</option>
                        <option value="judge">判断题</option>
                        <option value="essay">简答题</option>
                    </select>
                </div>
                <div class="form-group" id="options-group">
                    <label for="options">选项（多选题和单选题需要填写，格式：A: 选项1 B: 选项2）</label>
                    <textarea id="options" name="options"></textarea>
                </div>
                <div class="form-group">
                    <label for="answer">正确答案</label>
                    <input type="text" id="answer" name="answer" required>
                </div>
                <div class="form-group">
                    <label for="score">分值</label>
                    <input type="text" id="score" name="score" required>
                </div>
                <div class="form-group">
                    <label for="difficulty">难度</label>
                    <select id="difficulty" name="difficulty" required>
                        <option value="1">简单</option>
                        <option value="2">中等</option>
                        <option value="3">困难</option>
                    </select>
                </div>
                <button type="submit" class="btn">保存</button>
                <a href="${pageContext.request.contextPath}/teacher/questions" class="btn btn-secondary">取消</a>
            </form>
        </div>
    </div>
    <script>
        // 根据题型显示或隐藏选项输入框
        document.getElementById('type').addEventListener('change', function() {
            var type = this.value;
            var optionsGroup = document.getElementById('options-group');
            if (type === 'single' || type === 'multiple') {
                optionsGroup.style.display = 'block';
            } else {
                optionsGroup.style.display = 'none';
            }
        });
    </script>
</body>
</html>
