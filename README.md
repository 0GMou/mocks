<div align="center">

<img src="https://raw.githubusercontent.com/0GMou/platform/main/brand/banner.svg" alt="" width="100%">

# Fake certifications, real tests

The fictional catalog that the application is tested with.<br>
Nothing in it corresponds to a real certification.

[![CI](https://img.shields.io/github/actions/workflow/status/0GMou/mocks/ci.yml?branch=main&style=flat-square&label=tests&labelColor=181818)](https://github.com/0GMou/mocks/actions/workflows/ci.yml?query=branch%3Amain)
[![License](https://img.shields.io/github/license/0GMou/mocks?style=flat-square&label=license&labelColor=181818&color=d1121c)](LICENSE)

**English** · [Español](README.es.md)

[Try it](#try-it) · [Content](#content) · [The application](https://github.com/0GMou/platform)

</div>

## Try it

In the [application](https://github.com/0GMou/platform#get-started), open **Catalog**, choose **Link a catalog** and enter:

```text
https://github.com/0GMou/mocks
```

It is linked like any third-party catalog. If you do not want to create machines yet, start with “Cartography of Lumen” (`reading-room`). If you want a lab, try “The lighthouse of Cantil” (`lighthouse`).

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

See the [contribution rules](https://github.com/0GMou/platform/blob/main/CONTRIBUTING.md) and the [security policy](https://github.com/0GMou/platform/blob/main/SECURITY.md), shared by the four repositories of the project.

## License

[GNU AGPL 3.0](LICENSE).
