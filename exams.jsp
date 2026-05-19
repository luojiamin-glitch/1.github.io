<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>考试管理 - 在线考试系统</title>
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
        .btn-danger {
            background-color: #f44336;
        }
        .btn-danger:hover {
            background-color: #d32f2f;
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
        .status-tag {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }
        .status-draft {
            background-color: #fff3e0;
            color: #f57c00;
        }
        .status-published {
            background-color: #e8f5e8;
            color: #388e3c;
        }
        .status-ongoing {
            background-color: #e3f2fd;
            color: #1976d2;
        }
        .status-ended {
            background-color: #f3e5f5;
            color: #7b1fa2;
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
            <h2>考试管理</h2>
            <a href="${pageContext.request.contextPath}/teacher/exams/create" class="btn">创建考试</a>
        </div>
        <div class="card">
            <h3>考试列表</h3>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>考试名称</th>
                        <th>开始时间</th>
                        <th>结束时间</th>
                        <th>时长</th>
                        <th>总分</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="exam" items="${exams}">
                    <tr>
                        <td>${exam.id}</td>
                        <td>${exam.title}</td>
                        <td>${exam.startTime}</td>
                        <td>${exam.endTime}</td>
                        <td>${exam.duration}分钟</td>
                        <td>${exam.totalScore}</td>
                        <td>
                            <c:choose>
                                <c:when test="${exam.status == 'published'}">
                                    <span class="status-tag status-published">已发布</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-tag status-draft">草稿</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/teacher/exams/edit?id=${exam.id}" class="btn">编辑</a>
                            <a href="${pageContext.request.contextPath}/teacher/exams/questions?id=${exam.id}" class="btn">组卷</a>
                            <c:if test="${exam.status != 'published'}">
                                <a href="${pageContext.request.contextPath}/teacher/exams/publish?id=${exam.id}" class="btn btn-success">发布</a>
                            </c:if>
                            <a href="${pageContext.request.contextPath}/teacher/exams/delete?id=${exam.id}" class="btn btn-danger">删除</a>
                        </td>
                    </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
