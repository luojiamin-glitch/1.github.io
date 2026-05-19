<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>数据备份 - 在线考试系统</title>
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
        .backup-section {
            margin-bottom: 30px;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 5px;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 10px 5px;
            text-decoration: none;
            border-radius: 3px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        .btn-warning {
            background-color: #ff9800;
            color: white;
        }
        .btn-danger {
            background-color: #f44336;
            color: white;
        }
        .btn-info {
            background-color: #2196F3;
            color: white;
        }
        .backup-history {
            margin-top: 30px;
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
            font-weight: bold;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .success {
            color: green;
            font-weight: bold;
        }
        .error {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>数据备份与恢复</h2>
        
        <!-- 备份操作 -->
        <div class="backup-section">
            <h3>手动备份</h3>
            <p>点击下方按钮立即创建数据库备份：</p>
            <button class="btn btn-primary" onclick="createBackup()">创建备份</button>
            <button class="btn btn-info" onclick="downloadBackup()">下载备份</button>
        </div>
        
        <!-- 自动备份设置 -->
        <div class="backup-section">
            <h3>自动备份设置</h3>
            <p>配置系统自动备份的频率和保留策略：</p>
            <div style="margin-top: 10px;">
                <label style="margin-right: 15px;">
                    <input type="radio" name="backupFreq" value="daily" checked> 每天
                </label>
                <label style="margin-right: 15px;">
                    <input type="radio" name="backupFreq" value="weekly"> 每周
                </label>
                <label style="margin-right: 15px;">
                    <input type="radio" name="backupFreq" value="monthly"> 每月
                </label>
            </div>
            <div style="margin-top: 15px;">
                <label>保留备份数量：</label>
                <select style="padding: 5px; margin-left: 10px;">
                    <option value="5">5个</option>
                    <option value="10" selected>10个</option>
                    <option value="20">20个</option>
                </select>
            </div>
            <button class="btn btn-warning" style="margin-top: 15px;">保存设置</button>
        </div>
        
        <!-- 备份历史 -->
        <div class="backup-history">
            <h3>备份历史</h3>
            <table>
                <thead>
                    <tr>
                        <th>备份ID</th>
                        <th>备份时间</th>
                        <th>备份大小</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- 示例数据 -->
                    <tr>
                        <td>1</td>
                        <td>2026-04-16 21:45:30</td>
                        <td>1.2 MB</td>
                        <td class="success">成功</td>
                        <td>
                            <button class="btn btn-info" onclick="downloadBackupById(1)">下载</button>
                            <button class="btn btn-warning" onclick="restoreBackup(1)">恢复</button>
                            <button class="btn btn-danger" onclick="deleteBackup(1)">删除</button>
                        </td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>2026-04-15 23:00:00</td>
                        <td>1.1 MB</td>
                        <td class="success">成功</td>
                        <td>
                            <button class="btn btn-info" onclick="downloadBackupById(2)">下载</button>
                            <button class="btn btn-warning" onclick="restoreBackup(2)">恢复</button>
                            <button class="btn btn-danger" onclick="deleteBackup(2)">删除</button>
                        </td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>2026-04-14 23:00:00</td>
                        <td>1.0 MB</td>
                        <td class="success">成功</td>
                        <td>
                            <button class="btn btn-info" onclick="downloadBackupById(3)">下载</button>
                            <button class="btn btn-warning" onclick="restoreBackup(3)">恢复</button>
                            <button class="btn btn-danger" onclick="deleteBackup(3)">删除</button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
    
    <script>
        function createBackup() {
            // 模拟创建备份操作
            alert('正在创建备份...');
            setTimeout(function() {
                alert('备份创建成功！');
                // 刷新页面以显示新备份
                location.reload();
            }, 2000);
        }
        
        function downloadBackup() {
            // 模拟下载备份操作
            alert('正在准备下载...');
            setTimeout(function() {
                alert('备份下载完成！');
            }, 1000);
        }
        
        function downloadBackupById(id) {
            // 模拟下载指定ID的备份
            alert('正在下载备份 ' + id + '...');
            setTimeout(function() {
                alert('备份 ' + id + ' 下载完成！');
            }, 1000);
        }
        
        function restoreBackup(id) {
            if (confirm('确定要恢复备份 ' + id + ' 吗？此操作将覆盖当前数据库！')) {
                // 模拟恢复备份操作
                alert('正在恢复备份...');
                setTimeout(function() {
                    alert('备份恢复成功！系统将重启...');
                    // 刷新页面
                    location.reload();
                }, 2000);
            }
        }
        
        function deleteBackup(id) {
            if (confirm('确定要删除备份 ' + id + ' 吗？此操作不可恢复！')) {
                // 模拟删除备份操作
                alert('正在删除备份...');
                setTimeout(function() {
                    alert('备份删除成功！');
                    // 刷新页面
                    location.reload();
                }, 1000);
            }
        }
    </script>
</body>
</html>