Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363861;
	b=eQgKOdZTySGvdiDoMpR6KMKkxlXVnysQNG2rK5KijkL81A6JFCy10DEcFDa0MZLbugGS
	 YXcidP0MoF/L1r+6Z57PZCXWoCMVYGpPMvMbtsTbKlnq61muLYRGXLhMEWfdaVPT3Zcv+
	 4btSqHG7GMGaOnbH2/iaWYEwMsz+xi6rreJdFDi4tV9fwPuMnCclpeOjx7w8apIcofrGH
	 kSQI7QetBi4EYehayxnAYr6Qw8nNs6eV9BujncdE45hYFyFUXMbdzQeC71TFuWNLW9pIG
	 oBS0QIF8XF1NDqIcoyXo8C4rPzcq204GTEcjFO7Zi8bn46ZBuC/GFGLirTPz/S1zvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
	b=jOaLYHTjA7d9ZqxjJeopcyGxY3y6MT6Zvt025dmgfX8oOC1EOyLOZXJWDNEc3ddoIfF/
	 twfhu+554kZgModm88e53Ov54l9DM6APhCjKS/Xu7FsWX5MiYEB8Eh47qNLqeD50DXoWr
	 Z7QdevpxunvkpSSifefHkYUc+RsZ8at2AGxv0LWARrMViAvOjwbw1RV5JHDkTUja747WH
	 +AYrBICTrCyJbeR3FFGzsVRmrUSrBatonIwuHd5ojapomLWYp/BMw3DF+4IjtoRDERW2R
	 yuJfLsE7UPplQaXBSTxFeu8Rj++CMayTvn9tWYPBqNdZzQaw3C94K/yu7xaq68WWkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Hv/Z/0IW";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A82606A322
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A82606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hv/Z/0IW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8234235e9.3
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363860; x=1797968660; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=Hv/Z/0IW26BijH3E4iLFmV33iXPGXVExQfszH6ylS7PJi6wFbYhMdvniyFVs5HJerE
         jIsp3j2vOOR7i/dg+0yspsxTomsP4NKYl4h6HMRaCENtpNYHSQiW3O7+aXi8gbt+/Nqe
         XXODrimFSczmYvwa5shHWMzaQMAyA0bRKj+GM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363860; x=1797968660;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=n8WXUPtF6CZZ+DXeFp7JDTiB7tTMwDQo79G3QFZvRM/YQmOvzinH+d6ih5d/LTbLqF
         Ro64tSCcVQNPD1jXyIEgBH8A/N0YtobBTyP2kKcZkn8LRpz2dwhMDrJdHufVjGPztTwX
         +VHSZ92Wht9c4F8GO3gmsJoNIbwaaJVo5Pzp2Ueom34qe6PGWJkdICUILHCV+4lC7cEc
         qGmPCcvfG8Yx9UFhMPam7F52M6J11PKGD5XG7MGx36vsqUr0KiO3UrWQTRMHjD8qycNg
         l4aIAxACwByHawG5m0DUNkf/SWHWuasHGTW8sVYDd5LNjm0EwJDD4zL76MKQ6FE+DrgS
         q/jQ==
X-Forwarded-Encrypted: i=1; AL+hErHtTEy8U62Rv75OMrsDnvvb9FP9A53enMxk5htjW9Xu68MNzeCepdn4qojjDvp+nJzzqn9tx2c=@lists.linux.dev
X-Gm-Message-State: AB4q+uHvXfjDm+rJyxwqGZcZs8iClElsehkPo00L+hbfonA6dME1ed5D
	OoLfIUaI+ikRbaVS11K7pTvFFGsGQeMQjYoFAuk3JSm1OSvdHjBYXw1Zl78W23C3BTw=
X-Gm-Gg: AZFdTZeUOAuoB1aB2irkyd9iuORgA/LNIx4lG4nwyUgzMQ9eI4uWqMDUPgDKl1wMMw0
	zvWvonSdCWql4hm1vdJ1sMzRHiAfUtFeNtFtFG0PTGyTuul3d+m3H8gH6gRgWDJV4Unvz+1EKI1
	kZTCvMGHPO8KCpwx9KpBKyFnHBykJaLCZeLj/kxShdKLAyMwujmFYo9DqRPpIQ0p5KanEja1d4s
	HkPT5lkRUL8e56IH0JMqpANt7cNcornik5Lfzan1ytIn5lORM9e/w+fyBsfWDkn7BqCMQkLkXWQ
	vgGv9brPFuVv/qp/cLWPx2GixyDLvSlYYNFJoLM0CfeMFLhA299a+YtPkM1WMKR33Zgv/LAb4pP
	OzU+SWUNrxrqWo+t1umkU5f5y9p2RFWTy/8KKqXH7tktk8qpHDMw2onrqYW4eMDXwjbMiViIpXX
	U9OdEicgLqEAuGebEl59YouRFuCWUBxWkpzEoITjiTXa4DRhraEDQPDtEEu3C4cF4uyiLS/9ib8
	X/JKa9n0ih31ZFJDcXifN2AJ+goWTodmzJE4JcdlhqVEvyybOKwtWNym9TmeCGLhPe37QJmKOXy
	lakx/4VzWLagN91Poj6w9Cbqr/PTXyURVBHToDhV7PZGTZYWUIgjeASShnplga2tQwq0VzwFEJx
	Tj8w0vEs75VQCeBagxrJhe5V8CoqS26TwsOf5GnSnf6UHpObFB4d0+GWeNG6LiqECwFmeyHZmif
	N+w2zrwxQuytOdUw8MsFan+wV4OzikGX6ebv3xh3gsKVY6xGYYOX+OHZ1GPPl/3nx4xdbf5PLAT
	m6UTr20A3gMWkTasdvJZG5jxBi4UNDDsjUGHXT4Mm0=
X-Received: by 2002:a05:600c:1c29:b0:4bd:906b:7e12 with SMTP id 5b1f17b1804b1-4bd936b1f01mr348675e9.21.1797363859959;
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm9735505e9.1.2026.12.15.11.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:17 +0000
Message-ID: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 0/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 leaves the target name out of the console name, as Gustavo
suggested. Every console is called netcons_ and takes its index from an
IDA which all targets share, so the consoles are netcons_0, netcons_1
and so on.

Patch 2 adds a read-only console_name attribute to each target, since
the console of a target can then no longer be guessed from the name of
the target, and patch 3 documents it.

Patch 4 adds a selftest which enables two targets and checks that
/proc/consoles lists the console of each of them once. Breno, this no
longer keeps the names you chose in 0d97bae9abbe, so please do tell me if
you'd rather keep the target name in them.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v3:

- Call every console netcons_ and take its index from an IDA shared by
  all targets, instead of looking for a free index for each console
  name (Gustavo)
- Add console_name to configfs and document it (Gustavo)
- Make the selftest find the console of each target through
  console_name
- Exit the selftest with EXIT_STATUS, since shellcheck warns about
  ksft_pass (Willem)

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v2: https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (4):
  netconsole: give the console of each target a unique name
  netconsole: show the console of a target in configfs
  docs: netconsole: document console_name
  selftests: netconsole: check that targets get distinct console names

 Documentation/networking/netconsole.rst       |  8 +++
 drivers/net/netconsole.c                      | 42 ++++++++++-----
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 4 files changed, 92 insertions(+), 13 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.56.1

