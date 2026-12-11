FROM tomcat:10.1-jdk17

# Xóa các app mặc định của Tomcat và deploy vào ROOT
RUN rm -rf /usr/local/tomcat/webapps/*
WORKDIR /usr/local/tomcat/webapps/ROOT

COPY . .

# Biên dịch toàn bộ mã nguồn Java vào WEB-INF/classes
RUN mkdir -p WEB-INF/classes && \
    find src -name "*.java" > /tmp/sources.txt && \
    javac --release 17 -encoding UTF-8 \
      -cp "/usr/local/tomcat/lib/servlet-api.jar:WEB-INF/lib/*" \
      -d WEB-INF/classes @/tmp/sources.txt && \
    rm -f /tmp/sources.txt

# Render cấp cổng qua biến môi trường PORT (mặc định 8080)
EXPOSE 8080
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
