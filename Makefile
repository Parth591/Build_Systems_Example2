depends= main.o ui.o sensor.o

hello: $(depends)
	g++ $(depends) -o hello
%.o: src/%.cpp
	g++ -Iinclude -c $< -o $@

.PHONY: clean
clean:
	rm -rf $(depends)