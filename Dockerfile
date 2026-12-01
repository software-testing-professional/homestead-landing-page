FROM alpine:3.24 AS builder

RUN apk add --no-cache curl hugo
WORKDIR /site

RUN curl -fsSL https://codeload.github.com/spech66/bootstrap-bp-hugo-startpage/tar.gz/a83530352777dce94b31be19b4751f871681c49c -o /tmp/theme.tar.gz \
    && echo "e0c18071f7411d5a069a0f231969a6fb58bce3c4fad43efa0fa6b48212551bdb  /tmp/theme.tar.gz" | sha256sum -c - \
    && mkdir -p themes/bootstrap-bp-hugo-startpage \
    && tar -xzf /tmp/theme.tar.gz -C themes/bootstrap-bp-hugo-startpage --strip-components=1 \
    && rm /tmp/theme.tar.gz

COPY hugo.toml ./
COPY data/ data/
RUN hugo --minify

FROM nginx:alpine
COPY --from=builder /site/public/ /usr/share/nginx/html/
