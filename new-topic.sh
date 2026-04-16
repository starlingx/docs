#!/usr/bin/env bash

set -euo pipefail

# Show usage and exit
show_usage() {
    cat <<EOF
Usage: $0 <target_directory> [project_root]

Creates a new reStructuredText topic file with a unique filename.

Arguments:
  target_directory  Directory where the .rst file will be created
  project_root      Optional. Root directory for includes (defaults to current directory)

Example:
  $0 /path/to/docs
  $0 /path/to/docs /path/to/project
EOF
    exit 1
}

# Validate arguments
if [[ $# -lt 1 || $# -gt 2 ]]; then
    show_usage
fi

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_usage
fi

. $(pwd)/_utils.sh
if [[ -z ${utils_loaded+x} ]]; then echo "Could not load utilities"; exit 1; fi

check_util_deps uuidgen

# Validate target directory
if [[ ! -d "$1" ]]; then
    echo >&2 "Error: Target directory '$1' does not exist."
    exit 1
fi

readonly WD="$1"
readonly PROJECT_ROOT="${2:-.}"
readonly INCLUDEDIR="$PROJECT_ROOT/doc/source/_includes"
# max basename length *before* appending UUID
readonly MAX_LEN=62

# Simplified filename sanitization function
sanitize_filename() {
    local input="$1"
    local max_len="$2"
    local filename="$input"

    # Convert to ASCII, removing accents and non-ASCII chars
    filename=$(echo "$filename" | iconv -f utf8 -t ascii//TRANSLIT 2>/dev/null || echo "$filename")

    # Replace characters with abbreviations, adding dashes for word separation
    [[ "$filename" == *"&"* ]]  && filename="${filename//&/-and-}"
    [[ "$filename" == *"@"* ]]  && filename="${filename//@/-at-}"
    [[ "$filename" == *"+"* ]]  && filename="${filename//+/-pls-}"
    [[ "$filename" == *"%"* ]]  && filename="${filename//%/-pct-}"
    [[ "$filename" == *"#"* ]]  && filename="${filename//#/-hsh-}"
    [[ "$filename" == *"$"* ]]  && filename="${filename//$/-dlr-}"
    [[ "$filename" == *"!"* ]]  && filename="${filename//!/-excl-}"
    [[ "$filename" == *"?"* ]]  && filename="${filename//\?/-q-}"
    [[ "$filename" == *"*"* ]]  && filename="${filename//\*/-star-}"
    [[ "$filename" == *"/"* ]]  && filename="${filename//\//-sl-}"
    [[ "$filename" == *"\\"* ]] && filename="${filename//\\/-bsl-}"
    [[ "$filename" == *"|"* ]]  && filename="${filename//|/-pipe-}"
    [[ "$filename" == *":"* ]]  && filename="${filename//:/-coln-}"
    [[ "$filename" == *";"* ]]  && filename="${filename//;/-semi-}"
    [[ "$filename" == *"<"* ]]  && filename="${filename//</-lt-}"
    [[ "$filename" == *">"* ]]  && filename="${filename//>/-gt-}"
    [[ "$filename" == *"="* ]]  && filename="${filename//=/-eq-}"
    [[ "$filename" == *"("* ]]  && filename="${filename//(/-lp-}"
    [[ "$filename" == *")"* ]]  && filename="${filename//)/-rp-}"
    [[ "$filename" == *"["* ]]  && filename="${filename//\[/-lb-}"
    [[ "$filename" == *"]"* ]]  && filename="${filename//\]/-rb-}"
    [[ "$filename" == *"{"* ]]  && filename="${filename//{/-lc-}"
    [[ "$filename" == *"}"* ]]  && filename="${filename//}/-rc-}"

    # Clean up whitespace and convert to lowercase
    filename=$(echo "$filename" | tr '[:upper:]' '[:lower:]' | tr -s '[:space:]' '-')

    # Remove/replace remaining non-alphanumeric characters
    filename="${filename//[^a-z0-9-]/-}"

    # Clean up multiple consecutive hyphens
    filename=$(echo "$filename" | tr -s '-')

    # Remove leading/trailing hyphens
    filename="${filename#-}"
    filename="${filename%-}"

    # Handle empty filename
    if [[ -z "$filename" ]]; then
        filename="untitled"
    fi

    # Truncate if too long (leave room for UUID)
    if [[ ${#filename} -gt $max_len ]]; then
        filename="${filename:0:$max_len}"
        # Remove trailing hyphen if truncation created one
        filename="${filename%-}"
    fi

    echo "$filename"
}

ask_name () {

   message "`cat <<EOF

   You are about to create a new reStructuredText file in

   ${WD}

   If this is not what you want, press CTL-C to quit and change to the directory
   you want to create the file in.

   Enter a title for the new topic. The file name and topic label used for
   linking will be based on this value.


EOF`"


    while read -e -p 'Topic title: ' title ; do
      if [[ -z $title ]]; then
         continue
      else
         break
      fi
    done

}



ask_type () {

  message "`cat <<EOF

  Thanks. Now choose a topic type. Enter one of the following characters:

    t) A task topic. Will contain the outline of a procedure.
    i) An index.
    r) A reference topic. Will contain a minimal list-table definition.
    g) A minimal generic topic.
    f) A content fragment included in an rST file. Will be saved to doc/source/_includes.

EOF`"

    while read -p 'Topic type: ' -n1 input; do
       echo
       case $input in

           t|i|r|g|f)
              break
             ;;

           *)
             warn "\nEnter a valid value"
             continue
             ;;

        esac

    done

}

write_stub () {

   local outdir

   if [[ $input == "f" ]]; then
     outdir=$INCLUDEDIR
     # Ensure includes directory exists
     if [[ ! -d "$outdir" ]]; then
         mkdir -p "$outdir" || {
             echo >&2 "Error: Cannot create directory '$outdir'"
             exit 1
         }
     fi
   else
     outdir=$WD
   fi

   # Test for duplicate filename on path, though not likely
   if [[ -f "${outdir}/${filename}.${ext}" ]]; then
       warn "Warning: File already exists: ${outdir}/${filename}.${ext}"
       read -p "Overwrite? (y/N): " -n1 confirm
       echo
       [[ "$confirm" != "y" && "$confirm" != "Y" ]] && exit 1
   fi

   echo "$1" > "${outdir}/${filename}.${ext}"
   if [[ -f ${outdir}/${filename}.${ext} ]]; then
     confirmation "\nCreated ${outdir}/${filename}.${ext}"
     exit 0
   else
     exit 1
   fi

}


# Generate and validate UUID
myuuid=$(uuidgen 2>/dev/null) || {
    echo >&2 "Error: Failed to generate UUID"
    exit 1
}

# Validate UUID format and extract short version
if [[ ! "$myuuid" =~ ^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$ ]]; then
    echo >&2 "Error: Invalid UUID format: $myuuid"
    exit 1
fi

myuuid="${myuuid:24:35}"
if [[ -z "$myuuid" ]]; then
    echo >&2 "Error: Failed to extract UUID suffix"
    exit 1
fi

ask_name

strike=$(make_strike "${title}")

ask_type

filename=$(sanitize_filename "$title" "$MAX_LEN")
filename="${filename}-${myuuid}"

# Add index prefix if needed
[[ $input == "i" ]] && filename="index-${filename}"

# Set ext variable before sourcing template
if [[ $input == "f" ]]; then
    ext="rest"
    filepath="$INCLUDEDIR/${filename}.rest"
else
    ext="rst"
    filepath="$WD/${filename}.rst"
fi

CONTEXT_DIR="${BASH_SOURCE%/*}"
if [[ ! -d "$CONTEXT_DIR" ]]; then CONTEXT_DIR="$PWD"; fi

template_file="$CONTEXT_DIR/templates/topic-templates.txt"
if [[ ! -f "$template_file" ]]; then
    echo >&2 "Error: Template file '$template_file' not found."
    exit 1
fi

. "$template_file"

# Validate required template variable exists & write out
case $input in

   t)
     if [[ -z "${task:-}" ]]; then
         echo >&2 "Error: Template variable 'task' not found in $template_file"
         exit 1
     fi
     write_stub "${task}"
     ;;

   i)
     if [[ -z "${index:-}" ]]; then
         echo >&2 "Error: Template variable 'index' not found in $template_file"
         exit 1
     fi
     write_stub "${index}"
     ;;

   r)
     if [[ -z "${reference:-}" ]]; then
         echo >&2 "Error: Template variable 'reference' not found in $template_file"
         exit 1
     fi
     write_stub "${reference}"
     ;;

   g)
     if [[ -z "${topic:-}" ]]; then
         echo >&2 "Error: Template variable 'topic' not found in $template_file"
         exit 1
     fi
     write_stub "${topic}"
     ;;

   f)
     if [[ -z "${include:-}" ]]; then
         echo >&2 "Error: Template variable 'include' not found in $template_file"
         exit 1
     fi
     write_stub "${include}"
     ;;

   *)
     echo -e "$input not valid"
     ;;

esac
