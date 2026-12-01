#!/usr/bin/env bash
set -euo pipefail

# فحص التحليل الثابت، الاختبارات، وإعادة توليد json_serializable.
dart analyze
flutter test
scripts/test-json-serializable-regeneration.sh
