//extern "C" long write(int, const void*, unsigned long);
int main() {
    const char msg[] = "hello world";
    write(1, msg, sizeof(msg)-1); // file descriptor 1 = stdout
    return 0;
}
