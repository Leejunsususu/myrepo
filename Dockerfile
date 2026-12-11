# 베이스 이미지
FROM quay.io/centos/centos:9

# 웹 서버 설치
RUN yum -q -y install httpd && yum clean all

# 현재 디렉터리의 파일을 웹 루트에 복사
COPY . /var/www/html

# 컨테이너 실행 시 웹 서버를 포그라운드로 실행
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]

# 컨테이너가 사용하는 포트
EXPOSE 80
