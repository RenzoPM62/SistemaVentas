package com.sistemaventas.controller;

import com.sistemaventas.model.Usuario;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain) throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String contextPath = httpRequest.getContextPath();
        String requestURI = httpRequest.getRequestURI();

        String loginURI = contextPath + "/login";
        String loginPage = contextPath + "/login.jsp";
        String registroPage = contextPath + "/registro.jsp";
        String registroServlet = contextPath + "/registro";
        String logoutURI = contextPath + "/logout";
        String catalogoServlet = contextPath + "/catalogo";

        boolean isLoginRequest = requestURI.equals(loginURI) || requestURI.equals(loginPage);
        boolean isRegistroPage = requestURI.equals(registroPage);
        boolean isRegistroServlet = requestURI.equals(registroServlet);
        boolean isLogoutRequest = requestURI.equals(logoutURI);
        boolean isCatalogoServlet = requestURI.equals(catalogoServlet);
        boolean isStaticResource = requestURI.contains("/css/") || requestURI.contains("/js/")
                || requestURI.contains("/images/") || requestURI.contains(".ico");

        boolean loggedIn = (session != null && session.getAttribute("usuario") != null);

        // Permitir acceso
        if (loggedIn || isLoginRequest || isRegistroPage || isRegistroServlet
                || isLogoutRequest || isStaticResource || isCatalogoServlet) {
            chain.doFilter(request, response);
        } else {
            httpResponse.sendRedirect(loginPage);
        }
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void destroy() {
    }
}
