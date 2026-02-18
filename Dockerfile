FROM public.ecr.aws/lambda/python:3.12

# Copia tu función
COPY lambda_function.py ${LAMBDA_TASK_ROOT}

# Copia el Runtime Interface Emulator
ADD https://github.com/aws/aws-lambda-runtime-interface-emulator/releases/latest/download/aws-lambda-rie /aws-lambda-rie
RUN chmod +x /aws-lambda-rie

# Configura CMD
ENTRYPOINT ["/aws-lambda-rie", "python3", "-m", "awslambdaric"]
CMD ["lambda_function.lambda_handler"]
