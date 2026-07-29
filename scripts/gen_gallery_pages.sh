
md_files_dir=$1;
source_files_dir=$2;
publish_dir=$3;

for file in ${source_files_dir}/*.d; do
    filename=`basename $file`;
    ext="${filename##*.}";
    name="${filename%.*}";
    publish_name="${name//_/-}"
    cat "${md_files_dir}/${name}.md" > $publish_dir/${publish_name}.md
    echo >>  $publish_dir/${publish_name}.md
    echo '```d' >> $publish_dir/${publish_name}.md
    cat "$file" >> $publish_dir/${publish_name}.md
    echo '```' >> $publish_dir/${publish_name}.md
done
