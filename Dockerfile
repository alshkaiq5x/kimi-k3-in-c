FROM gcc:latest

WORKDIR /app
COPY . .

# إذا كان المشروع يحتوي على Makefile استخدم:
RUN make

# أما إذا كان ملف C واحد (مثلاً main.c)، استبدل السطر أعلاه بـ:
# RUN gcc main.c -o app -lm -O3

# أمر التشغيل (استبدل ./kimi باسم الملف التنفيذي الناتج)
CMD ["./bin/k3", "--help"]
