Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595459;
	b=hYY0vUJphEvUDp21MvvUmtk3OfughfA+kF2hNRbH5SYWWo4JkEtQLIHM61TXXnyHo8+p
	 v71qwrGBs5HxsoNQuW14OPEbM+oPoY0FUyDG0u8BbMHuvrlIDnOVnaGYsMBboAAmP94eu
	 3K3NQqysq0rmnPbGWlcV83Itq37Kk0+nLMawgOV7aF2bKsg6lYlEtZpIJbG1GX1d1fQpF
	 x7OnJyN0yQmxfDxhhOubUYh1CngLXhWVJNA9kQv4uqy2djWBlOS2SnfAyRYtA91Yy/Owu
	 FfexcN5+g5V82XRgm7z2fEfluwzhtI0t27y6fjO7HPBhY6kkurcFZWhxkaNh7mUAeyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
	b=2z09wFzOEztXmGRhlON7XSb2ryLa7e9DCcAKo+7OJamo0qnKJfZVWslNVMbSgdOvuaYh
	 7xrSEnWiB08aNLyxmLXg3P80BvkVwFrs0uai4zvjWMr0H8J8VbubWQPe8aRI2upSnLEYj
	 1uXuuxy+PjxihBGfrj9j1O0w0MR7/i+ncemLfeFAQPPwNLpVUKxW80ZYmxMiXP7VXv3Y/
	 CUhCzqg2hxH5Uj+1UBqRBGJloeg5xg4B1U0R5x7H7rQP5vNAdrSR0+RR38SIqYdAMoUJM
	 xexb2T/JQSbDPiwciOhM9XUad5gNS/ZYy5tjmVIzUiI9bJ8nJTCUoOAPpcZCl1C37Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="FG6hzpt/";
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A793E606A332
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 22:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A793E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FG6hzpt/
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b2fc584e77so6249667b3.1
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 14:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595458; x=1797200258; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=FG6hzpt/iiMmozMpXWNkFyOnFVsDKl4bqAA1oETj3TwYC66/JayyfLNJjiv+KuVIMT
         i0cFMR0lwhdpMP3kdfGvTKyHTBVI95PNPStam/MNoMYPCUm/D1S79uRz8Q6TCjUJ1Ul4
         g1vusRfTSOQnNeugJhc+or0NnKH8IZHOM8b8I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595458; x=1797200258;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=GVGm6qVXvP7CoCWWgkbB/n9BUbUnhkjWoNzpJ48L+83RYUtG8ohUwEj/Cpm1b3f9Rh
         e7vS0xBugctI2tAMn1UfZ399zcmiVgKaUPweZ/NpRENIjZy2kfV3pnkI8lA/S8vuAvQG
         FRzg9XPvS1tp4yLl2Ms0xdlP3K0rX3/KmqK9LxZBHsN9tDkGdMKriHdg+bojknTSPewm
         hUFji84i2tUGaBPsuVxvVMk9W912EHzHM/Tjr9bMR7EGpm+/XPsCTAuzRJRoOukHwlC4
         LlLdqUV/oqRhzhfD2HDYzekBDjJdaX7CcigKT3O7HJGfDEJz4L1fzX1O2Yqr8CLTNxnt
         Qqug==
X-Forwarded-Encrypted: i=1; AL+hErFv71TMa2RHazQO+byVaAt2k6MO2FM+NGNxMnUhccfrsDIO/wvJLEru9GkZJq9m0PJcKyxqSAc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtyV7fGUUP/4yttvl1QQicuBFO8O6NouY0rdtqzqs981xHTxtL
	ucmXEnqor3KnsB6/uLTctdhgOCpxn9usQB6NDCgL0en8ruyKSLkTwXFlZdsA2Xuc4gU=
X-Gm-Gg: AZFdTZed3V35JodEUUFBzIGiIs+UoZH5pIP+cHzMyJ9HQX9YedowIRJj76E7nyLDQ5g
	lwBVhG9rQIF0PxZ5rDMSmlzPyENHHEEB4VO4Xr08l02IyHVFHbYhfm9ZGoth0DTwgbHHS/rfmw3
	InvTQkFdwSQ3xqwrvJHrydm/fd0+1IFsDcUi2HSrElT0kIzm5QiryR0sF2wlwiRR/oG53Supxw7
	hMUlUnx5qoWD9JjZswZSv7gmkgJqRMnAmDL0pMjqkbYGSMKwuqJrlu4HBn0wuhxS33VZ9sBcklE
	SgF1wWJKGdgNrdOwecGEj6BmNDHqXgoOWw+HirA4zIYxouQxNVwHHX6rfKp925pmJtkVJ6n/IzS
	v1SEXjmleRpxb/Rr4C77xrysN1SeafPqd1AXLcMR8ZGbmN5bJDlzptLkqj0zbxaq2TIMcs4cla1
	GKhGH4gM16fkhDSH4Qo3D2xTlalL/6KeWIhBzLBYAsFmFjbvDL+s7xPbS571KyxxnB/2SChztOd
	qvuoNQ1xgqjIHTS4kk5gRCZ+li7err+x9cL5RNUeLl0qkf6dzrFRQZ0Nttx+/3diegB28bI3rgg
	5ir+W95Bk+wcfXtiqgSbp3cmdsYJW7mFSXtp+6NXiN9ss6YQnXcLlnQpn5119qFIRdkKspan6xw
	q7Ii3J6IymexP/hUAtRbGLjSYkBQI2seKb1CRru1o/zHPsbFnNv4XJ9j2hpg+qxFCMUYl/WSkXW
	+LR3j0c6c+nsNvDZq/2wqUcpXmWuFxpmksn1Cc/ujUjpcsQ8/FHtBumOw35wQjV07ZdK18sxSdp
	RlaNxjRER7q9EDJtUhg2VS8t3mCg35XE1U+7Q/KWsAO
X-Received: by 2002:a05:690c:584:b0:8b5:5b0b:9061 with SMTP id 00721157ae682-8b660df4564mr33569107b3.98.1796595457641;
        Sun, 06 Dec 2026 14:17:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm36666957b3.44.2026.12.06.14.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:36 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:35 -0800
Message-ID: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] netconsole: give the console of each target a unique
	name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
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

Patch 1 gives a new target the lowest index which no other target with
the same console name has. Two such targets then become, say,
netcons_target_0 and netcons_target_1, and a target with a short name
like foo is still netcons_foo0.

Patch 2 adds a selftest which creates two such targets and checks that
/proc/consoles lists a different console for each, since no test looks
at the console names so far.

Breno, 0d97bae9abbe says that names can collide, so you may well have
your own plans for this already. Patch 1 keeps the names you chose and
only uses the index to tell them apart, but please do tell me if you'd
rather go about it another way.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (2):
  netconsole: give the console of each target a unique name
  selftests: netconsole: check that targets get distinct console names

 drivers/net/netconsole.c                      | 65 ++++++++++++++++-
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 3 files changed, 134 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

