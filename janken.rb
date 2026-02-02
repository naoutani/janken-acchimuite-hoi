def get_input(max_number)
  loop do
    print "数字を入力してください(0〜#{max_number})\n"
    input = gets.chomp

    if input.to_i.to_s == input && (0..max_number).include?(input.to_i)
      return input.to_i
    else 
      puts "不正な値です、もう一度入力してください"
    end
  end
end


def janken_hoi
  hands = ["グー", "チョキ", "パー"] 

  puts "じゃんけんスタート！"
  puts "0:グー, 1:チョキ, 2:パー 3:戦わない"

  my_hand = get_input(3)
  if my_hand == 3
    puts "ゲームを終了します"
    puts "=============================="
    exit
  end
  your_hand = rand(3)
  puts "ホイ！"
  
  puts "------------------------------"
  puts "あなた：#{hands[my_hand]}"
  puts "相手：#{hands[your_hand]}"
  puts "------------------------------"

  if my_hand == your_hand
    return :draw 
  elsif (my_hand == 0 && your_hand == 1) ||
        (my_hand == 1 && your_hand == 2) ||
        (my_hand == 2 && your_hand == 0) 
    return :win
  else
    return :lose
  end
end


def acchimuite_hoi(janken_result)
  directions = ["上", "下", "左", "右"]

  puts "あっち向いてホイスタート！"
  
  if janken_result == :win
    puts "あなたの指を向ける方向を選んでください"
    puts "0:上, 1:下, 2:左, 3:右"
    my_direction = get_input(3)
    your_direction = rand(4)
    puts "ホイ！"
    puts "------------------------------"
    puts "あなたの指：#{directions[my_direction]}"
    puts "相手の顔：#{directions[your_direction]}"
    puts "------------------------------"
  elsif janken_result == :lose
    puts "あなたの顔を向ける方向を選んでください"
    puts "0:上, 1:下, 2:左, 3:右"
    my_direction = get_input(3)
    your_direction = rand(4)
    puts "------------------------------"
    puts "あなたの顔：#{directions[my_direction]}"
    puts "相手の指：#{directions[your_direction]}"
    puts "------------------------------"
  end

  if my_direction == your_direction
    if janken_result == :win
      puts  "あなたの勝ちです！！おめでとうございます！！"
      return true
    else
      puts "あなたの負けです..."
      return true
    end
  else 
    puts "勝敗がつきませんでした...もう一度じゃんけんからスタート！"
    return false
  end
end


puts "=============================="
puts "\nあっち向いてホイ ゲームを始めます"
loop do
  result = janken_hoi

  case result
  when :win
    puts "じゃんけんに勝ちました！次はあっち向いてホイです！"
    puts "\n=============================="
    puts "\n"
  when :lose
    puts "じゃんけんに負けました！次はあっち向いてホイです！"
    puts "\n=============================="
    puts "\n"
  when :draw
    puts "あいこです！もう一度じゃんけんをします！"
    puts "\n=============================="
    puts "\n"
    next
  end
  
  game_ended = acchimuite_hoi(result)

  if game_ended == true
    break 
  end
end