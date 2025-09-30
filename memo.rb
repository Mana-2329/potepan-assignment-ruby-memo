require "csv"

puts "1→新規でメモを作成する / 2→既存のメモを編集する"

memo_type = gets.to_i

if memo_type == 1
    puts "新規メモ作成！ファイル名を入力してください！"
    file_name = gets.chomp

    puts "内容を入力してください。ctrl+Dで保存します。"
    input_memo = $stdin.read
    memo = input_memo.chomp

    CSV.open("#{file_name}.csv", "w") do |csv|
    csv.puts [memo]
end

elsif memo_type == 2
    puts "既存のメモを編集!既存のファイル名を入力してください!"
    file_name = gets.chomp

    puts "追記する内容を入力してください。ctrl+Dで保存します。"
    input_memo = $stdin.read
    memo = input_memo.chomp

    CSV.open("#{file_name}.csv", "a") do |csv|
    csv.puts [memo]
end

    

else
    puts "1か2を入力してください。"

end