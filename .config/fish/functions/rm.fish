function rm --description 'Move files to trash using trashy'
    set -l files
    for arg in $argv
        switch $arg
            case '--'
                set -a files $argv[(math (contains -i -- -- $argv) + 1)..-1]
                break
            case '-*'
                continue
            case '*'
                set -a files $arg
        end
    end
    
    if test (count $files) -eq 0
        echo "rm: missing operand" >&2
        return 1
    end
    
    trashy put $files
end
