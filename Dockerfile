FROM registry.access.redhat.com/ubi9/python-39@sha256:389dd1f7e774488387e25b821e49c9b35ce2b79b185784b590d041e834240815

# Test disabled network access
RUN if curl -IsS www.google.com; then echo "Has network access!"; exit 1; fi

WORKDIR /opt/test_package_cachi2
COPY . .

RUN pip install -r requirements.txt

CMD ["python", "/opt/test_package_cachi2/src/test_package_cachi2/main.py"]
