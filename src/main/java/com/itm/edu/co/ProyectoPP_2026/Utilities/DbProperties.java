package com.itm.edu.co.ProyectoPP_2026.Utilities;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
public class DbProperties {

    private static String url = "jdbc:mysql://localhost:3306/labor_social?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static String username = "root";
    private static String password = "admin";

    @Value("${spring.datasource.url:" + "jdbc:mysql://localhost:3306/labor_social?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true" + "}")
    public void setUrl(String value) {
        DbProperties.url = value;
    }

    @Value("${spring.datasource.username:root}")
    public void setUsername(String value) {
        DbProperties.username = value;
    }

    @Value("${spring.datasource.password:admin}")
    public void setPassword(String value) {
        DbProperties.password = value;
    }

    public static String getUrl() {
        return url;
    }

    public static String getUsername() {
        return username;
    }

    public static String getPassword() {
        return password;
    }
}
