draw_set_colour(c_white)

draw_set_font(fnt_title)
draw_text(100,80,"Game Over")

draw_set_font(fnt_header)
var total_score = 10000 - global.frame_counter
draw_text(200,80,"Final Score: "+string(total_score))

//wpm
draw_set_font(fnt_header)
draw_set_color(c_white);

draw_text(20, 20, "Final WPM: " + string(round(global.final_wpm)));
