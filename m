Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414513;
	b=pCFElTMXd77GmQNwERmQQgHZuhXKSEmroGeG+dGG3i0WW7cSXZNqT5rNO0CWyspQBJhW
	 4us6yVYI6sfcg+SlfhHlhhffzvDjbCf2yZI/aSyWojk0/+HnBhYMe5c9vYCA3vehPa5Vn
	 VQ1pedNzk6ZasVIhw1paxiwCoZj+yL0m+IfOM2wCRnEe+NVNGuqn4TST8E8xXkadc1gjL
	 9Vw/PCYy1KQIshSpNscOZgRAvVj5YlOESorwIXznjvzf5YJexnl+Vnnb1ypnBjKHdjI5V
	 qMn2xqCetx3xDJ50OgKrkSLCznT16Yi49l4oLzxSOFHa1vmFiRouIbFj+vBcWh9xXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=otv9ZuxucfiEl1v6Bc3ndsCkvqCr9xFUCmWr+eX/FNk=;
	b=4Bc86nNoUTl19jsftBSRyK1wZ+EDk7rsfM9S/DWjK4gpMjouUH8msL+R0sC3nhlYM/wM
	 y99QcsOovNId8vr1kNcmtyeveKDyHid97soRDYZ6SisQ+ZYhG35dQy2XLcCg5yzjdpXRg
	 UIXPe0N3I9kxzSX58Yxf4rfA2eLeMVmo73Q3uEoLUZkOyIoG/f73MPeArRHQhiwbO/mqt
	 IzUoy8XZTodFllrdHnWqmotDAlaLkVZ05s1ZSP50Jm1emvOLADv/DnprV+cL4gxu3N4c3
	 bUrBL8VrG1x+PzVadC/VdToKDPT2h/i9nhxnyyv0k5J155SPFYGwJZr/0NkG8uzgt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=miLwHT4E;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34F8606A32C
	for <printk@lists.linux.dev>; Fri,  4 Dec 2026 20:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=miLwHT4E
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4cc095c0bso2968137b3.1
        for <printk@lists.linux.dev>; Fri, 04 Dec 2026 12:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796414512; x=1797019312; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=otv9ZuxucfiEl1v6Bc3ndsCkvqCr9xFUCmWr+eX/FNk=;
        b=miLwHT4ES6H2QFNGaA91gYjUXtKeHs3GdRjPsGe9JZbG9FFet+b7s8e28E/Mmtet11
         WmErGXXuRZSxPUrB3NhP14RvXZ3FfXAXZVclpmx3nurArsAJBc0rfIkEt90EONjXmGyf
         Sr1DOBUU2h533jX0Gkhael7+B369MuwEehdv0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414512; x=1797019312;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=otv9ZuxucfiEl1v6Bc3ndsCkvqCr9xFUCmWr+eX/FNk=;
        b=bgYVHOf1Y/djQi/EcISlRd21pBOs5dD8I3Qk7hCLsz+aY7+4r4CWP/un6PVHFfQX2+
         UNijI/PxhHd7yR5lKT5xtETvp79+X4v7U0/FYJpz7V83HAXqqsET72hsWwgt8rE2cBEx
         zw4NIRZbsxvX2JocKRZnQHZuodHff/dnz9afB3iWs9C1FoXk/sAT8zSFKgTqKQ0KgQ5i
         9Gw7JBEolpgGF4UKe0JDN1DxCBDydWE7S1iQjCpPI6+C1cWFHDIjqSI/xb7ZZ2f2XkRa
         VI2oWWSBnTEWtk+/UcZ3COrvP93kGwQUmuKLnaXe3km9k1LSkf1KEGnBdQqE/mnqBZDK
         qzSg==
X-Forwarded-Encrypted: i=1; AL+hErGD0OsV7rpHsTnoaTBD41LkiOZh9Q8FvUEnkY0FEPgJnoqFZdERNjLawU8ypWdJzuoiBhnPQMc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEQpuPba9MZHE1pMUCqbBMnj8ZnX3/klCSKBBMKNlk8X9/IcAv2
	cosKfdv/5e/Cufv85KPtw3NEsu1GcR0Hst2cTcPJeOnjR/wU9zhay3OZwFEORJWsXL8=
X-Gm-Gg: AZFdTZcCec/ogKclwh3gLn3nnBWcxryvZf0IuJW8WH8UHzSZp6I5R+DQK7vRw/7QNah
	5HDEQVe2EIZaIkQEyFCvPJ9/hgP7pLCwmJTORUSwRGdVI7nY5VT/FOqyAnU//8bR4f/m1478CvR
	3n/EUOk9Op1YCrlDB4X9URq8XE3k4Pe49cnkTuUUvKemUHIZt+0jiX6HmMTBRP6e732AVVANVbh
	slNkM81ksgs+xWnRXYsTq34yBa/rPacSRBj6Y0SM1modyHtJCpCVxbYvUd2NTldcOZg/5cPRvB+
	K72RWvCbR9RVRvV0W4X+uxlbhN0hhsI3Wq0UizUPidW4QQSGeebM3S1YLiXzkLg9tmaOZZUakhZ
	pZV46G7hwoVxtcIc//iEKRq6S4c7Ya7koEETvzjuUNbNdrrGz/oywtBLTw/LQBh7e9/49dMVXZc
	mWXn9yQ6J1yjPMDhNwhAAksodSDJBRFVcrn2oFG/F/osLNxWOD8YTPM8ounDwzTnK2noHEJebv5
	34xn9+nuLWITFN4fpnQFoADfOFwxDFqJQA4tvxOuSsWDR016eaK980V9GDNITOr4jsI/efpo7bn
	rAErYIRKYXt3KcKDYxBPYOr1zju1aM+VuYHXKA06b4TN/NAyWxV+sXfB3+woW6z8XreOWhWJbYd
	TwxXebXl93XNojVsDL/dqYz7dNGitGfVykRRWuGkFaHMOmU4syBbPtxyYRjPLfed9wnEVBLNs5A
	dbPhanq+ZLr9gA6/Ef6Fdq44d5JgJMfiobiHVp+29541lOEZkXvBdojK1zL/gfNNTEJUrFgbvXN
	zGTyR6965/HwcppSTt/vgg=
X-Received: by 2002:a05:690c:4cbc:b0:8b4:c991:47b1 with SMTP id 00721157ae682-8b660d9e3e1mr12389257b3.59.1796414511725;
        Fri, 04 Dec 2026 12:01:51 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm14125527b3.25.2026.12.04.12.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:01:51 -0800 (PST)
Date: Fri, 04 Dec 2026 12:01:48 -0800
Message-ID: <cover.1796410817.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] netconsole: give the console of each target a unique name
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
    kernel-team@meta.com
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

This is based on net-next, since nothing else has 0d97bae9abbe yet.

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (2):
  netconsole: give the console of each target a unique name
  selftests: netconsole: check that targets get distinct console names

 drivers/net/netconsole.c                      | 43 +++++++++++-
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 3 files changed, 113 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

