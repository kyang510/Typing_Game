if finished_typing{
	input_string = ""
	word_color = c_white
	
	var word_index = irandom(array_length(data_arr)-1)
	word_string = data_arr[word_index]
	data_arr = array_remove(data_arr,word_index)
	
	var letter_count = string_length(word_string)
	goal_word_x = (room_width - (letter_count * char_width))/2
	
	finished_typing = false
}

if add_letter{
	if string_length(input_string)<100{
		var new_key = string_lower(keyboard_lastchar)
		if new_key >= "a" and new_key <="z"{
			input_string += new_key
			add_letter = false
		}
		else{
			add_letter = false
		}
		var word_snippet = string_copy(word_string,1,string_length(input_string))
		if input_string != word_snippet{
			word_color = c_red
		}
	}
	else{
		add_letter = false
	}

}

//backspace

if keyboard_check(vk_backspace){
	word_color = c_white
	input_string = ""
	add_letter = false
}



var input_letter_count = string_length(input_string)
input_word_x = (room_width - (input_letter_count * char_width))/2
	
//game logic
	
if string_length(input_string) >= string_length(word_string){
	if input_string	== word_string{
		words_completed++
		finished_typing = true
		input_string = ""
	}
}

if words_completed >= word_limit{
	room_goto(GameOver)

}

//wpm calc

elapsed_seconds = (current_time - start_time_ms) / 1000;

if (elapsed_seconds > 0) {
    wpm = (words_completed / elapsed_seconds) * 60;
} else {
    wpm = 0;
}

if words_completed >= word_limit {
    elapsed_seconds = (current_time - start_time_ms) / 1000;
    if (elapsed_seconds > 0) {
		global.final_wpm = (words_completed / elapsed_seconds) * 60;

    } else {
        global.final_wpm = 0
    }
    room_goto(GameOver)
}

global.frame_counter++