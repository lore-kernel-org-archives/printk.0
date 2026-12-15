Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350915;
	b=lcfdRTMN+St6Qqz7w7VVdiXbk1WVXI5Fc3Szm2pTUlNcFOi4mOLswvMzxk6m97qQpEa7
	 SI1iiQjuiUj3JbAahNOCiMtmLVE05M2hcwl19tXstK4QlqqEW6VucqPsmpGhlsGN8s5PB
	 SRwDku1lQLoBdu8x6k5jYdgYdYUyNPpIEqo4MzNN19agQanmMjHWXUFee5sgQu3JJ6hwO
	 xIuugRtDmRktCiHGpsKkMX5vuHw4P24TqrtkLxC1liC4tRVj6fk0l6vAOtHZG8bge8CLi
	 ifY0a4thy+oeQahBNRYziNgPdHW9jmkVwJiyTroKU9BAsQcaUcBhOzvnrkwsiMGHLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=p4Eqnu0toYl/Y4EbvOlunY4oHrkKSr0sWQBAjfVPRMs=;
	b=F+ubgSES1wtJPQBfegoRwZD39+BUAmqqIvxBhg0nEYUhPLe6UHdJoBlyrkwRwDERSWai
	 dbtj9PJMUlcUj0id6Yiwfkj6sSGTgt4EcJTO64++ryHfJuNubL8KTY1bLwGCJTT6QN17C
	 HbiJpUymxWLU1PguW5TIkh23h39TqwAo8/a0CtIpfRrOhO5cgyjOQe0Jcewvxui8fQIun
	 +i0DKWHyoGRkzgfxf3iM/JPVUKAW51YEVm7lmLPVQGxYv2INjakyfbYLSskKsHuECw260
	 PHb3w4+xBG2qW98+YJDFode3W8HzAmsBsl/QHLi6J5uS/l1GCsI0ccrSTV+/I/4wEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CKETKNGL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1AA606A321
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 16:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C1AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CKETKNGL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4e8cea62795so515724f8f.0
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 08:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797350913; x=1797955713; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p4Eqnu0toYl/Y4EbvOlunY4oHrkKSr0sWQBAjfVPRMs=;
        b=CKETKNGLPEwrMiBCOlpXCcqSQYIRc0Z2Pd0I61VYQD6gJcaNzhnIYg1q89NcNHyZmJ
         iPHWhKx3QrZ2nbsqW3MvZuvuj6OxpG6bBbeU7qPeLC70yWPEvORQlm2xuoyyLWCB7NZz
         UWttOqkI301P1hQ5NrBtIkDiDqRtZu9ZK0Yoazxo0Ae7ZScevJLDDdWvsVRCrlSPTmYu
         X/ReJFRDDbouTVp3rTacJ9nWaglCHNMnAB+ac5au7PKDY9x5q3jfHtsqLJNjJzuGLwb9
         clHm4Ni76ZCtrxmuIlRsEH6SXPJAX1TO58qwgXM0plqa4cQKCZTAupYklra+vwkIhaQt
         qECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350913; x=1797955713;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4Eqnu0toYl/Y4EbvOlunY4oHrkKSr0sWQBAjfVPRMs=;
        b=f3/BRBK0htoxXz9Q/4QOyj4QefwdkqGJWLhO1FxG3zsp6h+4cByBCFJ2/MLCCOTLit
         tImzM2oQfaw0aKhRtWyEbcXipv9Zm9yNQgdAuKmIQUgDU3HYB5eNzZlfKXLb5JVOPWRh
         du7f2X13qcRpo/q6KZj/wv07y5PJeeZ7dNfla5ujR+O58lb3/eDlU2Xf/p617A8f9gN+
         iUAtIrfdsLrUSoxzMixt+3Q0ggfsxjw0K49GjbyvJk54OhEesK/fdWpT9g8oTFew2/Zx
         lyk2lbW2vT73aDNBG1nwHsCeSNuZM+Ufphs1kkSvWhN6lJ1vKh15pyV5/FBVdmSQ7g19
         ciCQ==
X-Forwarded-Encrypted: i=1; AL+hErE6tXJ2N7Ubl4UehrzjTfvMweoH84yfdJ1OY28R3jvUe8EWD7GuB6ZMn1Gi0WqguIairzdxF24=@lists.linux.dev
X-Gm-Message-State: AB4q+uE0XKQFM/CAyTqisif/cONlQPxiWOkFKRXJD9tK+rEnvG0J8LvI
	NrclCgnoLT15JQ8bIVdRrFQnd+hg4Z3xXg/ZeaeH2QwmG8BU5gJgB/ecKOF0Tc1AoPI=
X-Gm-Gg: AZFdTZfjG/Q7hsFmw4Ya4P64L0RRslrH4C3pbhn6GGQGz/gMcCfaI8XzvY8K64BsCxo
	w+SgL280KK4L8OOvluO945yI88JwJWswYB8DImR9Ww2T3IgQo1xaKVZ25l83gwc06wa0Ra8Swol
	RCxjgkFyY+eEBkZUbrACMHSQ0CDmAvUMccnwmoHzLJgaqcYzPm1xOv1IP9fBpHTxSEtbzowT8wM
	zhD6EPUaswya4eqZgcSUhKZ4o93rYvZE6S1n44FIQS8dM2XlKPIwAcrOq01fw1tmCaSJnCCZ50X
	fYGaHkOSJXUDJRZ3bNCwVjhf24blX+5aEW77TnGBrWUBBlndfEI3BbK/UOwTefJc1VmxPtqfH1e
	7JZKh/4nijdxA6k7vVSKrjP+famgyDbv2mGl57cFnY89V3oyI4pKTXdjjOSlp6s6MrFp/v/eSQO
	INBH7iEv1AdYPxG2sCvstxiLO2Ch6DpvJivr3wL5Xuz3plxQyKyf9RyP9VedRP+mHsPIXtlVLRg
	Ngl1/VVE9A2r2E0LVElEmfcPBbiVnN+qC6Nv6kyuCAniYzswRngAk7o242uDSvhigoyqCxDybVn
	pAbZrO0Urf/1z5sLoZxHeKmrD9+/ljrIj4l+RlEmG57LyahnnotjbXgdYgvmVizxFD8=
X-Received: by 2002:a05:6000:29cd:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e909e02230mr4403833f8f.6.1797350913203;
        Tue, 15 Dec 2026 08:08:33 -0800 (PST)
Received: from pathway.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66cb03sm3866206f8f.57.2026.12.15.08.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:08:32 -0800 (PST)
Date: Tue, 15 Dec 2026 17:08:30 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
Message-ID: <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
 <axtvtO-0BtVRlwSM@chrisdown.name>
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
In-Reply-To: <axtvtO-0BtVRlwSM@chrisdown.name>

On Thu 2026-12-10 22:36:20, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Do deferred sysrq workqueue handlers miss LOG_IGNORE_PER_CON tagging?
> 
> Yes. Only records stored while the handler runs are tagged, so workqueue
> handler ones are filtered like any other message.
> 
> In v10 I'll tag sysrq's own work items as well.

Feel free to ignore this for now. It is an existing problem and we
could handle it separately.

This patchset is already solving many problems. The feature is very
userful. Let's not block it by fixing all problems in the touched
code. ;-)

> >Should printk_delay() and suppress_message_printing_everywhere() also
> >account for is_printk_ignore_con_level()?
> 
> Yes, I'll apply the same floor there in v10.

I have got a bit lost so I decided to make a summary.

There are many variables which affect whether the message will be
emitted on the console or not. I would split them into three groups:

  + global:
    + console_loglevel
    + ignore_loglevel
    + ignore_per_console_loglevel
    + force_minimum_console_loglevel [*]

  + per-console:
    + con->level

  + per-message:
    + r.info->level
    + r.info->flags (LOG_FORCE_CON, LOG_IGNORE_PER_CON)


Now, we are making the decision in three functions:

   + console_effective_loglevel() / console_effective_loglevel_source()
       + console_loglevel
       + con->level
       + ignore_per_console_loglevel

   + suppress_message_printing()
      + r.info->level
      + ignore_loglevel
      + force_ignore_loglevel [*]

   + printk_get_next_message()
      + r.info->flags (LOG_FORCE_CON, LOG_IGNORE_PER_CON)

[*] "force_minimum_console_loglevel" is proposed instead of the
    console_loglevel manipulation in syslog API, see
    https://lore.kernel.org/all/ZzM0T5b4uKIN0PM7@pathway.suse.cz/

It would be nice to do have one function which will give the answer
whether the message will be emitted or not so that we could all it
in both printk_get_next_message() and printk_delay().

suppress_message_printing() is a good candidate

  => I would pass all needed information to this function, e.g.

  bool suppress_message_printing(struct printk_info *msg_info, struct  console *con)

for:

     + msg_info->level
     + msg_info->flags
     + con->level

Note that we have the struct printk_info even on the printk() side
in vprintk_store(). We could move calling printk_delay() at
the end of this function after releasing printk_exit_irqrestore().

That said, this will be less important after we move printk_delay()
from vprintk_emit() to the console emit code.

By other words, I do not resist on this. Feel free to ignore
r.info->flags in printk_delay() in this patchset. printk_delay()
is rarely used. We could fix it later.

Best Regards,
Petr
