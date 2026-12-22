package io.github.sgruendel.basecoat.jte.demo.util;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

public class JteContext {

    public static boolean isDevserver() {
        return "1".equals(getRequest().getHeader("X-Devserver"));
    }

    public static HttpServletRequest getRequest() {
        return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
    }
}
