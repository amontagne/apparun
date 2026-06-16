FROM python:3.12-slim-trixie

WORKDIR /apparun
COPY . .

RUN pip install -r requirements.txt; \
    python -m hatchling build; \
    pip install dist/*.whl --progress-bar off; \
    mkdir -p samples/impact_models

ENV APPARUN_IMPACT_MODELS_DIR=.

CMD streamlit run $STREAMLIT_RUN_ARGS
