<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>成绩管理 - 在线考试系统</title>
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
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .score-tag {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }
        .score-excellent {
            background-color: #e8f5e8;
            color: #388e3c;
        }
        .score-good {
            background-color: #e3f2fd;
            color: #1976d2;
        }
        .score-pass {
            background-color: #fff3e0;
            color: #f57c00;
        }
        .score-fail {
            background-color: #ffebee;
            color: #d32f2f;
        }
        .stats {
            display: flex;
            justify-content: space-around;
            margin-bottom: 20px;
        }
        .stat-item {
            text-align: center;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            flex: 1;
            margin: 0 10px;
        }
        .stat-value {
            font-size: 24px;
            font-weight: bold;
            color: #2196F3;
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
            <h2>成绩管理</h2>
            <a href="${pageContext.request.contextPath}/teacher/grades/review" class="btn">批阅试卷</a>
            <a href="${pageContext.request.contextPath}/teacher/grades/export" class="btn">导出成绩</a>
        </div>
        <div class="card">
            <h3>考试统计</h3>
            <div class="stats">
                <div class="stat-item">
                    <div class="stat-value">85</div>
                    <div>平均分</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value">95</div>
                    <div>最高分</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value">60</div>
                    <div>最低分</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value">80%</div>
                    <div>及格率</div>
                </div>
            </div>
        </div>
        <div class="card">
            <h3>学生成绩列表</h3>
            <table>
                <thead>
                    <tr>
                        <th>学生姓名</th>
                        <th>考试名称</th>
                        <th>总分</th>
                        <th>得分</th>
                        <th>提交时间</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- 动态生成成绩列表 -->
                    <tr>
                        <td>赵一航</td>
                        <td>Java编程基础</td>
                        <td>100</td>
                        <td><span class="score-tag score-excellent">90</span></td>
                        <td>2026-04-20 10:30</td>
                        <td>已批阅</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/teacher/grades/detail?id=1" class="btn">查看详情</a>
                        </td>
                    </tr>
                    <tr>
                        <td>钱朵朵</td>
                        <td>Java编程基础</td>
                        <td>100</td>
                        <td><span class="score-tag score-good">85</span></td>
                        <td>2026-04-20 10:45</td>
                        <td>已批阅</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/teacher/grades/detail?id=2" class="btn">查看详情</a>
                        </td>
                    </tr>
                    <tr>
                        <td>孙小明</td>
                        <td>Python入门测试</td>
                        <td>100</td>
                        <td><span class="score-tag score-pass">70</span></td>
                        <td>2026-04-22 15:30</td>
                        <td>待批阅</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/teacher/grades/review?id=3" class="btn btn-success">批阅</a>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
