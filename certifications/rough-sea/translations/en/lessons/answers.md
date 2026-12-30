# When nobody answers

In a router there is no program of the application, so it looks at its console and waits for the greeting that the certification announces. Until then, it does not know if it has started.

The two routers of this block start well. What is wrong is what the certification says about them:

| Exercise | What has to be seen |
| --- | --- |
| The router takes more than one second | It says that a machine does not answer, because nothing starts in one second |
| The router does not greet as expected | It takes a few minutes, it says that a machine does not answer, and the detail has `radio` and the last thing that it wrote, `root@OpenWrt` |

The application may make the lab a second time before it gives up. No machine is left at the end.
