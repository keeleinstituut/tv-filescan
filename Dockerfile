# syntax = docker/dockerfile:1.4.0

FROM node:24-alpine3.23

ENV APP_ROOT /app
ENV APP_PORT 80

RUN apk upgrade --no-cache && \
    rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx

RUN mkdir $APP_ROOT && chown -R node:node $APP_ROOT
WORKDIR $APP_ROOT

COPY --chown=node:node ./application/package.json ./application/yarn.lock ./
COPY --chown=node:node ./application/src ./src

RUN yarn install --production --frozen-lockfile && \
    yarn cache clean

USER node

CMD yarn start
EXPOSE ${APP_PORT}