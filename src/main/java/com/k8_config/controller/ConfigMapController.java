package com.k8_config.controller;

import com.k8_config.pojo.DBDetails;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
public class ConfigMapController {
    @Value("${spring.datasource1.url1}")
    private String dbName;
    @Value("${spring.datasource1.username1}")
    private String userName;
    @Value("${spring.datasource1.password1}")
    private String password;

    @GetMapping("/getVal")
    public DBDetails dbDetails(){
        return new DBDetails(dbName,userName,password);
    }
}
