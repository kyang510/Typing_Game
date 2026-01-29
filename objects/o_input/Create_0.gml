randomize()

//data 

data_arr = ["the","is","place"]

array_push(data_arr,"yes")
array_push(data_arr,"hello")
array_push(data_arr,"person")
array_push(data_arr,"sex")
array_push(data_arr,"world")
array_push(data_arr,"name")
array_push(data_arr,"random")
array_push(data_arr,"was")
array_push(data_arr,"there")
array_push(data_arr,"monkey")
array_push(data_arr,"while")
array_push(data_arr,"yesterday")
array_push(data_arr,"today")
array_push(data_arr,"yes")
array_push(data_arr,"change")
array_push(data_arr,"boom")
array_push(data_arr,"zoomer")
array_push(data_arr,"gone")
array_push(data_arr,"lizard")
array_push(data_arr,"after")
array_push(data_arr,"remember")
array_push(data_arr,"viz")
array_push(data_arr,"media")


// game varables

global.frame_counter = 0
words_completed = 0
input_string= " "
word_string= " "
word_limit = "20"

//funtion

function array_remove(arr,index){
	var temp_arr = []
	for (var i = 0;i < array_length(arr);i++){
		if index != i {
			array_push(temp_arr,arr[i])
		}
	}
	return temp_arr
}

//text

finished_typing = true
word_color = c_white

add_letter = false

goal_word_x = 0
input_word_x = 0

draw_set_font(fnt_title)
char_width = string_width("i")

//wpm
start_time_ms = current_time
elapsed_seconds = 0
wpm = 0
frame_counter = 0 
