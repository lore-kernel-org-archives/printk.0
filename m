Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546544;
	b=M9gVzMIExg7917dAKSK8Ons9Wivmp8TUWQVo5ZTUFMwzvKEngllusmFXK/iUk4dF6Idr
	 w8BF/GYE6wcsXBU/Gti4K1bCGZRRd+8TW8cZhaMo2cPo1V5kzb25H+W+509SZh3geeycz
	 C9bQqBwKm9/86arUGhJXpdEWjlTl2BbI9Cxuddq2VAgk0oEzDjQHD5Gdm07Zc3rJswYwb
	 6T016/weDDJYhiBXtCViwf60T01CBP4oHYGOUTup2jOeXguVo6cQW/eI2+GTvQCerNODS
	 2DmRA+O9hJXEpl6S2BTqZheMkvtDmHDeQ4qtr3bUqeE6gTJG9fP4n7SEmQ3ECxj3SRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=rFVkqDaoMU7QelZBBFZRU1GdJ/4xD4HK7OsIgU/ZatU=;
	b=2e6kM6N+wRTOVcjgIzzufP0PYlV5cEFYt5tGm1G15pXltkYgCJG+gefjwwPrx9+ZaZTL
	 qtcd8Q1y7rRHSMMOxB3NckQokoLmFFbgmOa95zK6PVO5t6UZN/Tka0umYaQQQiB2fbcSS
	 lhi6GQ4f2kGb1uZ0nZHXPZqPhDCJGu60RoCk+VcB+PC9VOGMDPIROq4Nm2XbsPqRpmViD
	 MAIKEpZdcmwEycwD2rZn3lzp17LECGzr9MTmmMMtZjVXpcORs+MRXCleGb3hTMuTKPNmf
	 IIjj+/FubmD4MxCUEudir7H5pUtqNWy2/14t6SIUINEbgKZEnkgBtSD53SbyL/VPknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JZ5c44tp;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF7B606A333
	for <printk@lists.linux.dev>; Thu, 17 Dec 2026 22:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JZ5c44tp
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so136689f8f.0
        for <printk@lists.linux.dev>; Thu, 17 Dec 2026 14:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797546542; x=1798151342; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rFVkqDaoMU7QelZBBFZRU1GdJ/4xD4HK7OsIgU/ZatU=;
        b=JZ5c44tpAQbzyCjurxyvuWJ7z0Y1zB5SxSYw2mmMmLPyBOTbzSaLqFypmpfOwOLhMp
         0acApDwM385uScpMicqnj+/8JsOHmj0DtVEz+SwJhiNipSq34bgqVr30XEMnA2VU3c/c
         WHRiPxs2ZiYOY5NYw6AnRcp4T73/hgft/0OkE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546542; x=1798151342;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFVkqDaoMU7QelZBBFZRU1GdJ/4xD4HK7OsIgU/ZatU=;
        b=f0CU0QCK0IJSz3pW7DR2OSuABFy+6K8nGPNBLujNuqMC8OlD/XXCDbjRwxVyOPOVHq
         EY7NTaeSQVwRKfC3MCxHE+Xs1EZHpZBwi0vs0kiUSftzN7KOxGGzCmHf03/WB5zecuJo
         ml7P2x2T+PkA6dmr6mKL38v1mGrNWRPn76+VbYMLvlOYrG6XHbyy3qaQN9TG0uTtxUzp
         rki8Uqe2Qj6+yCpQv9QCtlFoCT4hhbGx6G+3Xurq6yrza7lRlOn19J1knazNNg6caIr6
         3f+VkRd/hjCIPkWmORPIv+LV4Iic7JXDYUOFIu1mM44TxL3HWq/3MP9EAGq8p/D1sPfx
         O0sg==
X-Forwarded-Encrypted: i=1; AL+hErEun0ODd4Z+Dbl8HNqbj/hlVgdD8WKDamIW8XbUTtrqYYDc+tEHgNEcpHDmls0ZTamSJ1iQhLs=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1jvl29zJc60ZgZ/JnoLajBsFPZ0fxTuMK+aGNq8Ata0fLzGwv
	ipLcjglMkh86q70B7uxLKRtxIX0vCWcd+IP494R6TCjY8jE5jrC3djWnshUgU2kvKHg=
X-Gm-Gg: AZFdTZc9RQsxg0fY45d57zj11ctzLU/dYOkEOuGsT1LU+wQevySwLrKQYVTrxp1yMFj
	eQ1RwW5kJivyjc89iK4zwU2q68QUHec8RRaSixaUT5W2AiGo2+G72u7n0/SIQT3TkTPEdW5A6Ac
	JT5GmYzTbRKw2AtftrC5kyWflyG7tithgTeeDGIVQ+E9cm5rPimntbleDkjIKmeBt+PDzE8b67n
	pZJYz6jjCfcoFusKDP8w/b/b+7jjB75yr94GLlFKa/WdwbBH7nxF2B206AYT8DP657VYX69gTvF
	UMv7uFuWe5NxYElJ+lUXQkPCPXLydrTkR5Rogq+V8oyyO+2eeMOlotDPnZ+ywUH3ryfxlmRkVet
	5zlR2Xsia54LoEjXyP243dDq3ETh/KC6NR2GYtIeZOmJKvkB66iootTEaVNvj8uL4yRRxSCDYW9
	wv3apTpKmLPIS/D+d7vaAuqRssmV5CfoWcqSTFOmdVqOuZoP+6CBcZEhQMyeD6qk4PzF6sOmiGk
	F79qCxBu4T9rHmgq9tuK2bNADt8vsp8L4286EfgKR5xgVtvnOVswKyhDnBT+QfYe17eDFJLdDK0
	T1/7/TebpzZt3zp/3rNaoyHPXNfOU7ylCJM/aIpqNZ+Ruga2nTph1ElnA3dN9F4+SBmbElf8Ick
	3VXoGStNje3ccUBNJvD2INfGGkS92W0vFT6sqExKTOe+c2DE8xugaWXC/R/01W/GFRwi6J7l5CM
	Xu1LpuKANCU20qwlf+L8zAeBoXXISCXDh4QSHfcdm4eniSnRQjh/fqF0ZQ5x0ipBvHVSzHKe2wq
	txBJxeNTGmC2hhypyQzCRqY2rUPWIYxrnN7oHSJPU+RF3kf
X-Received: by 2002:a05:6000:3109:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4ec1d79d241mr5838217f8f.15.1797546542075;
        Thu, 17 Dec 2026 14:29:02 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm15504827f8f.33.2026.12.17.14.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:29:01 -0800 (PST)
Date: Thu, 17 Dec 2026 22:28:59 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: David Laight <david.laight.linux@gmail.com>,
 sashiko-reviews@lists.linux.dev,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
In-Reply-To: <ayP0iyF0WFnGkmYj@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org> <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz> <20261216163448.523dacd7@pumpkin>
 <ayP0iyF0WFnGkmYj@pathway.suse.cz>
Message-ID: <ayRiK1_xa-8Frjlp@chrisdown.name>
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

Hi David, Petr,

Petr Mladek writes:
>> You need to give people a chance to update any startup scripts.
>> Especially if they need to be able to run old and new kernels
>> with the same userspace.

Nothing stops working with this patch. It only adds a line to dmesg the
first time kernel.printk is used, so scripts shared with older kernels can
keep writing it. We don't need to have all the answers about deprecation
now, years away from doing it.

>> Even a message might be a problem since the level might be being set
>> very low very early in order to avoid too much data being sent to a
>> serial console.

Perhaps we should override the loglevel. I also note I mistakenly printed
before the new value is applied, let me fix that in v10.

>> From a point of 'not breaking userspace' can you even remove it?
>
>Honestly, I am not sure. But the /etc/sys/kernel/printk interface
>is really horrible. I believe that only few people know what the 4
>numbers mean and how to set them.

There's a fair amount of precedent for removing a sysctl after years of
warning about it:

- fs.xfs.speculative_cow_prealloc_lifetime, an alias for
  fs.xfs.speculative_prealloc_lifetime, warned from 89e0eb8c13bb ("xfs:
  restore speculative_cow_prealloc_lifetime sysctl") in 5.12 until
  21d59d00221e ("xfs: remove deprecated sysctl knobs") in 6.18.

- vm.nr_pdflush_threads warned on access, reads included, from
  3965c9ae47d6 ("mm: prepare for removal of obsolete
  /proc/sys/vm/nr_pdflush_threads") in 3.6 until b35bd0d9f8a8 ("sysctl:
  remove /proc/sys/vm/nr_pdflush_threads") in 4.15.

- sysctl(2), which could also set these four values through KERN_PRINTK,
  warned from 7058cb02ddab ("sysctl: deprecate sys_sysctl in a user space
  visible fashion") in 2.6.24 until 61a47c1ad3a4 ("sysctl: Remove the
  sysctl system call") in 5.5.

Removing it will take a while for sure, but at least speaking in my
capacity as one of systemd maintainers, we will certainly help as much as
we can.

Chris
