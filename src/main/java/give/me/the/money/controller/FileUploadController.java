package give.me.the.money.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;

@RestController
@RequestMapping("/file")
public class FileUploadController {

    private final String uploadDir = System.getProperty("user.dir") + "/uploads/";

    @PostMapping("/upload")
    public ResponseEntity<String> uploadHtml(@RequestParam("file") MultipartFile file) {
        try {
            // 1. 파일 체크
            if (file.isEmpty()) {
                return ResponseEntity.badRequest().body("파일이 비어있습니다.");
            }

            // 2. HTML만 허용
            if (!file.getOriginalFilename().endsWith(".html")) {
                return ResponseEntity.badRequest().body("HTML 파일만 업로드 가능합니다.");
            }

            // 3. 폴더 생성
            File dir = new File(uploadDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            // 4. 저장 파일 경로
            String filePath = uploadDir + file.getOriginalFilename();
            File dest = new File(filePath);

            // 5. 파일 저장
            file.transferTo(dest);

            return ResponseEntity.ok("업로드 성공: " + filePath);

        } catch (IOException e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("업로드 실패");
        }
    }
}
