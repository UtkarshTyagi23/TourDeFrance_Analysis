# BT 5110 Project: Tour de France-2025  
**Group 36**

| Full Name | Matriculation Number |
|----------|----------------------|
| Woraphon Trangpanich | A0318040U |
| Phang Beng Keong | A0028103X |
| Arch Akaraborworn | A0318982N |
| Utkarsh Tyagi | A0318627X |

---

## Introduction

In this project, we develop a complete data workflow for the Tour de France 2025. We began by designing an ER diagram that captures all entities and constraints specified in the application description. The model was then translated into a normalized relational schema, implemented in PostgreSQL, and populated using SQL scripts.

Subsequently, we built an analytical dashboard to support OLAP-style exploration of the race data, including rider and team performance, stage results, and country participation.

This report presents the modelling decisions, database implementation, and analytical insights produced across the project.

---

## Task 1: Entity-Relationship Diagram
The ER diagram is provided as part of the project documentation.

---

## Task 2: Relational Schema & Normalization

The ER model was translated into a normalized relational schema that adheres to functional dependency rules and normalization principles. The final schema consists of seven relations:

- Country
- Location
- Stage
- Team
- Rider
- Participation
- Exit

Natural primary keys were selected to reflect stable real-world identifiers and avoid unnecessary surrogate keys.

---

## Task 3: Dashboard Design for OLAP Queries

### Dashboard E2: Stage in Focus
This dashboard highlights a selected stage and displays rider and team performance. It includes top 10 riders per team and adjusted times.

**Key Insights:**
- Mountain stages show a more stretched-out field.
- UAE Team Emirates and Visma–Lease a Bike dominate the top 10.

---

### Dashboard E6: Speed as a Simple Ratio
Computed speed (km/h) using stage length and rider time.

**Insight:**
- Mountain stages show a much wider speed gap between top and bottom riders compared to flat stages.

---

### Dashboard E7: Bonus, Penalties & Counterfactuals
Analyzes the impact of bonuses and penalties on rankings.

**Insight:**
- Rankings remained mostly unchanged despite bonuses/penalties.

---

### Dashboard E8: Participation by Nation
Shows number of teams and riders per country, with detailed rider lists.

**Insight:**
- France has the most riders and teams.

---

### Dashboard E9: National Outcomes
Compares nations by podium finishes and top rankings.

**Insight:**
- Slovenia, Belgium, and Denmark dominate podium finishes.

---

### Dashboard E14: Top-ten Intensity by Team
Analyzes top-10 finishes by team.

**Insight:**
- Visma–Lease a Bike outperforms all teams with the highest number of top 10 results.

---

## Task 4: Star Schema vs Normalized Schema

### Key Results:
- Star schema improved query performance significantly.
- Star schema retains all riders even when country data is missing.
- Normalized schema is better for transactional integrity but slower for analytics.

---

## Annexure
**1.1 Relation Schema Design SQL Code (Task 2)**

(Refer to the annexure section in the project report)

