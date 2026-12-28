FROM busybox:stable AS prep
COPY locat-server /locat-server
RUN chmod 755 /locat-server

FROM scratch
COPY --from=prep /locat-server /locat-server
ENV LOCAT_MODE=server DATA_DIR=/data PORT=10000
EXPOSE 10000
CMD ["/locat-server"]
