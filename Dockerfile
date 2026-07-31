# ============================================
# RPL16-Shop — Docker + Nginx
# ============================================
# Multi-stage build untuk image yang lebih kecil

# Stage 1: Build
FROM nginx:alpine AS production

# Hapus default config
RUN rm /etc/nginx/conf.d/default.conf

# Copy nginx config
COPY nginx.conf /etc/nginx/conf.d/rpl16shop.conf

# Copy semua file HTML
COPY index.html /usr/share/nginx/html/
COPY page1.html /usr/share/nginx/html/
COPY page2.html /usr/share/nginx/html/
COPY page3.html /usr/share/nginx/html/
COPY analogi.jpg /usr/share/nginx/html/

# Expose port 3202
EXPOSE 3202

# Jalankan nginx
CMD ["nginx", "-g", "daemon off;"]
