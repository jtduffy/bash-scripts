#!/bin/bash

# New Relic specific script that will take a weave violation as a script parameter,
# search the list defined below and curl and display the appropriate markdown
# file to the terminal (via less).
#
# If the supplied parameter matches more than one weave violation, the script will
# simply dump the weave violation and the associated github raw URL to the terminal.
# For example:
# ./weavev CLINIT
#
# CLINIT_FIELD_ACCESS_VIOLATION.md
# https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLINIT_FIELD_ACCESS_VIOLATION.md
#
# CLINIT_MATCHED_FIELD_MODIFICATION_UNSUPPORTED.md
# https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLINIT_MATCHED_FIELD_MODIFICATION_UNSUPPORTED.md
# 
# CLINIT_METHOD_ACCESS_VIOLATION.md
# https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLINIT_METHOD_ACCESS_VIOLATION.md

VIOLATION_MAP="BOOTSTRAP_CLASS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/BOOTSTRAP_CLASS.md
CLASS_ACCESS_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_ACCESS_MISMATCH.md
CLASS_EXTENDS_ILLEGAL_SUPERCLASS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_EXTENDS_ILLEGAL_SUPERCLASS.md
CLASS_IMPLEMENTS_ILLEGAL_INTERFACE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_IMPLEMENTS_ILLEGAL_INTERFACE.md
CLASS_MISSING_REQUIRED_ANNOTATIONS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_MISSING_REQUIRED_ANNOTATIONS.md
CLASS_NESTED_IMPLICIT_OUTER_ACCESS_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_NESTED_IMPLICIT_OUTER_ACCESS_UNSUPPORTED.md
CLASS_NESTED_NONSTATIC_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_NESTED_NONSTATIC_UNSUPPORTED.md
CLASS_WEAVE_IS_INTERFACE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLASS_WEAVE_IS_INTERFACE.md
CLINIT_FIELD_ACCESS_VIOLATION.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLINIT_FIELD_ACCESS_VIOLATION.md
CLINIT_MATCHED_FIELD_MODIFICATION_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLINIT_MATCHED_FIELD_MODIFICATION_UNSUPPORTED.md
CLINIT_METHOD_ACCESS_VIOLATION.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/CLINIT_METHOD_ACCESS_VIOLATION.md
ENUM_NEW_FIELD.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/ENUM_NEW_FIELD.md
EXPECTED_NEW_FIELD_ANNOTATION.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/EXPECTED_NEW_FIELD_ANNOTATION.md
FIELD_ACCESS_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_ACCESS_MISMATCH.md
FIELD_FINAL_ASSIGNMENT.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_FINAL_ASSIGNMENT.md
FIELD_FINAL_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_FINAL_MISMATCH.md
FIELD_PRIVATE_BASE_CLASS_MATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_PRIVATE_BASE_CLASS_MATCH.md
FIELD_SERIALVERSIONUID_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_SERIALVERSIONUID_UNSUPPORTED.md
FIELD_STATIC_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_STATIC_MISMATCH.md
FIELD_TYPE_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/FIELD_TYPE_MISMATCH.md
ILLEGAL_CLASS_NAME.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/ILLEGAL_CLASS_NAME.md
INCOMPATIBLE_BYTECODE_VERSION.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INCOMPATIBLE_BYTECODE_VERSION.md
INIT_ILLEGAL_CALL_ORIGINAL.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INIT_ILLEGAL_CALL_ORIGINAL.md
INIT_NEW_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INIT_NEW_UNSUPPORTED.md
INIT_WEAVE_ALL_NO_OTHER_INIT_ALLOWED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INIT_WEAVE_ALL_NO_OTHER_INIT_ALLOWED.md
INIT_WEAVE_ALL_WITH_ARGS_PROHIBITED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INIT_WEAVE_ALL_WITH_ARGS_PROHIBITED.md
INIT_WITH_ARGS_INTERFACE_MATCH_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INIT_WITH_ARGS_INTERFACE_MATCH_UNSUPPORTED.md
INVALID_REFERENCE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/INVALID_REFERENCE.md
LANGUAGE_ADAPTER_VIOLATION.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/LANGUAGE_ADAPTER_VIOLATION.md
METHOD_ACCESS_MISMATCH.md: httpshttps://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_ACCESS_MISMATCH.md
METHOD_BASE_CONCRETE_WEAVE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_BASE_CONCRETE_WEAVE.md
METHOD_CALL_ORIGINAL_ALLOWED_ONLY_ONCE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_CALL_ORIGINAL_ALLOWED_ONLY_ONCE.md
METHOD_CALL_ORIGINAL_ILLEGAL_RETURN_TYPE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_CALL_ORIGINAL_ILLEGAL_RETURN_TYPE.md
METHOD_EXACT_ABSTRACT_WEAVE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_EXACT_ABSTRACT_WEAVE.md
METHOD_INDIRECT_INTERFACE_WEAVE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_INDIRECT_INTERFACE_WEAVE.md
METHOD_MISSING_REQUIRED_ANNOTATIONS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_MISSING_REQUIRED_ANNOTATIONS.md
METHOD_NATIVE_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_NATIVE_UNSUPPORTED.md
METHOD_NEW_ABSTRACT_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_NEW_ABSTRACT_UNSUPPORTED.md
METHOD_NEW_CALL_ORIGINAL_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_NEW_CALL_ORIGINAL_UNSUPPORTED.md
METHOD_NEW_INVOKE_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_NEW_INVOKE_UNSUPPORTED.md
METHOD_NEW_NON_PRIVATE_UNSUPPORTED.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_NEW_NON_PRIVATE_UNSUPPORTED.md
METHOD_RETURNTYPE_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_RETURNTYPE_MISMATCH.md
METHOD_STATIC_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_STATIC_MISMATCH.md
METHOD_SYNTHETIC_WEAVE_ILLEGAL.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_SYNTHETIC_WEAVE_ILLEGAL.md
METHOD_THROWS_MISMATCH.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/METHOD_THROWS_MISMATCH.md
MISSING_ORIGINAL_BYTECODE.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/MISSING_ORIGINAL_BYTECODE.md
MULTIPLE_WEAVE_ALL_METHODS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/MULTIPLE_WEAVE_ALL_METHODS.md
NON_STATIC_WEAVE_INTO_ALL_METHODS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/NON_STATIC_WEAVE_INTO_ALL_METHODS.md
NON_VOID_NO_PARAMETERS_WEAVE_ALL_METHODS.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/NON_VOID_NO_PARAMETERS_WEAVE_ALL_METHODS.md
SKIP_IF_PRESENT.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/SKIP_IF_PRESENT.md
UNEXPECTED_NEW_FIELD_ANNOTATION.md: https://raw.githubusercontent.com/newrelic/newrelic-java-agent/refs/heads/main/newrelic-weaver/src/main/resources/com/newrelic/weave/violation/UNEXPECTED_NEW_FIELD_ANNOTATION.md"

if [ $# -eq 0 ]; then
  echo "usage: weavev <violation_name>"
  exit -1
else
  MATCHING_LINES=$(echo "$VIOLATION_MAP" | grep -i "$@")

  if [ -z "$MATCHING_LINES" ]; then
    echo "Error: violation name: '$@' not found." >&2
    exit 1
  fi

  MATCH_COUNT=$(echo "$MATCHING_LINES" | wc -l)

  if [ "$MATCH_COUNT" -gt 1 ]; then
    # Multiple matches found so just list the violations and associated URLs
    echo "$MATCHING_LINES" | awk -F': ' '{ print $1; print "" $2; print "" }'
  else
    # curl the URL of the only match
    URL=$(echo "$MATCHING_LINES" | grep -o "https://[^\"]*")
    curl -s "$URL" | less
  fi
fi
