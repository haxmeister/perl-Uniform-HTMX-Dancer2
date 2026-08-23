# Uniform::HTMX::Dancer2

[![CPAN version](https://badge.fury.io/pl/Uniform-HTMX-Dancer2.svg)](https://metacpan.org/pod/Uniform::HTMX::Dancer2)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A lightweight, seamless HTMX integration plugin for [Dancer2](https://metacpan.org/pod/Dancer2) applications, built on the `Uniform::HTMX` specification.

---

## Features

* **Zero-Boilerplate Inspection:** Quickly check if a request came from HTMX via `is_htmx`.
* **Clean Response Mutators:** Easily set `HX-Trigger`, `HX-Retarget`, `HX-Redirect`, and other HTMX response headers.
* **Unified API:** Shared engine with `Uniform::HTMX` across PSGI, PAGI, and Mojolicious ecosystems.

---

## Installation

Install directly from CPAN using `cpanm`:

```bash
cpanm Uniform::HTMX::Dancer2
