#include "funcs.h" 

int main(void) {
	const auto a = 4;
	const std::string str = GetMessage();

	std::cout << str << std::endl;
	PrintResult([=]() { return a + str.length(); });
}