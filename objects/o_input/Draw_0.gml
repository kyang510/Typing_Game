draw_self()
draw_set_colour(c_white)

draw_set_font(fnt_title)
draw_text(100,80,"Tying Game")

draw_set_font(fnt_header)
draw_text(110,200,"Type Fast")

draw_text(900,80,"Score; ")
draw_text(900,130,string(words_completed) + " /" + (word_limit))

draw_set_font(fnt_title)
draw_text(goal_word_x,300,word_string)

draw_set_color(c_white)
draw_text(20, 20, "WPM: " + string(round(wpm)))
draw_text(20, 40, "Words: " + string(words_completed) + "/" + (word_limit))


//gameover
draw_set_colour(word_color)
draw_text(input_word_x,y+15,input_string)
