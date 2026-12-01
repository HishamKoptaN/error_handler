#!/usr/bin/env bash
set -euo pipefail

# إعادة توليد json_serializable والتحقق من خلو `dart analyze` من الملاحظات.
dart run build_runner build
dart analyze

if ! grep -q 'json_annotation: \^4.12.0' pubspec.yaml; then
  echo 'json_annotation must allow ^4.12.0 for json_serializable' >&2
  exit 1
fi

if ! grep -q 'unnecessary_null_in_if_null_operators: ignore' analysis_options.yaml; then
  echo 'unnecessary_null_in_if_null_operators must be ignored for generated json_serializable output' >&2
  exit 1
fi
