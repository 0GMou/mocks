# Test catalog

[Español](README.es.md)

Material for the automatic tests of the [application](https://github.com/0GMou/platform). Its certifications are fictional, change without notice and are of no use for studying.

## Content

| Certification | What it tests |
| --- | --- |
| `reading-room` | Theory, every kind of question and a test exam. No labs. Spanish, with a full English translation |
| `single-server` | One machine, linked exercises, a restart before checking and a practical exam. No theory or questions |
| `small-network` | Three machines, two networks, a full exam with report and forbidden tools. Also two machines joined by a link without addresses. English, partly translated into Spanish on purpose |
| `broken-start` | A machine that does not start or that nobody can enter, with only its console, and a mock exam. In Spanish, with an English translation |
| `other-environments` | A Windows machine whose disk the learner provides, a container and the account of the learner in AWS, with exercises that begin with something already made |
| `windows-office` | A Windows server, a client and a domain with both, installed from the ISO that the learner provides. Restarts while it is prepared |
| `network-devices` | Routers, a switch and two computers in Cisco Modeling Labs, with an exam of two labs. Spanish |
| `lighthouse` | What the others do not have: a syllabus, videos, notices, downloads and translated files, the new kinds of question, an exam by parts with its own times and a rest, an exercise that is checked in a clean machine, another one that is answered with what is found out and the page of a machine. English, with a full Spanish translation |
| `night-shift` | Practices, mock exams and tests that are drawn from a battery of exercises linked by states. Spanish |
| `shipyard` | What the others do not have in a Linux machine: data of the learner, record of what is done, accounts in detail, UDP ports, machines kept prepared, two clean machines at once, every variant of the questions and every type of image, video and sound. Spanish |
| `bare-rack` | An empty computer that is installed by the network from another one. Spanish |
| `many-disks` | Systems with other formats and packagings, one that starts with BIOS and three routers that only have a console. Spanish |
| `own-system` | A disk and an installer that the learner provides, of which only some exact files are admitted. Spanish |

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
