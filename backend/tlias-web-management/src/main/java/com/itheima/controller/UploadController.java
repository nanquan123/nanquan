package com.itheima.controller;

import com.itheima.anno.RequirePermission;
import com.itheima.enums.ErrorCode;
import com.itheima.exception.BusinessException;
import com.itheima.pojo.Result;
import com.itheima.service.SysConfigService;
import com.itheima.utils.AliyunOSSOperator;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.util.Locale;
import java.util.Set;

@Slf4j
@RestController
public class UploadController {
    private static final Set<String> ALLOWED_EXTENSIONS = Set.of(".jpg", ".jpeg", ".png", ".gif", ".webp", ".pdf");

    @Autowired
    private AliyunOSSOperator aliyunOSSOperator;
    @Autowired
    private SysConfigService sysConfigService;

    @PostMapping("/upload")
    @RequirePermission("upload:image")
    public Result upload(MultipartFile file) throws Exception {
        validateFile(file);
        log.info("File upload: {}", file.getOriginalFilename());
        String url = aliyunOSSOperator.upload(file.getBytes(), file.getOriginalFilename());
        return Result.success(url);
    }

    private void validateFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请选择要上传的文件");
        }
        Integer maxSizeMb = sysConfigService.getInt("upload.max_file_size_mb", 10);
        long maxSize = maxSizeMb * 1024L * 1024L;
        if (file.getSize() > maxSize) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "上传文件过大，请压缩后重试");
        }
        String originalFilename = file.getOriginalFilename();
        if (originalFilename == null || !originalFilename.contains(".")) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "上传文件必须包含文件后缀");
        }
        String ext = originalFilename.substring(originalFilename.lastIndexOf(".")).toLowerCase(Locale.ROOT);
        if (!ALLOWED_EXTENSIONS.contains(ext)) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "不支持的文件类型，仅支持图片或 PDF");
        }
    }
}
