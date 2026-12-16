import unittest
import pandas as pd
from src.build import ROOT,clean

class TestResults(unittest.TestCase):
    def setUp(self):
        self.a=pd.read_csv(ROOT/'data/raw/attendance.csv')
        self.m=pd.read_csv(ROOT/'data/raw/marks.csv',dtype=str)
        self.r,self.exams,self.log=clean(self.a,self.m)
    def test_coverage(self):
        self.assertEqual((len(self.r),len(self.exams)),(60,180))
        self.assertEqual(self.log.rows_affected.tolist(),[1,1,1])
    def test_cutoff(self):
        self.assertEqual(self.r.low[:2].tolist(),[False,True])
    def test_grades_and_absence(self):
        self.assertEqual(self.r.grade[:7].tolist(),list('AAFFCBA'))
        self.assertEqual(self.r.absent[2],'Python')
    def test_ties(self):
        self.assertEqual(self.r['rank'][:2].tolist(),[1,1])
        self.assertEqual(self.r['rank'][2:30].min(),3)
    def test_invalid(self):
        for mark in ['101',None,'-1']:
            self.m.loc[4,'mark']=mark
            with self.assertRaises(ValueError):
                clean(self.a,self.m)
    def test_missing_exam(self):
        with self.assertRaises(ValueError):
            clean(self.a,self.m.drop(4))
