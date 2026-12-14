import os
from pathlib import Path
import pytest
from sqlalchemy import create_engine, text
from sqlalchemy.pool import NullPool

@pytest.fixture(scope='module')
def db():
    engine = create_engine(os.environ['COURSE_DB_URL'], poolclass=NullPool)
    with engine.connect() as conn:
        for statement in Path(__file__).with_name('setup.sql').read_text().split(';'):
            if statement.strip():
                conn.exec_driver_sql(statement)
        yield conn
    engine.dispose()

def test_volume(db):
    assert db.scalar(text('SELECT COUNT(*) FROM lab_src')) == 3

def test_curated_amounts(db):
    assert not db.execute(text('SELECT oid FROM lab_src WHERE amount IS NULL OR amount<0')).all()

def test_negative_control(db):
    assert db.execute(text('SELECT rid FROM lab_raw WHERE oid IS NULL')).scalars().all() == [3]
