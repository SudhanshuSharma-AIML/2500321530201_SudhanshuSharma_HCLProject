"""Class review for a synthetic, single-term student cohort."""
from pathlib import Path

import pandas as pd
import streamlit as st

st.set_page_config(page_title="Class review", page_icon="📚", layout="wide")
root = Path(__file__).resolve().parent
data = pd.read_csv(root / "data/clean/results.csv", dtype={"rank": "Int64"})
data["absent"] = data.absent.fillna("")
subjects = ["Python", "SQL", "Statistics"]

with st.sidebar:
    st.header("Class review")
    section = st.selectbox("Section", ["All", *sorted(data.section.unique())])
    cutoff = st.slider("Attendance threshold (%)", 0, 100, 75)
    st.caption("Students exactly at the threshold meet the attendance target.")
    st.divider()
    st.markdown("**Pilot grading rules**")
    st.write("Pass each subject at 40/100. An absence counts as zero. Attendance does not affect grades.")
    st.caption("A ≥ 80 average · B ≥ 60 · C below 60 · F if any subject fails. Only passing students receive a section rank.")

df = data.copy() if section == "All" else data[data.section == section].copy()
df["low"] = df.attendance_pct < cutoff
df["gap"] = (cutoff - df.attendance_pct).clip(lower=0)
both = df.low & ~df.passed
st.caption("PROJECT 12   /   EDUCATION     •     SYNTHETIC DATA")
st.title("Student performance & attendance")
st.write(f"**{int(both.sum())} students** fall below {cutoff}% attendance and failed at least one subject.")
cards = st.columns(4)
for card, label, value in zip(cards, ["Students", "Pass rate", "Mean attendance", "Below target"],
                               [len(df), f"{df.passed.mean():.1%}", f"{df.attendance_pct.mean():.1f}%", int(df.low.sum())]):
    card.metric(label, value, border=True)

overview, follow, individual = st.tabs(["Class overview", "Follow-up list", "Student details"])
with overview:
    left, right = st.columns(2)
    with left:
        st.subheader("Grades")
        grades = df.grade.value_counts().reindex(list("ABCF"), fill_value=0)
        st.bar_chart(grades.rename("Students"), color="#08796E", height=255)
    with right:
        st.subheader("Failed or absent by subject")
        counts = df[subjects].lt(40).sum()
        st.bar_chart(counts.rename("Students"), color="#B45324", height=255)
    st.subheader("Section toppers")
    st.caption("Students with the same highest passing total share first place.")
    winners = df.loc[df["rank"].eq(1), ["section", "student_id", "total", "grade", "attendance_pct"]]
    winners.columns = ["Section", "Student", "Total / 300", "Grade", "Attendance (%)"]
    st.dataframe(winners, hide_index=True, width="stretch")
with follow:
    choice = st.radio("Show", ["Below target", "Below target and failed", "Failed", "Everyone"], horizontal=True)
    mask = {"Below target": df.low, "Below target and failed": both,
            "Failed": ~df.passed, "Everyone": df.student_id.notna()}[choice]
    table = df.loc[mask].sort_values("attendance_pct")[["student_id", "section", "attendance_pct", "gap", "grade", "absent"]]
    table.columns = ["Student", "Section", "Attendance (%)", "Gap (percentage points)", "Grade", "Absent subjects"]
    st.caption(f"{len(table)} records · Lowest attendance first")
    st.dataframe(table, hide_index=True, width="stretch")
    st.download_button("Download filtered CSV", table.to_csv(index=False), "follow_up.csv", "text/csv")
with individual:
    sid = st.selectbox("Student ID", df.student_id.tolist())
    row = df.loc[df.student_id == sid].iloc[0]
    rank = "Unranked" if pd.isna(row["rank"]) else f"Rank {row['rank']}"
    st.subheader(f"{sid}  ·  Section {row.section}  ·  {rank}")
    st.write(f"Grade **{row.grade}** · Total **{row.total}/300** · Attended **{row.attended} of {row.held}** sessions")
    st.progress(float(row.attendance_pct / 100), text=f"Attendance {row.attendance_pct:.1f}%")
    if row.low:
        st.warning(f"{row.gap:.1f} percentage points below target.")
    st.dataframe(pd.DataFrame({"Subject": subjects, "Score / 100": [row[s] for s in subjects],
        "Result": ["Absent" if s in row.absent.split(", ") else "Pass" if row[s] >= 40 else "Fail" for s in subjects]}),
        hide_index=True, width="stretch")
st.caption("Source · Synthetic marks and attendance generated with seed 12. No real student records.")
