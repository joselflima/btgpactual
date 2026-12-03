FROM ruby:4.0.10-alpine

WORKDIR /app

RUN apk add --no-cache build-base linux-headers openssl-dev

COPY Gemfile Gemfile.lock ./

RUN bundle install

COPY . .

EXPOSE 4567

CMD ["bundle", "exec", "puma", "-b", "tcp://0.0.0.0:4567", "config.ru"]
