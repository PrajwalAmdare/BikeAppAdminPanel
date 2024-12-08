package com.sellpurchase.bikeDekho.Controller;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/config")
public class ConfigController {

    @Value("${upload.directory}")
    private String uploadDirectory;

    @GetMapping("/upload-directory")
    public ResponseEntity<String> getUploadDirectory() {
        return ResponseEntity.ok(uploadDirectory);
    }
}
