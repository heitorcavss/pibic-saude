# SPIKE: imagem do servidor_spike para o Render.
# O contexto do build é a pasta app/ (precisa enxergar ../fila_core):
#   docker build -f servidor_spike/Dockerfile .   (rodado dentro de app/)
# O dart_frog build copia o fila_core para dentro de build/, então o
# resto segue o Dockerfile que o próprio Dart Frog gera.

FROM dart:3.14 AS build
WORKDIR /src
COPY fila_core ./fila_core
COPY servidor_spike ./servidor_spike

WORKDIR /src/servidor_spike
RUN dart pub global activate dart_frog_cli 1.2.16 \
 && dart pub get \
 && dart pub global run dart_frog_cli:dart_frog build

WORKDIR /src/servidor_spike/build
RUN dart pub get --offline || dart pub get
RUN dart build cli -t bin/server.dart -o /dist

# Imagem final mínima: só o executável e as bibliotecas do sistema.
FROM scratch
COPY --from=build /runtime/ /
COPY --from=build /dist/bundle/ /app/
# O Render informa a porta pela variável PORT; o Dart Frog já a lê.
CMD ["/app/bin/server"]
