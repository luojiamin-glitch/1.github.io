<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.exam.dao.QuestionDAO" %>
<%@ page import="com.exam.model.Question" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>题库管理 - 在线考试系统</title>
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
        .type-tag {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }
        .type-single {
            background-color: #e3f2fd;
            color: #1976d2;
        }
        .type-multiple {
            background-color: #e8f5e8;
            color: #388e3c;
        }
        .type-judge {
            background-color: #fff3e0;
            color: #f57c00;
        }
        .type-essay {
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
            <h2>题库管理</h2>
            <a href="${pageContext.request.contextPath}/teacher/questions/add" class="btn">添加题目</a>
            <a href="${pageContext.request.contextPath}/teacher/questions/import" class="btn">导入题目</a>
            <a href="${pageContext.request.contextPath}/teacher/questions/export" class="btn">导出题目</a>
        </div>
        <div class="card">
            <h3>题目列表</h3>
            <form id="deleteForm" action="${pageContext.request.contextPath}/teacher/questions/batchDelete" method="post">
                <div style="margin-bottom: 10px;">
                    <button type="button" class="btn" onclick="exportSelected()" style="background-color: #4CAF50;">导出选中为试卷</button>
                    <button type="button" class="btn btn-danger" onclick="deleteSelected()" style="margin-right: 10px;">批量删除</button>
                    <button type="button" class="btn btn-danger" onclick="deleteAll()" style="background-color: #990000;">全部删除</button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th><input type="checkbox" id="selectAll" onclick="toggleSelectAll()"></th>
                            <th>序号</th>
                            <th>ID</th>
                            <th>题目内容</th>
                            <th>题型</th>
                            <th>分值</th>
                            <th>难度</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- 动态生成题目列表 -->
                        <% 
                            // 获取题目数据
                            QuestionDAO questionDAO = new QuestionDAO();
                            List<Question> questions = questionDAO.findByTeacherId(2); // 暂时硬编码教师ID为2
                            int index = 1;
                            
                            if (questions != null && !questions.isEmpty()) {
                                for (Question question : questions) {
                        %>
                        <tr>
                            <td><input type="checkbox" name="questionIds" value="<%= question.getId() %>"></td>
                            <td><%= index++ %></td>
                            <td><%= question.getId() %></td>
                            <td><%= question.getContent() %></td>
                            <td>
                                <% 
                                    String typeClass = "type-single";
                                    String typeName = "单选题";
                                    if ("multiple".equals(question.getType())) {
                                        typeClass = "type-multiple";
                                        typeName = "多选题";
                                    } else if ("judge".equals(question.getType())) {
                                        typeClass = "type-judge";
                                        typeName = "判断题";
                                    } else if ("essay".equals(question.getType())) {
                                        typeClass = "type-essay";
                                        typeName = "简答题";
                                    }
                                %>
                                <span class="type-tag <%= typeClass %>"><%= typeName %></span>
                            </td>
                            <td><%= question.getScore() %></td>
                            <td>
                                <% 
                                    String difficulty = "简单";
                                    if (question.getDifficulty() == 2) {
                                        difficulty = "中等";
                                    } else if (question.getDifficulty() == 3) {
                                        difficulty = "困难";
                                    }
                                %>
                                <%= difficulty %>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/teacher/questions/edit?id=<%= question.getId() %>" class="btn" style="padding: 4px 8px; font-size: 12px;">编辑</a>
                                <a href="${pageContext.request.contextPath}/teacher/questions/delete?id=<%= question.getId() %>" class="btn btn-danger" style="padding: 4px 8px; font-size: 12px; background-color: #dc3545; color: white; text-decoration: none; border-radius: 3px; margin-left: 5px;" onclick="return confirm('确定要删除这道题目吗？');">删除</a>
                            </td>
                        </tr>
                        <% 
                                }
                            } else {
                        %>
                    <tr>
                        <td colspan="8" style="text-align: center;">暂无题目数据</td>
                    </tr>
                    <% 
                        }
                    %>
                </tbody>
            </table>
            </form>
        </div>
    </div>
    <script>
        function toggleSelectAll() {
            var checkboxes = document.querySelectorAll('input[name="questionIds"]');
            var selectAll = document.getElementById('selectAll');
            checkboxes.forEach(function(checkbox) {
                checkbox.checked = selectAll.checked;
            });
        }
        
        function deleteSelected() {
            var checkboxes = document.querySelectorAll('input[name="questionIds"]:checked');
            if (checkboxes.length === 0) {
                alert('请至少选择一道题目');
                return;
            }
            if (confirm('确定要删除选中的 ' + checkboxes.length + ' 道题目吗？')) {
                document.getElementById('deleteForm').submit();
            }
        }
        
        function deleteAll() {
            var checkboxes = document.querySelectorAll('input[name="questionIds"]');
            if (checkboxes.length === 0) {
                alert('暂无题目可删除');
                return;
            }
            if (confirm('确定要删除所有 ' + checkboxes.length + ' 道题目吗？此操作不可恢复！')) {
                checkboxes.forEach(function(checkbox) {
                    checkbox.checked = true;
                });
                document.getElementById('deleteForm').submit();
            }
        }
        
        function exportSelected() {
            var checkboxes = document.querySelectorAll('input[name="questionIds"]:checked');
            if (checkboxes.length === 0) {
                alert('请至少选择一道题目');
                return;
            }
            
            var questionIds = [];
            checkboxes.forEach(function(checkbox) {
                questionIds.push(checkbox.value);
            });
            
            var form = document.createElement('form');
            form.method = 'post';
            form.action = '${pageContext.request.contextPath}/teacher/questions/exportExam';
            
            var input = document.createElement('input');
            input.type = 'hidden';
            input.name = 'questionIds';
            input.value = questionIds.join(',');
            
            form.appendChild(input);
            document.body.appendChild(form);
            form.submit();
        }
    </script>
</body>
</html>
