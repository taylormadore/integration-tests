FROM registry.access.redhat.com/ubi9/python-39@sha256:664f47e83f27bf21bf7cd1b6c204a83de39df4495bfa7efea489d9e0c4382ac8

# Test disabled network access
RUN if curl -IsS www.google.com; then echo "Has network access!"; exit 1; fi

WORKDIR /opt/test_package_cachi2
COPY . .

RUN pip install -r requirements.txt

CMD ["python", "/opt/test_package_cachi2/src/test_package_cachi2/main.py"]
