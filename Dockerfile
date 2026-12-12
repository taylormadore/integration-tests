FROM registry.access.redhat.com/ubi9/python-39@sha256:dde6fefffb5437a4533546b47470e74d3238abcf1bf750de4ee6ab6982874c1e

# Test disabled network access
RUN if curl -IsS www.google.com; then echo "Has network access!"; exit 1; fi

WORKDIR /opt/test_package_cachi2
COPY . .

RUN pip install -r requirements.txt

CMD ["python", "/opt/test_package_cachi2/src/test_package_cachi2/main.py"]
