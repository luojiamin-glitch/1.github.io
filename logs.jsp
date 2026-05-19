<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>系统日志 - 在线考试系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            width: 90%;
            margin: 20px auto;
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            color: #333;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f2f2f2;
            font-weight: bold;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .btn {
            display: inline-block;
            padding: 8px 16px;
            margin: 5px;
            text-decoration: none;
            border-radius: 3px;
            font-size: 14px;
        }
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        .btn-danger {
            background-color: #f44336;
            color: white;
        }
        .filter {
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 5px;
        }
        .form-group {
            margin-bottom: 10px;
            display: inline-block;
            margin-right: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="date"], select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>系统日志</h2>
        
        <!-- 筛选条件 -->
        <div class="filter">
            <form>
                <div class="form-group">
                    <label for="username">用户名</label>
                    <input type="text" id="username" name="username" placeholder="请输入用户名">
                </div>
                <div class="form-group">
                    <label for="startDate">开始日期</label>
                    <input type="date" id="startDate" name="startDate">
                </div>
                <div class="form-group">
                    <label for="endDate">结束日期</label>
                    <input type="date" id="endDate" name="endDate">
                </div>
                <div class="form-group">
                    <label for="action">操作类型</label>
                    <select id="action" name="action">
                        <option value="">全部</option>
                        <option value="login">登录</option>
                        <option value="logout">退出</option>
                        <option value="add">添加</option>
                        <option value="update">修改</option>
                        <option value="delete">删除</option>
                    </select>
                </div>
                <div class="form-group" style="vertical-align: bottom;">
                    <button type="submit" class="btn btn-primary">查询</button>
                    <button type="button" class="btn btn-danger" onclick="clearLogs()">清空日志</button>
                </div>
            </form>
        </div>
        
        <!-- 日志列表 -->
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>用户名</th>
                    <th>操作类型</th>
                    <th>操作内容</th>
                    <th>操作时间</th>
                    <th>IP地址</th>
                </tr>
            </thead>
            <tbody>
                <!-- 示例数据 -->
                <tr>
                    <td>1</td>
                    <td>admin</td>
                    <td>登录</td>
                    <td>管理员登录系统</td>
                    <td>2026-04-16 21:41:26</td>
                    <td>127.0.0.1</td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>zhangteacher</td>
                    <td>登录</td>
                    <td>教师登录系统</td>
                    <td>2026-04-16 21:30:15</td>
                    <td>127.0.0.1</td>
                </tr>
                <tr>
                    <td>3</td>
                    <td>zhaostudent</td>
                    <td>登录</td>
                    <td>学生登录系统</td>
                    <td>2026-04-16 21:25:08</td>
                    <td>127.0.0.1</td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <script>
        function clearLogs() {
            if (confirm('确定要清空所有日志吗？此操作不可恢复！')) {
                // 执行清空日志操作
                alert('日志已清空');
            }
        }
    </script>
</body>
</html>