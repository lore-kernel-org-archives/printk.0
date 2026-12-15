Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308298;
	b=hnqMrWLqw5UZ7xmsrI0I+UgwNg+/Y4tm0yORRdzs0UZZBFQqTX2HE9dcOhiQT/2Bt/Hg
	 xzP4k97pgdkgwa0LBr9ofofdGEKrW4hzBfGd2QMwrfIaUEt9B4HgsLrzZBHx4/8I2luQ4
	 u+/AA80/TMPG0p2H3Dmlc31qRqhqVenCUIcD+/ygUtJXYOA3aMtm0h2sVltZgREIoVI+2
	 JrF3osW+XdqEOYbxV0ZANOPOVaOY/bkfUvt0cx/ouQ7stdhOnT996DYMobZtj9H9WQ7Da
	 23gx+EUB5Pro9knWDTjMsJuNBnhVi+r716/PnIUrXZ7d1BcD1zI1rCxoQM2HVugqarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
	b=cRU9ulEWvquD3uDzbaygnfkPu/Bs8O7q/yCCKv1iKg0lZAQTFOxaWNBwB53dZI8jJDSh
	 lA43IvwhdwCL80fscafw07MWfLY2gjzU0G9+zEXT3KGsmmYypZo05UWm7wAkEPYOG7Mb8
	 yo1uiqELuYQUBtatLq5SkYTeCIqMbcGKKyjwNn7xgDJfmGKWoeybdCt0eFeN1jq+eEoCc
	 mVxj93ffUH5bc/dE7rgbslCc+LKlOs/yv22tUQ5LyVM7mNFM4s+zZ3GOngIi4P0bJIBzh
	 hGTPIHvYxPREb/wEsufakJcqE8FrjLhqs0VlUSs0WVZ9fcpNMwnpgIyVk5aHzEC092A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZDPq03u;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E5F606A322
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 04:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZDPq03u
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a9009so4355356d6.3
        for <printk@lists.linux.dev>; Mon, 14 Dec 2026 20:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797308297; x=1797913097; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
        b=GZDPq03uNteXsq1pGqIKjVv+OLPUAckyQOgdKlUwWJgpkhCRh5tkDTCS2paD1P7JWw
         Zknxu9e5O/98jrWJqZJcWffU0ogSIsVQUI+9ecZAhQ/WE5mnbivmGHpgXMr4OB7DTh6c
         iNzENKLx3dj9sfjGC71H7KZ//JhCVqjYx/CRAbAbXNXFOMUGscih2KabWBxzpJ3+eYZ4
         zOthCaOO060vLu6kRt4nfaVXXGmPIWSZwsCE7SZqyN7MVNc4A0QKwe4vPz14jdVRDWQm
         Wt6TnCIDGyUMYpx4T72PcU0sB9v+FefMEU+8l2Mb2SiUYP4AGcrOXL8Nc9rIPuhUFbHy
         lalw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308297; x=1797913097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCXDexatA3jNnAUNFhF22uLxm1U5iJd6DfMm6Tkh2T0=;
        b=hzJ/47NRpTPVL60rUUNECUSpwxPcvXA2oI5kTtnQWTbl2YbPsBAApAQ7zieoy40DqH
         58lEIGFLg5qUJg371O5YQOJMCTjVW82wtPYFOhSXBH+OXOHNXS8HxAUtqCmhdPdyAfD/
         wsClAsmXOuyoPUmqThyb5Xf4EZnrlJBiblQQdAoH4FzY4+JgElOzeHLZ2PZWBRPnAP1m
         uMJjcwOMAUcEEOeZ2SIJuIIp3qOLIN5PZfmfc4yUQaej60ntNeSBvoJVKRvKKw0TiSIf
         NMzXYb5r7OrDQLqc2L8zmQgeZu67GDSnkLYc/+6QBuPoBDDMwAw+Uxr+i01CmlRF5HWh
         smtw==
X-Forwarded-Encrypted: i=1; AL+hErHuOaU+yYu0sKHez6/vGzjEsOcHp/0v8biEYEimlxiculWS4eS5Vu8gSpw+TlBhPDQEVzdRFcw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFGmGf63vqN306OslriWpGzF/JZgWhE+GjcLYsx63uNp4ui34dK
	13FRZuuvuEkA4+h1w+o0j0zKFXVSj7YnM/ej+vaCiFCxd1HvHCZBam8kmkNwEVExbPOH6LDIYzM
	u61o48DE+xA==
X-Received: from qvh11.prod.google.com ([2002:a05:6214:d0b:b0:923:c140:a440])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:328a:b0:921:6595:a2c6
 with SMTP id 6a1803df08f44-92423bdb55cmr16073806d6.21.1797308296597; Mon, 14
 Dec 2026 20:18:16 -0800 (PST)
Date: Mon, 14 Dec 2026 23:18:15 -0500
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
Message-ID: <willemb.3797069e8d1fa@google.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
From: Willem de Bruijn <willemb@google.com>
To: Chris Down <chris@chrisdown.name>, Breno Leitao <leitao@debian.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="utf-8"

Chris Down wrote:
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
> 
> Patch 1 gives a new target the lowest index which no other target with
> the same console name has. Two such targets then become, say,
> netcons_target_0 and netcons_target_1, and a target with a short name
> like foo is still netcons_foo0.
> 
> Patch 2 adds a selftest which creates two such targets and checks that
> /proc/consoles lists a different console for each, since no test looks
> at the console names so far.
> 
> Breno, 0d97bae9abbe says that names can collide, so you may well have
> your own plans for this already. Patch 1 keeps the names you chose and
> only uses the index to tell them apart, but please do tell me if you'd
> rather go about it another way.
> 
> This is based on net-next, since 0d97bae9abbe isn't in mainline yet.
> 
> v2:
> 
> - Find the index in a single pass over the targets, and fail mkdir with
>   -ENOSPC once a console name has no index left (Sashiko)
> - Use Link: tags for the references in patch 1 (Andy)
> 
> v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name
> 
> [0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
> [1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com
> 
> Chris Down (2):
>   netconsole: give the console of each target a unique name
>   selftests: netconsole: check that targets get distinct console names
> 
>  drivers/net/netconsole.c                      | 65 ++++++++++++++++-
>  .../selftests/drivers/net/netconsole/Makefile |  1 +
>  .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
>  3 files changed, 134 insertions(+), 2 deletions(-)
>  create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
> -- 
> 2.56.1
> 

Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
prefix).

pw-bot: cr
