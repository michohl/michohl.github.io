---
title: "State of the Homelab 2026"
date: 2026-12-30T00:11:00-06:00
draft: false
resources:
- name: "featured-image"
  src: "featured-image.jpg"

tags: ["homelab"]

lightgallery: true
---

## Introduction

Hello and welcome to my year recap of what I've been doing in my Homelab. This post is a continuation (and hopefully yearly tradition!) of my post last year
[State of the Homelab 2025](https://pallid.dev/posts/state-of-the-homelab-2025/).

The goal here will be to document all the hardware in my lab, talk about the things I tried out this year, and commit to writing some ideas I have for next year.

I already wrote about a lot of the _why_ some things are the way that they are. So if something seems confusing here and you want to know more about the history
feel free to check out last year's post. Or if you want to chat about my irresponsible decisions feel free to [e-mail me](mailto:MichaelRT@pallid.dev) :)

I'll be honest, this year has been a real busy one for me. Between re-finishing my basement (for the second time!) and planning a wedding for next year I'm honestly
amazed when reflecting on how much I got done this year. There were a lot of nights where I started a project at 7PM thinking what I was trying would be a quick little
thing. Only then to find myself staring at my screen with bloodshot eyes at 2 AM furiously typing away searching for the release of sleep.

I had a lot of fun with trying new things this year and I'm excited to share what I've been up to. So without further ado lets jump into it!

## Current State of the Lab

I feel like the hardware side of things is much closer to my idealized vision. Last year things were much more cobbled together but now I finally have the hardware in
a somewhat sane place where I feel like I can leave things alone for the time being. I would say last year was the germination of my homelab. The phoenix slowly rising
from the ashes after my hardware was scaled back to almost nothing for so many years. In turn, this year was the beginning of getting hardware in a maintainable position
and starting to actually put it to work instead of letting it idle.

![diagram](images/homelab-diagram.png)

### Server Hardware

| Name | Case | Motherboard | CPU | Memory | GPU | Storage |
| :--  | :--  | :--         | :-- | :--    | :-- | :--     |
| Storage Server | [PLINKUSA 3U](https://www.ebay.com/itm/355693460656) | Gigabyte A520I AC | AMD Ryzen 5 5600GT @ 3.6GHz | 64GB DDR4 | Integrated graphics | 256GB SSD (boot) / 34TB HDD (raw storage) |
| PVE Node (x3) | Dell Optiplex 9020 SFF | OEM | i7-4770 CPU @ 3.40GHz | 16GB | Integrated graphics | 120GB SSD (boot) / 1TB NVME SSD |
| Offsite TrueNas | [KCMconmey 4 bay DIY NAS Case](https://www.amazon.com/dp/B09WQC44B3) | [HKUXZR N100](https://www.amazon.com/dp/B0CPVQZLQV) | N100 | 32GB DDR5 | Integrated graphics | 500GB NVME (boot) / 16TB HDD (raw) |

If you read last year you'll notice that all the Dell PowerEdge servers are no more. I got them all for good deals and ended up reselling them for a decent profit that
I used to buy some of the other new hardware in this year's round up. I just couldn't justify the power usage to performance ratio as well as the noisy fans. My lab does
live in my basement; But only a few meters and an uninsulated wall sepearate itself from a living room with the only TV in our house. 

In addition to those more glaring issues there was also the issue that the primary use case I was considering using a R710 for was migrating my TrueNAS installation
to bare metal. This was an issue because the CPU was just _ever so slightly_ to old to support virtualization in TrueNAS which was a must have for me since I planned to
setup Proxmox Backup Server as VM directly on the TrueNAS install. 

### Supporting Hardware

Here is a short callout of some random supporting hardware that entered my lab this year.

#### CyberPower OR1500LCDRT2U UPS

A desperately needed additon to my lineup is my new (to me) UPS. A reocurring theme you'll notice in all choices related to my homelab is I'm
nothing short of a cheapskate and I will do anything in my power to avoid buying new and repurposing other people's old junk.

This UPS was a great example of that. The easy route would have been to just fork over the cash and buy something new. Then I could stop worrying about my
precious TrueNAS box running straight off of wall power and being one wrong breaker being turned off from disaster. But why do that when instead I could opt to
make no purchase for 8 months (not an exaggeration) and spend every other night scowering through eBay listings. Waiting for a deal that was so good I wouldn't feel
bad spending hundreds of dollars to keep my toys running.[^1] Eventually that killer deal did find its way to me and I picked this UPS up for a price low enough 
that I could still sleep at night.

When it finally arrived I ran into almost the exact same dilemma again though when I looked up the price of a replacement battery...

![battery-costs](images/battery-costs.png)

I was at another crossroads. Do I fork over the money for an OEM battery that is plug and play and is nearly guaranteed **not** to burn my house down. Or...
maybe I could get the four individual batteries for less than _half_ the price and spend some time learning how to make my own battery pack?

If the screenshot spoiler above didn't give away my choice, I decided to go the cheap route.[^1] I wish I could act like I have some sense of shame for my behavior
but frankly, I do not. The joy of learning a new skill and saving a boat load of money just through the act of being literate and patient is what keeps me addicted
to my homelab. Although it does result in my fiance having to ask why it looks like I'm building a bomb on the dining room table.

![battery-pack](images/ups-battery.jpg)

Overall though this was probably one of the most impactful upgrades to my setup this year. I was doing a lot of work on finishing my basement including electrical work
which required me to constantly do a clean power down of every server I had. Then when the work was completed I had to manually power everything back up.

#### APC AP7900 Switched Rack PDU

One of the projects I got into this year was power monitoring. I'll talk more about it later in this post but that project sent me down quite the rabbit hole.
I really wanted to stop using Sonoff S31 smart plugs on every outlet I wanted to monitor to achieve granular per server power monitoring. There are options for this
called "Switched PDUs" which offer per-outlet monitoring but they end up costing way more than I am okay spending[^1] and are not seemingly common second hand.

I found this particular PDU for somewhat cheap on eBay and thought it would check all my boxes with a little elbow grease. Turns out I was wrong. Oh well, can't win
them all!

![pdu](images/pdu.jpg)

The TL;DR of the matter is I can _technically_ get MQTT metrics off of this thing and ingested into Grafana but the power monitoring was cumulative instead of "per outlet"
which was incredibly disappointing. Also when I had my entire PVE cluster powered through this PDU it would not handle recovering from a power outage well. 
The burst of energy from multiple outlets (not even at 100% usage) would cause the entire system to lock up and hang until I unplugged almost all the outlets
and plugged them in one at a time for a staggered boot. This was likely because I was being stubborn and didn't want to wire a 20A breaker just for a PDU. Especially
since the long term goal was to hook it up to my UPS which also wouldn't have a 20A plug. 

A whole other story that I won't get _too much_ into was the process of configuring this device for the first time. The short of that is that the device came with a
static IP address configured which wasn't on the same CIDR as my own LAN. So I couldn't connect to the device over HTTP to use the web interface to configure it. 
Instead I had to use a serial connection for the first time. This was extra fun since I didn't have any devices that could handle a serial connection so I ended up 
having to buy another adapter to turn that into USB resulting in a RJ11 -> serial -> USB disaster. I ended up spending more time than I would care to admit figuring 
out how to use the `screen` command and tweaking baud rates until the text would actually appear on my screen in legible format. There was a point where I actually 
asked an LLM to give me the exact sequence of keystrokes needed to configure a static IP since I could send input to the device but couldn't get visual feedback on 
what was happening on the device.

While technically still hooked up to a few devices it is on the cutting block for next year and is likely not here to stay.

#### Brocade ICX 6450-48P Managed Switch

Not much to say about this one. I got the managed switch because I thought this year I was going to go deep into a security camera system. I wanted cameras that
could be hooked up with PoE and I saw a lot of discussion online that a managed switch would be necessary since the common recommended path was to get cameras
then put them on an isolated VLAN that can't talk to the internet since many of them are guilty of trying to phone home. 

I still haven't really taken on that project but I'm not completely writing it off. Also with all these discussions in the news of TVs spying I might consider using that
same strategy on my TV when I finally hook it up again. So far its been in a box for the last year while I refinish my basement so it hs not been capable of doing much
spying from in the box 😅

I'm currently using the device as a really loud unmanaged switch so one of these days I'll have to figure out how to configure it in an automated fashion since
I've never really had to interact with managed switches before. 

## What I Was up to This Year

I mentioned at the beginning of this post that this year the hardware became more stable and finally became a good platform to start doing work. While there were
obviously significant hardware changes this year most of the change was software. This included new services and changes to my existing processes to automate what was 
already deployed and store my config as code.

### Storage Server Chassis Migration

Something I called out in last year's post was that my primary storage lived on a... _precarious_ server...

![old-case](images/sff-server-no-lid.jpg)

The hardware inside was all rock solid and I felt good about it but it was honestly just too tight of a fit. Cables were jammed against each other in a way that
made me uncomfortable and I was always worried about the thermals since there was basically zero ability for air to move through the case since every bit of
volume was occupied vertically and horizontally.

So I spent a long time motivated to do something about it but couldn't find something that felt like I could stomach the cost.[^1] I had a few criteria that I was
trying to capture all in one chassis.

* Supports consumer hardware - What I had already in the existing chassis
* 3U - So I can install PCIE cards without a riser
* Has a reasonable amount of depth - Want all the components to have room to breathe this time
* Has hot swappable HDD bays in the front - Cool factor
* Cheap[^1]

This turned out to be quite the combination to try and find all in one pretty package. You would find some machines that had the consumer
hardware support but then they wouldn't have the hot swappable bays. Or you would find a machine with hot swappable bays that didn't support my hardware.
I ended up finding a lot of chassis that checked a couple of my boxes but not all of them. 

I ended up in a loop where I would spend an entire night doing the following:

1. Use search engine (kagi) to try and find chassis (find none)
1. Search Amazon (find the perfect chassis but it requires specialty power supplies that cost more than my entire lab)
1. Search eBay (doesn't support consumer hardware)
1. Use Kagi Assistant (AI) to try and scower the internet for fringe listings/brands I am not discovering organically
1. Give up and close 20 tabs as I get ready for bed

After about six months of this loop repeating I finally found my perfect case! The Ironic part is that this is the exact same brand as the case I'm migrating out of (PLINKUSA) but it has **everything** from my wishlist! There was one slight concession I had to make which was that the hot swap drives didn't come out of the box. 
But this case was positioned uniquely in the sense that it had **TWO** separate 5.25" bays that I could slot 
[HDD hot swappable cages](https://www.amazon.com/dp/B00DGZ42SM) into. This did raise the price a bit but at this point in the journey I came to accept that I would never
get what I wanted for as cheap as I wanted. And I'm still pretty happy with the price I ended up paying for what I got.

I actually was really happy with the quality of the chassis I had before, it just wasn't appropriate for my use case. I actually
do intend to re-use it for another project at some point. So this was a no brainer to me and I bought the new chassis and everything swapped over perfectly.

![new-case](images/new-nas-case-insides.jpg)

Almost... It does have one slight issue which is when I use my Mini-ITX motherboard the PCIE slot doesn't _quite_ line up perfectly with where the chassis expects it
to be.

![pcie-alignment](images/new-nas-pcie.jpg)

But if that's the worst I can come up with to say about this chassis I'll consider this expedition a win!

### PVE Cluster Build Out

Last year I had one Proxmox server which ran everything on my entire network. I started piling more and more "infrastructure" services like PiHole into the
critical path of my network. This didn't really sit well with me but I couldn't achieve true high availability unless I was running more than one server since losing that
server would cause me to lose both redundant instances of PiHole.

I didn't want to go over the top on this one though. I was able to depend on my existing TrueNAS storage server for bulk application storage while using smaller high
speed drives for local application storage for applications that didn't need as much or were performance sensitive. 

I decided to go with three Dell Optiplex 9020 SFF machines. 

![cluster](images/pve-cluster.jpg)

I am a fan of these because of the following:

* Afforadable second hand machines easily acquired on eBay
* Use DDR3 RAM allowing for relatively affordable upgrades if necessary
* Have an unpopulated PCIE slot

These machines didn't come with NVME slots on the motherboard so I opted to use my free PCIE slot in each of them to add a NVME -> PCIE adapater and populate each machine
with 1TB of local storage for containers and VMs. So far this has been more than enough storage for all the workloads I run.

This was my first time having a proper cluster of PVE nodes that were all joined together. I've had multiple nodes in the past but never more than two at a time which
made joining them together in a cluster a non-starter. 

Having these three separate nodes gave me a lot more comfort in my day to day operations where a single node failure doesn't bring my entire home to its knees. I can
do things like proxmox upgrades on one node at a time and ahve the option to migrate workloads to other nodes to avoid issues.

The only downside with my current setup is I am using LVM storage which means my workloads can't automatically migrate between nodes in real time. A migration involves
the LXC/VM pausing then copying its entire disk over to a new nodes storage and then migrating the workload after the storage is copied. This can be a 10+ minute operation
on some of my heavier VMs.

### TrueNAS Bare Metal Migration

After migrating my storage server hardware to its new chassis I also took the time to migrate my TrueNAS installation from a VM to bare metal. 
Originally when I built the SFF version of the server it was my "all in one" server so I virtualized the TrueNAS install and ran it alongside all my other applications.
Once I built out a proper PVE cluster though and migrated all my LXC containers and VMs over there I realized I was running an entire hypervisor with its own 
resource overhead to run a single VM...

So after migrating the hardware and validating everything still worked in its new home I started the process of exporting up my TrueNAS installation config and prepping a
new boot SSD to do a bare metal install on. 

This was technically my first endeavor into a "disaster recovery" scenario for the service and I was definitely nervous. I did have an offsite backup at my parent's house
I could copy my data from if things really went south. But boy was I not interested in copying multiple terabytes of data over their 20Mb/s upload speed.

I was pleasantly surprised though that the process was incredibly uneventful which is strange for me working on my homelab. I did a fresh install of TrueNAS and imported
my config from my old virtualized installation and everything _just worked_. Something I never really noticed since I'm a bit of a ZFS newbie is that when I setup my new
installation the drives appeared in TrueNAS **already aware** of their existing ZFS pool information. Something about that really made the entire thing feel that much more
reliable to me knowing that it was not completely dependent on any individual installation of TrueNAS.

### Proxmox Backup Server

Another motivation for migrating my TrueNAS installation to bare metal was that I wanted to run 
[Proxmox Backup Server](https://proxmox.com/en/products/proxmox-backup-server/overview) (PBS)  as a virtual machine inside TrueNAS directly.

I know, I know. TrueNAS is a **really** poor hypervisor. It has one of the most bare bones experiences I've ever seen providing basically no quality of life.

_But_... It did offer one thing I found really interesting. It gave me a way to backup and restore the container for PBS. You can virtualize PBS in Proxmox which 
is a relatively common pattern I've seen online. But if all of your VM/LXC backups depend on a VM/LXC then how do you recover in a total PVE failure scenario? 
You've created a chicken and egg problem where if the PVE host isn't functional enough for PBS to be online then you can't restore any other services.

TrueNAS being my hypervisor gets me out of this situation because TrueNAS saves all the container data/config/runtime into datasets natively. And as I've discussed 
before, my TrueNAS datasets are replicated offsite to my parent's house. So even if my entire lab bursts into flames I now have a clean path to recovery without any 
circular dependencies. 

1. Restore TrueNAS from offsite backup (which includes PBS) to a new installation on site
1. Setup a fresh installation of PVE
1. Restore LXCs/VMs from PBS

I'm pretty proud of this little trick and haven't seen much discussion about others using this pattern so maybe it warrants its own post at some point.

### Power Usage Monitoring

I did spend a little time this year going down the rabbit hole of energy usage monitoring. As I mentioned earlier when discussing the APC PDU I had this vision that I
would have a PDU that could expose metrics per outlet and then I would pipe all that data into a Grafana dashboard. I was able to get a proof of concept working 
using some off the shelf Sonoff S31 smart plugs that I falshed with Tasmota.

![usage](images/energy-usage.png)

I actually got a somewhat cool data pipeline setup and configured while getting this dashboard running. It exposed me to a lot of things I've never even heard of before.

![metrics-pipeline](images/energy-metrics-pipeline.png)

But this never was going to scale the way I wanted to. The smart plugs were to big to have one added to every outlet on my UPS and also flashing the firmware wasn't
exactly a fun process. I was able to follow some instructions on Aaron Cornelius' blog here: https://acorntalks.com/blog/sonoff-sans-soldering/ to do the flashing and
the process was made pretty simple with his guide. 

However that didn't mean it wasn't a pain to buy all the plugs indidvidually and then one at a time have to crack them open and hook up to a flashing device.

![flashing-plugs](images/flashing-s31.jpg)

I had some grand vision that if I had enough visibility into my power usage then maybe I could run a small scale solar setup to power just my server rack. 
I find the idea of solar _incredibly_ interesting for applications like this but from the research I've done it just doesn't seem that small scale deployments of solar
are totally practical for what I wanted to accomplish. So most of my motivation to find the perfect PDU and get perfect power monitoring ended up fading after the POC
was completed.

I still think this would be a cool feature of the homelab to have available and I am not saying I'll never revisit the idea but I just didn't find any promising leads
on this round of investigations.

### Scraping Old Drives for Family Photos

Once I had offsite backups for my storage server configured and the PVE cluster up and running I felt a lot more confident in exposing some of the core apps
to my close family to use since that was the only way I would get my parents to stop keeping their precious documents and family photos on random computers in storage.
Or worse, the cloud. DUN DUN DUN!

That is my completely natural and smooth segue into this topic which is the topic of "every few months Grandma finds another computer in storage full of precious family
photos that only have a single copy..."

This was a cool use of the shared network storage. Even though my parents live a whole state away from me it was trivial to do all the scraping of the drives for photos
and dump them into Nextcloud (still deciding if that's my preferred software or not) and share them with them without ever uploading them to the cloud. 

The more interesting part of that story is actually the process of scraping the drives for old photos. Some of it is looking in the obvious places since they are 
just old Windows installations. But the more fun part of it is that these come from an era when e-mail was not a cloud provided service and your e-mails actually lived
on your disk as files. I ended up writing a script to iterate through `.eml` files and strip out photo attachments. 

That was a really cool process and think that will make for a dedicated post of its own. I just got another PC dropped off at my house with photos to retrieve
so I'll have a good opportunity to go through the process and take notes for a blog post this time around. 

### Git Forge (Forgejo)

I use a lot of CICD pipelines at work to get things done and it felt natural to extend some of that into atuomations in my own homelab. This is fine, we use Gitlab at
work but Github has an equivalent that is close enough, sure. But there were a few things keeping me away from Github as the place where all my homelab IAC lives.

Firstly, in `$CURRENT_YEAR`, the year of our lord and savior (AI). Github has been having. Issues... to the say the least. Their reliability has been really spotty
and I'm not really confident that its the spot I want to put a bunch of my projects.

Secondly, I don't really want to put some of my IAC in the cloud. I don't commit secrets directly to Git but I do use `age` to encrypt my secrets. And while they are
technically safe to expose something just doesn't sit right with me about that.

Finally, if I want to deploy to my own hardware then I need to use my own runners. No issue, Github provides 
[self hosted runners](https://docs.github.com/en/actions/concepts/runners/self-hosted-runners) right? So why not use one of those? Well, it turns out they have one
slight issue they disclaim in their docs.

> We recommend that you only use self-hosted runners with private repositories. This is because forks of your public repository can potentially run dangerous code on your self-hosted runner machine by creating a pull request that executes the code in a workflow.

Yeah... That makes self hosted runners basically a non starter since I'm not going to pay Github to have private repositories just so I can hide my repos. In my opinion,
you should use a private Git forge for things you truly want to be private. I don't feel safe and secure leaving code I intend to be private in the hands of _any_
enterprise let alone Microsoft. You can't even guarantee that they won't use your private paid for repositoreis for AI training.[^2] Github should be reserved for 
things I want to share with others easily and readily. 

With all that in mind I decided to self host a forge. I was originally aware of Gitea and was considering that as my default option but I saw a post of someone talking
about Forgejo and found it more appealing since I prefer my software to be completely and uncompromisingly free.[^3]

So far I'm very happy with Forgejo and its been a very seamless experience for me. I do not expose my instance to the internet and just access it from home and haven't
felt restricted in that sense. And without AI generated code flooding my servers I'm able to maintain better uptimes than Github ;)

![github-uptime](images/gh-uptime.jpg)

![forgejo-uptime](images/forgejo-uptime.png)

I mostly joke. I'm sympathetic to the Github team trying to keep up with the explosion of traffic they're encountering in the new AI age. On a tangential note, if you're
interested in learning more about Git at scale the Cursor team actually has a really high quality article on the topic. https://cursor.com/blog/git-at-any-scale

### Forgejo Actions

One of the key motivations I mentioned earlier was self hosted runners. These are nice and simple. I set one up as a LXC container and its been a very reliable service.
I don't run enough jobs to really need more than the one at this time.

The key benefit I enjoy though is that I can configure my jobs with a shared SSH key that is used to connect to my other servers and act upon them without the worry
that a Github incident will result in my one SSH key to rule them all being swiped by an intruder.


### OpenTofu (Terraform)

Part of the "automate everything" initiative this year was getting Terraform setup to use where appropriate. I decided to use OpenTofu instead since as stated before
I prefer my software to be actually free[^3] and not proprietary.

The one interesting caveat is that I opted to not use a state file but instead am trying out an experimental HTTP Terraform backend 
https://github.com/nimbolus/terraform-backend

I have pretty limited uses of Terraform in my current setup. I'm just using it to set DNS records in PiHole. With this use case I've not had any issues and have
found the experience to be incredibly painless. I know this isn't super high quality production grade deployments but I really wanted to try a "simple" solution first.

### Renovate

A lot of my IAC is driven through Docker/Podman compose which is deployed direclty to servers. This isn't really my end state but its how things work today. Either way,
having multiple dozens of docker images deployed across multiple servers is just begging to fall behind on patching. 

I use Renovate at work and have nothing bad to say about it. It does just what I want it to do and nothing more. I have it auto merging in digest updates for all my
services on a daily basis and so far it hasn't broken anything yet :)

![renovate](images/renovate-commits.png)

### Vaultwarden

A somewhat recent additon to my lineup is [Vaultwarden](https://github.com/dani-garcia/vaultwarden). I've been a huge fan of password managers for over five years now.
I was using Proton Pass since I already pay for other Proton services. My fiance however has never been into password managers and it shows... She's constantly forgetting
passwords or writing them down places. The same can be said for my parents who behave in the exact same manner.

I could have upgraded my Proton plan to the family plan to get everyone else on board their system. I find their integration to be pretty good and can't complain about it.
But what I _can_ complain about is this option raising my yearly Proton costs by 6x![^1] 

So instead I decided to venture into self-hosted password managers. This didn't take a lot of convincing for me since one of the common critiques of password managers I
couldn't enitrely deny is "What if someone hacks the password manager?". Its a fair question, what if Proton really fudges it up and intruders get access to unencrypted
passwords? Not only would they have my passwords but a list of every service I have an account on to go with it.

While obviously self hosting doesn't make you immune to hacks if someone was motivated I'm sure I would be much easier to hack than Proton. But I do subscribe to the
ideology that attackers won't waste their resources on a targeted attack of an individual like myself. They get a much better ROI from attacking centralized sources.
As long as I keep myself immune from the low effort crawlers that scrape the internet then I feel relatively confident that I have a lower chance of having my data exposed
on a self hosted variant of a service. Also, my family trusts me more than they trust for profit companies which makes it an easier sell to onboard them.

I've been running this for only a couple months but I find the integration slightly better than Proton Pass and haven't had any issues with it. I did have to do some
tinkering to get the Android integration working well but I was rewarded for spending my time tweaking the settings and now the setup is flawless. I even have Passkey
integrations working which I hadn't used on Proton Pass.

### Uptime Kuma

As I was scaling up my lab, the list of software running was growing rapidly. I haven't actually touched on all of the things I'm running in this post and I was 
starting to lose grip of my mental model of what was all running. So I needed one place where I could easily see if everything was up or not.

Uptime Kuma provides that with no real frills. I point it at HTTP endpoints and it checks if they're alive or not. Simple. 

### NixOS (Desktop)

NixOS is one of those things that always looked incredibly interesting but incredibly daunting to me. I always knew it would be right up my alley but I
just never had the time to dedicate to actually approaching its steep learning curve and getting a handle on it. 

But this year I decided to downgrade my gaming computer to a small Lenovo ThinkStation P330 which is a 1L PC. I decided to take the opportunity of a fresh slate with this
machine and give NixOS a try for the first time. 

![p330](images/p330.jpg)

I have to admit, this would have been a _lot_ less approachable for me if it wasn't for the advent of AI. I'm one of those people who learn by seeing something working
and then making small tweaks to it. So I used AI to help setup my original config then when I didn't know how to get a change made I would lean on the AI to direct me 
into making it happen.

`<ai_tangent>`

I haven't officially taken a stance on AI so I'll try to keep my stance brief. I think AI is incredibly powerful and useful as an aid. I don't know if I'd call it a
tool since my tools traditionally don't act with variance or need to be persuaded to do what I want. As an aid I think the technological aspects of AI are incredibly
cool but I wouldn't say that the usefulness of AI is worth the environmental and societal costs. 

I do use coding agents for limited uses at work since I'm encouraged to do so there. But at home I do not use any of the frontier models (OpenAI/Claude). 
Instead I opt to use "Kagi Assistant" which I get a small stipend of in my paid Kagi subscription. I typically treat their AI as a super powered search engine. 
When I'm shopping for niche Homelab hardware that I can't find with a traditional search engine I find AI really powerful for researching options and finding sourcing
of those options. 

Kagi Assistant is really designed for these use cases and not for coding. Which is exactly why it is the only AI agent I have used at home for helping develop my Nix
configurations. It has no way to integrate into my desktop or code editor so it isn't possible to fully offload all the configuration to an agent and stay completely
unaware of what it's doing. This intentional friction I think leads to a healtheir development cycle where AI is aiding in my learning so I can lean on it less and less
over time instead of handing it "my" code base and letting it completley take the wheel autonomosly. No code gets from Kagi to my repo without me reading it and manually 
copying it over.

`</ai_tangent>`

I've had a surprisingly smooth transition into a NixOS life. I've been using it as my daily driver for about 6 months and I've already had one instance where an ugprade
caused a catastrophic regression in my system and a `nixos-rebuild switch --rollback` saved my bacon. I did an upgrade that included a change to KDE bumping from 
6.7.4 -> 6.7.5. This caused certain applications to start behaving very strangely and in a way that made the system unusable. What would have been an incredibly annoying
process to downgrade KDE on my old system became a trivial one liner.

I expect in the next year I will attempt to expand my NixOS footprint. Our household shared laptop currently runs Fedora but I think NixOS could be a great upgrade for
that system now that I've gotten comfortable with it on my daily driver.

You can see my Nix config here: https://github.com/michohl/nixos

### 3D Printing

This isn't technically Homelab related but its homelab adjacent enough to include! I've seen a lot of people using 3D printers to extend or upgrade components
of their homelab. I always found the idea fascinating but I wasn't going to spend the money to acquire a large piece of equipment that had the chance of being
an impulse purchase that collected dust.

Thankfully my employer has an employee recognition program at work called "Bravo" which allows employees to use a stipend of points every month to recognize coworkers
who are doing a good job or who helped them out. I managed to collect enough points to outright buy a Bambu P1S 3D printer. I can always get on board for the price of $0
:)

I haven't done much with this so far that is related to my homelab but I see the potential. I've been using it a ton for home improvement so I'm sure I'll end up
finding things to print for my homelab sooner or later.

### Fresh RSS

This one _really_ snuck in at the last minute for this year. As I was writing this post for my blog I started investigating RSS. I've never really given
it a fair shake up until now. I've been reading a lot of [Hacker News](https://news.ycombinator.com/) the last year and have been enamored with the access
it has given me to high quality discussions from deeply knowledgeable people and its ability to deliver content to me from websites I've never heard of.

After using HN for the last year I wanted to dip my toes into curating my own RSS feed and getting some more of that "indepent creator" content or using it
as a means to replace other news sources. So I went ahead and deployed [Fresh RSS](https://freshrss.org/index.html) and got [Capy Reader](https://capyreader.com/)
on my phone. 

I was even inspired to improve the RSS feed on this website. Trying to add it to my reader revealed to me some pretty big issues:

* Posts only showed the introduction instead of the full content
* My site had no favicon which made it use an ugly default in the reader
* My site title wasn't set causing some templating to break

I was proud enough of the fixes to add an RSS feed icon at the top right of the header of this site to make it easy to discover.

Its still very early days so we'll see if this becomes a new primary form of media aggregation for me or if the maintenance of acquiring and purging feeds becomes
tiresome. Maybe after I try it out for a while I can make a post dedicated to sharing some of the "must haves".


## What I Want to Tinker With Next Year

Although I've done a lot this year there is always _something_ on the horizon that needs to be done. I'm going to try and keep this section brief. Just a little
teaser as to some high level concepts. Most of these are things I haven't done proper research on yet so I don't really have any interesting opinions to share quite yet.
But it is fun to write down what I _think_ I'm going to do this year. I found myself looking back at last year's post while writing this one to see how much of what I
expected to try out actually got worked on and what fell to the wayside.

### Jet KVM

In my hardware diagram near the beginning of this post you may have noticed I have a Jet KVM listed at my parent's house. This is _half true_. I _do_ have the Jet KVM
and I intend to put it at their house to make sure I don't ever need to involve my parents with server maintenace tasks. But I haven't actually deployed it yet since

1. I haven't visited them since I got the device in the mail
2. I want to do research on custom firmware

I am generally anti-proprietary software. Especially when it comes to internet facing services that could act as common attack vectors for interested parties.
I took the same approach with tailscale. Instead of using the SaaS offering I opted to host my own control plane with [headscale](https://headscale.net/stable/).

I have done exactly zero research but I have seen comments in passing implying that using the stock firmware on Jet KVMs is an unwise decision so I'll be looking more into
that before I plug it into my parents network and expose them to potential risk.

### NUT

One of the conditions I had when buying a UPS is that I wanted it to be compatible with [NUT](https://networkupstools.org/). This woulod involve taking a small purpose
built and low power machine and connecting it to my UPS via NUT. Then it can be configured so if the power is going to become fully depleted you can automatically do a
clean shut down of all devices connected to the UPS. 

[Jeff Geerling](https://www.jeffgeerling.com/about/) has a [great video](https://youtu.be/yFnItLSRpLI?si=z6T51zxpJBr9t0sX) on the topic.

### Podman Quadlets

I have had this blog opened in a tab on my phone for so long. I know some day I'll read it! https://www.redhat.com/en/blog/quadlet-podman

I believe the TL;DR of quadlets is that you can move your containerized workloads under systemd and enjoy some of the benefits of that system. I have a long history
of using systemd based Linux systems so this seemed interesting to me. I find my existing setup of using Podman compose to be just clunky enough to want to try something
new.

### Secret Management

Right now my only form of secret management is to commit secrets to git encrypted with `age` and then keep the age secret key as a
Forgejo action secret that can be used to decrypt the secrets at deploy time. This doesn't spark a lot of joy for me. It's servicable but
I just wonder if I could do better and provide secrets just in time at runtime.

I haven't looked into it yet but I've seen some posts on HackerNews about [secretspec](https://secretspec.dev) so I might look into something like that.

### LXC/VM Provisioning Automation

Right now a large majority of my services were deployed the hacky way. Which is to say I used [PVE Helper Scripts](https://tteck.github.io/Proxmox/) every single time
I had the option to. I would really like to step away from this deployment method and migrate as many of my services as possible to a full end to end IAC setup.

If I have to do a full hydration from scratch I would prefer not to have to run all of those PVE helper scripts manually again. 

Also there is the issue that every time I setup a new server all of my personal tweaks have to get manually added after the fact. I could write an Ansible playbook to
apply those configurations but I've never been impressed with Ansible. Every job I've had so far has involved some Ansible and maybe not a coincidence that when I arrived
all three employers were actively looking for ways to get off of Ansible. So maybe I have adopted some bias against it and its just a skill issue.

Either way I want to spend some time trying to look into the following:

* Golden image creation through packer?
* LXC/VM creation in PVE through OpenTofu
* Deploying applications and subsequent updates to servers cleanly

### Organize Ethernet Runs

Currently when I add a new ethernet to the patch panel its really hard to reach the back of the patch panel to plug in new cables. Not much to say about that, just really
drives me crazy and I'm sure there's a simple solution but haven't had the time to even think about it yet.

#### Automated Updates

Right now my deployment strategy is to define a Podman compose file in a Git repo and have CICD copy the files to a remote server and use `podman compose` to get the
updated version of the compose file running. 

Renovate does a well enough job of finding and committing the updates to git. But 
there are so many weird little quirks I run into trying to do this whole process in a bespoke handmade CICD solution. I know there are things like 
[Komodo](https://komo.do/), [Dockploy](https://dokploy.com/), and [Portainer](https://www.portainer.io/) which mostly do what I'm describing in a cleaner method. 
But I just really don't like UI based solutions and try to minimize how many of them I have around. 

But I'm getting to a point with my own methods that I might start having to consider one of the options above if I'm going to keep scaling out services.

I'm also dangerously close to being able to justify a Kubernetes environment. Kubernetes is the bread and butter that keeps me employed so its honestly impressive I've
gone this long without considering using it in my homelab. But I've always thought it was way to much overhead for any individual. But a surpsing number of services
I deploy locally are just docker images that need to be deployed somewhere and Kubernetes is the tool I know best for doing just that.

#### NixOS (Server)

I'm in love with NixOS on my desktop and am chomping at the bit to use it on my servers but there is a LOT of friciton currently with running NixOS as an LXC in Proxmox.
You can see it in the NixOS docs here: https://nixos.wiki/wiki/Proxmox_Linux_Container

I _could_ run full fat VMs but you get so much more out of your hardware when you use LXCs on Proxmox and I would very quickly run out of physical resources if I had to
convert all my LXCs into full fat VMs unfortunately.

That won't stop me from seeing if I can create automation to deploy NixOS LXCs in a streamlined way though! I always love a good challenge.




## Conclusion

I'll be honset. That was a LOT more than I expected to write this year. That's one of the best parts about making a yearly wrap-up post for me. It's the process of taking
inventory of what you've been up to and really appreciating all the individual projects and seeing how they add up to make a holistic experience.

My lab will never be perfect. But the process of trying things out and improving upon what I have already is the whole fun. These are my toys and I continue to enjoy
the process of playing.

### What I'm Happy With in My Current Setup

#### Hardware

I feel like my hardware is finally at a point where I am comfortable and am not constantly looking for ways to improve what I have. If I get a little extra pocket
money next year I might find it in myself to add some more DDR3 into my PVE nodes. Also I would like to add a UPS to my networking rack.
But besides that I think everything will stay mostly static through 2027.

#### Service Stability

All the services I've been running so far have been easy to maintain and stable. Upgrades have been smooth and I've not had any complaints from my fiance about
the internet being unusable or Jellyfin not loading movies.

#### Self Hosted Git

Having a self hosted forge has really set me up in a nice position where I feel empowered to work with an IAC mentality at home without worrying about what data
I may or may not want to expose on a public forge. Self hosted actions runners have been critical in a lot of my IAC automation I've done this year. And so far all the
automations run regularly without any regular intervention.

#### Headscale (Tailscale)

Headscale is running on a VPS that costs me very little to run and has made it incredibly convenient to connect devices on my network to my parent's network.

I use the Tailscale app every time I go to the gym to access Jellyfin to watch The Blacklist and haven't had any issues with it.

Tailscale also acts as the bridge between my VPS' caddy instance and Caddy running on my LAN. This gives me a way to expose certain services 
(very very limited in what is accessible without Tailscale)I opt in to the internet without having to scale up my VPS cost or exposing my home IP address.

### What Are the Pain Points Today

#### OS Updates

I sized my disks pretty aggressively and I keep running into issues where servers won't update because the disk actually has become full and neeeds to be 
cleaned up manually.

#### PVE Nodes Becoming Zombies

I haven't had it happen enough times to draw any conclusions but my PVE nodes every once in a blue moon will randomly become unresponsive and all the services on them
will stop responding to requests. The node will physically be powered on still but needs to be hard powered off and restarted before service is restored. Would love
to get that sqauared away to get a little more confidence in service availability.

## Footnotes

[^1]:There it is again... My unending refusal to spend money to solve problems making my life hard

[^2]:https://blog.github.com/changelog/2026-03-25-updates-to-our-privacy-statement-and-terms-of-service-how-we-use-your-data/

[^3]:free as in freedom! https://en.wikipedia.org/wiki/Free_as_in_Freedom