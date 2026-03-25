#!/usr/bin/zsh

NO_FORMAT="\033[0m"
C_GREEN="\033[38;5;2m"
C_RED="\033[38;5;9m"
root=$PWD

if [ ! -d "mods/" ]; then
    echo "${C_RED}[!] No '$PWD/mods/' directory!${NO_FORMAT}"
    exit -1
fi

if [ -z "$(ls -A mods/)" ]; then
    echo "${C_RED}[!] No archives in '$PWD/mods/' directory!${NO_FORMAT}"
fi

for mod_path in "$root/mods/"*; do
    [[ -f "$mod_path" ]] || continue

    only_dirname="${mod_path:r}"
    only_ext="${mod_path:e}"
    filename="${mod_path:t}"

    mkdir -p "$only_dirname"
    cp "$mod_path" "$only_dirname/"

    # subshell trick
    (
        cd "$only_dirname" || exit
        
        extractor_command=""
        extractor_args=""

        case "$only_ext" in
            ("7z")
                extractor_command="7z"
                extractor_args="x"
            ;;
            ("zip")
                extractor_command="unzip"
                extractor_args=""
            ;;
            ("rar")
                extractor_command="unrar"
                extractor_args="x"
            ;;
        esac

        if [[ -n "$extractor_command" ]]; then
            $extractor_command $extractor_args "$filename"
        fi
        
        for sub_dir in *; do
            [[ "$sub_dir" == "$filename" ]] && continue
            [[ -d "$sub_dir" ]] || continue

            tmp_path=$(readlink -f "$sub_dir")
            echo "data=\"$tmp_path\"" >> "$root/config.txt"
        done
    )
done

echo "${C_GREEN}[✓] Paths generated to '$PWD/config.txt' file.${NO_FORMAT}"