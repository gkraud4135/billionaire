<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ include file="layout/header.jsp" %>

<style>
    input[type="file"] {
        display: block;
        margin-bottom: 15px;
    }

    button {
        background: #4CAF50;
        color: white;
        border: none;
        padding: 10px 15px;
        border-radius: 5px;
        cursor: pointer;
    }

    button:hover {
        background: #45a049;
    }

    .result {
        margin-top: 20px;
        color: green;
    }

    /* 중앙 컨테이너 */
    .container {
        width: 600px;
        margin: 80px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }
</style>


<div class="container">
    <h2>HTML 파일 업로드</h2>

    <input type="file" id="file" accept=".html">
    <button onclick="uploadFile()">업로드</button>

    <div id="result" class="result"></div>
</div>

<%@ include file="layout/footer.jsp" %>