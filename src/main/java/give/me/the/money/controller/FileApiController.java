package give.me.the.money.controller;

import give.me.the.money.dto.FileDto;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/file")
public class FileApiController {

    private final String uploadDir = System.getProperty("user.dir") + "/uploads/";

    @GetMapping("/list")
    public List<FileDto> fileList() {
        File folder = new File(uploadDir);

        if (!folder.exists()) {
            return new ArrayList<>();
        }

        return Arrays.stream(folder.listFiles())
                .filter(File::isFile)
                .map(f -> new FileDto(f.getName(), f.lastModified()))
                .sorted((a, b) -> Long.compare(b.getLastModified(), a.getLastModified())) // 최신순
                .collect(Collectors.toList());
    }
}