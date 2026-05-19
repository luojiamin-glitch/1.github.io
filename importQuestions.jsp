<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>导入题目 - 在线考试系统</title>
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
        form {
            margin-top: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="file"], input[type="text"], select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 100%;
            max-width: 500px;
        }
        .help-text {
            color: #666;
            font-size: 12px;
            margin-top: 5px;
        }
        .success-message {
            background-color: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        .import-option {
            margin-bottom: 20px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
        }
        .import-option:hover {
            border-color: #2196F3;
            background-color: #f8f9fa;
        }
        .import-option.selected {
            border-color: #2196F3;
            background-color: #e3f2fd;
        }
        .import-option input[type="radio"] {
            margin-right: 10px;
        }
        .hidden {
            display: none;
        }
    </style>
    <script>
        function showImportMethod() {
            var method = document.querySelector('input[name="sourceType"]:checked').value;
            document.getElementById('uploadSection').classList.add('hidden');
            document.getElementById('pathSection').classList.add('hidden');
            document.getElementById('directorySection').classList.add('hidden');
            
            if (method === 'upload') {
                document.getElementById('uploadSection').classList.remove('hidden');
            } else if (method === 'path') {
                document.getElementById('pathSection').classList.remove('hidden');
            } else if (method === 'directory') {
                document.getElementById('directorySection').classList.remove('hidden');
            }
        }
        
        window.onload = function() {
            showImportMethod();
        };
    </script>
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
            <h2>导入题目</h2>
            <a href="${pageContext.request.contextPath}/teacher/questions" class="btn">返回题库管理</a>
        </div>
        
        <% if (request.getAttribute("importMessage") != null) { %>
            <% String message = (String) request.getAttribute("importMessage"); %>
            <div class="<%= message.contains("成功") ? "success-message" : "error-message" %>">
                <%= message %>
            </div>
        <% } %>
        
        <div class="card">
            <h3>选择导入方式</h3>
            
            <form action="${pageContext.request.contextPath}/teacher/questions/import" method="post" enctype="multipart/form-data">
                <div class="import-option" onclick="document.getElementById('opt_upload').checked=true; showImportMethod();">
                    <input type="radio" id="opt_upload" name="sourceType" value="upload" checked>
                    <strong>上传文件</strong>
                    <p style="margin-left: 25px;">选择本地计算机上的Word、RTF或TXT文件进行上传导入</p>
                </div>
                
                <div class="import-option" onclick="document.getElementById('opt_path').checked=true; showImportMethod();">
                    <input type="radio" id="opt_path" name="sourceType" value="path">
                    <strong>指定文件路径</strong>
                    <p style="margin-left: 25px;">直接输入服务器上的文件路径（如：D:\批量下载\题目.rtf）</p>
                </div>
                
                <div class="import-option" onclick="document.getElementById('opt_directory').checked=true; showImportMethod();">
                    <input type="radio" id="opt_directory" name="sourceType" value="directory">
                    <strong>导入整个目录</strong>
                    <p style="margin-left: 25px;">导入指定目录下所有RTF文件中的题目</p>
                </div>
                
                <!-- 上传文件区域 -->
                <div id="uploadSection" class="form-group">
                    <label for="file">选择文件</label>
                    <input type="file" id="file" name="file" accept=".docx,.rtf,.txt">
                    <div class="help-text">支持Word文档(.docx)、RTF文件(.rtf)和文本文件(.txt)格式</div>
                </div>
                
                <!-- 指定文件路径区域 -->
                <div id="pathSection" class="form-group hidden">
                    <label for="filePath">文件路径</label>
                    <input type="text" id="filePath" name="filePath" placeholder="例如：D:\批量下载\01中级软件设计师上午试题模拟+答案详解.rtf">
                    <div class="help-text">请输入服务器上的文件完整路径</div>
                </div>
                
                <!-- 指定目录区域 -->
                <div id="directorySection" class="form-group hidden">
                    <label for="filePath">目录路径</label>
                    <input type="text" id="filePath" name="filePath" placeholder="例如：D:\批量下载">
                    <div class="help-text">请输入服务器上包含RTF文件的目录完整路径</div>
                </div>
                
                <button type="submit" class="btn">开始导入</button>
            </form>
            
            <div class="help-text" style="margin-top: 20px;">
                <h4>文件格式说明：</h4>
                <ul>
                    <li>支持RTF格式和纯文本格式</li>
                    <li>题目格式：题号. 题目内容 A.选项1 B.选项2 C.选项3 D.选项4 答案：X</li>
                    <li>示例：1. 在计算机系统中，CPU与主存之间设置高速缓存Cache的目的是？A.扩大主存容量 B.提高存储系统的存取速度 C.降低存储系统的成本 D.增加存储系统的可靠性 答案：B</li>
                </ul>
            </div>
        </div>
    </div>
</body>
</html>
