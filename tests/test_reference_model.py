import importlib.util
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT / "project"


def load_reference_model():
    module_path = PROJECT / "project.py"
    spec = importlib.util.spec_from_file_location("project_reference", module_path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


model = load_reference_model()


def read_input(name):
    return list(map(int, (PROJECT / name).read_text().split()))


def run_pipeline(values):
    numbers = [model.to_binary(model.clamp(n)) for n in values]
    numbers = model.bubble_sort(numbers)
    return numbers, model.median(numbers), model.average(numbers)


def test_clamp_limits():
    assert model.clamp(-40000) == -32768
    assert model.clamp(-32769) == -32768
    assert model.clamp(-32768) == -32768
    assert model.clamp(32767) == 32767
    assert model.clamp(32768) == 32767
    assert model.clamp(40000) == 32767


def test_to_binary_two_complement_edge_cases():
    assert model.to_binary(0) == 0
    assert model.to_binary(32767) == 0x7FFF
    assert model.to_binary(-1) == 0xFFFF
    assert model.to_binary(-2) == 0xFFFE
    assert model.to_binary(-32768) == 0x8000
    assert model.to_binary(32768) == 32768


def test_bubble_sort_orders_values():
    assert model.bubble_sort([5, 1, 4, 2, 8]) == [1, 2, 4, 5, 8]
    assert model.bubble_sort([3, 3, -1, 0]) == [-1, 0, 3, 3]
    assert model.bubble_sort([]) == []


def test_median_odd_and_even():
    assert model.median([1, 2, 3]) == 2
    assert model.median([1, 2, 3, 4]) == 2
    assert model.median([0, 42, 123, 32767, 32768, 32768]) == 16445


def test_average_integer_division():
    assert model.average([1, 2, 3, 4]) == 2
    assert model.average([0, 42, 123, 32767, 32768, 32768]) == 16411


def test_pipeline_against_test_in():
    numbers, med, avg = run_pipeline(read_input("test.in"))
    assert numbers == [12345]
    assert med == 12345
    assert avg == 12345


def test_pipeline_against_test2_in():
    numbers, med, avg = run_pipeline(read_input("test2.in"))
    assert numbers == [0, 42, 123, 32767, 32768, 32768]
    assert med == 16445
    assert avg == 16411
