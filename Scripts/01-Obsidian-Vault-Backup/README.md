### The script idea is simple so far:
I have a specific directory, say: ~/Documents/ObsidianVault. I usually like to keep backups of every day to day updated I do in it. simply just copy the whole directory in a backup directory like: ~/Documents/BKP, right?

well, that was the plan till I realized these problems:
- Backups accumulation
- Unassigned date to the backups
- Manual backup is not reliable
- It is just an extra friction that I can just avoid AND learn bash with it!

---
#### so, I have started learning bash, and automating my backup along the way:

I have learned the *Shebang*, it tells the system which interpreter runs the script, and it's about predictability, security and portability.
#!/data/data/com.termux/files/usr/bin/bash

I understood how to define a variable `Variable="object"` and how to call it back later `printf '%s\n' "$Variable"`.

I realized that spaced names might affect bash if there was any, and why quoting is essential on all the variable callings.

along the way, I found that `printf` is more loved than `echo` cause its output is more predictable, and I will mainly use it and learn its syntax moving forward.

I had to understand if, what does it mean and what are the conditions and whatsoever. also that for conditions we use [[ CONDITION ]] and some logic parameters like `!` is a NOT or OPPOSITE and `||`is OR.

two of the main exit codes, 0 for success and 1 for failure. and how to utilize them in my scripts.

commands' output assigning to a variable, just like `date +"%Y-%m-%d_%H-%M-%S"` and usage of `$()`.

arrays, and how simple they are once broken down. assigning arrays to variables is mainly a usage of `Variable=("A" "B" "C")`. calling arrays is like calling objects, but with extra `{}`, which is like: `${Variable}`, but arrays countain more than one object so you need to tell it what is it that you exactly need using `[]` in a zero based counting, meaning that the first object is `${Variable[0]}` and the second object is `${Variable[1]}` and so on. and if I ever need the count, I simple use two extra symbols, `#` which asks for "how many?" and between the `[]` I use `@` which stands for ALL.

so, when I type `${#Variable[@]}` it is like saying: "how many objects are listed in the whole array?"

I have understood that to array objects of a directory, `ls` is not always reliable, so we use globs. `Variable=("path/to/dir/"*)`. and there is a catch, if bash sees that directory as empty someday, it will fall back to the path itself, `/path/to/dir/*` itself, that's why we enable the shell options like: `shopt -s nullglob`, it sets the array as empty instead of doing it as the path itself.

understood the usage of `mapfile` which combining it with output directing `< <()` can be really helpful of "array-ing" outputs, it reads lines from standard input into array elements.

also, went by "for loops," so there is two types so far, a simple, unlimited one: `for Variable in "$Variables";do` and the specific one: `for (( Start; Condition to stop; Action done )); do`.

and for sure, comments with tags `#` and paths with `/`, pipelines `|` and standard outpus for sure.
