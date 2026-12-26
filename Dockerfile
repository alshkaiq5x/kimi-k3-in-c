FROM gcc:latest

WORKDIR /app
COPY . .

# بناء محمول (AVX2 + FMA) بدل -march=native حتى لا يرتبط الملف بمعالج جهاز البناء
RUN make portable

# المحرك أداة سطر أوامر والملف الناتج هو bin/k3
# لتشغيل النموذج: ./bin/k3 <model_dir> --prompt "..."
CMD ["./bin/k3", "--help"]
