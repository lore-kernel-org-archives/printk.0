Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632544;
	b=JgeruVKr4BslIFK7O5v8Rqml/eBd40/ItxX48LBpA661eqU4iuBD3dXBzSKAcVVX245/
	 Nav/k9wHMKNn+QU3cUhPTvY0vmYsFJUKthHB/++NxtVcFTLs+dP2/vAFTDhYL2U980Uop
	 xO14hhAAjDwY8GmAf5d7fPIpQuXf+OCXJ/+dLq7oLZszqw+RUK8lKCDi4ibdRH8xvR+rG
	 6DSzkbX/dlJ4SZuTlOVz0M5Yw62Iu+Ox/t3bz1frdbv65dXkbQMi1A5WcL2mBJsMjLufq
	 tLLbfXnPtQnbSCO8K1BbVSI1Ppu43LLzYv/DqE3gCK9wYY/FqtNXiYTDtU/lmrqjqMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
	b=qAJj75ijORW9hxlQkrNpiV68ecEJal6CZRcNaRLvinMfBEVZv7mYByIFvhLbyj/7C+wb
	 jz0QfkGd4jXszlefcFpehb8zPYn4q0F/rJIylB9BCT+6qr5ODCzT27XfkME3ovvmwQt5p
	 X1kYD93KHVkkICsyaE4AVbQgvIrJN8A85NSQG0bJkoBKZiNwfzwI40YAd+v7g1OoMTya7
	 7htNxA3tiI3BHPX7BbPDA3QJ6UN2hVYOSlC9REp+FojPfPJth1RiLA8y9pr1foLGGPniq
	 0ZYyzxop0RRN2Ygk+g7WqJG1sC3Q7Qy5aBQT6hXPtCf49SP5RCTBFEbRshfD8nFNwVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdSjSICa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB655606A32D
	for <printk@lists.linux.dev>; Fri, 18 Dec 2026 22:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB655606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdSjSICa
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-58197cf9018so128158b6e.2
        for <printk@lists.linux.dev>; Fri, 18 Dec 2026 14:22:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632543; cv=none;
        d=google.com; s=arc-20260327;
        b=UR6rEOd2Rf1VSL3Q8qSWtifYlRVkwb0JsqfrDDTAtKfHCmzS3jb4c24/vPZz9TIKOa
         Ku8Dd95m+/tODUXQHs/zRkR6BBlUbZb+enRkkIgk4+VRPzEqV04MzhRKFbpnKmTrxKej
         c/vWcMgfMxO9mQMSvQ4zsHIBTTiF/QD3SOHiIldvCkjJdjqot3mLSRUej7IBEAvXdh8d
         e22FHJRDIvYwhxtgc6s/6FvJ0bBLhU+DOEPS2R+uP5UclMqTaOC/9us9uDlIyBEwjJHx
         lPOvCsmsEvNKcUHeRzb+nlpahBTyw3FBmhlnHBKsz0CV5m3mLZtYvaoHSwWxjXQ7rRDB
         eeew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        fh=V/FA4FT4/aTx/YRYYS2tLYFaGvwpas6LhSk96vjox0U=;
        b=Mz1LJHnEIoALlIfR8dBveHqFDqsELkYeH1oNmkxNCGzIELumMNcgANMUZYYQ2FQZne
         OB8HQJUigBDp2qenHMxMu/wMfdSq8brXEJT3yh4v/Czs/ffOuZY8SLKs7ibVLe66lGfC
         +z3rwRUqEOYS/hZqvbDuUCYX79QQtQNRFENSjX6w15NW8ItzAXG9/LvyyzhbJK5dWBsL
         wpjmLlQvjvIJUPXLCCeOdt/FXRPTYT9bM2mSIIFKwgpSHv0/BN84pK4xBd9ipvRHQ1UM
         Qj5G4XPFExoFfBev4vnPLE/QPaQ+3YvXNrRdQtUKnN2FrL0qfvggiNIL1PCdqpIKZclE
         9Gwg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632543; x=1798237343; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=BdSjSICaXy1I9UcuFgdTwJuCXI0A2CYMuyl5pRQuLbOC+u2ygZX2RuSJKHBL/gL9V7
         zU59k4eLuOh6Sb6PJY854u8Dqxw6hOg9deosrqcn54k5SiSODvYKmSncAwwlwRA5MoDH
         EnrasitisZLvPbmmIua3B26plLCMbweJi3mA9cikqpNRGk+c9h3E6bDsUbpVxgNH9j9+
         +ddZUY9T9Ijv2/sje6rtIhf7P9EYBUguQnpED/ia+QSKW1Ny07MtRFWFwHaX8Hbqh3IQ
         TwlKzHAc7+v9B2v3RljcrQWFlR7AR6v0WrcSPYEampqwA9Kmm0c9f409BCFXxpWX6Baq
         zc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632543; x=1798237343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=gUkLFahn6JUhBMsORrHqKN1kfW2ZyFfR8Zc0x0Pl383U9lXYoMCQOx9umdUhamciE+
         jSrR89qHtSOJ/oJAS0AHsukzayTgpLt3Hj46VEFUHLYN2jxRtIRPJUNIWqWADCkJEoHx
         Osec3ILv7+Gc6L0Rv3WDlLZKfW8ruKBcYfWMzA8nqWfjfLpApAzhP1rq3YElSxyI1Fll
         kcy6KpNaW8XbPA64XM2ZOC+9JZIns2MkCy7WcFFqsm7df1twANvpdSZ1K/kD8AhyalJi
         zPKI8EywLf5yAMVSFB/sz57WlTAJiH+8wT72O1CjltBI6rROGrNpVLvcJDkmfQRVBFCL
         5BWg==
X-Forwarded-Encrypted: i=1; AL+hErGkh8631yupcvqxri23oa1+/VDhM5uk6+lJu+2dbaLNXH7WUXk7C66j1vPepTfcC2ztW8uGTvY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGVR/+Er4t5jS8ZcJ1gU8JQqefqN6aBaZeYgLVOsbOybDDJJcr4
	P+oqxfT6oa0QQ8owhv1oWZ4fnz3AjNu8D4er5B3j3ZEQ4FdvUFL2lXOpWNHTIsgSAFEOKTl6+cR
	6kobbva06VfEis+ThN1wkZsUYAWnAjQM=
X-Gm-Gg: AZFdTZfEJVpMWfw6UfQPmfIwDGKXFjBWZCFEVKlsMQnrZ9MVh8Bkttl9OpWFxuFFiez
	RKsC7xcxM+Kb9VHPcqQWh/0SYM9b7gJmCieK24vi7HeG64Fp4aiJ8v4SbWtMSyuLFTnE2l4VfYz
	7g9wWJ7dazZZQlVy8o9BdkFXpq6MH8iAXKv67BOsBpv8oXYZd+jnI3ztYqTsthMtIuCTiPShr70
	nP/6P0KfVNrbWoH7/+09NUIXeQNfN+wgpGMMeBTzKfXcogZB8KHgacLogOVIJOSqocgSFZh+57b
	KblE+eOz9bQjL1jtlmV10QgSqYjzMy9XQvVhbyHJkQ0lAqK367w9H8/dtFTMJHXR3oxwwswbDbN
	KfurhrwunCC7mhSkK1u3wKwMySDNHYEd0FAqoN21/x7a2sbMK/ozkdSOn6fRd2xcsdvaarcIeWA
	==
X-Received: by 2002:a05:6808:8412:b0:4b5:7880:14ef with SMTP id
 5614622812f47-58542d0093fmr90407b6e.6.1797632542657; Fri, 18 Dec 2026
 14:22:22 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:22:11 -0300
X-Gm-Features: Aa3M54qHu8_hWQYZhjoFhcGRXoaehdyGeM_-Z_YcGL0o5tnQ1aac9KUEV8Mr61U
Message-ID: <CAGSyskUKQHbtG=L=drv0fkkrN7nAzJ2ttcqgPea=eCq2Q=JEmw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
>
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
>
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
>
>     sysfs: cannot create duplicate filename '/devices/virtual/console/net=
cons_target_0'
>
> and the target gets no directory there, so its loglevel can't be set.
>
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole=3D are created first, so cmdline<N> still has index N.
>
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
>
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
>
> The netconsole selftests still pass.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
> Fixes: 0d97bae9abbe ("netconsole: register one console per target")
> Signed-off-by: Chris Down <chris@chrisdown.name>

I would have kept the console name as netcons0 (without the
underscore), but I guess that is just a personal preference :)

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
