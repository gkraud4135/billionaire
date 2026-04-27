// 페이지 진입 시 실행
window.onload = function () {
    loadFiles();
};

function uploadFile() {
    const fileInput = document.getElementById("file");
    const formData = new FormData();

    formData.append("file", fileInput.files[0]);

    fetch("/file/upload", {
        method: "POST",
        body: formData
    })
        .then(res => {
            if (!res.ok) {
                return res.text().then(msg => {
                    throw new Error(msg);
                });
            }
            return res.text();
        })
        .then(data => {
            alert(data); // 업로드 성공 메시지

            // 👉 성공 시 메인페이지 이동
            window.location.href = "/";
        })
        .catch(err => {
            console.error(err);
            alert("업로드 실패");
        });
}

/*function loadFiles() {
    fetch("/file/list")
        .then(res => res.json())
        .then(files => {
            const list = document.getElementById("fileList");
            list.innerHTML = "";

            if (files.length === 0) {
                list.innerHTML = "<div>파일이 없습니다</div>";
                return;
            }

            files.forEach(file => {
                const div = document.createElement("div");
                div.className = "file-item";

                const date = new Date(file.lastModified).toLocaleString();

                div.innerHTML = `
                    <div>${file.name}</div>
                    <div style="font-size:12px;color:gray">${date}</div>
                `;

                div.onclick = () => {
                    window.open("/uploads/" + file.name, "_blank");
                };

                list.appendChild(div);
            });
        });
}*/

// 업로드 페이지 이동
function goUpload() {
    window.location.href = "/upload";
}

function goHome() {
    window.location.href = "/";
}

let allFiles = [];

function loadFiles() {
    fetch("/file/list")
        .then(res => res.json())
        .then(files => {
            allFiles = files;
            renderFiles(files);
        });
}

function filterFiles() {
    const keyword = document.getElementById("search").value.toLowerCase();

    const filtered = allFiles.filter(f =>
        f.name.toLowerCase().includes(keyword)
    );

    renderFiles(filtered);
}

function renderFiles(files) {
    const list = document.getElementById("fileList");
    list.innerHTML = "";

    files.forEach(file => {
        const div = document.createElement("div");
        div.className = "file-item";

        const date = new Date(file.lastModified).toLocaleString();

        div.innerHTML = `
            <div>${file.name}</div>
            <div style="font-size:12px;color:gray">${date}</div>
        `;

        div.onclick = () => {
            window.open("/uploads/" + file.name, "_blank");
        };

        list.appendChild(div);
    });
}