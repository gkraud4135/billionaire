<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>

<style>
    /* 중앙 컨테이너 */
    .container {
        width: 1000px;
        margin: 80px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    /* 검색창 wrapper */
    .search-box {
        position: relative;
        margin-bottom: 20px;
    }

    /* 검색 input */
    #search {
        width: 100%;
        padding: 12px 40px 12px 15px;
        border-radius: 8px;
        border: 1px solid #ced4da;
        font-size: 14px;
        outline: none;
        transition: all 0.2s ease;
        box-sizing: border-box;
    }

    /* 포커스 효과 */
    #search:focus {
        border-color: #495057;
        box-shadow: 0 0 0 3px rgba(73, 80, 87, 0.1);
    }

    /* placeholder 스타일 */
    #search::placeholder {
        color: #adb5bd;
    }

    /* 검색 아이콘 느낌 (가짜) */
    .search-box::after {
        content: "🔍";
        position: absolute;
        right: 12px;
        top: 50%;
        transform: translateY(-50%);
        font-size: 14px;
        color: #868e96;
    }
</style>

<body>
<%@ include file="layout/header.jsp" %>


<div class="container">
    <div class="search-box">
        <input type="text" id="search" placeholder="파일 검색..." onkeyup="filterFiles()" />
    </div>

    <div id="fileList" class="file-list"></div>
</div>

<script src="/resources/js/common.js"></script>

</body>
</html>