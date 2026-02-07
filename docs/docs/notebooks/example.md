# E2E Example

This notebook demonstrates the data ingestion, feature engineering, and scoring pipeline for a fixed-income fund recommendation system.

This illustrates the steps in our pipeline and explains the recommendation method.


**Highlights:**

- Interpretable and flexible knowledge-based recommendation system.
- Config-driven pipeline from YAML




```python
%load_ext autoreload
%autoreload 2
```

    The autoreload extension is already loaded. To reload it, use:
      %reload_ext autoreload


## Quick check

Run a quick sanity check to ensure the package is importable and that basic helpers (like `hello()`) work as expected. This is useful to confirm the development environment is set up correctly before running heavier pipeline steps.


```python
from xplat import hello

# This will print to the notebook output
hello()
```


<pre style="white-space:pre;overflow-x:auto;line-height:normal;font-family:Menlo,'DejaVu Sans Mono',consolas,'Courier New',monospace">Hello from xplat!
</pre>


