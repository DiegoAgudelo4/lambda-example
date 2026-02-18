## Levantamiento del docker
docker build -t mi-lambda .
docker run -p 9000:8080 mi-lambda

## Ejemplo de ejecución
curl -XPOST "http://localhost:9000/2015-03-31/functions/function/invocations" -d '{"Records":[...]}'


# Ejemplo de evento en mock.json