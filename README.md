# Yelp Review Analysis | Customer Experience & VOC

**SQL · Python (pandas / SQLite / SciPy) · Tableau**

Yelp 리뷰 데이터를 활용해 고객 평점, 리뷰 반응(`useful`), 업체별 경험 차이와 반복 불만 유형을 분석한 개인 프로젝트입니다. 기술적 탐색을 넘어 **고객 경험의 문제를 정의하고 개선 우선순위를 탐색**하는 데 초점을 맞췄습니다.

## Key questions

1. 평점 수준에 따라 리뷰의 `useful` 반응은 달라지는가?
2. 리뷰 수가 많거나 영향력 있는 사용자의 평가에서 어떤 특징이 보이는가?
3. 저평점 리뷰에 반복적으로 등장하는 불만 유형은 무엇인가?
4. 월별 평균 평점에서 추가 조사가 필요한 변동은 있는가?

## Analysis workflow

- **SQL / SQLite:** 평점 분포, 도시·업체별 리뷰와 평점, 사용자별 활동·반응 지표 탐색
- **Python / pandas:** 데이터 전처리 및 SQL 분석 재현, 리뷰·업체·사용자 분석
- **Statistical test:** 저평점(1–2점)과 고평점(4–5점) 리뷰의 `useful` 평균 차이에 Welch t-test 적용
- **VOC / Pareto:** 팬 수 기준으로 선정한 사용자의 저평점 리뷰에서 키워드 기반 불만 유형 추출 및 누적 비중 분석
- **Monthly monitoring:** 월별 평균 평점과 경험적 관리한계(월별 평균 ± 3×표준편차)를 비교
- **Tableau:** 탐색 결과를 시각화하기 위한 워크북 작성

## Findings

- 저평점 리뷰와 고평점 리뷰의 `useful` 평균은 통계적으로 유의한 차이를 보였습니다(노트북 기록 p ≈ 1.85×10⁻¹⁹⁷). **유의성은 인과관계를 뜻하지 않습니다.**
- 키워드 기반 VOC 분류에서 서비스·품질·대기·주문 관련 4개 유형이 전체 분류 언급의 약 **82.93%**를 차지했습니다. 하나의 리뷰가 여러 유형에 중복 포함될 수 있습니다.
- 월별 평점 분석에서는 **2008년 8월**을 추가 검토할 구간으로 선정했습니다. 이 관리한계는 간단한 탐색용 기준으로, 엄밀한 통계적 공정관리 한계로 해석하면 안 됩니다.


## Tableau dashboard screenshots

### 1. Rating distribution & review usefulness
![Rating distribution and usefulness](images/yelp_stars_view.png)

별점별 리뷰 분포와 평균 `useful` 반응을 비교하고, 저평점(1–2점)과 고평점(4–5점) 그룹 간 차이에 대한 통계 검정 결과를 함께 표시했습니다.

### 2. Business-level review exploration
![Business-level review analysis](images/yelp_rate.png)

업체별 표본 리뷰 수와 평균 별점의 관계, 팁 수 상위 업체를 탐색했습니다. 표본 기반 시각화이며 업체 전체에 대한 대표성은 보장하지 않습니다.

### 3. VOC Pareto analysis
![VOC Pareto analysis](images/yelp_voc_analysis.png)

키워드 기반 불만 유형 분류와 누적 비중을 시각화했습니다. 서비스·품질·대기·주문 유형이 전체 분류 언급의 약 82.9%를 차지합니다. 중복 집계가 가능하며 개선 제안은 가설 수준입니다.

## Repository structure

```text
notebooks/02_eda_python.ipynb   # EDA, statistical test, VOC, monthly rating analysis
sql/03_analysis_queries.sql     # MySQL exploratory queries
tableau/                       # Tableau workbook
```

## Reproducing the notebook

1. [Yelp Open Dataset](https://business.yelp.com/data/resources/open-dataset/)의 이용 조건을 확인하고 데이터를 준비합니다.
2. `data/processed/` 아래에 `business_sample.csv`, `reviews_sample.csv`, `users_sample.csv`를 놓습니다. 선택적으로 `tips_sample.csv`, `checkins_sample.csv`도 사용할 수 있습니다.
3. `pandas`, `matplotlib`, `seaborn`, `scipy`, `jupyter`를 설치하고 `notebooks/02_eda_python.ipynb`를 실행합니다.

**Reproducibility note:** 이 저장소에는 분석에 사용된 샘플 CSV와 샘플링 코드가 포함되어 있지 않습니다. 따라서 공개 원본 데이터를 내려받는 것만으로 동일한 수치가 자동 재현되지는 않습니다. 노트북의 결과 출력은 공개 전 제거했으며, 위 수치는 분석 당시 기록된 결과입니다.

## Limitations

- 표본 및 시점에 따른 선택 편향이 있을 수 있으며, `useful`은 고객 만족도의 직접 지표가 아닙니다.
- VOC 유형은 영어 키워드 규칙에 따른 탐색적 분류로, 오분류와 중복 분류 가능성이 있습니다.
- Tableau 워크북은 로컬 데이터 연결을 다시 지정해야 열릴 수 있습니다.

**Data source:** [Yelp Open Dataset](https://business.yelp.com/data/resources/open-dataset/)
