FROM python:3.12-slim
LABEL org.bytown.seed=$SEED
ARG SEED=34
LABEL org.bytown.course=NET2008
WORKDIR /app
COPY linkwatch.py server.py ./
EXPOSE 8834
CMD ["python", "server.py"]
