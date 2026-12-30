# Test catalog

[Español](README.es.md)

Material for the automatic tests of the [application](https://github.com/0GMou/platform). Its certifications are fictional, change without notice and are of no use for studying.

## Content

| Certification | What it tests |
| --- | --- |
| `reading-room` | Theory, every kind of question and a test exam. No labs. Spanish, with a full English translation |
| `single-server` | One machine, linked exercises, a restart before checking, a program that changes in each attempt, an answer that is written, and two practical exams, one of them with three labs and a clock that can be stopped. No theory or questions. In Spanish, with an English translation |
| `small-network` | Three machines, two networks, a full exam with report and forbidden tools, and another that restarts everything before checking. Also a script that is checked in a clean machine, and two machines joined by a link without addresses. English, partly translated into Spanish on purpose |
| `broken-start` | Machines that do not start or that nobody can enter, with only their console: one alone, two at once next to another that is used as always, and two mock exams, one of them in a single machine. In Spanish, with an English translation |
| `other-environments` | A Windows machine whose disk the learner provides, a container and the account of the learner in AWS, with exercises that begin with something already made, others that delete or change it, and labs and mock exams that have to be refused |
| `windows-office` | A Windows server, a client and a domain with both, installed from the ISO that the learner provides. Restarts while it is prepared, every kind of check and step in Windows, a learner without administrator, a second disk, a web page, Hyper-V inside a machine, data of the learner and three exams |
| `network-devices` | Routers, switches, a firewall and computers in Cisco Modeling Labs, one lab with internet, and three mock exams. Spanish |
| `lighthouse` | What the others do not have: a syllabus, videos, notices, downloads and translated files, the new kinds of question, an exam by parts with its own times and a rest, written works with their translation, an exercise that is checked in a clean machine, another one that is answered with what is found out, the page of a machine and keys of the author that nobody else reads. English, with a full Spanish translation |
| `night-shift` | Practices, mock exams and tests that are drawn from a battery of exercises linked by states, also with questions and exercises in the same part, what did not come out solved before, and points with decimals. In Spanish |
| `shipyard` | What the others do not have in a Linux machine: data of the learner, record of what is done, accounts in detail, UDP ports, timers and sockets, machines kept prepared, two clean machines at once, exams by parts with machines that are shared or left behind, every variant of the questions, every type of image, video and sound, and the texts, links and file names that are less common. Spanish |
| `bare-rack` | Empty computers that start or are installed by the network from another one, with a mock exam. Spanish |
| `many-disks` | Systems with other formats, packagings, processors and ways to start, and network devices that only have a console, alone or next to a computer. Spanish |
| `own-system` | Disks and installers that the learner provides: with a list of admitted files, without it, with a download instead, or with several ways to give the same system. Spanish, with a full English translation |
| `crossroads` | Networks of every kind: ranges from /16 to /30, IPv6, a range of the internet, cables with two ends or with only one, a machine in four networks or in none, and labs with six and ten machines. Also several pages at once, one that only listens in 127.0.0.1, another one that counts with a cookie and those of a mock exam, and Windows next to Debian. English |
| `rigging` | Every way of preparing, applying and checking in one or two Linux machines, also in containers: values with signs that mean something else, reused checks, clean machines with and without `apply`, records of programs, services and an exam with shared machines. In Spanish |
| `convoy` | Labs with two machines that are kept prepared: one with internet, three additional disks and services that need each other, which say goodbye before they are deleted, and another one that also fits in a container, with a free text of the learner, a user without permissions and a machine that nobody can enter. It also has translated image, sound and video, and a lesson with mistakes on purpose. English, with a full Spanish translation |
| `rough-sea` | What goes wrong on purpose or cannot even start: labs that do not fit, downloads that are not the announced ones, installations that fail or never end, a system that expires, routers that do not answer, preparations that fail or take too long, and what has to be given back before deleting. In Spanish, with a full English translation |
| `mixed-office` | Windows next to Linux, two servers without a domain in several networks and with a cable, a server without a desktop, another in Spanish, disks already installed, one with BIOS, and two systems that the application has to refuse. Spanish, with a full English translation |
| `far-harbour` | Several containers with their networks, pages and data, one with Alpine and one for another processor. Also machines that can be made in a cloud, and labs that some places have to refuse saying why. English, with a full Spanish translation |
| `bridge` | A machine and the account of the learner in AWS in the same lab: steps and checks on both sides, going back, a restart before checking and a mock exam. Spanish, with a full English translation |
| `loose-questions` | Only tests, without theory, labs or exams: every variant of the questions and of the variables, and the odd values of the card, the blocks and the syllabus. Spanish, with its card in English |
| `paper-exams` | Eleven mock exams without machines: from one minute to a week, odd scales, penalties, parts with their own time and rest, questions picked at random and a report. English, with one exam translated into Spanish |
| `many-tongues` | One text in six languages, with regions, another script and one that is written from right to left. Brazilian Portuguese, with some translations incomplete on purpose |
| `one-page` | The smallest one that there can be: a card and one lesson, with a table whose columns are aligned. English |

## What stands in for clouds and servers

Some environments cannot be used in every test, because they cost money or need a license. `servers/` has what answers instead of them, and nothing in it is a certification:

| Folder | What it behaves like |
| --- | --- |
| `servers/cloud` | AWS and Oracle Cloud |
| `servers/cml` | Cisco Modeling Labs |
| `servers/proxmox` | A server of Proxmox VE, with its own packages |

The [application](https://github.com/0GMou/platform/blob/main/docs/development.md#tests) says which test uses each one.

## Change something

After any change, run `validator index .` with the [validator](https://github.com/0GMou/standard#validator).

## Contributing and security

See the [contribution rules](https://github.com/0GMou/platform/blob/main/CONTRIBUTING.md) and the [security policy](https://github.com/0GMou/platform/blob/main/SECURITY.md).

## License

[GNU AGPL 3.0](LICENSE).
